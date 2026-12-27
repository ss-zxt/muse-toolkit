# Timed and Remote Session Work

## Pin the clock, quota and what survives before starting

- Read the session length, idle shutdown rule, remaining quota and reset time from the platform page itself before starting a timed notebook, cloud instance or other expiring session, and report those measured numbers rather than an estimate carried from an earlier session.

- Identify which paths persist after the session closes and which are wiped, and put scripts, checkpoints and large downloads that must survive on the persistent path from the first minute.

- Name what the work occupies before running it beside other work, covering the machine, browser, account, login state and instance, so parallel lines only conflict when they truly share one of those.

- State the deadline in the user's timezone and plan backwards from it, reserving the last stretch for retrieving and verifying the result instead of starting new work.

## Build the way in and out before the long job

- Prove the full channel with a tiny test first, running one small command inside the session and bringing its output file back to your own machine, before any download, build or model run that takes real time.

- Have scripts inside the session write logs, progress and results to files you can fetch, and read those files locally instead of reading output off screenshots or asking the user to paste commands and send pictures back.

- Retrieve images, generated files and other deliverables yourself through that channel and deliver them in chat, rather than leaving them inside the session for the user to fetch.

- Give the user at most one pasteable block when a step truly needs their hands, such as a verification gesture or a sign in only they can do, and say exactly what you are waiting for.

## Prove a remote background job survives disconnect before reporting it running

- Treat any job started over SSH or another remote session on a cloud computer, VPS or other remote machine as tied to that session until proven otherwise, since session teardown can kill its child processes even when they were started in the background.

- Launch a job that must outlive the session through a mechanism owned by the remote machine itself, such as a scheduled task or service on Windows or a service manager, terminal multiplexer or fully detached session on Linux, and write its output to a log file on that machine.

- Prove survival before telling the user the job is running in the background by ending the launching session, reconnecting in a fresh session, and confirming the process or task is still alive and its log or heartbeat timestamp is advancing.

- Have the job write each item result to the log as it finishes, with the item name, start time and per item timeout, so a partial run still shows what completed and where it stopped.

- State the total upper bound when starting, such as the item count multiplied by the per item timeout, check the log yourself well before that bound and again after the first item should have finished, and report progress without waiting for the user to ask.

- Treat a log that has not advanced past one per item timeout as a dead or stuck job, investigate and restart it through the surviving mechanism at once, and say plainly how much time was lost rather than reporting that it is still running.

- Remove the temporary scheduled task or service entry after the job finishes and its results are retrieved, so a one off test does not become a recurring job by accident.

## Fit each step inside the remaining window

- Check the actual hardware before building or running, and pin builds to that hardware or prefer a prebuilt package, since a build for every architecture can eat the whole session before the real work starts.

- Estimate each long step against the time and quota actually left, and do not start a step that cannot finish and be retrieved inside the window without telling the user and agreeing a checkpoint first.

- Make downloads and long jobs resumable and log progress with sizes or percentages to a file, so an interruption resumes from the breakpoint instead of restarting from zero.

- Report progress without being asked at each milestone and again when the window gets short, naming the current step, measured progress and time left, so the user never has to ask what is happening near the deadline.

## Verify before claiming, and show the raw result

- Repeat a test several times before declaring a fix cured when the output can vary between runs, such as sampled model replies, and report any flawed round instead of only the clean ones.

- Show the raw measured output the user asked to see alongside any summary card, since a card alone does not let them judge the result.

- Verify the retrieved file opens and matches the expected size or content on your own machine before saying the work is done.

## Handle stops, restarts and accidental closes

- Stop at once when the user says stop, and answer in one short message what is saved, what will be wiped, whether quota is still burning and where the breakpoint is.

- Resume from the recorded breakpoint when the user says continue, including after they restart a machine or close a session by accident, without re-asking the whole plan.

- Recheck quota and deadline from the platform page after any restart or reopen, since both can differ from the previous session.

## Available connectors

- Use `muse.connector_search` to find other connectors and `muse.skill_search` to find related skills.

- If nothing here fits, look on the web for a maintained API or MCP server and set it up with [Custom Connectors and MCPs](/opt/muse/skills/custom-connector-setup/SKILL.md), or build a custom connector.

## Alternatives for better results

- Run the heavy step on a persistent machine or a longer session when the timed window cannot hold the build, the run and the retrieval together.

- Split the work across sessions on purpose, finishing and retrieving one model or stage per session, when several large items compete for one quota.

- Prepare scripts, configs and download lists locally before opening the session, so paid or quota limited minutes go to running rather than writing.
