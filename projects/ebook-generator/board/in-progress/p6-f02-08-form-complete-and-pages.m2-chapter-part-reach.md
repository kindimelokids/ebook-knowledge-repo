---
id: p6-f02-08-form-complete-and-pages.m2-chapter-part-reach
title: "Rendered words: the order.part.chapter reach check is met trivially by another sentence"
phase: 6
agent: implementer
reviewer: reviewer-code
status: in-progress
modules: [ebook-app/test/rendered-words.test.ts, ebook-app/test/helpers/conditionals.ts]
depends_on: [p6-f02-08-form-complete-and-pages.m1-gathered]
repo: ebook-app
claimed_by: s-Prashants-MacBook-Pro-7bb55926
claimed_at: 2026-12-30T23:20:39+0530
branch: card/p6-f02-08-form-complete-and-pages.m2-chapter-part-reach
created: 2026-12-30
milestone: side
---

# p6-f02-08-form-complete-and-pages.m2-chapter-part-reach — The `order.part.chapter` reach check is met trivially

Implementer effort: Sonnet medium. Reviewer: reviewer-code, Opus medium.

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Source: review of `p6-f02-08-form-complete-and-pages.m1-gathered` round 1, 2026-12-30, Low (a pre-existing weakness, not caused by that card), verbatim
from the reviewer: "`order.part.chapter`'s reach check is met trivially by "हर अध्याय में…" (possible Low follow-up)."

`order.part.chapter` is "अध्याय {n}" in Hindi. Its only fixed part is the word "अध्याय". The AC15 reach check in `test/rendered-words.test.ts`
("every conditional that draws words is reached") accepts any reading that holds that word, and a sentence such as "हर अध्याय में ..." on the
order's page holds it whether or not the part of a failed order is ever drawn. Concrete failure: a mutant that stops drawing the part
(`order.failed.part`'s "कहाँ: {part}।" with a chapter number) still passes AC15 for `order.part.chapter`.

## Acceptance criteria

- [ ] AC1 — The reach check for `order.part.chapter` is met only by a reading that shows the part as `order.failed.part` draws it (a chapter
  number after "अध्याय", under "कहाँ:"), not by the word alone. The way is the one `READS_AS_ALWAYS_DRAWN` in `test/helpers/conditionals.ts` took for
  `form.error.pages.min`, or a stricter pattern for the key; any keys of `KNOWN` whose only fixed part is one short common word get the same.
- [ ] AC2 — A mutant that removes the part from the failed order's page (`order-screen.tsx`, local only, restored) fails AC15; recorded on the card.

## Files to load

| Path | Why |
|---|---|
| `ebook-app/test/rendered-words.test.ts`, `ebook-app/test/helpers/conditionals.ts` | the check and the list |
| `board/done/p6-f02-08-form-complete-and-pages.m1-gathered.md` (or `review/`) | §Review round 1, the note |

## Out of scope

- `src/`, `test/helpers/explore.ts`: a change there is a re-cut.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`
- Round 1: pending

## Handoff log

- 2026-12-30 implementer: filed from the round 1 note of `p6-f02-08-form-complete-and-pages.m1-gathered` (coordinator instruction), a Low.
- 2026-12-30 s-Prashants-MacBook-Pro-7bb55926: claimed.
