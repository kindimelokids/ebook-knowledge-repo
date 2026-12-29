---
id: p6-f02-05b-refused-topics-read
title: "Read the refused-topics list from content-policy, in English or Hindi"
phase: 6
agent: implementer
reviewer: reviewer-code
status: done
modules: [ebook-app/src/modules/content-policy, ebook-app/test/content-policy-refused-topics.test.ts]
depends_on: [p6-f02-migrations-path-bundles, p6-f02-02-topic-check]
milestone: M1
repo: ebook-app
claimed_by: s-Prashants-MacBook-Pro-c8968afb
claimed_at: 2026-12-29T21:58:39+0530
branch: card/p6-f02-05b-refused-topics-read
created: 2026-12-29
review_round: 1
review_lines: 1
---

# p6-f02-05b-refused-topics-read — Read the refused-topics list from content-policy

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

`content-policy` exports `refusedTopics(lang)`, the one read of `policy_refused_topics` other modules and `app` may
use, so `p6-f02-05`'s public refused-topics page lists exactly what `checkTopic` refuses. Cut out of `p6-f02-05` by
`p6-f02-recut-05` (plan Risk 15; map row `content-policy`, with the alternatives it rejected).

## Why these dependencies

`p6-f02-02-topic-check` (the module, its table and seed). It shares no module with `p6-f02-07` (in progress). It holds
`content-policy`, as `p6-f04-01-dated-disclaimer-wording.m2-gathered` does: `claim.sh` keeps the two apart.

## Acceptance criteria

- [ ] AC1 — Given `lang` `en` or `hi`, when `refusedTopics(lang)` is called (a module-level export beside `setup`, no
  instance, no model call), then it answers `[{category, reason}]`, one entry per row of `policy_refused_topics`,
  ordered by `category`, `reason` the row's sentence in `lang` (the same text `checkTopic` returns for that category).
- [ ] AC2 — Given any other `lang` (another offered-later language, an empty string, `undefined`), then it answers
  `{error: 'invalid-input', field: 'lang'}` and never throws, as `disclaimer` does.
- [ ] AC3 — Given the seeded table, then a test shows every category `checkTopic` can refuse appears in both languages,
  and that a row added to the table appears without a code change.
- [ ] AC4 — Given the card, then the English-only `description` column stays internal (the check's prompt text) and is
  not returned; `checkTopic`, `disclaimer`, `draftsInForce` and `setDisclaimer` and their tests are unchanged; the new
  tests are in a new file under `test/`, and no file under `test/helpers/` changes.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `factory/standards/definition-of-done.md` §Code — an implementation card | the gate |
| `factory/standards/design-principles.md` §Tests first, §Module boundaries, §Error handling | rules the code is reviewed against |
| `projects/ebook-generator/architecture/module-map.md` §Modules (row `content-policy`), §Rules every module keeps (2) | the interface and the rejected alternatives |
| `projects/ebook-generator/architecture/module-map-surface.md` §Routes (the `/refused-topics` row) | who reads it |
| `projects/ebook-generator/specs/features/known-issues-f02.md` INDEX only | every entry is accounted in the plan |

## Out of scope

- The page that shows the list, and its words → `p6-f02-05`. Translated descriptions or category titles → not in the
  core (Risk 15).

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist on 2026-12-29, 0 items fixed (none found).

| AC | Evidence (`ebook-app` branch `card/p6-f02-05b-refused-topics-read`, `test/content-policy-refused-topics.test.ts`) |
|---|---|
| AC1 | tests 1, 2, 6: list equals the table rows per lang, ordered by category, `{category, reason}` keys only, Hindi Devanagari; module-level export, absent from the instance, zero model calls |
| AC2 | test 3: `fr`, `ta`, `''`, `undefined`, `null`, `EN`, padded, number, object, array all answer `{error: 'invalid-input', field: 'lang'}`, none throws |
| AC3 | tests 4, 5: every table category appears in both languages with the reason `checkTopic` returns (fake AI); a row inserted by the test appears in both languages and is refused by `checkTopic` with no code change (row removed after) |
| AC4 | `git diff` touches only `content-policy/index.ts` (one export added) and the new test file; no `description` in output (test 2); no other test or helper changed |

Mutants (each killed by the new file): no `lang` check (1 fail); reason always English (4 fail); `description` returned (4 fail); order reversed (3 fail); first row dropped (3 fail).
Full `npm test` 286 pass, 0 fail; `tsc --noEmit` clean; `npm run build` ok; `git status` clean. Tests were committed failing first (import of the missing export).

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high`. Author: `implementer`, Sonnet 5.5 at `medium`.
- Round 1: reviewer-code, Opus 5.5 at medium, 2026-12-29

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Low | test/content-policy-refused-topics.test.ts:87-100 (AC3 "row added" test) | After the test inserts a row, it checks only `en[0]`/`hi[0]`. It never checks that the whole list still matches the table. | A mutant that caps the list at the seeded row count, `(await categories()).slice(0,4)`, passes all 6 tests. With a 5th row added it drops `sexual-content`, and no test notices. No realistic code path produces this, so it is Low. |

Notes: Branch 0550379..0d36f42 (2 commits); diff touches only content-policy/index.ts (+12, one export) and the new test file, matching modules: exactly; other content-policy functions untouched; description not returned. Tests first: 744974d fails on the missing export, 0d36f42 passes 6/6. Mutants 7: 6 killed, slice(0,4) survived (finding 1). Trial merge onto f352cc2 clean: npm test 286 (285 pass, 1 skipped env), tsc 0, build 0; aborted, scratch removed.
````
- Round 2:
- Closure: Passed; finding 1 to `.m1-gathered`; merged at fb73e47.

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-c8968afb: written by `p6-f02-recut-05` (plan `plans/feature-02-order.md` Risk 15), from `p6-f02-05`'s stop report. Not claimed.
- 2026-12-29 coordinator: depends on `p6-f02-migrations-path-bundles` (Turbopack cannot resolve the migrations URL; found by 05a).
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3 (planner, `p5-speedup-milestones` AC1): `ebook-app/test` in `modules:` replaced by the exact test files this card creates or edits, so cards on other test files can run beside it (`claim.sh` compares exact strings). The new test file is named `ebook-app/test/content-policy-refused-topics.test.ts`. A test file or helper not in `modules:` is an undeclared module: claim-protocol §Module exclusivity. No criterion changed.
- 2026-12-29 s-Prashants-MacBook-Pro-c8968afb: claimed.
- 2026-12-29 implementer: built and pushed `card/p6-f02-05b-refused-topics-read` (2 commits); released to review, not merged.
- 2026-12-29 implementer: round 1 PASS; merged at fb73e47; finding 1 filed as `p6-f02-05b-refused-topics-read.m1-gathered`.
- 2026-12-29 s-Prashants-MacBook-Pro-c8968afb: released to review/ (round 1). built; tests first, 286 pass, tsc and build clean
- 2026-12-29 s-Prashants-MacBook-Pro-c8968afb: released to done/. Passed: round 1 VERDICT: PASS
