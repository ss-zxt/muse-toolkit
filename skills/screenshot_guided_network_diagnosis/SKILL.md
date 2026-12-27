# Screenshot Guided Network Diagnosis

## Read the exact screen before you explain it

- Read the exact prompt text, field name and error text in the screenshot before you explain what the screen does.

- Ask for a screenshot of the exact screen when the user description leaves the menu step or the accepted input unclear.

- Quote the screen text back in plain words before you give a cause, so the user can see that you read the same screen they sent.

- Say plainly when a new screenshot contradicts an earlier explanation, name the point that changed and give the corrected step without defending the earlier version.

- Verify a service name or plugin name from the listing on the device before you tell the user to edit a script or command that names it.

## Check how the measurement was taken

- Ask whether a local proxy, VPN or global proxy was fully off, which client was active and which node was in use before you interpret latency or timeout results.

- Treat a result measured through another active proxy as contaminated, and do not treat it as proof that the tested node is unstable.

- Ask for a clean retest with the local proxy fully off and one node tested at a time when the first result is contaminated or when results change from round to round.

- Rank proxy nodes by latency when a download speed test does not measure the proxy path, and say that the download ranking is unreliable for that purpose.

## Treat latency, bandwidth and selection mode as separate facts

- Treat low latency as latency only and do not call a node fast or usable until its URL test passes and its download speed is measured.

- Read the URL test mark beside each node before you rank it, and treat a failed URL test as unusable even when its latency is the lowest.

- Wait for an automatic selection round to finish before you judge the result, and say which node the automatic selection picked and when the round finished.

- Ask whether the current node was picked automatically or by hand before you explain a change, and correct the record at once when the user says the mode was different.

- Rank nodes by stability across rounds when single round latency jumps, and name the stable node instead of the fastest single round.

## Handle secrets visible in a screenshot

- Look for keys, tokens, passwords and other credentials in every screenshot before you quote any text from it.

- Never quote, copy, save or repeat a visible key or token, and do not ask the user to send another screenshot of it.

- Warn at once when a screenshot exposes a credential, name only the kind of credential and where it appeared, and tell the user to replace it.

- Tell the user to create a narrow replacement credential, put it in place, verify it works, and only then revoke the exposed one, and tell the user not to screenshot the replacement.

- Keep reminding the user until the replacement is confirmed, and do not treat a warning alone as a completed rotation.

## Use one decisive check for reboot and log claims

- Separate a red log level from a reboot, and do not call a service start, a normal connection close or a DNS upstream change a reboot on its own.

- Check system uptime first when the user reports a reboot, and treat uptime as the deciding evidence for whether the system restarted.

- Explain that kernel timestamps counted in seconds since boot are not clock times, and read them as time since boot when you place log lines in order.

- Keep explaining log lines in boot order, and say which lines are normal skips or unused device warnings when they do not affect networking.

## Confirm the premise on the device before you conclude

- Confirm that a suspected app or process is actually running or open before you blame it from log lines, and ask the user or check the process list first.

- Retract the blame at once when the user says the app is not open, and go back to the live traffic and process evidence instead of defending the log reading.

- When a local test and the router or device test disagree, trust the device where the traffic actually runs, and do not change server config on a local failure alone.

- Confirm that a setting or field exists on the user screenshot or version before you tell the user to change it, and say plainly when the page has no such field.

- Use only the controls the page actually has when the advised control is missing, and name the real limits of that page instead of prescribing a change that cannot be made.

- Never run a command that changes routing or firewall rules on the live server to test a client connection, and test from a separate client or device instead.

- Before you call a DNS result a leak, ask how many network cards and broadband lines the user has and which card or line carries domestic traffic and which carries foreign or proxy traffic.

- Ask whether domestic-only split routing is already set on the device before you treat local ISP DNS beside proxy DNS as a leak.

- Treat local ISP DNS beside proxy DNS as expected split routing when domestic traffic is assigned to that card or line, and call it a leak only when foreign site DNS also goes through the local ISP.

- Do not tell the user to disconnect WiFi or change DNS until you have confirmed the split routing premise, and say what foreign site result would change the conclusion.

## Recommend reversible steps until clean evidence arrives

- Keep all currently passing nodes available and let automatic selection skip slow or timed out nodes, instead of deleting nodes on one inconsistent round.

- Give one step at a time, and ask for the result screenshot before you give the following step.

- State what is still unproven and what clean result would change the conclusion, before you recommend a delete, a prune or a server change.

- Report measured numbers with the measurement setup beside them, so a later round can be compared on the same setup.

## Available connectors

- Use connector search to find other connectors and skill search to find related skills.

- If nothing here fits, look on the web for a maintained API or MCP server and set it up with the custom connector setup skill, or build a custom connector.

## Alternatives for better results

- Offer a latency only ranking when download speed results keep changing and the download file does not travel the proxy path.

- Offer keeping nodes in an automatic selection group when manual pruning would lose a node that may work in the next round.

- Offer a server side check separate from a user side check, so a user side measurement problem does not lead to a server change.

- Offer a bandwidth test after a latency ranking, so a low latency node with a failed URL test is not treated as usable.
