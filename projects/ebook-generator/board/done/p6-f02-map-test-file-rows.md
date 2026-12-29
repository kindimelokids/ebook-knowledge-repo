---
id: p6-f02-map-test-file-rows
title: "The module map and ADR 0010 give one modules: form for test files and test helpers: the file path"
phase: 6
agent: architect
reviewer: reviewer-architecture
status: done
modules: [projects/ebook-generator/architecture/module-map.md, projects/ebook-generator/architecture/known-issues-architecture.md, projects/ebook-generator/architecture/INDEX.md, projects/ebook-generator/architecture/known-issues-architecture-part2.md]
depends_on: []
milestone: M1
repo: knowledge-repo
created: 2026-12-29
claimed_by: s-Prashants-MacBook-Pro-29c28627
claimed_at: 2026-12-30T00:42:18+0530
branch: 
review_round: 2
review_lines: 1
---

# p6-f02-map-test-file-rows — one `modules:` form for test files

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

`module-map.md` §Files no module owns says a card that edits `test/helpers/` or the `test` script lists `ebook-app/test`
whole; ADR 0010 Decision 9 says it names the file. `known-issues-architecture.md` (p6-f02-tooling-adr-and-map-rows,
finding 1) records the clash and carries "list `ebook-app/test` whole" until it is settled. On 2026-12-29
`p5-speedup-milestones` (coordinator decision, owner-delegated) moved every todo card to exact test-file paths so cards on
different test files run in parallel. The map must say the same, or a new card written from it reintroduces the folder.

## Acceptance criteria

- [x] AC1 — `module-map.md` §Files no module owns says: a card names each test file it creates or edits, and each
  `test/helpers/` file it changes, as a path (`ebook-app/test/helpers/server.ts`); the `test` script is
  `ebook-app/package.json`; `ebook-app/test` whole is not used. It agrees with ADR 0010 Decision 9 word for word in meaning.
- [x] AC2 — It states that, until `p0f-65-claim-prefix-aware-modules` lands, `claim.sh` does not hold a folder entry and a
  file inside it apart, so the folder form is unsafe; and after it lands, a folder still holds every path under it.
- [x] AC3 — `known-issues-architecture.md`, the tooling-ADR section's finding 1 gets a "Settled <date>" line naming this
  card, and its "Carriers" sentence no longer tells cards to list `ebook-app/test` whole.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/architect.md` | role |
| `projects/ebook-generator/architecture/module-map.md` §Files no module owns | the sentence to change |
| `projects/ebook-generator/adr/0010-test-tooling.md` §Decision item 9 | the rule to agree with |
| `projects/ebook-generator/architecture/known-issues-architecture.md` §p6-f02-tooling-adr-and-map-rows round 1, findings 1-4 | the finding to settle |
| `projects/ebook-generator/plans/milestones.md` §Test files per card | what the board now does |

## Out of scope

- Editing ADR 0010 (it is `proposed`; it already says "names the file") → none.
- Any card's `modules:` → done by `p5-speedup-milestones`.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-architecture.md`'s checklist on 2026-12-30, 0 items fixed. Module map card:
  no row, interface or edge changed (one paragraph of §Files no module owns); vendor types and ADR-required modules
  untouched. No ADR edited (0010 already says "names the file"). Line counts (round 2): module-map.md 299,
  known-issues 296, known-issues part 2 265, each matching architecture/INDEX.md.
- AC1 evidence: module-map.md §Files no module owns, "**Test files**" sentences: each file under `test/` or `tests/` by
  path, `test/helpers/` example `ebook-app/test/helpers/server.ts`, `test` script = `ebook-app/package.json`, folder whole
  not used. Corrected in round 2 (Medium 3): it covers the stops of `p6-f03-03` (own new tests, lockfile) and
  `p6-f03-08` (`tests/PENDING`), and now `p6-f02-08`'s registry limit (`start-up-database.test.ts`, (d)), but not its
  stop on `test/orders-topic-refusal.test.ts`, an existing test another card wrote that its behaviour broke: no rule finds
  such a file before the claim (recorded, known-issues-architecture-part2.md item 16).
- Round 2 (2026-12-30): High 1 = clause (c), the screen-card files of milestones.md §Test files per card; High 2 = clause
  (d), registry tests found on ebook-app master `097e54f`: `start-up-database.test.ts` (exact `setup()` order, one `orders`
  migration), `start-up-database-app.test.ts` (named tables), `instrumentation.test.ts` (one start-up warning); no other
  test on master asserts a module list or a migration count. Medium 4: helpers named in the ACs too. Medium 5: a suite
  folder `tests/<suite>` allowed, `test`/`tests` whole not. Low 7: "Takes effect when ADR 0011 is accepted (`p0f-65` has
  landed)". Medium 6: INDEX counts. `known-issues-rule.sh` passes (it also needed part 2's INDEX items 12-14 put in
  section order; they were numbered 12, 12, 13).
