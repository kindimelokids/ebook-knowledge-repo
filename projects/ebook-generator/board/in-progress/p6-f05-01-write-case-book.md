---
id: p6-f05-01-write-case-book
title: "Write a reference / case book as valid content: chapters by category, one-page cases in their heading set, English or Hindi"
phase: 6
agent: implementer
reviewer: reviewer-code
status: in-progress
modules: [ebook-app/src/modules/book-model, ebook-app/src/modules/writer, ebook-app/test/writer-case.test.ts]
depends_on: [p6-f03-01-write-course-book, p6-f03-book-model-version-time]
milestone: B
repo: ebook-app
claimed_by: s-Prashants-MacBook-Pro-cf9b085a
claimed_at: 2026-12-30T22:34:59+0530
branch: card/p6-f05-01-write-case-book
created: 2026-12-29
---

# p6-f05-01-write-case-book — Write a reference / case book as valid content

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

From a reference / case book's profile (English or Hindi, N pages, tier, reader level, extras, and its heading set),
`writer.outline(spec)` and `writer.writePart(spec, partRef, feedback?)` produce the book's content through `ai-text`
(a fake in tests), valid against schema 1.1's `CaseBody`: chapters by category, each case one page's worth of a title,
a photo description and seven parts in the heading set's slots, and each chapter's extras. It adds the case type to
`book-model` (`sectionsOf`) and `writer` (its prompts), which `p6-f03-01` created for Course. A surface split
(`task-sizing.md` §Splitting, 3): verified at `writer`'s interface; generation calls it in `p6-f05-09`.

## Why these dependencies

`p6-f03-01-write-course-book` creates `book-model` and `writer` and is the only other card on them.

## Acceptance criteria

- [ ] AC1 — Given a case profile in English and one in Hindi, each with `caseHeadingSet` `medical` and `general`, and
  `ai-text`'s fake, when `outline` and then `writePart` for every case and every chapter's extras run and the parts are
  assembled, then `book-model.validate` accepts the content (`CaseBody`), its chapters are categories each holding
  their cases, each case has a title, a photo description and seven parts written for the set's slots in order
  (medical: Complaints … Complications; general: Situation … What can go wrong; feature-05 AC12, AC13), and the Hindi
  book's running text is in Devanagari.
- [ ] AC2 — Given N = 24, 50 and 300 with no extras and with every extra, when `outline` runs, then it plans one case per
  page left after the front matter, each chapter's extras and the answer key, by page-fit's counts (a case 1 page,
  all five extras 2 pages a chapter), aiming at N+1; the chapter cap K bounds its chapters, never its cases
  (plan Risk 5; `known-issues-f03.md` §p5-02…f1-image-count-per-chapter round 2, finding 2); and
  `writePart(spec, {kind: 'case', chapter, case})` with `case` equal to the chapter's case count returns one more case
  whose title is not used elsewhere in the book (plan §Type interface).
- [ ] AC3 — Given extras ordered, when a chapter's extras are written, then it holds exactly the ordered ones in
  feature-05 AC18's order and AC19's numbers (3 tips, 1 worksheet, 5 MCQs, 3 QnA, 4 checklist statements), each MCQ
  with its one answer and explanation and each QnA with its model answer, kept for the answer key (AC20).
- [ ] AC4 — Given `feedback.targetWords` for a case part, when `writePart` rewrites the case, then the part comes back
  with its words counted in code (ADR 0004 B3); given an answer that is not valid JSON or fails the check, the retries
  of `p6-f03-01` AC4 apply (best valid answer kept); `sectionsOf('reference-case-book')` returns the order in plan
  §Type interface.
- [ ] AC5 — Given the case parts' schema, when `writer` asks for a part, then it goes through `ai-text`'s strict or JSON
  mode as `p6-f03-01` AC3 built it, the answer is checked against the full `book-model` schema, and
  `book-schema.json` is not loosened (`known-issues-adr.md` §ADR 0004 round 1, finding 3); usage is recorded by
  `metering` against `costRef`, no key appears in any log or test output, and the tests run on the fake, no network.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `factory/standards/definition-of-done.md` §Code — an implementation card | the gate |
