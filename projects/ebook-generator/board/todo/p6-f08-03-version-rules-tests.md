---
id: p6-f08-03-version-rules-tests
title: "Write failing tests for the rules across all of a book's versions and a disclaimer kind another job raced in"
phase: 6
agent: test-writer
reviewer: reviewer-code
status: todo
modules: [ebook-app/tests/f08-versions]
depends_on: [p6-f04-07-version-validation-record]
milestone: C
repo: ebook-app
claimed_by:
claimed_at:
branch:
created: 2026-12-29
---

# p6-f08-03-version-rules-tests — Failing tests: rule 6 over all of a book's versions, and a raced disclaimer kind

## INDEX
1. [Goal](#goal)
2. [Why these dependencies](#why-these-dependencies)
3. [Acceptance criteria](#acceptance-criteria)
4. [Files to load](#files-to-load)
5. [Out of scope](#out-of-scope)
6. [Pre-flight](#pre-flight)
7. [Review](#review)
8. [Handoff log](#handoff-log)

## Goal

Tests before code for module-map rule 6 as `library.addVersion` keeps it over every version of a book (plan §Library interface rows 11-13): the profile, numbering, `madeFrom`, an edit's shape, the disclaimer page with every kind and wording any version had, and a kind another job added meanwhile (A11). `p6-f08-08` makes them pass. No core flow makes a version 2 yet, so the suite calls `addVersion` directly (plan Risk 18).

## Why these dependencies

`p6-f04-07-version-validation-record` keeps the `ValidationRecord` the suite expects results on, and through `p6-f04-09` (AC5's `template` `not-checked`), `-08`, `-06` and `-04` every free check the raced page runs exists when the suite is written; its closure holds `p6-f04-02` (the page drawn), `p6-f04-01` (`content-policy.disclaimer`) and `p6-f03-05` (`render`). `p6-f04-11` (D, characters show) is not upstream: it adds a check after this suite is written, as `p6-f04-12` no longer follows it (`p5-reorder-milestones-b-to-e`).

## Acceptance criteria

- [ ] AC1 — Given version 1 and a call whose `madeFrom` is another book's version, an `edit` whose content fails `book-model.sameShape` with its `madeFrom`, or a `profile` other than version 1's, then the tests expect `{refused: true, rule: 'made-from' | 'shape' | 'profile'}` and no version; a `rewrite` that changes shape is kept; numbers are the highest plus one (map rule 6; plan §Library interface row 13).
- [ ] AC2 — Given a book whose version 2 added the legal kind, when version 3 is made from version 1 without it at the book's current `disclaimerRev`, then `{refused: true, rule: 'disclaimer'}`; with every kind and wording on the page it is kept; `disclaimerOf(bookId)` answers `{rev, page}` as row 12, `rev` one higher per added kind (feature-04 AC27, feature-07 AC15).
- [ ] AC3 — Given a caller's `disclaimerRev` older than the book's, then `addVersion` is expected to add the missing kinds with `content-policy.disclaimer(kind, profile.language, profile.orderedAt)`, re-render through the fake render, call `validator.freeChecks` with `ctx.judgedKinds` equal to the merged page's kinds and `ctx.files.screen`, store the results on the version's record, and keep the version; the fake render is never called while the book's row lock is held (map rules 6, 9, A11; known-issues-f04 §4 finding 7).
- [ ] AC4 — Given a re-render outside N to N+2, then `{refused: true, rule: 'page-count', pageCount}`; failing free checks, `{refused: true, rule: 'free-checks', failures}`; three races in a row, at most three re-renders; a sealed job's call, `sealed` as before (feature-03 plan Risk 3).
- [ ] AC5 — Given the suite run before `p6-f08-08`, then every test fails naming the missing behaviour; with the render fake's bytes `template` is `not-checked`, as `p6-f04-09` AC4 (known-issues-f04 §5 finding 3); fixtures cover a ticked book with no topic kind, an unticked book the judge flagged, and a Hindi book; the command and expected failures are in this card's handoff log.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/test-writer.md` | role |
| `factory/standards/definition-of-done.md` §Code — a test-first card | the gate: a failing suite |
| `factory/standards/design-principles.md` §Tests first, §Module boundaries, §Determinism over cleverness | rules the code is reviewed against |
| `projects/ebook-generator/plans/feature-08-library.md` §Library interface (rows 11-13), §Risks rows 2, 18 | the shapes under test |
| `projects/ebook-generator/architecture/module-map.md` §Modules (rows `library`, `validator`, `content-policy`), §Rules every module keeps (6, 9); `projects/ebook-generator/architecture/module-map-choices.md` (A10, A11) | the rules and the raced page |
| `projects/ebook-generator/plans/feature-04-validator.md` §Validator interface (rows `freeChecks`, disclaimer rule, `ValidationRecord`) | `ctx`, the rule, the record |
| `projects/ebook-generator/plans/feature-03-generation.md` §Generation interface (rows `addVersion`, `seal`), §Risks row 3 | the save and the seal it must keep |
| `projects/ebook-generator/architecture/book-schema.md` §Versioning, §What the schema does not check | what a version holds; the page put in by the caller |
| `projects/ebook-generator/board/done/p6-f04-09-template-check.md` §Acceptance criteria (AC4) | `template` with a render fake |
| `projects/ebook-generator/specs/features/known-issues-f08.md` whole | by the rule; each entry is accounted in the plan, none is this card's criterion; §4 (p5-06-plan-f08-library round 1, findings 1-14, this plan's review) added 2026-12-29 by the coordinator's loading edit |
| `projects/ebook-generator/specs/features/known-issues-f03.md` §p5-02-plan-f03-generation round 1, findings 4-9; §p5-02-plan-f03-generation round 2, findings 3-7; §p5-02-plan-f03-generation.f2-fence-decides-outcome round 1, findings 2, 4-6; §p5-02-plan-f03-generation.f2-fence-decides-outcome round 2, findings 1-5 | by the rule (tagged `library`); §9 finding 2 (read after the lock) bears on AC3, AC4 |
| `projects/ebook-generator/specs/features/known-issues-f02.md` §p5-01-plan-f02-order round 1, findings 4-7 | by the rule; each entry is accounted in the plan, none is this card's criterion |
| `projects/ebook-generator/specs/features/known-issues-f04.md` §p5-03-plan-f04-validator round 1, findings 4-13 | by the rule (tagged `library`); §4 finding 7 is AC3 |

Known-issues lists by the rule for `library` (re-run 2026-12-29): the 4 above; no other list or section names them (re-checked 2026-12-29 after p5-06 round 1 finding 1; known-issues-f01 §6's `tests` is feature 01's test cards, not a module-map module, so it is not loaded). `specs/known-issues-spec.md` is read at planning cards, not build cards; `architecture/known-issues-architecture.md` §5 and §7 are tagged none.

## Out of scope

- The code → `p6-f08-08`. The callers that race (rewrite, check, fix) → features 07 and 10.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high`. Author: `test-writer`, Sonnet 5.5 at `high`.
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-b497c1a2: written by `p5-06-plan-f08-library` (plan `plans/feature-08-library.md`). Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-b497c1a2: coordinator-delegated loading edit after `p5-06-plan-f08-library` round 1 (PASS): Files to load now names known-issues-f08 §4 (p5-06-plan-f08-library round 1, findings 1-14) named in its whole-list row. Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: coordinator edit 2026-12-29 (p5-11 round 1, High 2): Files to load names this upstream card in `board/done/`, not `board/todo/` (`p6-f04-09`; each is upstream, so it is in `done/` when this card can be claimed). No criterion changed.
- 2026-12-29 coordinator: coordinator edit 2026-12-29 (p6-f02-map-sync round 1 finding 8): Files to load points the map's §Choices at `module-map-choices.md`, where A1-A21 moved. No criterion changed.
- 2026-12-29 s-Prashants-MacBook-Pro-c8968afb (architect, `p6-f02-map-sync-2` round 1 High 1; coordinator decision 2026-12-29, owner-delegated: fail closed): every `validator.freeChecks` call this card makes or tests must pass `ctx.createdAt`, the `Version.createdAt` the version will carry (required; missing or malformed, the `schema` check fails, never `not-checked`), and every `library.addVersion` call this card makes or tests passes `{originRef, createdAt}`, stored as `Version.createdAt`, never stamped by `library` (map rows `validator`, `library`; choices A24; known-issues-architecture-part2.md open item 3). No criterion changed here; the coordinator brings the AC text level.
- 2026-12-30 s-Prashants-MacBook-Pro-312bee73 (planner, `p5-reorder-milestones-b-to-e`): depends_on `p6-f04-12` (C) → `p6-f04-07` (the record and the checks the suite drives; a real need, so still a C card: `plans/milestones.md` §Dependency conflicts). Why rewritten; no criterion changed.
- 2026-12-30 s-Prashants-MacBook-Pro-312bee73 (planner, `p5-reorder-milestones-b-to-e` round 2): milestone B → C (AC2 of `p5-reorder-milestones-b-to-e`, round 2): AC3 and AC5 need C's `p6-f04-07` record and `p6-f04-09` check, a real test need, so this card moves.
