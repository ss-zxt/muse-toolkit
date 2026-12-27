# Keenable

- `custom.keenable` connects Muse to the Keenable search and fetch API. It authenticates with the registered `api_key` credential in the `X-API-Key` header and calls only `api.keenable.ai`.

- Free allowance, reset date and pricing vary by account type; check the provider console for your own account. Do not save a card or enable paid overage without the user's explicit approval.

- Helpers live in `bin/` (relative to this connector folder). `keenable.py` runs search and fetch.

## Connect

- The connection was registered with `credentials.request_api_access` and these details. Reuse them to reconnect:

```json
{
  "provider": "keenable",
  "auth_scheme": "api_key",
  "placement": "custom_header:X-API-Key",
  "api_hosts": ["api.keenable.ai"]
}
```

- Prove access with a harmless read before relying on it:

```text
python3 bin/keenable.py search "Keenable" 1
```

## Credentials

- The registered connection holds the credential. Helpers import `/opt/muse/skills/custom-connector-setup/bin/dynamic_credentials.py`, which returns an `hsurr:` surrogate and places it where the provider reads the key. Muse swaps in the real credential only on an approved request to a registered host.

- Never put a key, token, password or cookie in this doc, a helper, a command argument, an environment variable or a log. Never ask the user to paste one in chat.

- Keep redirects disabled on authenticated requests.

- On a 401 or 403, check the request first. Confirm that the helper attached the credential, that the host is registered and that the placement and scopes match.

- Only when a request that carried the credential is still rejected, call `credentials.request_api_access` with the details above and `"reconnect": true`.

## Search the web

- Search Keenable's own index and get ranked results with title, URL and a long snippet. Verified in English and Chinese, about one second per call.

```text
python3 bin/keenable.py search "<query>" [max_results] [mode]
```

- `max_results` runs 1 to 50. `mode` is `pro` by default or `realtime`. Read `results[].title`, `results[].url`, `results[].snippet` and `results[].acquired_at`. One search costs one request from the free allowance.

## Fetch pages as markdown

- Fetch one to 20 URLs in one call and get each page as clean markdown. The `urls` list is required even for one page, and a bare `url` field returns 400.

```text
python3 bin/keenable.py fetch <url> [url...]
```

- Read `results[].title`, `results[].content` and `results[].url`. By default the content is Keenable's indexed copy, not a live read. Each page costs one request. The helper does not expose the documented `content.prompt`, `content.max_chars` or `retrieval.max_age_hours` options yet.

## Recover from errors

- A 400 on fetch usually means the body shape is wrong. Send `{"urls": [...]}`.

- A 402 means the free allowance is used up and no prepaid balance exists. Do not top up or save a card without the user's explicit approval.

- After a failed or timed-out change, check the current state with a read before trying again, because the first request may have completed.

## Limits

- Search covers Keenable's own index, not Google or Bing. Chinese results worked in the first test, but coverage quality is not yet compared against other search tools.

- The MCP endpoint `https://api.keenable.ai/mcp` and the Monitors and SELECT products are documented but untested here. SELECT costs $0.10 per successful query and Monitors bill per delivery, so ask the user before using either.

- Disposable or privacy mail sign-ups may start with a smaller free allowance until a card is saved; a regular mailbox may get the full allowance.

## Related skills

- Use `muse.skill_search` to find other skills and `muse.connector_search` to find other connectors.
