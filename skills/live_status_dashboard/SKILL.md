# Space Build and Live Status Boards

## Separate the reference from the real data

- Treat a screenshot the user shares for a space, dashboard or device management board as layout and feature reference only, and fill it with the user's real devices, services or records from the source system.

- Read the real set from the source before building, such as the network the devices share, the service API or the user's own list, and state the count and names found there before seeding the board.

- Ask whether the screenshot entries are meant as data only when that is unclear and they disagree with the reachable source, instead of building with them and correcting after delivery.

- Mark anything not yet measured as unknown, and never copy an online state, count or timestamp from the reference image.

## Judge the content layer before cloning a project

- When the user sends a GitHub project and asks for a space version (仿版台子), split the project into interface, content layer and runtime before building, and name where its content actually comes from, such as site plugins that execute code, a private upstream interface, scrapers with per site rules, or a feed the space can read directly.

- Test the content layer first with one real source through the route the space will use, and count the real items fetched and opened, since a plugin index, a list of site slots or hundreds of imported names with no configured rules is an empty shell and not content.

- When the content layer cannot run inside a space, say so before building and lay out the real routes with their costs, such as deploying the original web version, installing the official app, or building a space shell that only handles direct links and feeds the user supplies, and let the user choose with that gap in view.

- Never hand the user a configuration burden the build was meant to remove, such as filling selectors or search templates site by site, and when the user says they cannot configure it, either configure a working source end to end yourself or switch to the original app or deployment route instead of teaching the form field by field.

- Treat a delivered space whose home or discover page holds no real content, or whose only content is a demo the user had to ask to load, as unfinished however complete the tabs, slots and settings look, and report the real item count on the first screen at delivery.

## Benchmark against the named product before building

- When the user names a benchmark product or asks for the look and features of one, write its feature checklist before building, mark each item done or not done in the delivery report, and do not leave standard items for the user to discover one by one on their phone.

- For a media aggregation space (影视台 or 空间台), treat category navigation, country and year and genre filters, sorting, search, persisted search history with tap to rerun and delete or clear, real covers, detail with episodes, a default playable line, favorites, history and resume, and live channels when promised as the standard checklist unless the user cuts an item.

- Verify every checklist item in the delivered space at phone size with the real imported data, and report measured proof such as first screen cover successes out of the total shown and time to the first search results, since a sandbox or desktop pass beside a phone failure is still a failure.

- Render multi source search progressively in batches with searched and total source counts and results found so far, exact matches first, a per source timeout and cancel and retry, and never wait for every source before showing the first results.

- Check that the list endpoint actually returns a cover field before using it for poster walls, switch to a detail endpoint when the list response omits covers, and fall back to the same title cover from another source or a server side fetch when one cover fails.

- Default playback to a direct HLS or m3u8 line, put parse page lines last and label them as possibly unplayable, switch line then source automatically when no first frame arrives within a stated watchdog, and report the default line name in the acceptance proof.

- When an HLS player inside a framed space fetches the playlist, key and segments yet stays black or spinning with time at zero, suspect the transmux worker being blocked in the frame and try disabling that worker before changing sources again.

- Accept live playback separately from on demand playback, since entering a relay or live state and fetching segment bytes do not prove a visible live frame, and report live as unconfirmed until a real frame advances.

## Reconcile the full set before delivery

- Compare three counts before saying the board is done, namely the source set, the records stored in the board and the entries a user can actually reach on screen, and fix any gap between them.

- Check the first screen at the size the user opens, since entries below a fixed bottom button, past the fold with no scroll hint or behind a leftover filter or search look missing even when the data is complete.

- Keep long names readable instead of truncating them into lookalikes, show the total count on the page and order entries the way the user's source list orders them.

- Reset filters and search to the full set for the delivered view, and verify the online, offline and unknown counts add up to the total shown.

## Sync every layer that shows the same status

- Before writing a status change into a board (同步到台子), list every surface that shows that same fact, such as the summary or ledger card (账本卡), the candidate or list entry (候选池), the test or rotation log (周测记录), the canonical document or order table outside the board (顺序表正本), and any key paste box a new entry needs (粘 KEY 的框).

- Write the same measured values to each surface in one pass, including balance or quota, per item test result and latency, and status wording, since adding the entry to one list while the summary card still shows the old balance or an untested label is a partial sync and not a sync.

- Read back each surface after writing and compare what it renders, not only what the write call returned, and check the summary card the user opens first before reporting.

- Never report synced (已同步) after updating one layer, and name any surface that could not be updated as a named residual with what it still shows.

- When the user screenshot shows a stale value on any surface, treat that surface as the failed layer and fix and recheck every surface, instead of answering from the layer that was updated.

## Make refresh actually probe

- Wire a refresh or detect button to a real check of each entry, and never ship a button that only updates the checked time or repaints stored state while its label promises detection.

- Choose a probe that proves the thing the status claims for each entry type, such as a login or service port for a computer, the control channel for a remote desktop and a TCP connection for a device with no login, and say which probe each type uses.

- Keep the previous state and label it unconfirmed when a probe cannot decide, instead of marking the entry offline on a refused or reset connection that may only mean no service is listening.

- Show progress while detection runs, ignore repeat clicks until it finishes and finish with a result summary naming what changed, what stayed unknown and when the check ran.

- Give every refresh or play control immediate visible feedback on tap, such as a spinner, a changed label or a status line, and show the failure reason in the page, since a tap with no visible reaction reads as broken even when a request is running behind it.

