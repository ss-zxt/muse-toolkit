# Xiaomi MiMo

- `custom.xiaomi-mimo` connects Muse to Xiaomi MiMo through its OpenAI compatible REST API. It authenticates with the registered `api_key` credential and calls only `api.xiaomimimo.com`, `token-plan-cn.xiaomimimo.com`.

- The helper `bin/mimo_tts.py` synthesizes speech with the MiMo-V2.5-TTS series and writes the audio file.

## Connect

- The connection was registered with `credentials.request_api_access` and these details. Reuse them to reconnect:

```json
{
  "provider": "xiaomi-mimo",
  "auth_scheme": "api_key",
  "placement": "custom_header:api-key",
  "api_hosts": ["api.xiaomimimo.com", "token-plan-cn.xiaomimimo.com"]
}
```

- The key type decides the base host. Pay as you go keys start with `sk-` and use `api.xiaomimimo.com`. Token Plan keys start with `tp-` and use `token-plan-cn.xiaomimimo.com` through the helper `--base` flag.

## Credentials

- The registered connection holds the credential. Helpers import `/opt/muse/skills/custom-connector-setup/bin/dynamic_credentials.py`, which returns an `hsurr:` surrogate and places it where the provider reads the key. Muse swaps in the real credential only on an approved request to a registered host.

- Never put a key, token, password or cookie in this doc, a helper, a command argument, an environment variable or a log. Never ask the user to paste one in chat.

- Keep redirects disabled on authenticated requests.

- On a 401 or 403, check the request first. Confirm that the helper attached the credential, that the host is registered and that the placement and scopes match.

- Only when a request that carried the credential is still rejected, call `credentials.request_api_access` with the details above and `"reconnect": true`.

## Synthesize speech

- Run the helper with the target text. The style instruction goes in `--style`, the preset voice in `--voice`, and the output path in `--out`.

```text
python3 bin/mimo_tts.py "你好，这是一段测试语音。" --voice 冰糖 --out /tmp/mimo-tts/out.wav
```

- The request puts the style instruction in the `user` message and the target text in the `assistant` message, with `audio.format` and `audio.voice`. The response carries base64 audio in `choices[0].message.audio.data`, and the helper decodes it to the output file.

- Preset voices for `mimo-v2.5-tts` are `mimo_default`, 冰糖, 茉莉, 苏打, 白桦, Mia, Chloe, Milo and Dean. Verified with model `mimo-v2.5-tts`, voice 冰糖, wav output (24000 Hz mono).

- The sibling models `mimo-v2.5-tts-voicedesign` and `mimo-v2.5-tts-voiceclone` are documented but untested through this helper.

## Recover from errors

- A tunnel timeout on the first call can be the approval wait, not the API. Check the host answers unauthenticated first, then run the helper once more.

- After a failed or timed-out change, check the current state with a read before trying again, because the first request may have completed.

## Limits

- Speech synthesis is the only verified operation. Chat models and speech recognition on the same platform are untested through this connector.

## Related skills

- Use `muse.skill_search` to find other skills and `muse.connector_search` to find other connectors.
