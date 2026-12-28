# Skills（脱敏公开版）

本目录收录 22 个技能的脱敏版：只含 SKILL.md、必要的脚本与参考文档，
不含任何凭据、账号、节点、订阅链接、个人额度账本或运行数据。
使用前请按各技能说明自备账号与 Key，并存放在保险库/环境变量中，不要写进文件。

## 出处说明

以下技能为第三方开源项目，本仓仅作收录与脱敏，版权归原作者，见各目录 LICENSE：

| 技能 | 原作者 | 说明 |
|---|---|---|
| muse-self-guide | erick-hj010 | Muse 自用执行手册；拓扑图二进制未收，见上游仓库 assets/ |
| claude-shell-agent | erick-hj010 | 第三方模型接进 Claude Code 壳子 |
| fish-tts-free | erick-hj010 | Fish Audio 免费配音（免费窗口以官方为准） |
| free-ai-radar | erick-hj010 | 免费 AI 额度雷达，含公开条目数据 data/entries.json |
| free-model-rotation | tadshino | 免费模型轮换原版；上游状态快照（STATUS.md/status.json）未收 |
| muse-xkit | Jonnyhlkw | 免 Key 读 X 内容 |
| urnetwork-residential | 教程主体源自公开文章（见技能内出处） | URnetwork 住宅出口抽取流程；文内地区 ID 为公开 API 常量 |

其余技能（free-model-rotation-cn 中文适配版、quark-share-download、
douyin-video-text 抖音单条文本抓取、game-screenshot-review 小游戏截图验收、
department_dispatch_verification 部门派单调教验证、urnetwork_redraw_strategy
及 9 个方法类小技能）为本仓作者自建/适配，
方法源自上表项目处已在各自 SKILL.md 内注明。

## 脱敏口径

- 个人称呼、路线快照、额度/余额数字、注册与实测记录已泛化或删除；
- skill.yaml 只保留名称/标题/描述等描述头，内部证据与事迹段已剥离；
- 测试目录、CI 配置、二进制资产、缓存与版本库内部文件未收录；
- 文中出现的官方 API 域名、公开服务地址与 127.0.0.1 本地默认端口为
  功能必需的公开信息，不含任何个人服务器地址。