- AC2 evidence: same paragraph. `p0f-65-claim-prefix-aware-modules` is in `done/` (`module_overlap`, lib.sh:251), so the
  text says "until it landed (2026-12-29) … unsafe; since then a folder holds every path under it".
- AC3 evidence: known-issues-architecture.md §p6-f02-tooling-adr-and-map-rows: Carriers sentence rewritten; "Settled
  2026-12-30 by `p6-f02-map-test-file-rows`: finding 1" added.
- Round 1's "not done" INDEX count is done (INDEX.md now in `modules:`; module-map 299 matches).

## Review

- Reviewer agent: `reviewer-architecture`
- Round 1: FAIL, 2026-12-30 (fresh `reviewer-architecture`, Opus 5.5 medium)

````
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | architecture/module-map.md:72-76 (§Files no module owns, "Test files") | The map rule covers only files the card already knows it will touch. It leaves out rule (c) of `plans/milestones.md:204-209` §Test files per card, which the card's Files to load names as "what the board now does". Rule (c) says a screen card (one that holds `src/app`) also names the test files of every source module it holds, plus the four shared screen files: `test/helpers/conditionals.ts` (`KNOWN`), `explore.ts`, `rendered.ts` and `test/rendered-words.test.ts`. The card's Goal says "the map must say the same" as the board. It says less. | A planner writes a new screen card from the map alone, for example a later `f12` Hindi screen or a sign-in screen not yet cut. The card adds a conditional that draws words, so it must change `KNOWN` in `conditionals.ts`. That file is not in `modules:`, so `pre-review.sh` (a) fails, or the implementer stops on scope. This is the same stop the m1 round 2 finding 3 note in `p6-f02-08`'s log records. |
| 2 | High | architecture/module-map.md:72-76 | The rule does not name the registry tests that check every module at once. `test/start-up-database.test.ts:58-68` (master `097e54f`) asserts with `deepEqual` that `setup()` runs for exactly `['metering','catalog','content-policy','orders']`. Line 81 asserts exactly one `orders` migration. So any card that adds a migration, or adds a module's `setup()` to start-up, must edit this file. Nothing in the map says so. The pre-flight claims the rule "covers the three ... pre-review stops", but `p6-f02-08`'s log says it chose a design with no second migration because this file was outside its `modules:`. | `todo/p6-f03-12-attempts-to-the-callers-policy.md` AC6 makes web start-up call `validator.setup()`, `library.setup()` and `generation.setup()`. That breaks the AC4 `deepEqual` above. Its `modules:` (line 8) lists neither `test/start-up-database.test.ts` nor any test file, so that card will stop on scope. The next module that needs a second migration hits the same limit `p6-f02-08` worked around. |
| 3 | Medium | board/review/p6-f02-map-test-file-rows.md (Pre-flight, AC1 evidence) | The pre-flight overclaims. It says the rule covers all three stops. Taking them in turn: `p6-f03-03` (its own new tests and the lockfile) is covered. `p6-f03-08` (`tests/PENDING`) is covered. `p6-f02-08` is not. Its stop came from `test/orders-topic-refusal.test.ts`, an existing test file from another card that the card's new behaviour broke. The planner did not know about that file, and the new rule ("each existing test file ... it changes") gives no way to find such files before the claim. | A planner reading this rule still cannot predict which existing test files a behaviour change breaks, so `p6-f02-08`'s kind of stop happens again. |
| 4 | Medium | architecture/module-map.md:73-74 vs adr/0010-test-tooling.md:88-89 (Decision 9) | Decision 9 says a card that edits the `test` script or `test/helpers/` names the file "in its Acceptance criteria and in `modules:`". The new test-files sentence requires only `modules:`. The `package.json` case is still covered by the root-config sentence, which asks for Acceptance criteria. `test/helpers/` is not. AC1 asked for agreement "word for word in meaning". | A card can list `test/helpers/explore.ts` in `modules:` with no criterion that names the change. The reviewer then has no criterion to check the helper edit against, which Decision 9 meant to prevent. |
| 5 | Medium | architecture/module-map.md:73-76 | It is unclear whether a test-first suite folder is allowed. The text says "each file under `test/` or `tests/` ... as a path" and forbids only `ebook-app/test` (or `tests`) whole. On the board, `p6-f03-08` holds `ebook-app/tests/f03-generation` as a folder, and the files of a test-first suite are not known when the card is planned. | A planner either names files that do not exist yet, or uses the suite folder and a reviewer marks it against the map. Two sessions can read the rule two ways. |
| 6 | Medium | architecture/INDEX.md:19 | The row for `known-issues-architecture.md` says 293. The file now has 296 lines, because this card added 3 net. Commit 62b50aa3 fixed only the module-map count (299, which is correct). | `index-first.md:41` asks for an exact count, or `~N`. A session budgeting its context from the index reads a wrong count. |
| 7 | Low | architecture/module-map.md:79-80 | The same paragraph now says `p0f-65` "landed (2026-12-29)", yet the next sentence still reads "Takes effect when ADR 0011 is accepted and `p0f-65` is done". Only the ADR 0011 condition is still open. | A reader may think the `languages/catalogue/<fNN>` form still waits on `p0f-65`. Wording only. |

