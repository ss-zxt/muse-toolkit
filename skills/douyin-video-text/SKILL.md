---
name: douyin-video-text
description: 抓抖音单条视频页文本（标题/文案/话题/作者/音乐/热度数据/字幕），素材卡核实画面与音乐时用。触发词：抖音单条、视频页抓不到、文案提取、素材核实。
---

# 抖音单条视频文本抓取

解决「抖音单条视频页抓不到文本、素材卡只能标推断」。

## 用法
```bash
python3 scripts/douyin_text.py "<抖音链接或分享口令里的链接>"
```
输出 JSON：title/desc/tags/author/music/stats/subtitle_text/source。
链接支持 v.douyin.com 短链、www.douyin.com/video/<id>、iesdouyin.com/share/video/<id>。

## 三级抓取（脚本自动逐级试）
1. yt-dlp `--dump-single-json`（需 yt-dlp 在 PATH 或 venv；抖音常要 cookies，失败不算终局）
2. iesdouyin 分享页解析 `_ROUTER_DATA` / `RENDER_DATA` 内嵌 JSON（免登录常通）
3. 都失败：明说卡在哪一级、错误原文，不要编画面/音乐；备选 omniget 下视频后抽帧+转写音频（transcribe_recordings 技能）。

## 规矩
- 只抓公开文本做素材核实，不下载搬运发表、不绕付费/私密内容。
- 抓到什么报什么：字段缺失标「查不到」，推断必须标注推断。
- cookies 只用自己浏览器导出的，存本机不外传、不进聊天和记忆。
