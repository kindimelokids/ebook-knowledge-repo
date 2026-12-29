---
id: p6-f02-map-test-file-rows
title: "The module map and ADR 0010 give one modules: form for test files and test helpers: the file path"
phase: 6
agent: architect
reviewer: reviewer-architecture
status: review
modules: [projects/ebook-generator/architecture/module-map.md, projects/ebook-generator/architecture/known-issues-architecture.md]
depends_on: []
milestone: M1
repo: knowledge-repo
created: 2026-12-29
claimed_by: s-Prashants-MacBook-Pro-29c28627
claimed_at: 2026-12-30T00:42:18+0530
branch: 
review_round: 1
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
  untouched. No ADR edited (0010 already says "names the file"). Line counts: module-map.md 299, known-issues 296.
- AC1 evidence: module-map.md §Files no module owns, "**Test files**" sentences: each file under `test/` or `tests/` by
  path, `test/helpers/` example `ebook-app/test/helpers/server.ts`, `test` script = `ebook-app/package.json`, folder whole
  not used. Also covers the three 2026-12-29/30 pre-review stops (`p6-f03-03`, `p6-f03-08`, `p6-f02-08`): the card's own
  new test files, `ebook-app/package-lock.json` on a dependency change, `ebook-app/tests/PENDING` on a line change.
- AC2 evidence: same paragraph. `p0f-65-claim-prefix-aware-modules` is in `done/` (`module_overlap`, lib.sh:251), so the
  text says "until it landed (2026-12-29) … unsafe; since then a folder holds every path under it".
- AC3 evidence: known-issues-architecture.md §p6-f02-tooling-adr-and-map-rows: Carriers sentence rewritten; "Settled
  2026-12-30 by `p6-f02-map-test-file-rows`: finding 1" added.
- Not done (outside `modules:`): `architecture/INDEX.md` still says 298 for module-map.md (now 299).

## Review

- Reviewer agent: `reviewer-architecture`
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3 (planner, `p5-speedup-milestones` AC2): seeded. The map's "list
  `ebook-app/test` whole" rule (carrier of known-issues-architecture tooling finding 1) conflicts with the per-file test
  modules the card put on the board; this card settles it in the map. In M1's hardening pass.
- 2026-12-30 s-Prashants-MacBook-Pro-29c28627: claimed.
- 2026-12-30 architect (Opus 5.5, low): map paragraph and known-issues settled; rule widened to `tests/PENDING` and the
  lockfile at the coordinator's request; released to review.
- 2026-12-30 s-Prashants-MacBook-Pro-29c28627: released to review/ (round 1). map names test files, lockfile and tests/PENDING by path; tooling finding 1 settled
