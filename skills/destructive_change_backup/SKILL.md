# Destructive Change Backup, Backup Pack Sharing and Credential Rotation

## Name what would be lost before you start

- List the apps, settings, drivers, accounts, files and licences that the change could remove before you give any install or reset step.

- Ask the user which of those items must survive the change and record the answer in plain words before you proceed.

- Treat a keep files choice as keeping files only and say plainly that it does not keep installed apps or their settings.

- Check the disk space and the install media or image that the change needs and report any shortfall before you start.

## Make and verify the backup and rollback path

- Make a backup that covers the items the user named and verify that the backup completed and can be opened.

- Record a rollback path that works without the new system, such as a system image, a recovery drive or the previous install folder, and say what that path restores and what it does not restore.

- Treat the previous install folder as a rollback aid only and do not present it as a backup of apps, drivers or settings.

- Ask for a screenshot or a short confirmation of the backup result when the user is working from screenshots and read the exact result before you continue.

## Get explicit confirmation before the destructive step

- Tell the user what will be lost, what is backed up and how to roll back, then wait for a clear go ahead before the destructive step.

- Stop and offer to postpone the change when no backup exists and the user has not accepted the loss in plain words.

- Give one step at a time during the change and ask for the result before you give the next step.

## Verify after the change and roll back when it fails

- Check the apps, settings, drivers, network and files the user named after the change and report each one as working or missing.

- Roll back at once when a named item is missing and the backup or rollback path can restore it, and tell the user what the rollback will cost.

- Record what was backed up, where it lives and what was lost, so a later change starts from that record instead of from memory.

## Audit a backup or restore pack before it leaves

- Treat every backup, restore or revival pack as carrying credentials until you have audited the actual files in it, not the rule you meant to follow when writing them.

- List every file in the pack and search the contents for links, subscription and node addresses, tokens, passwords, keys, server addresses, domains, ports, account names and network maps, then show the user that inventory before the pack is shared or sent anywhere.

- Treat a subscription link and a node link as credentials in themselves, even when no password is written beside them, and treat an infrastructure map of addresses, domains and ports as sensitive on its own.

- Make a separate redacted pack for anyone other than the user's own account, remove or replace every credential and map entry the inventory found, and search the redacted pack again to prove none of them remain before it goes out.

- Never reassure the user that nothing sensitive was exposed from a standing rule such as memory not storing values. Open the pack, check what is really in it, and only then say what was and was not exposed.

## Answer a suspected leak from evidence, then assume the worst fetch

- When a pack may have reached someone else, audit the pack first and test each exposed link from outside, reporting only whether it still answers, never the link or credential itself.

- Assume an exposed subscription was fetched when fetch logs cannot tell who fetched it, because renaming the link stops later fetches but does nothing to node credentials already copied from it.

- Keep three states apart when reporting: the old link no longer answers, a client still shows cached nodes from an earlier fetch, and the node credentials themselves still work. Only rotating the credentials ends the third state.

## Rotate credentials with a downstream inventory, not server only

- Before rotating anything, write the downstream inventory: server inbounds and clients, every subscription file in every format, routers, chain groups, phone and desktop clients, other accounts, and patrol or sync jobs that read the old values.

- Mark which entries you can rotate yourself and which belong to a third party, such as an airport or provider subscription that only its own site can reset, and report those residuals by name instead of folding them into a done claim.

- Regenerate every format of the same subscription from one source of truth and cross-check each node field across formats, since one format carrying a stale key beside two correct ones still breaks that node.

- Fetch the new links and values from the panel or source you control. Do not ask the user to send back links you generated, and do not make the user point at each downstream page to find where the old values still sit.

- Update and verify each downstream entry on the inventory, proving the old credential fails and the new one works there, and change one entry first and test it before batching the rest when the downstream is a live router or client.

- Declare the rotation complete only when every inventory line is updated, verified or named as a residual the user still has to decide on. A server side success report with downstream clients still holding old links is a half-finished rotation.

## Available connectors

- Use `muse.connector_search` to find other connectors and `muse.skill_search` to find related skills.

- If nothing here fits, look on the web for a maintained API or MCP server and set it up with [Custom Connectors and MCPs](/opt/muse/skills/custom-connector-setup/SKILL.md), or build a custom connector.

## Alternatives for better results

- Offer to export settings and licences first and reinstall apps after the change when a full image is not possible.

- Offer a staged change that keeps the old system bootable until the new system is verified.

- Offer to postpone a non urgent upgrade until a backup drive or enough disk space is available.

- Offer a redacted pack with the infrastructure map removed when the recipient only needs the method and settings shape, keeping the full pack for the user's own account.

- Offer a staged rotation that updates one downstream client first and proves it works before the remaining clients switch, when a full cutover would leave the user with no working route.
