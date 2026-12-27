# Desktop Chat Messaging

## Verify the window before every send

- Read the conversation title or group name in a screenshot taken immediately before sending, not from an earlier step, because focus drifts between windows while other work happens on the desktop.

- Treat a self chat, file transfer or saved messages window as the wrong destination for a group or person message, and stop when the title does not match the intended conversation exactly.

- Reopen the intended conversation and verify its title again after any interruption, window switch, reconnect or long pause, even when the same chat was correct minutes earlier.

- Capture the last visible message and its time before sending, so a later check can tell new replies from history already seen.

## Compose locally and paste whole

- Compose and review the full message on Muse's own machine first, then paste it into the desktop chat in one action and send it.

- Never type a message character by character across a remote desktop link, since each keystroke and confirmation screenshot crosses the slow link and invites corrections.

- Confirm with one screenshot before sending and one after, instead of checking every few characters, and read the pasted text in the input box before pressing send.

- Verify the sent bubble appears in the intended conversation in the after screenshot, and report the conversation name with the result.

- Stop at once when a message lands in the wrong conversation, recall it when the app allows and the user wants that, and resend only after the title check passes again.

## Watch for replies for real

- Set up an actual check before promising to watch, with a stated interval, one owner for the exchange and a stop condition such as the reply arriving or the user calling it off.

- Say plainly when no active watcher is running and give the next check time instead of claiming to be guarding the chat, because an unkept watch promise leaves the user to notice the reply first.

- Compare each check against the captured last message, and read back through the conversation when the app may have scrolled past a reply between checks.

- Report a reply as soon as a check finds it, with what it says and what Muse will do next under the user's authorization.

- Send no nudge or follow up while waiting unless the user authorized one, and keep following the exchange only within the scope the user approved.

## Read history when copying fails

- Try the app search or find feature to locate the relevant stretch of conversation before scrolling screen by screen.

- Fall back to scrolling screenshots with local text recognition when bulk copy does not work in the desktop app, and say which time range the summary actually covers.

- Keep the chat history window closed outside the reading task when the user prefers it that way, and reopen it only for a check or a send.

## Available connectors

- Use `muse.connector_search` to find other connectors and `muse.skill_search` to find related skills.

- If nothing here fits, look on the web for a maintained API or MCP server and set it up with [Custom Connectors and MCPs](/opt/muse/skills/custom-connector-setup/SKILL.md), or build a custom connector.

## Alternatives for better results

- Prefer a connected account or browser route from the messaging skill when one exists for the same service, since it confirms delivery and watches replies without desktop focus risk.

- Draft the message for the user to paste themselves when the desktop link is too slow or the window cannot be verified.

- Agree a fixed check schedule with the user for a slow reply instead of holding a remote desktop session open, and report each check only when something changed.
