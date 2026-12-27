#!/usr/bin/env bash
# install.sh — Muse 工具箱一键安装（INSTALL.md 六步中的 ①拉取后 ②装技能/连接器 ③写人格模板）
# 幂等：内容一致跳过；覆盖前备份到 <目标家目录>/.muse-toolkit-backup/<时间戳>/；
# MEMORY.md / USER.md 只在不存在时放模板，绝不覆盖已有私人记忆。
# 用法：./install.sh [--dry-run] [--target-home <目录>] [--help]
set -euo pipefail

DRY_RUN=0
TARGET_HOME="${HOME:-}"

usage() {
  cat <<'EOF'
用法: ./install.sh [--dry-run] [--target-home <目录>] [--help]

  --dry-run            只打印将执行的操作，不写任何文件
  --target-home <目录> 目标家目录（默认 $HOME；测试或特殊环境用）
  --help               显示本说明

行为:
  1. skills/     -> <目标家目录>/workspace/custom-skills/     （逐个验 SKILL.md）
  2. connectors/ -> <目标家目录>/workspace/custom-connectors/ （逐个验 CONNECTOR.md/connector.yaml）
  3. templates/  -> <目标家目录>/SOUL.md、IDENTITY.md、AGENTS.md（备份后写入）
                    <目标家目录>/USER.md、MEMORY.md（仅不存在时放模板，绝不覆盖）
  覆盖前备份到 <目标家目录>/.muse-toolkit-backup/<时间戳>/；幂等，可重复运行。
  后续调教/验证/唤醒（INSTALL.md 第 4-6 步）由 Muse 与主人对话完成。
EOF
}

while [ $# -gt 0 ]; do
  case "$1" in
    --dry-run) DRY_RUN=1; shift ;;
    --target-home)
      [ $# -ge 2 ] || { echo "[FAIL] --target-home 缺少参数" >&2; exit 2; }
      TARGET_HOME="$2"; shift 2 ;;
    --help|-h) usage; exit 0 ;;
    *) echo "[FAIL] 未知参数: $1（用 --help 查看用法）" >&2; exit 2 ;;
  esac
done

if [ -z "$TARGET_HOME" ] || [ "$TARGET_HOME" = "/" ]; then
  echo "[FAIL] 目标家目录为空或为根目录，拒绝执行" >&2
  exit 2
fi
case "$TARGET_HOME" in
  /*) : ;;
  *) TARGET_HOME="$PWD/$TARGET_HOME" ;;
esac

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BACKUP_ROOT="$TARGET_HOME/.muse-toolkit-backup"
BACKUP_DIR=""
INSTALLED=0
SKIPPED=0

on_exit() {
  local rc=$?
  if [ "$rc" -ne 0 ]; then
    echo "[FAIL] 安装中断（退出码 $rc），已停止后续步骤。" >&2
    if [ -n "$BACKUP_DIR" ]; then
      echo "       回滚路径: $BACKUP_DIR（把其中文件/目录按相对路径复制回 $TARGET_HOME 即可）" >&2
    else
      echo "       本次尚未产生备份（未覆盖任何已有文件）；新装目录删除即可回滚。" >&2
    fi
    echo "       详见 INSTALL.md 每步的「失败回滚」。" >&2
  fi
}
trap on_exit EXIT

ensure_backup_dir() {
  if [ -z "$BACKUP_DIR" ]; then
    BACKUP_DIR="$BACKUP_ROOT/$(date +%Y%m%d-%H%M%S)"
    if [ -e "$BACKUP_DIR" ]; then
      BACKUP_DIR="$BACKUP_DIR-$$"
    fi
    mkdir -p "$BACKUP_DIR"
    echo "[OK] 备份目录: $BACKUP_DIR"
  fi
}

# backup_path <源路径> <相对路径>
backup_path() {
  local src="$1" rel="$2"
  ensure_backup_dir
  mkdir -p "$BACKUP_DIR/$(dirname "$rel")"
  cp -a "$src" "$BACKUP_DIR/$rel"
  echo "[OK] 已备份: $rel -> $BACKUP_DIR/$rel"
}

# copy_tree <源目录> <目标目录>：排除凭据类文件
copy_tree() {
  local src="$1" dst="$2"
  mkdir -p "$dst"
  (cd "$src" && tar \
      --exclude='./.git' \
      --exclude='.env' --exclude='*.env' \
      --exclude='*secret*' --exclude='credentials*' \
      --exclude='*.key' --exclude='*.pem' --exclude='id_rsa*' \
      -cf - .) | (cd "$dst" && tar -xf -)
}

# install_dir <源目录> <目标目录> <相对路径> <显示名>
install_dir() {
  local src="$1" dst="$2" rel="$3" label="$4"
  if [ -d "$dst" ] && diff -qr \
       -x '.git' -x '.env' -x '*.env' -x '*secret*' -x 'credentials*' \
       -x '*.key' -x '*.pem' -x 'id_rsa*' \
       "$src" "$dst" >/dev/null 2>&1; then
    echo "[SKIP] $label 已一致，不重复复制"
    SKIPPED=$((SKIPPED + 1))
    return 0
  fi
  if [ "$DRY_RUN" -eq 1 ]; then
    if [ -e "$dst" ]; then
      echo "[DRY-RUN] 将备份后更新 $label: $src -> $dst"
    else
      echo "[DRY-RUN] 将安装 $label: $src -> $dst"
    fi
    INSTALLED=$((INSTALLED + 1))
    return 0
  fi
  if [ -e "$dst" ]; then
    backup_path "$dst" "$rel"
    rm -rf "$dst"
  fi
  copy_tree "$src" "$dst"
  echo "[OK] 已安装 $label -> $dst"
  INSTALLED=$((INSTALLED + 1))
}

echo "== Muse 工具箱安装（仓库: $REPO_DIR，目标家目录: $TARGET_HOME，dry-run: $DRY_RUN）=="

# ---------- ② 技能 ----------
echo "-- 步骤2a: 安装技能到 workspace/custom-skills/（逐个验 SKILL.md）"
if [ -d "$REPO_DIR/skills" ]; then
  shopt -s nullglob
  skill_dirs=("$REPO_DIR/skills"/*/)
  shopt -u nullglob
  if [ "${#skill_dirs[@]}" -eq 0 ]; then
    echo "[SKIP] skills/ 为空，无技能可装"
  fi
  for d in "${skill_dirs[@]}"; do
    name="$(basename "$d")"
    if [ ! -f "$d/SKILL.md" ]; then
      echo "[SKIP] 技能 $name 缺少 SKILL.md，跳过"
      SKIPPED=$((SKIPPED + 1))
      continue
    fi
    install_dir "$d" "$TARGET_HOME/workspace/custom-skills/$name" \
      "workspace/custom-skills/$name" "技能 $name"
    if [ "$DRY_RUN" -eq 0 ] && [ ! -f "$TARGET_HOME/workspace/custom-skills/$name/SKILL.md" ]; then
      echo "[FAIL] 验收失败: $TARGET_HOME/workspace/custom-skills/$name/SKILL.md 不存在" >&2
      exit 1
    fi
  done
