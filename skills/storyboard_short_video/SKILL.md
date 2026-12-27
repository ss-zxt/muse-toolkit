# Storyboard Short Video Production

## Plan around the single take limit

- Split the storyboard into segments that fit one generation each, and keep each segment to one shot or one action beat.

- Map every segment to its exact start and end time before you generate anything, and keep the total as the sum of those segments.

- State the single generation length limit to the user when the storyboard exceeds it, and propose the segment plan instead of promising a single pass.

- Keep the camera, framing and full body rules from the storyboard in every segment prompt, and repeat the locked character and accessory details in each one.

- Ask for a still preview before video when the storyboard changes a character or a scene, and generate video only after the user confirms that still.

## Generate segments and preview them separately

- Generate one segment at a time, and deliver each segment for preview when the user asks to see it before splicing.

- Do not splice segments the user has not approved, and do not turn a preview segment into a final cut without a clear go ahead.

- Keep the original segment files, and name each file by its storyboard time range so you can replace one segment without regenerating the rest.

- Tell the user plainly when a referenced image is missing, and generate that scene from the written description instead of pretending the image matched.

- Deliver a smaller playable version alongside the full version when the user will play the result in chat.

## Verify cuts and coverage by frames

- Extract frames across every segment, and check each storyboard action, accessory and background element at its stated time.

- Measure each hard cut from the delivered file, and report the measured cut time next to the requested cut time.

- Flag any missing shot, drifted cut, vanished accessory or early prop appearance before delivery, and name the segment that needs fixing.

- Check the final frame for the closing pose and the complete final outfit.

- Report tradeoffs honestly, such as a sped up segment making dialogue sound faster, and offer the alternative cut when a tradeoff affects dialogue or timing.

## Recover from a failed generation

- Change the approach after immediate retries fail, instead of repeating the same call and hoping it succeeds.

- Try a text only generation when an image upload keeps failing, and state the identity drift that choice causes as a tradeoff.

- Truncate an existing usable clip before a fault or an unwanted element appears, when a fresh generation fails and the existing clip already covers the segment.

- Rebuild a locked character moment from stills with a deterministic edit, when repeated generation keeps changing the character.

- Move to a fallback above before the user has to test the same failing step again.

## Available connectors

- Use `muse.connector_search` to find other connectors and `muse.skill_search` to find related skills.

- If nothing here fits, look on the web for a maintained API or MCP server and set it up with [Custom Connectors and MCPs](/opt/muse/skills/custom-connector-setup/SKILL.md), or build a custom connector.

## Alternatives for better results

- Offer a deterministic still based edit when the user needs an exact locked pose more than new motion.

- Offer a shorter single segment preview when the user only needs to judge look and feel before committing to a full storyboard.

- Offer to keep the original dialogue speed and cut the segment to its later expressions, when speeding up dialogue would hurt the line.