Notes: Module-map card plus known-issues settlement. Agrees with claim-protocol §Module exclusivity and lib.sh module_overlap; p0f-65 account correct; short of Decision 9 only on AC naming. Would have prevented f03-03 and f03-08 stops, not f02-08's. Misses shared screen helpers and registry tests. Finding 1 correctly settled. module-map 299 lines = INDEX; known-issues-architecture 296 vs INDEX 293. App read on origin/master 097e54f.
````
- Round 2: PASS, 2026-12-30 (fresh `reviewer-architecture`, Opus 5.5 medium)

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | architecture/module-map.md:73-75 (clause (d)) | Clause (d) sends a table rename or drop only to `test/start-up-database-app.test.ts`. But `test/start-up-database.test.ts` names the same four tables too (`orders_orders`, `metering_usage`, `catalog_tiers`, `policy_refused_topics`, at :50; `orders_orders` again at :97 and :114, on ebook-app master `e34f84d`). The Pre-flight says the `-app` test is the one for "named tables", which is half right. | A card renames `catalog_tiers`. Following (d), it lists only `start-up-database-app.test.ts`. Its change then breaks `start-up-database.test.ts:50`, which is outside its `modules:`, so it stops on scope (the kind of stop this card set out to prevent). No todo card does this today. |
| 2 | Low | architecture/module-map.md:72-76 | The rule says "each by its path" and gives `ebook-app/test/helpers/server.ts` as the example. The files named in (c) and (d) are then written without the `ebook-app/` prefix (`test/helpers/conditionals.ts`, `test/start-up-database.test.ts`). `module_overlap` (lib.sh:251) compares exact path segments. | A planner copies (c) or (d) word for word into `modules:`. `claim.sh` then does not hold that card apart from one listing `ebook-app/test/start-up-database.test.ts`. Every `modules:` line on the board uses the prefix today, so this is wording only. |

Notes: The module map's rows, interfaces, edges and vendor types are unchanged. High 1 is closed: (c) matches milestones.md §Test files per card (a)-(c). High 2 is closed: on e34f84d only the three named registry tests hold start-up-wide lists. The rule agrees with ADR 0010 Decision 9, claim-protocol §Module exclusivity and lib.sh module_overlap. Line counts are exact (299/296/265). Part 2's INDEX lists 16 entries for 16 sections, in order, and known-issues-rule.sh passes.
````
- Closure: Passed round 2; Medium 1 and Low 2 to `architecture/known-issues-architecture-part2.md` §p6-f02-map-test-file-rows round 2 (product document, no cards); round 1 Medium 3 there too; no merge (knowledge-repo card).

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3 (planner, `p5-speedup-milestones` AC2): seeded. The map's "list
  `ebook-app/test` whole" rule (carrier of known-issues-architecture tooling finding 1) conflicts with the per-file test
  modules the card put on the board; this card settles it in the map. In M1's hardening pass.
- 2026-12-30 s-Prashants-MacBook-Pro-29c28627: claimed.
- 2026-12-30 architect (Opus 5.5, low): map paragraph and known-issues settled; rule widened to `tests/PENDING` and the
  lockfile at the coordinator's request; released to review.
- 2026-12-30 s-Prashants-MacBook-Pro-29c28627: released to review/ (round 1). map names test files, lockfile and tests/PENDING by path; tooling finding 1 settled
- 2026-12-30 s-Prashants-MacBook-Pro-29c28627: released to in-progress/. round 1 FAIL: 2 High; Mediums 4,5, Low 7 fixed as recorded exception; M3 to part2
- 2026-12-30 architect (Opus 5.5, low), round 2: verdict pasted; Highs 1-2 fixed; Mediums 4, 5 and Low 7 fixed as a
  recorded exception to rule 6 (coordinator decision 2026-12-30, owner-delegated: same paragraph); Medium 6 fixed;
  Medium 3's Pre-flight claim corrected and the finding copied to known-issues-architecture-part2.md. `modules:` gains
  `architecture/INDEX.md` (counts) and `known-issues-architecture-part2.md` (Medium 3's record), coordinator-directed.
  module-map.md kept at 299 by rewrapping its header and this paragraph. `p6-f03-12` not edited (coordinator adds the test).
- 2026-12-30 s-Prashants-MacBook-Pro-29c28627: released to review/ (round 2). round 2: Highs 1-2 fixed; M4, M5, L7 by recorded exception; M6 fixed; M3 recorded in part2
- 2026-12-30 s-Prashants-MacBook-Pro-29c28627: released to done/. Passed: round 2 VERDICT: PASS