| `factory/standards/design-principles.md` §Tests first, §Module boundaries, §Determinism over cleverness | rules the code is reviewed against |
| `projects/ebook-generator/plans/feature-05-book-types.md` §Phase table, §Type interface, §Risks rows 5, 7 | the outline shape, `partRef`, K |
| `projects/ebook-generator/specs/features/feature-05-book-types.md` §A. Parts and page order, every type, §C. Reference / case book, §F. Extras and the answer key | the case template |
| `projects/ebook-generator/architecture/book-schema.md` §How to read the schema, §Field trace (rows `Profile.caseHeadingSet`, `CaseBody.chapters`, `Extras.*`), §What the schema does not check | what valid content is |
| `projects/ebook-generator/architecture/book-schema.json` lines 1-936 (`$defs` `Profile`, `CaseBody`, `Extras`) | the schema |
| `projects/ebook-generator/prototypes/page-fit/README.md` §AC1: words per page and pages per extra, §AC3: long case pages | the counts the outline plans from |
| `projects/ebook-generator/adr/0004-text-ai.md` §Decision, §Settings, §The release bar, and what must change to clear it (B2, B3) | routing, retries, length |
| `projects/ebook-generator/architecture/module-map.md` §Modules (rows `book-model`, `writer`, `ai-text`), §Allowed calls (row `writer`) | interfaces |
| `projects/ebook-generator/specs/features/known-issues-f05.md` whole | the feature's list; accounted in the plan |
| `projects/ebook-generator/adr/known-issues-adr.md` §ADR 0004 round 1, findings 2-11, and round 2, findings 2-6 | by the rule (`writer`, `book-model`); AC5 is round 1, finding 3 |
| `projects/ebook-generator/specs/features/known-issues-f03.md` §p5-02-plan-f03-generation.f1-image-count-per-chapter round 2, findings 1-3 | by the rule (`writer`); AC2 is finding 2 |
| `projects/ebook-generator/specs/features/known-issues-f05.md` §p5-04-plan-f05-book-types round 1, findings 3-10 | by the rule (tagged `writer`, `book-model`); not fixed by the plan |

Known-issues lists by the rule for `book-model`, `writer` (re-run 2026-12-29): `known-issues-adr.md` §4,
`known-issues-f03.md` §4 (`book-model`; its entries are f03's, accounted in the plan) and §7, and the feature's
`known-issues-f05.md`.

## Out of scope

- How-to and picture books → `p6-f05-03`, `-05`. Laying the case out → `p6-f05-04`. The whole-page fit → `p6-f05-09`.
- Recording the heading set with the order → `p6-f02-14` (plan Risk 7, the coordinator's edit). The counts' check →
  `p5-03`'s cards. `ai-text`'s strict-mode conversion stays `p6-f03-01`'s: a change there is a new card, not this one.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high`. Author: `implementer`, Sonnet 5.5 at `medium` (app code, HANDOFF §Decisions 2026-12-27, 2026-12-28).
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-b497c1a2: written by `p5-04-plan-f05-book-types` (plan `plans/feature-05-book-types.md`). Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-c8968afb (architect, `p6-f02-map-sync-2` round 2 finding 4, coordinator-sanctioned): now depends on `p6-f03-book-model-version-time`, which also holds `ebook-app/src/modules/book-model`, so the small `versionTime` card goes first and the f03 chain (`p6-f03-10`) is not held behind this one (claim-protocol §Module exclusivity). No criterion changed.
- 2026-12-30 s-Prashants-MacBook-Pro-cf9b085a: claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-cf9b085a: `modules:` gains `ebook-app/test/writer-case.test.ts`, the one test file this card creates (module-map §Files no module owns, ADR 0010 Decision 9; claim.sh's scope warning). A new file: no card in `in-progress/` or `review/` holds it or `ebook-app/test` whole (checked). No existing test file is edited. Owner-delegated 2026-12-30: recommended option.