else
  echo "[SKIP] 仓库无 skills/ 目录，跳过技能安装"
fi

# ---------- ② 连接器 ----------
echo "-- 步骤2b: 安装连接器到 workspace/custom-connectors/（逐个验 CONNECTOR.md/connector.yaml）"
if [ -d "$REPO_DIR/connectors" ]; then
  shopt -s nullglob
  conn_dirs=("$REPO_DIR/connectors"/*/)
  shopt -u nullglob
  if [ "${#conn_dirs[@]}" -eq 0 ]; then
    echo "[SKIP] connectors/ 为空，无连接器可装"
  fi
  for d in "${conn_dirs[@]}"; do
    name="$(basename "$d")"
    if [ ! -f "$d/CONNECTOR.md" ] && [ ! -f "$d/connector.yaml" ]; then
      echo "[SKIP] 连接器 $name 缺少 CONNECTOR.md/connector.yaml，跳过"
      SKIPPED=$((SKIPPED + 1))
      continue
    fi
    install_dir "$d" "$TARGET_HOME/workspace/custom-connectors/$name" \
      "workspace/custom-connectors/$name" "连接器 $name"
    if [ "$DRY_RUN" -eq 0 ] \
       && [ ! -f "$TARGET_HOME/workspace/custom-connectors/$name/CONNECTOR.md" ] \
       && [ ! -f "$TARGET_HOME/workspace/custom-connectors/$name/connector.yaml" ]; then
      echo "[FAIL] 验收失败: 连接器 $name 落地后缺 CONNECTOR.md/connector.yaml" >&2
      exit 1
    fi
  done
else
  echo "[SKIP] 仓库无 connectors/ 目录，跳过连接器安装"
fi

# ---------- ③ 人格模板 ----------
echo "-- 步骤3: 写入人格定位模板（先备份；USER.md/MEMORY.md 绝不覆盖）"
for f in SOUL.md IDENTITY.md AGENTS.md USER.md MEMORY.md; do
  src="$REPO_DIR/templates/$f"
  dst="$TARGET_HOME/$f"
  if [ ! -f "$src" ]; then
    echo "[FAIL] 模板缺失: $src" >&2
    exit 1
  fi
  if [ "$f" = "USER.md" ] || [ "$f" = "MEMORY.md" ]; then
    if [ -e "$dst" ]; then
      echo "[SKIP] $f 已存在，不覆盖已有私人记忆"
      SKIPPED=$((SKIPPED + 1))
      continue
    fi
  elif [ -f "$dst" ] && cmp -s "$src" "$dst"; then
    echo "[SKIP] $f 与模板一致，不重复写入"
    SKIPPED=$((SKIPPED + 1))
    continue
  fi
  if [ "$DRY_RUN" -eq 1 ]; then
    if [ -e "$dst" ]; then
      echo "[DRY-RUN] 将备份后写入 $f -> $dst"
    else
      echo "[DRY-RUN] 将写入 $f -> $dst"
    fi
    INSTALLED=$((INSTALLED + 1))
    continue
  fi
  mkdir -p "$TARGET_HOME"
  if [ -e "$dst" ]; then
    backup_path "$dst" "$f"
  fi
  cp -a "$src" "$dst"
  if ! cmp -s "$src" "$dst"; then
    echo "[FAIL] 验收失败: $dst 与模板不一致" >&2
    exit 1
  fi
  echo "[OK] 已写入 $f -> $dst"
  INSTALLED=$((INSTALLED + 1))
done

echo "== 汇总: 安装/更新 $INSTALLED 项，跳过 $SKIPPED 项 =="
if [ -n "$BACKUP_DIR" ]; then
  echo "备份目录: $BACKUP_DIR（回滚: 按相对路径复制回 $TARGET_HOME）"
else
  echo "备份目录: 无（本次未覆盖任何已有文件）"
fi
if [ "$DRY_RUN" -eq 1 ]; then
  echo "[OK] 干跑完成，未写入任何文件。正式安装请去掉 --dry-run。"
else
  echo "[OK] 步骤 2-3 完成。下一步按 INSTALL.md 第 4 步与主人逐项确认调教，再做第 5 步小任务验证与第 6 步唤醒确认清单。"
fi
