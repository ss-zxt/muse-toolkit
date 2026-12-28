#!/usr/bin/env python3
"""抓抖音单条视频文本：yt-dlp -> iesdouyin分享页JSON。输出JSON。"""
import json, re, subprocess, sys, urllib.request, urllib.parse

UA = "Mozilla/5.0 (iPhone; CPU iPhone OS 17_0 like Mac OS X) AppleWebKit/605.1.15"

def extract_url(s):
    m = re.search(r"https?://[^\s，。]+", s)
    return m.group(0) if m else s.strip()

def resolve(url):
    req = urllib.request.Request(url, headers={"User-Agent": UA})
    with urllib.request.urlopen(req, timeout=20) as r:
        return r.geturl()

def video_id(url):
    m = re.search(r"/(?:video|note)/(\d+)", url) or re.search(r"modal_id=(\d+)", url)
    return m.group(1) if m else None

def via_ytdlp(url):
    out = subprocess.run(["yt-dlp", "--dump-single-json", "--no-warnings", url],
                         capture_output=True, text=True, timeout=60)
    if out.returncode != 0:
        raise RuntimeError(out.stderr.strip()[-300:])
    d = json.loads(out.stdout)
    return {"source": "yt-dlp", "title": d.get("title"), "desc": d.get("description"),
            "tags": d.get("tags"), "author": d.get("uploader"),
            "music": d.get("track") or d.get("alt_title"),
            "stats": {"views": d.get("view_count"), "likes": d.get("like_count"),
                      "comments": d.get("comment_count"), "shares": d.get("repost_count")},
            "duration": d.get("duration"), "upload_date": d.get("upload_date")}

def find_aweme(obj):
    if isinstance(obj, dict):
        if "desc" in obj and ("author" in obj or "statistics" in obj):
            return obj
        for v in obj.values():
            r = find_aweme(v)
            if r: return r
    if isinstance(obj, list):
        for v in obj:
            r = find_aweme(v)
            if r: return r
    return None

def via_share(vid):
    url = f"https://www.iesdouyin.com/share/video/{vid}/"
    req = urllib.request.Request(url, headers={"User-Agent": UA})
    html = urllib.request.urlopen(req, timeout=20).read().decode("utf-8", "ignore")
    for pat in [r"window\._ROUTER_DATA\s*=\s*(\{.*?\})</script>",
                r'id="RENDER_DATA"[^>]*>(.*?)</script>']:
        m = re.search(pat, html, re.S)
        if not m: continue
        raw = urllib.parse.unquote(m.group(1)) if "RENDER" in pat else m.group(1)
        aweme = find_aweme(json.loads(raw))
        if aweme:
            st = aweme.get("statistics") or {}
            music = aweme.get("music") or {}
            return {"source": "iesdouyin-share", "title": aweme.get("desc"),
                    "desc": aweme.get("desc"),
                    "tags": [t.get("hashtag_name") for t in aweme.get("text_extra") or []],
                    "author": (aweme.get("author") or {}).get("nickname"),
                    "music": music.get("title"),
                    "stats": {"likes": st.get("digg_count"), "comments": st.get("comment_count"),
                              "shares": st.get("share_count"), "collects": st.get("collect_count")},
                    "duration_ms": aweme.get("duration")}
    raise RuntimeError("分享页未找到内嵌JSON或aweme数据")

def main():
    if len(sys.argv) < 2:
        print(json.dumps({"error": "用法: douyin_text.py <抖音链接>"}, ensure_ascii=False)); return
    url = extract_url(sys.argv[1])
    errors = []
    try:
        final = resolve(url)
    except Exception as e:
        final, errors = url, [f"短链解析失败: {e}"]
    vid = video_id(final)
    for name, fn in [("yt-dlp", lambda: via_ytdlp(final)),
                     ("iesdouyin", lambda: via_share(vid) if vid else (_ for _ in ()).throw(RuntimeError("无video_id")))]:
        try:
            r = fn(); r["url"] = final; r["video_id"] = vid
            print(json.dumps(r, ensure_ascii=False, indent=2)); return
        except Exception as e:
            errors.append(f"{name}: {e}")
    print(json.dumps({"error": "两级抓取都失败，明说卡点不要编", "url": final,
                      "video_id": vid, "errors": errors,
                      "fallback": "omniget下视频后抽帧+转写音频"}, ensure_ascii=False, indent=2))

if __name__ == "__main__":
    main()
