#!/usr/bin/env python3
"""Xiaomi MiMo-V2.5-TTS helper. Key via custom.xiaomi-mimo surrogate (api-key header)."""
import argparse, base64, json, sys, urllib.request, urllib.error
sys.path.insert(0, "/opt/muse/skills/custom-connector-setup/bin")
from dynamic_credentials import add_surrogate_to_request, read_json_response

HOSTS = ["api.xiaomimimo.com", "token-plan-cn.xiaomimimo.com"]

class NoRedirect(urllib.request.HTTPRedirectHandler):
    def redirect_request(self, *args):
        raise RuntimeError("redirect refused, verify the endpoint")

def call(base, payload):
    req = urllib.request.Request(
        f"https://{base}/v1/chat/completions",
        data=json.dumps(payload).encode(),
        headers={"Content-Type": "application/json"},
        method="POST",
    )
    add_surrogate_to_request(req, "custom.xiaomi-mimo", allowed_hosts=HOSTS)
    with urllib.request.build_opener(NoRedirect()).open(req, timeout=600) as resp:
        return read_json_response(resp)

def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("text")
    ap.add_argument("--style", default="温和自然，像老搭档聊天，语速适中。")
    ap.add_argument("--voice", default="冰糖")
    ap.add_argument("--model", default="mimo-v2.5-tts")
    ap.add_argument("--format", default="wav")
    ap.add_argument("--base", default="api.xiaomimimo.com")
    ap.add_argument("--out", default="/tmp/mimo-tts.wav")
    a = ap.parse_args()
    payload = {
        "model": a.model,
        "messages": [
            {"role": "user", "content": a.style},
            {"role": "assistant", "content": a.text},
        ],
        "audio": {"format": a.format, "voice": a.voice},
    }
    try:
        data = call(a.base, payload)
    except urllib.error.HTTPError as e:
        body = e.read().decode(errors="replace")[:500]
        print(f"HTTP {e.code} base={a.base}: {body}", file=sys.stderr)
        return 2
    audio = data["choices"][0]["message"]["audio"]["data"]
    if audio.startswith("data:"):
        audio = audio.split(",", 1)[1]
    raw = base64.b64decode(audio)
    with open(a.out, "wb") as f:
        f.write(raw)
    print(json.dumps({"ok": True, "base": a.base, "model": a.model, "voice": a.voice,
                      "out": a.out, "bytes": len(raw)}, ensure_ascii=False))
    return 0

if __name__ == "__main__":
    sys.exit(main())
