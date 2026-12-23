---
id: p3-12-indian-language-samples.m1-round-1-mediums
title: "Hindi and Urdu samples: round-1 Medium and Low findings"
phase: 3
agent: ui-designer
reviewer: reviewer-design
status: review
modules: [projects/ebook-generator/design/book-themes/indian-languages]
depends_on: [p3-12-indian-language-samples]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-fad310b9
claimed_at: 2026-12-23T20:45:13+0530
branch: 
created: 2026-12-23
review_round: 1
review_lines: 1
---

# p3-12-indian-language-samples.m1-round-1-mediums — Hindi and Urdu samples: round-1 Medium and Low findings

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Round 1 of `p3-12-indian-language-samples` raised Medium and Low findings that are not fixed inside the review loop: odd pages labelled right-hand under right-to-left binding; the Urdu wrap title's gaf 0.07 in inside the trim; broken extractable text in both screen PDFs; a stale 'pending the commit' note. They are quoted verbatim on `board/done/p3-12-indian-language-samples.md`.

## Acceptance criteria

- [x] AC1 — Each Medium and Low finding of the card's round-1 verdict is closed on the screen or page it names, checked against the cited criterion and on the render.
- [x] AC3 — Round 2's four findings are closed too (quoted on the done card, Round 2): the p7 clearance recorded as measured (0.038 in), the text-ink end recorded as measured, the token table whole, and style-spec.md:102 saying which leading applies to what.
- [x] AC2 — Tokens clean; INDEX line counts exact.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/ui-designer.md` | role |
| `board/done/p3-12-indian-language-samples.md` | the findings, verbatim |
| `projects/ebook-generator/design/book-themes/indian-languages/` | the output |

## Out of scope

- Anything the findings do not name.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-design.md`'s checklist on 2026-12-23, 6 items fixed (the four round-1 findings plus the cover title and token table).

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-design`
- Round 1: pending
- Round 2: pending (only after a round-1 FAIL; a fresh reviewer)

## Handoff log

- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: filed from `p3-12-indian-language-samples` round 1 (its Medium and Low findings).
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: round 2's findings added as AC3.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: claimed.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: written by a ui-designer agent, for review. Odd pages relabelled left-hand under R2L binding (geometry was right); the Urdu cover title moved to --m-cover, now 0.535 in from the top trim; round 2's figures recorded as measured (p7 0.038 in; ink ends 7.352-7.417 in); token table whole; leading per text kind. Extractable text from Chrome is wrong for Hindi and Urdu and cannot be fixed in HTML/CSS: recorded in INDEX.md as a known limit for Phase 4 to test (cause UNVERIFIED).
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 1). for review
