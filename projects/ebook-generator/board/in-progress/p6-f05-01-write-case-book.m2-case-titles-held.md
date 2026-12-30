---
id: p6-f05-01-write-case-book.m2-case-titles-held
title: "A rewritten case can take a new title, and one more case is checked against the outline's titles, not the written ones"
phase: 6
agent: implementer
reviewer: reviewer-code
status: in-progress
modules: [ebook-app/src/modules/writer, ebook-app/test/writer-case.test.ts]
depends_on: [p6-f05-01-write-case-book]
repo: ebook-app
claimed_by: s-Prashants-MacBook-Pro-cf9b085a
claimed_at: 2026-12-31T00:22:22+0530
branch: card/p6-f05-01-write-case-book.m2-case-titles-held
created: 2026-12-30
milestone: B
---

# p6-f05-01-write-case-book.m2-case-titles-held — A rewritten case can take a new title, and one more case is checked against the outline's titles, not the written ones

Implementer effort: Sonnet medium. Reviewer: reviewer-code, Opus high.

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Source: review of `p6-f05-01-write-case-book` round 1, 2026-12-30, Medium 2, verbatim from the reviewer:

| 2 | Medium | src/modules/writer/index.ts:157-160, 168-170 | When an existing case is rewritten, the writer only refuses a title that belongs to another case in the outline. It does not hold the case to its own title. "One more case" is also checked against the outline's titles, not the titles actually written. | Outline [Case 1.1, Case 1.2]. The model retitles case 0 as "Zebra", which is accepted. Then `{kind:'case', chapter:0, case:2}` returns "Zebra", also accepted. The book now has two cases with the same title, against AC2's "not used elsewhere in the book", unless generation passes the written titles back in `spec.outline`. |

## Acceptance criteria

- [ ] AC1 — Given an existing case (`case` below the chapter's case count), when `writePart` writes it, then the case comes back with its own title from the outline; an answer with another title is refused and asked again, or set to the outline's title (the card says which, and why).
- [ ] AC2 — Given one more case (`case` equal to the chapter's case count), when it is written, then its title is checked against every title actually written in the book, not only the outline's; the reviewer's sequence (outline [Case 1.1, Case 1.2], case 0 answered "Zebra", then one more case answered "Zebra") ends with no two cases sharing a title, in a test in `test/writer-case.test.ts`.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `ebook-app/src/modules/writer/index.ts` `writeCase` | the title checks |
| `projects/ebook-generator/plans/feature-05-book-types.md` §Type interface | the `partRef` rule |
| `ebook-app/test/writer-case.test.ts` | the case writer's tests, where this card's go |
| `board/done/p6-f05-01-write-case-book.md` | §Review round 1, the finding; §Handoff log, the choices |

## Out of scope

- Where generation keeps the written titles (`p6-f05-09`): if AC2 needs `spec` to carry them, the card names the shape for `p6-f05-09`, and changes no `generation` code.
- Any module but `writer`: a change there is a re-cut.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`
- Round 1: pending

## Handoff log

- 2026-12-30 s-Prashants-MacBook-Pro-cf9b085a: filed from Medium 2 of `p6-f05-01-write-case-book` round 1 (coordinator instruction; rule 6 follow-up card).
- 2026-12-31 s-Prashants-MacBook-Pro-cf9b085a: claimed.
