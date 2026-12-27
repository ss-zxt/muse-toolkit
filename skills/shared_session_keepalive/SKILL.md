# Shared Session Keepalive

## Check who else uses the session before scheduling

- Check what is already known about whether the user also signs in to the same account, client or desktop and whether the service allows more than one live session at once, and ask only when either point is unclear, before you schedule any keepalive, patrol or wake up job that signs in or connects.

- Treat a shared account with a single session limit as a conflict by design, since each scheduled sign in can sign the user out or drop the desktop they are using.

- State the tradeoff in plain words before you create the job, naming what the job will touch each round, what it may interrupt and how long recovery can wait if it stays hands off while things look healthy.

## Probe first and sign in only on failure

- Design each round to start with a probe that does not sign in as the user, such as a direct tunnel, SSH or service port check, a status endpoint or another route that proves the machine or service is reachable.

- Do nothing further in a round where the probe passes, and in particular do not open the client, sign in again or reconnect the desktop just to prove it works.

- Escalate to the client sign in, wake up action or recovery task only after the probe fails, and recheck the probe after the action so the round ends on a measured state rather than an assumed one.

- Keep the escalation bounded to the recovery the user approved, and report only a recovery, a failure or a change the user needs to act on, so a healthy patrol stays quiet.

## Verify what the platform counts as activity

- Read the platform rule for sleep, reclaim or idle timeout from its own help or terms when one exists, and identify exactly which signal resets the timer, such as a client connection, a running task or traffic on a named channel.

- Do not assume mouse movement, key presses, CPU load or remote desktop traffic inside the machine counts as activity, since a platform can judge idleness from its own connection state and ignore everything inside the guest.

- Label an in machine simulation script as an experiment until it has survived past one full idle window, and keep the probe first patrol as the fallback while the experiment runs.

- Compare the observed sleep or drop times with the job run times when the user reports new disconnects, and check your own scheduled rounds as a suspect before blaming the platform or the network.

## Prove the patrol does not disturb the user

- Run one full round while the user is signed in when that can be arranged, and confirm their session and desktop stay up through a healthy round that only probes.

- Record the probe route, the escalation route, the round interval and the last measured result where the next session can find them, without recording any password or token.

- Rewrite the job at once when a round is shown to interrupt the user, moving the sign in behind a failed probe or pausing the job, and tell the user which change you made.

## Available connectors

- Use `muse.connector_search` to find other connectors and `muse.skill_search` to find related skills.

- If nothing here fits, look on the web for a maintained API or MCP server and set it up with [Custom Connectors and MCPs](/opt/muse/skills/custom-connector-setup/SKILL.md), or build a custom connector.

## Alternatives for better results

- Use a separate account, seat or API token for automation when the service offers one, so scheduled work never competes with the session the user is sitting in.

- Wake the machine on demand when the user asks instead of on a fixed interval, when the cost of a dropped session outweighs the wait for a manual wake up.

- Accept the platform sleep cycle and make recovery fast and automatic on the next failed probe, when no activity signal exists that both resets the timer and leaves the user session alone.
