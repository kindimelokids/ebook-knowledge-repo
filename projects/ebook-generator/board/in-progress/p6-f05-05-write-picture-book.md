---
id: p6-f05-05-write-picture-book
title: "Write a children's picture book as valid content: titled parts, 1 to 3 sentences a page, its extras once at the end"
phase: 6
agent: implementer
reviewer: reviewer-code
status: in-progress
modules: [ebook-app/src/modules/book-model, ebook-app/src/modules/writer, ebook-app/test/writer-picture.test.ts]
depends_on: [p6-f05-03-write-how-to-book]
milestone: B
repo: ebook-app
claimed_by: s-Prashants-MacBook-Pro-cf9b085a
claimed_at: 2026-12-31T02:22:01+0530
branch: card/p6-f05-05-write-picture-book
created: 2026-12-29
---

# p6-f05-05-write-picture-book — Write a children's picture book as valid content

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

From a picture-book profile (English or Hindi, N pages, tier, reader level child by default, extras without the
checklist), `writer.outline(spec)` and `writer.writePart(spec, partRef, feedback?)` produce content valid against
schema 1.1's `PictureBody`: short titled parts, each content page 1 to 3 short sentences with a description of its one
picture, and, only when extras are ordered, one "Let's talk and play" section after the last part. It adds the picture
type to `book-model` (`sectionsOf`) and `writer`. A surface split (`task-sizing.md` §Splitting, 3), verified at
`writer`'s interface; `p6-f05-09` calls it in an attempt.

## Why these dependencies

`p6-f05-03-write-how-to-book` is the card before this one on `book-model` and `writer`.

## Acceptance criteria

- [ ] AC1 — Given a picture-book profile in English and one in Hindi and `ai-text`'s fake, when `outline` and then
  `writePart` for each part (and "Let's talk and play") run and are assembled, then `book-model.validate` accepts the
  content (`PictureBody`), each part has its title and pages, each page 1 to 3 sentences (counted in code; a page of 4
  is refused and asked again within `p6-f03-01` AC4's retries) and a picture description, and the Hindi book's text is
  in Devanagari (feature-05 AC15).
- [ ] AC2 — Given N = 24, 50 and 300, with and without extras, when `outline` runs, then it plans its story pages as the
  pages left after the front matter, "Let's talk and play" and the answer key (page-fit's counts), aiming at N+1, in
  parts of about 4 pages; the chapter cap K does not apply to parts (plan Risk 5; `known-issues-f03.md`
  §p5-02…f1-image-count-per-chapter round 2, finding 2); and `writePart(spec, {kind: 'story-part', part, pages})` returns
  exactly `pages` pages (plan §Type interface).
- [ ] AC3 — Given extras ordered, then `letsTalkAndPlay` holds them once for the whole book in feature-05 AC19's numbers
  and AC18's order, never the checklist, with the MCQ answers and QnA model answers kept for the answer key; given
  none, it is null; no extras sit between parts (AC16, AC17; SIGN-OFF X8, `known-issues-f05.md` m1).
- [ ] AC4 — Given the default reader level, then the content is written for a child (R25) unless the profile names
  another level; `sectionsOf('picture-book')` returns plan §Type interface's order.
- [ ] AC5 — Given the picture parts' schema, then it goes through `ai-text`'s strict or JSON mode as `p6-f03-01` AC3
  built it, checked against the full schema, not loosened (`known-issues-adr.md` §ADR 0004 round 1, finding 3); usage is
  recorded by `metering` against `costRef`, no key appears in any output, and the tests run on the fake, no network.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `factory/standards/definition-of-done.md` §Code — an implementation card | the gate |
| `factory/standards/design-principles.md` §Tests first, §Module boundaries, §Determinism over cleverness | rules the code is reviewed against |
| `projects/ebook-generator/plans/feature-05-book-types.md` §Phase table, §Type interface, §Risks rows 5, 6 | the outline shape, `partRef`, K |
| `projects/ebook-generator/specs/features/feature-05-book-types.md` §Terms used here (Content page), §E. Children's picture book, §F. Extras and the answer key | the picture template |
| `projects/ebook-generator/architecture/book-schema.md` §How to read the schema, §Field trace (rows `PictureBody.parts`, `PictureBody.letsTalkAndPlay`, `Extras.*`) | what valid content is |
| `projects/ebook-generator/architecture/book-schema.json` lines 1-1395, the whole schema 2.0 (`$defs` `PictureBody`, `Extras`, `Worksheet`, `WorksheetTask`, `Profile`, and the root rules `CourseIntrosFrom11` and `WorksheetTasksFrom20`, :1371: a 2.0 Let's talk and play worksheet holds `tasks`, never `items`); samples after | the schema |
| `projects/ebook-generator/prototypes/page-fit/README.md` §AC1: words per page and pages per extra | story lines and pages per extra |
| `projects/ebook-generator/design/book-themes/picture-book/STYLE.md` §Story page, §Validator and spec checks | the page's limits |
| `projects/ebook-generator/adr/0004-text-ai.md` §Decision, §Settings, §The release bar, and what must change to clear it (B2, B3) | routing, retries, length |
| `projects/ebook-generator/architecture/module-map.md` §Modules (rows `book-model`, `writer`) | interfaces |
| `projects/ebook-generator/specs/features/known-issues-f05.md` §Medium (m1, m9) | picture extras once; T for a type with no optional place |
| `projects/ebook-generator/adr/known-issues-adr.md` §ADR 0004 round 1, findings 2-11, and round 2, findings 2-6 | by the rule (`writer`, `book-model`) |
| `projects/ebook-generator/specs/features/known-issues-f03.md` §p5-02-plan-f03-generation.f1-image-count-per-chapter round 2, findings 1-3 | by the rule (`writer`); AC2 is finding 2 |
| `projects/ebook-generator/specs/features/known-issues-f05.md` §p5-04-plan-f05-book-types round 1, findings 3-10 | by the rule (tagged `writer`, `book-model`); not fixed by the plan |

Known-issues lists by the rule for `book-model`, `writer` (re-run 2026-12-29): `known-issues-adr.md` §4,
`known-issues-f03.md` §4 (accounted in the plan) and §7.

## Out of scope

- Laying the picture book out → `p6-f05-07`. Its whole-page fit and pictures → `p6-f05-09`. The sentence-count check in
  the validator (feature-04 AC14) → `p5-03`'s cards. Urdu → feature 12's later launch.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high`. Author: `implementer`, Sonnet 5.5 at `medium` (app code, HANDOFF §Decisions 2026-12-27, 2026-12-28).
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-b497c1a2: written by `p5-04-plan-f05-book-types` (plan `plans/feature-05-book-types.md`). Not claimed.
- 2026-12-31 s-Prashants-MacBook-Pro-cf9b085a: claimed.
- 2026-12-31 s-Prashants-MacBook-Pro-cf9b085a: `modules:` gains `ebook-app/test/writer-picture.test.ts`, the one test file this card creates (module-map §Files no module owns, ADR 0010 Decision 9; as `p6-f05-01` and `p6-f05-03` did). A new file: no card in `in-progress/` or `review/` holds it or `ebook-app/test` whole (checked). No existing test file is edited. Owner-delegated 2026-12-30: recommended option.
