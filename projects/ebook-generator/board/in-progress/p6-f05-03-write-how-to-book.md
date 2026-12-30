---
id: p6-f05-03-write-how-to-book
title: "Write a how-to / guide as valid content: five parts a chapter, numbered steps, English or Hindi"
phase: 6
agent: implementer
reviewer: reviewer-code
status: in-progress
modules: [ebook-app/src/modules/book-model, ebook-app/src/modules/writer, ebook-app/test/writer-how-to.test.ts]
depends_on: [p6-f05-01-write-case-book]
milestone: B
repo: ebook-app
claimed_by: s-Prashants-MacBook-Pro-cf9b085a
claimed_at: 2026-12-30T23:18:42+0530
branch: card/p6-f05-03-write-how-to-book
created: 2026-12-29
---

# p6-f05-03-write-how-to-book — Write a how-to / guide as valid content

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

From a how-to / guide profile (English or Hindi, N pages, tier, reader level, extras), `writer.outline(spec)` and
`writer.writePart(spec, partRef, feedback?)` produce content valid against schema 1.1's `HowToBody`: each chapter's
title and its five parts in order, the steps numbered, each step with a description for its optional picture, then the
chapter's extras. It adds the how-to type to `book-model` (`sectionsOf`) and `writer`. A surface split
(`task-sizing.md` §Splitting, 3), verified at `writer`'s interface; `p6-f05-09` calls it in an attempt.

## Why these dependencies

`p6-f05-01-write-case-book` is the card before this one on `book-model` and `writer` (after `p6-f03-01`).

## Acceptance criteria

- [ ] AC1 — Given a how-to profile in English and one in Hindi and `ai-text`'s fake, when `outline` and then `writePart`
  for each chapter run and the parts are assembled, then `book-model.validate` accepts the content (`HowToBody`), and
  each chapter has its title and, in this order, what you will achieve, what you need, numbered steps (each with its
  text and a description for its optional figure), common mistakes and how to check it worked (feature-05 AC14); the
  Hindi book's running text is in Devanagari.
- [ ] AC2 — Given N = 24, 50 and 300 with no extras and with every extra, when `outline` runs, then it plans its chapters
  and their word targets from page-fit's how-to counts (126 words a laid-out 6×9 page; the extras' pages), aiming at
  N+1, with at most K chapters (plan Risk 5); each `howto-chapter` part carries its target (plan §Type interface).
- [ ] AC3 — Given extras ordered, then each chapter holds exactly the ordered ones in feature-05 AC18's order and AC19's
  numbers, with the MCQ answers and explanations and the QnA model answers kept for the answer key (AC20).
- [ ] AC4 — Given `feedback.targetWords` for a chapter, when `writePart` rewrites it, then its words are counted in code
  (ADR 0004 B3) and the retries of `p6-f03-01` AC4 apply; `sectionsOf('how-to-guide')` returns plan §Type interface's
  order.
- [ ] AC5 — Given the how-to parts' schema, then it goes through `ai-text`'s strict or JSON mode as `p6-f03-01` AC3 built
  it, checked against the full schema, not loosened (`known-issues-adr.md` §ADR 0004 round 1, finding 3); usage is
  recorded by `metering` against `costRef`, no key appears in any output, and the tests run on the fake, no network.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `factory/standards/definition-of-done.md` §Code — an implementation card | the gate |
| `factory/standards/design-principles.md` §Tests first, §Module boundaries, §Determinism over cleverness | rules the code is reviewed against |
| `projects/ebook-generator/plans/feature-05-book-types.md` §Phase table, §Type interface, §Risks row 5 | the outline shape, `partRef`, K |
| `projects/ebook-generator/specs/features/feature-05-book-types.md` §D. How-to / guide, §F. Extras and the answer key | the how-to template |
| `projects/ebook-generator/architecture/book-schema.md` §How to read the schema, §Field trace (rows `HowToBody.chapters`, `Figure.*`, `Extras.*`) | what valid content is |
| `projects/ebook-generator/architecture/book-schema.json` lines 1-936 (`$defs` `HowToBody`, `Figure`, `Extras`) | the schema |
| `projects/ebook-generator/prototypes/page-fit/README.md` §AC1: words per page and pages per extra | the counts the outline plans from |
| `projects/ebook-generator/design/book-themes/how-to-guide/style-spec.md` §Fit rules for the generator | the theme's own fit rules |
| `projects/ebook-generator/adr/0004-text-ai.md` §Decision, §Settings, §The release bar, and what must change to clear it (B2, B3) | routing, retries, length |
| `projects/ebook-generator/architecture/module-map.md` §Modules (rows `book-model`, `writer`) | interfaces |
| `projects/ebook-generator/specs/features/known-issues-f05.md` INDEX only | accounted in the plan |
| `projects/ebook-generator/adr/known-issues-adr.md` §ADR 0004 round 1, findings 2-11, and round 2, findings 2-6 | by the rule (`writer`, `book-model`); AC5 is round 1, finding 3 |
| `projects/ebook-generator/specs/features/known-issues-f05.md` §p5-04-plan-f05-book-types round 1, findings 3-10 | by the rule (tagged `writer`, `book-model`); not fixed by the plan |

Known-issues lists by the rule for `book-model`, `writer` (re-run 2026-12-29): `known-issues-adr.md` §4, and
`known-issues-f03.md` §4, §7, accounted in the plan (`p6-f05-01` carries §7's K).

## Out of scope

- Laying the how-to out → `p6-f05-06`. Its fit loop (beyond ±25% bias) → `p6-f05-08`, `-09`. Picture books → `p6-f05-05`.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high`. Author: `implementer`, Sonnet 5.5 at `medium` (app code, HANDOFF §Decisions 2026-12-27, 2026-12-28).
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-b497c1a2: written by `p5-04-plan-f05-book-types` (plan `plans/feature-05-book-types.md`). Not claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-cf9b085a: claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-cf9b085a: `modules:` gains `ebook-app/test/writer-how-to.test.ts`, the one test file this card creates (module-map §Files no module owns, ADR 0010 Decision 9; as `p6-f05-01` did with `test/writer-case.test.ts`). A new file: no card in `in-progress/` or `review/` holds it or `ebook-app/test` whole (checked). No existing test file is edited. Owner-delegated 2026-12-30: recommended option.
