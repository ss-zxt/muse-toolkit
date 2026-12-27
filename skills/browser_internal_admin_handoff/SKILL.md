# Browser Internal Page Handoff

## Verify control before you claim it

- Treat a user screenshot of a router, modem or local console page as a picture of their screen, not as proof that Muse controls that tab.

- Say you are checking whether you can reach the page until the browser returns a matching address, title or page content, and claim control only after that check passes.

- Name only controls, labels, colours and positions that are visible in the user screenshot or in the page the browser actually returned, and never invent a share or control button for the user to find.

- Retract the instruction at once when the user says the named control is not there, and ask them to share or open the page through a control they can see, or to send a screenshot showing what their browser offers.

- Read the returned page state back to the user once control is verified, so both sides know the same tab is in hand before any click.

## Start without fighting the browser

- Try the internal page address once in the controlled browser and read what the page actually shows before you try a second route.

- Stop retrying the address when the browser shows a blank page, a blocked page or a login prompt you cannot pass, and say plainly that the page needs the user to open it.

- Ask the user to open the page address in the same controlled tab Muse is using, and name the exact tab and address so the user opens the right one.

- Keep using the original tab after the user opens the page, and do not open a new tab for the same session unless the user asks for one.

- Reuse the logged in tab for every later step in the same session, and check the tab still shows the same page before you act on it.

## Hand the login to the user

- Let the user type the password in the page or terminal prompt, and never ask the user to send the password in chat.

- Wait for the user to say the page is logged in and connected, and read the exact page title and fields before you give the next step.

- Say plainly when a field cannot be filled by Muse, and ask the user to type that one field while you keep the rest of the steps.

- Keep the login in the user opened tab, and do not try to move the session to a tab Muse opened.

- Warn the user not to close the tab or window while the work is in progress, and say what to do if the window resets and the tabs are lost.

## Recover control when the user takes the browser

- When a debug banner with a cancel control is actually visible and the user needs the browser back, tell them to click that cancel control, and wait for them to hand control back before you act again.

- Start again from the user opened tab when control returns, and read the page state before you resume the interrupted step.

- Ask the user to reopen the page in the controlled tab when a window reset loses the tabs, and confirm the login state from the page before you continue.

- Give one step at a time while the user is opening pages and typing passwords, and ask for the result before you give the next step.

## Verify the work

- Read the exact field name, value and confirmation text on the page after each change, and quote it back in plain words.

- Check the effect with a harmless read such as a status page, a ping result or a page reload, and report the measured result beside the change.

- Say plainly when the page has no control for the requested change, and name the real limit of that page instead of prescribing a change it cannot make.

- Keep a record of what changed, what was left for the user to decide and what still needs a retest, so a later session starts from that record.

## Available connectors

- Use `muse.connector_search` to find other connectors and `muse.skill_search` to find related skills.

- If nothing here fits, look on the web for a maintained API or MCP server and set it up with [Custom Connectors and MCPs](/opt/muse/skills/custom-connector-setup/SKILL.md), or build a custom connector.

## Alternatives for better results

- Offer a screenshot based step when the browser cannot reach the page at all, and read the exact screen text before you explain it.

- Offer a terminal session the user opens and logs in to themselves when the page fields cannot be filled from the browser.

- Offer to split the work into a read only check first and the change second, so the user can confirm the page state before any setting is altered.
