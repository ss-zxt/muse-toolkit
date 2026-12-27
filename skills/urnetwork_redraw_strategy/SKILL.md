# URnetwork redraw strategy

## Separate quality gates from search filters

- Read the existing `urnetwork_residential` skill with `muse.skill_search` for account setup, API calls, exit testing and config building, and use this skill only to control the search strategy.

- Keep the quality gates fixed for the whole redraw, such as the target provider brand, a non hosting exit, the fraud score ceiling the user set and a stable repeat exit test.

- Treat tier, city, state and estimated bandwidth as ordering preferences rather than hard caps unless measured yield proves the filtered pool is large.

- Rank candidates by provider coverage area first, then by tier and estimated bandwidth, and keep testing down the ranked list instead of discarding lower ranked candidates unseen.

## Measure yield every round

- Record the numbers for each round before starting the next one, covering providers enumerated, candidates left after search filters, candidates tested, candidates passing the quality gates and candidates still live on retest.

- Paginate the provider enumeration with the exclusion list before calling a pool empty, because a single page can be dominated by one region with little target provider coverage.

- Judge a filter by its candidate yield, not by how clean the few candidates it returns look, because a filter that returns nobody cannot produce a live exit.

## Widen early when rounds come back empty

- Drop the tier cap after two consecutive rounds return no testable candidates, and test all non datacenter cities in the target country with provider coverage areas first.

- Widen geography next when coverage areas still return nobody, and only then consider other countries or providers with the user.

- Never let a hard search cap run for hours through empty rounds, and never re narrow the pool after widening unless the widened rounds show a large candidate yield.

- Report the yield numbers and the widening step when the user asks for status or when the strategy changes, rather than reporting every round.

## Verify before keeping a candidate

- Respect the account rate limit and slot limit from the existing skill, waiting out a limit instead of retrying in a tight loop.

- Retest a passing candidate at least twice with a pause between tests, and delete a candidate that fails retest instead of syncing or reporting it as found.

- Confirm the account scope and the exact recorded `client_id` before every deletion, and delete only that recorded client rather than listing and clearing proxies in bulk.

- Stop and report measured scarcity when the full widened pool yields candidates that all fail the quality gates or retest, and offer waiting for target country night hours or a user approved change to the target instead of silently lowering the quality gates.

## Available connectors

- Use `muse.connector_search` to find other connectors and `muse.skill_search` to find related skills.

- If nothing here fits, look on the web for a maintained API or MCP server and set it up with [Custom Connectors and MCPs](/opt/muse/skills/custom-connector-setup/SKILL.md), or build a custom connector.

## Alternatives for better results

- Schedule long redraws for the target country night hours when the pool is thin, because more residential providers are online then.

- Run a short wide probe round before committing to a long narrow search, and use its yield numbers to choose the filters.
