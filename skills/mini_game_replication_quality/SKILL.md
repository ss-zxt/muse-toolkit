# Mini Game Replication and Quality Gate

## Ground the topic in a real reference

- Count the references the user actually gave and name where every queued game came from before building a batch.

- Fill a daily or weekly quota only with topics the user approved or with current hot references you found and checked yourself. Report a shortfall instead of padding the queue with invented classic topics.

- Check the existing queue for duplicate categories before assigning a new game. A hot category can repeat only when the reference shows a clearly different mechanic.

- Keep a hot topic when a version fails. Withdraw the poor version, record its concrete defects, and remake the same topic rather than swapping in an unrelated filler.

## Study the whole play process

- Download or otherwise capture the reference video when you can, then watch the complete smooth process from opening to ending before assigning the build.

- Extract a flow curve, not just colors and still frames. Record the starting state, first target, growth or difficulty ramp, target order, movement feel, peak moment, failure condition and ending.

- Extract visual details frame by frame at the opening, middle and climax. Record scene geometry, character design, interface placement, effects density, animation and the details that make the reference look polished.

- Search the web for a character, genre variant or mechanic you do not know well before drawing it from a vague memory.

- Replicate the mechanic and visual language with original code and assets. Do not extract or reuse the reference game asset files.

- Give every builder the flow curve, visual checklist and known container hazards in the assignment. A builder returning a file or screenshot is not acceptance.

## Build for the phone container

- Make the first screen rich and readable at phone size, with the goal visible and no empty or placeholder looking scene.

- Guard every platform specific call so the same build also opens in an ordinary phone browser for preview. A container only global must never freeze the first screen.

- Keep primary controls away from the bottom edge and the lower right overlay zone where the host app places author, detail and action elements.

- Support real touch input and a mouse fallback for every core action. Prefer canvas controls when DOM buttons and shadows are unproven in the host container.

- Include a start state, a reachable goal, a real failure state and a settlement screen. Tune difficulty so a first run neither dies in a few seconds without input nor wins without playing.

- Deliver promised audio as real audio. A guess the song game needs audible intros, and a sound led mechanic needs its sounds checked in the build.

- Check text at phone size for overlap, truncation and controls covered by scene elements before packaging.

## Playtest before you report

- Play one complete run yourself with realistic taps, drags or swipes before reporting the game ready. Automated state changes alone do not prove it is playable.

- Screenshot the opening, mid game and ending at phone size and compare each one against the reference checklist.

- Record the playtest curve with times and numbers, such as starting count, growth steps, target order, health changes, score, duration and result.

- Compare that curve with the reference flow and send the build back when the opening, ramp, target order or ending differs in a way a player would feel.

- Report the playtest evidence with the delivery. Say how you played, what happened, what you compared and what remains untested on a real device.

- Treat a local pass as unproven for the host container when controls sit near host overlays, input uses only one event type, or the build depends on container globals. Name that risk instead of claiming real device playability.

## Audit before queueing or publishing

- Audit every game before it enters a publishing queue, including games made by other agents or departments. The maker does not mark its own work passed.

- Reject or withdraw a version that is crude, unplayable, duplicated, missing its core scene element, missing promised audio, or broken by overlay occlusion, and remake it before it can return to the queue.

- Check the publish page itself before the scheduled time. Verify title, cover, first screen, validation errors and every button the host overlay could cover.

- Recheck the next scheduled batch early enough to fix defects and replace the queued package. Do not let a known error reach the publish page.

- Never let a quantity target override the gate. Fewer polished games with an honest shortfall beat a full queue padded with crude or untested ones.

## Available connectors

- Use `muse.connector_search` to find other connectors and `muse.skill_search` to find related skills.

- If nothing here fits, look on the web for a maintained API or MCP server and set it up with [Custom Connectors and MCPs](/opt/muse/skills/custom-connector-setup/SKILL.md), or build a custom connector.

## Alternatives for better results

- Pick references with high plays and a mechanic a viewer understands in seconds when the user wants hot topics first.

- Upgrade an already queued basic version with the best mechanics found across several hot references in its category, then re-audit it as a new version.

- Keep original work that the user already depends on ahead of game production when both compete for the same people or machines.
