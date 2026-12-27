---
id: p3-09-theme-reference-case-book.m1-round-1-low
title: "Case-book theme: round-1 Low finding"
phase: 3
agent: ui-designer
reviewer: reviewer-design
status: done
modules: [projects/ebook-generator/design/book-themes/reference-case-book]
depends_on: [p3-09-theme-reference-case-book]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-fad310b9
claimed_at: 2026-12-23T16:23:15+0530
branch: 
created: 2026-12-23
review_round: 1
review_lines: 1
---

# p3-09-theme-reference-case-book.m1-round-1-low — Case-book theme: round-1 Low finding

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

The round-1 review of `p3-09-theme-reference-case-book` raised Medium and Low findings that are not fixed inside the review loop: a 0.3 pt white hairline at the bottom of both covers in the screen PDF. They are quoted verbatim on `board/done/p3-09-theme-reference-case-book.md`.

## Acceptance criteria

- [x] AC1 — Each Medium and Low finding of the card's reviews is closed in the theme's files, re-rendered where it shows in a PDF, and checked on the rendered page.
- [x] AC3 — Round 2's Medium is closed: the print worksheet intro no longer points to a "grey line" now that the example row is black in print (pages 10, 16, 21; source/build.py:263).
- [x] AC2 — The theme's INDEX, style spec and tokens agree with the committed PDFs; line counts exact.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/ui-designer.md` | role |
| `board/done/p3-09-theme-reference-case-book.md` | the findings, verbatim |
| `projects/ebook-generator/design/book-themes/reference-case-book/` | the theme |

## Out of scope

- Changing the theme's look beyond what the findings name.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-design.md`'s checklist on 2026-12-23, 2 items fixed (a cover taller than the page (26 pages) removed; docs out of step with the build).

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-design`
- Round 1: PASS (0 Critical, 0 High, 0 Medium, 1 Low), reviewer-design, 2026-12-23, pinned c635b64
  ```
  VERDICT: PASS
  | # | Severity | Where | Finding |
  |---|---|---|---|
  | 1 | Low | wrap-cover.html:66; style-spec.md:110 | the same 0.24 pt page-box rounding leaves the wrap's bottom edge unpainted, in the outer bleed (pre-existing; trimmed off) |
  Both covers' edges now pure navy; worksheet intro reads "The line in italics is an example."; print interior all black, margins held; line counts exact.
  ```
- Round 2: pending (only after a round-1 FAIL; a fresh reviewer)

## Handoff log

- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: filed from `p3-09-theme-reference-case-book` round 1 (its Medium and Low findings).
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: round 2's Medium added as AC3.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: claimed.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: written by a ui-designer agent, for review. Cover hairline closed by an 841.92 pt page box (observed from Chrome's MediaBox, author's choice); worksheet intro now 'The line in italics is an example.'; build.py OUT path made relative (it had written into the -spec checkout once; restored, -spec verified clean); evidence images regenerated.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 1). for review
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: PASS; finding 1 filed as `p3-09-theme-reference-case-book.m2-wrap-bleed-edge`.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: released to done/. PASS (round 1)
