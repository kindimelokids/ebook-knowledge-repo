---
id: p6-f08-08-rules-across-versions
title: "Keep every rule across a book's versions in addVersion, and complete a disclaimer page another job raced in"
phase: 6
agent: implementer
reviewer: reviewer-code
status: todo
modules: [ebook-app/src/modules/library, ebook-app/src/modules/book-model]
depends_on: [p6-f08-03-version-rules-tests, p6-f08-07-remake-a-missing-file, p6-f05-12-app-on-book-schema-2]
milestone: C
repo: ebook-app
claimed_by:
claimed_at:
branch:
created: 2026-12-29
---

# p6-f08-08-rules-across-versions — addVersion keeps rule 6 over every version and completes a raced disclaimer page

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

`library.addVersion` checks module-map rule 6 against every version of the book, read after the book's row lock is granted: the profile, the number, `madeFrom`, an edit's shape, and the disclaimer page with every kind and wording any version had. A kind another job added since the caller's `disclaimerRev` is added, re-rendered outside the lock, free-checked with `ctx` and stored, at most three times (A11). It adds `disclaimerOf`, `library_books.disclaimer_rev` (plan §Library interface rows 12, 13) and `book-model.sameShape`, which no earlier card made.

## Why these dependencies

`p6-f08-03` is its test-first card. `p6-f08-07` is the card before this one on `library` and gives the render port and `images.read` it reuses; its closure holds `p6-f05-05` (last on `book-model`), `p6-f04-12` (after the last `validator` card and `content-policy`'s wording) and the callers `p6-f03-11`, `p6-f04-05` and `p6-f04-07`.

## Acceptance criteria

- [ ] AC1 — Given `p6-f08-03`'s suite, then each test passes; the tests `p6-f03-02`, `p6-f03-11`, `p6-f04-05` and `p6-f04-07` wrote, the suites `tests/f03-generation` (`p6-f03-08`) and `tests/f04-disclaimer` (`p6-f04-03`), and `p6-f08-02`'s suite pass unchanged; a version 1 saved as those cards save it (the book's `disclaimer_rev` 0) is kept exactly as before; the commands and results are in this card's handoff log.
- [ ] AC2 — Given a new version, then its `profile`, number, `madeFrom` (any version of the same book) and, for `origin` `edit`, `book-model.sameShape(content, madeFromContent)` (added here as the map's `book-model` row defines it: every fixed count of `book-schema.md` §Editable fields equal, free counts and the disclaimer page not compared) are checked against every row of `library_versions` for the book, read in statements after the book's row lock is granted, and a break answers row 13's refusal naming the rule (map rule 6; known-issues-f03 §9 finding 2).
- [ ] AC3 — Given a book whose versions had a disclaimer page, then a version missing a kind or wording known at its `disclaimerRev` is refused `disclaimer`; a version that adds a kind raises `disclaimer_rev` by one in the same `db.tx`; `disclaimerOf(bookId)` answers as row 12 (feature-04 AC27, feature-07 AC15).
- [ ] AC4 — Given a `disclaimerRev` older than the book's, then the missing kinds are added with `content-policy.disclaimer(kind, profile.language, profile.orderedAt)`, the content re-rendered through the render port outside the lock, `validator.freeChecks(content, pageCounts, overflows, {judgedKinds, files: {screen}, costRef})` run with `judgedKinds` the merged page's kinds and its results stored on the version's record beside the caller's, and the lock taken again, at most three times; only then does it refuse `page-count` with the count, or `free-checks` with the failures (map A11; known-issues-f04 §4 finding 7).
- [ ] AC5 — Given any path, then no render, blob write or provider call runs inside a `db.tx`, `addVersion` still refuses inside a caller's `db.tx`, and a sealed job's `addVersion` answers `sealed` at every locked try (map rule 9; feature-03 plan Risk 3).

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `factory/standards/definition-of-done.md` §Code — an implementation card | the gate |
| `factory/standards/design-principles.md` §Tests first, §Module boundaries, §Determinism over cleverness | rules the code is reviewed against |
| `projects/ebook-generator/plans/feature-08-library.md` §Library interface (rows 11-13), §Risks rows 2, 18 | the shapes; why now |
| `projects/ebook-generator/architecture/module-map.md` §Modules (rows `library`, `book-model`), §Rules every module keeps (6, 9); `projects/ebook-generator/architecture/module-map-choices.md` (A10-A12) | the rules; `sameShape` |
| `projects/ebook-generator/plans/feature-04-validator.md` §Validator interface (rows `freeChecks`, disclaimer rule, `ValidationRecord`) | `ctx` and the record |
| `projects/ebook-generator/plans/feature-03-generation.md` §Generation interface (rows `addVersion`, `seal`), §Risks row 3 | the save and seal kept |
| `projects/ebook-generator/architecture/book-schema.md` §Versioning, §Editable fields and their limits | fixed counts for `sameShape` |
| `projects/ebook-generator/board/done/p6-f08-03-version-rules-tests.md` §Acceptance criteria | the suite to pass |
| `projects/ebook-generator/specs/features/known-issues-f08.md` whole | by the rule; each entry is accounted in the plan, none is this card's criterion; §4 (p5-06-plan-f08-library round 1, findings 1-14, this plan's review) added 2026-12-29 by the coordinator's loading edit |
| `projects/ebook-generator/specs/features/known-issues-f03.md` §p5-02-plan-f03-generation round 1, findings 4-9; §p5-02-plan-f03-generation round 2, findings 3-7; §p5-02-plan-f03-generation.f2-fence-decides-outcome round 1, findings 2, 4-6; §p5-02-plan-f03-generation.f2-fence-decides-outcome round 2, findings 1-5 | by the rule (tagged `library`, `book-model`); §9 finding 2 is AC2 |
| `projects/ebook-generator/specs/features/known-issues-f02.md` §p5-01-plan-f02-order round 1, findings 4-7 | by the rule; each entry is accounted in the plan, none is this card's criterion |
| `projects/ebook-generator/specs/features/known-issues-f04.md` §p5-03-plan-f04-validator round 1, findings 4-13 | by the rule (tagged `library`); §4 finding 7 is AC4 |
| `projects/ebook-generator/specs/features/known-issues-f05.md` §p5-04-plan-f05-book-types round 1, findings 3-10 | by the rule; each entry is accounted in the plan, none is this card's criterion |
| `projects/ebook-generator/adr/known-issues-adr.md` §ADR 0004 round 1, findings 2-11, and round 2, findings 2-6 | by the rule; each entry is accounted in the plan, none is this card's criterion |

Known-issues lists by the rule for `library`, `book-model` (re-run 2026-12-29): the 6 above; no other list or section names them (re-checked 2026-12-29 after p5-06 round 1 finding 1). `specs/known-issues-spec.md` is read at planning cards, not build cards; `architecture/known-issues-architecture.md` §5 and §7 are tagged none.

## Out of scope

- The callers that make later versions (edit, rewrite, check, fix) → features 07 and 10. Deleting a book → feature 08's later slice.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `xhigh` (refund path: `addVersion`'s locked step also answers `seal`, feature-03 plan Risk 3). Author: `implementer`, Sonnet 5.5 at `high`.
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-b497c1a2: written by `p5-06-plan-f08-library` (plan `plans/feature-08-library.md`). Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-b497c1a2: coordinator-delegated loading edit after `p5-06-plan-f08-library` round 1 (PASS): Files to load now names known-issues-f08 §4 (p5-06-plan-f08-library round 1, findings 1-14) named in its whole-list row. Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: coordinator edit 2026-12-29 (p5-11 round 1, High 2): Files to load names this upstream card in `board/done/`, not `board/todo/` (`p6-f08-03`; each is upstream, so it is in `done/` when this card can be claimed). No criterion changed.
- 2026-12-29 coordinator: coordinator edit 2026-12-29 (p6-f02-map-sync round 1 finding 8): Files to load points the map's §Choices at `module-map-choices.md`, where A1-A21 moved. No criterion changed.
- 2026-12-29 s-Prashants-MacBook-Pro-c8968afb (architect, `p6-f02-map-sync-2` round 1 High 1; coordinator decision 2026-12-29, owner-delegated: fail closed): every `validator.freeChecks` call this card makes or tests must pass `ctx.createdAt`, the `Version.createdAt` the version will carry (required; missing or malformed, the `schema` check fails, never `not-checked`), and every `library.addVersion` call this card makes or tests passes `{originRef, createdAt}`, stored as `Version.createdAt`, never stamped by `library` (map rows `validator`, `library`; choices A24; known-issues-architecture-part2.md open item 3). No criterion changed here; the coordinator brings the AC text level.
- 2026-12-30 s-Prashants-MacBook-Pro-312bee73 (planner, `p5-reorder-milestones-b-to-e` round 2): re-cut into `p5-reorder-milestones-b-to-e`'s `modules:` (round 2): milestone B → C, as its test-first card `p6-f08-03` (C) is a real test need. depends_on and criteria unchanged.
- 2026-12-31 planner: `depends_on` + `p6-f05-12-app-on-book-schema-2` (B), which shares `writer`/`book-model` with this card: the pair is ordered B first, not by a B card waiting on a later milestone (`plans/milestones.md` §Dependency conflicts). No criterion changed.
