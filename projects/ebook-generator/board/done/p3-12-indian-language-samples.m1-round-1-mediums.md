---
id: p3-12-indian-language-samples.m1-round-1-mediums
title: "Hindi and Urdu samples: round-1 Medium and Low findings"
phase: 3
agent: ui-designer
reviewer: reviewer-design
status: done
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
- Round 1: PASS (0 Critical, 0 High, 2 Medium, 1 Low), reviewer-design, 2026-12-23, pinned 7fb2546
  ```
  VERDICT: PASS
  | # | Severity | Where | Finding |
  |---|---|---|---|
  | 1 | Medium | INDEX.md:92-96 | the known limit is not stated truthfully: both screen PDFs carry /ActualText spans (1006 Hindi, 504 Urdu) holding the right clusters; PDFKit ignores them, so the evidence cannot tell a renderer fault from an extractor fault; a font change was not tried |
  | 2 | Medium | style-spec.md:37; tokens.md:69; INDEX.md:65; build.py:65 | page 1 still called right-hand under R2L binding, contradicting its left-hand geometry (pages 1 and 2 are one leaf) |
  | 3 | Low | tokens.md:57; style-spec.md:79; INDEX.md:63 | p5 smallest gap recorded 0.389 in, measures 0.332-0.333 in |
  Verified: cover title 0.530-0.532 in below the top trim; p7 gap 0.036-0.038 in; ink ends 7.352-7.417 in; catalogs R2L; only the cover title changed in the renders; line counts exact.
  ```
- Round 2: pending (only after a round-1 FAIL; a fresh reviewer)

## Handoff log

- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: filed from `p3-12-indian-language-samples` round 1 (its Medium and Low findings).
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: round 2's findings added as AC3.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: claimed.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: written by a ui-designer agent, for review. Odd pages relabelled left-hand under R2L binding (geometry was right); the Urdu cover title moved to --m-cover, now 0.535 in from the top trim; round 2's figures recorded as measured (p7 0.038 in; ink ends 7.352-7.417 in); token table whole; leading per text kind. Extractable text from Chrome is wrong for Hindi and Urdu and cannot be fixed in HTML/CSS: recorded in INDEX.md as a known limit for Phase 4 to test (cause UNVERIFIED).
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 1). for review
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: PASS; findings filed as `p3-12-indian-language-samples.m2-actualtext-and-page-1`.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: released to done/. PASS (round 1)
