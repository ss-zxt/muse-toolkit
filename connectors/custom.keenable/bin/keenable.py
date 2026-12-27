#!/usr/bin/env python3
"""Keenable search/fetch helper. Usage:
  keenable.py search "query" [max_results] [mode]
  keenable.py fetch URL [URL...]
Credential comes from the custom.keenable connection via surrogate exchange."""
import json, sys, urllib.request
sys.path.insert(0, "/opt/muse/skills/custom-connector-setup/bin")
from dynamic_credentials import add_surrogate_to_request, read_json_response

class NoRedirect(urllib.request.HTTPRedirectHandler):
    def redirect_request(self, *args):
        raise RuntimeError("redirect refused, verify the endpoint")

def post(path, payload):
    req = urllib.request.Request(
        "https://api.keenable.ai" + path,
        data=json.dumps(payload).encode(),
        headers={"Content-Type": "application/json"},
        method="POST",
    )
    add_surrogate_to_request(req, "custom.keenable", allowed_hosts=["api.keenable.ai"])
    with urllib.request.build_opener(NoRedirect()).open(req, timeout=60) as resp:
        return read_json_response(resp)

def main():
    if len(sys.argv) < 3:
        print(__doc__); return 2
    cmd = sys.argv[1]
    if cmd == "search":
        payload = {"query": sys.argv[2]}
        if len(sys.argv) > 3: payload["max_results"] = int(sys.argv[3])
        if len(sys.argv) > 4: payload["mode"] = sys.argv[4]
        print(json.dumps(post("/v1/search", payload), ensure_ascii=False, indent=1))
    elif cmd == "fetch":
        urls = sys.argv[2:]
        payload = {"urls": urls}
        print(json.dumps(post("/v1/fetch", payload), ensure_ascii=False, indent=1))
    else:
        print(__doc__); return 2
    return 0

if __name__ == "__main__":
    sys.exit(main())