- Update the checked time only from a completed probe or a completed scheduled sync, so the timestamp always means a measurement happened then.

- Keep manual detection and scheduled sync as separate facts in the page copy, and rewrite any help text in the same change that wires or rewires either one, so no stale line claims manual upkeep after real detection exists or real time after only a daily sync exists.

## Prove the core action in the delivered view

- Treat screen adaptive or one screen as every control visible on the phone without scrolling, unless the user says long content may scroll.

- Call a placeholder cover, empty title, placeholder text or style only player unfinished, name it as such in the report, and remove fake preview or playback controls instead of shipping controls that only look functional.

- For synced external content, show the real cover, title and metadata fetched from the source, report how many entries synced, run the sync again to prove duplicates do not appear, and state the schedule and next run when automatic sync is promised.

- Test media playback in the embedded space frame on the user device and require a real frame with time advancing, plus pause, seek and fullscreen where promised, before saying playback works, since backend logs showing bytes served, a sandbox frame, a direct link fetched by a script and playback in an external browser window each prove a different thing and none proves the embedded player renders.

- When only the external window plays, report the space player as still not playing with the measured speed and the likely frame limit named, offer the external route as a workaround rather than the fix, and do not declare the space verified until the embedded frame advances or the user accepts the workaround as the stopping point.

- Before moving a space backend or download engine onto a host that already carries the user proxy, router or other live service, state the bandwidth, upload, memory, disk and seeding or share ratio caps you will set, apply those caps before the first real job runs, and measure the shared service again after, since an uncapped engine can crowd out the service the host exists for.

- Check whether a source page may be framed before promising in page playback, since embedding a detail page can white screen under frame limits, and never present a jump to the source site as in page playback.

- When the builder repeatedly refuses or fails the route that playback needs, stop re-editing the same space on that route and switch route, such as a fresh space built by a method already proven to play or merging the board into a sibling space whose player, sync or storage already works, keeping the old space intact for comparison and verifying both parts after a merge so neither regresses.

## Migrate content without losing it

- Guard autosave before migrating content into a space, so the front end cannot write placeholder or empty state before it has loaded server data and the server never lets empty fields overwrite non-empty content.

- Verify migrated content item by item in the visible interface after migration, since a correct database count behind placeholder text is still a failed migration for the user.

- Simulate the loss path before delivery by reopening the space, changing an unrelated setting, reloading and confirming the migrated content is still visible.

- Keep the source space until the user confirms the migrated content is visible in the new one.

## Self review a visual scene against its reference before delivery

- When a space is mainly a visual scene (部门办公室台子, 3D 场景, 透视), extract the reference traits before building, namely viewpoint and perspective, lighting and materials, the named mood such as tech feel (科技感), room scale, workstation grid, character scale and placement, and which parts are reference only and must not be copied as layout or content (参考不用照搬).

- When a reference link or image is blocked in one browser, try another browser, profile or route you control and read the reference yourself before building blind or asking the user to screenshot it, since a login wall in one window does not make the reference unreachable.

- Build the scene in one coherent perspective system, with floor, desks, chairs and characters sharing the same vanishing direction and floor plane, each workstation occupying its own grid cell aligned to the room, desks drawn with real 3D volume, and characters seated on chairs at desks rather than sitting or standing on desktops.

- Screenshot the delivered space yourself at the size the user opens and compare it item by item against the reference traits and the agreed details, such as the lead figure in a separate front position, nameplates shown only on hover when that was asked, a working dispatch card with input and options, and idle characters walking or drinking while working characters stay seated, with animation paths that do not clip through desks.

- Do not present an iteration that fails an obvious item on that comparison as a candidate for the user to accept (不要出半成品), and keep iterating internally until perspective, proportions, placement and mood pass, since the user finding the desk angle, a character on a desk or a classroom look instead of tech feel means the self review did not happen.

- When the user rejects a version, name the exact failed trait, preserve the parts they accepted such as a good room scene, fix only the failed trait, and screenshot and compare again before the next delivery instead of regenerating the whole scene and losing what already passed.

- When repeated internal iterations still cannot pass the comparison, report it plainly as unfinished with the failed items and the route you will change, rather than delivering another half finished version for the user to grade.

## Verify it the way the user will

- Run the refresh yourself once before delivery when the board has one, compare the result entry by entry against the source list and report the measured counts and the actual freshness, never calling a scheduled sync real time.

- When the user reports entries missing or counts not matching, check the visible page and its filters, order and occlusion before answering from the stored data, because complete data behind a broken view is still a broken board.

- Treat a builder completion report as a claim to verify in the delivered space, not as evidence, and believe the user screenshot over stored records when the two disagree.

## Available connectors

- Use `muse.connector_search` to find other connectors and `muse.skill_search` to find related skills.

- If nothing here fits, look on the web for a maintained API or MCP server and set it up with [Custom Connectors and MCPs](/opt/muse/skills/custom-connector-setup/SKILL.md), or build a custom connector.

## Alternatives for better results

- Use the service API with a read only key entered through secure entry, never pasted in chat, when the entries live in a network or account Muse cannot reach directly and the API returns real status.

- Use a scheduled sync that probes and writes results into the board when a click cannot reach the entries, and label the page with that cadence instead of a detection button.

- Ship a plainly labeled manual board with no refresh button when no probe route exists yet.

