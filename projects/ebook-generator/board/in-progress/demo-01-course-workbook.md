---
id: demo-01-course-workbook
title: "31 Dec demo: topic in, Course workbook PDF out, locally"
phase: 6
agent: implementer
reviewer: reviewer-code
status: in-progress
modules: [ebook-app/demo]
depends_on: []
repo: both
severity: High
source: owner decision 2026-12-27 (HANDOFF §Decisions, "Narrow Dec 31 demo")
created: 2026-12-27
review_round: 0
review_lines: 1
claimed_by: s-Prashants-MacBook-Pro-312bee73
claimed_at: 2026-12-28T22:29:27+0530
branch: card/demo-01-course-workbook
---

# demo-01-course-workbook — 31 Dec demo: topic in, Course workbook PDF out, locally

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

By 31 Dec 2026 the owner can open a local page on this Mac, type a topic, pick a page count, and download a Course
workbook PDF written by Claude Sonnet 5.5. The PDF should be close to the ordered page count. This is a narrow
demo the owner chose ahead of the full process. It does not replace any spec'd feature, and no production card
builds on it without its own review.

## Acceptance criteria

- [ ] AC1 — **Text:** from a topic and a page count N (24, 60 or 120), the app asks Claude Sonnet 5.5 for an outline,
  then the chapters, through the Anthropic API. It reads the key from `ebook-app/.env.local`, which is git-ignored,
  and never logs or commits the key. Words are budgeted from `p4-03`'s measured 177.5 body words per page for the
  Course workbook (`prototypes/page-fit/README.md` §Q1). Every call's tokens are recorded, and the README states the
  measured cost of each demo book.
- [ ] AC2 — **PDF:** the book renders with the Course workbook theme (`p4-03`'s `templates/course.css`, Phase 3 theme) in
  headless Chrome, which is already installed and ranked second in `p4-04`; Typst would need an install. Running heads,
  folios and the contents page are included. Using `p4-03`'s fit loop (at most 2 renders), the page count lands in N to
  N+2 (SPEC N3). A miss is reported, never hidden.
- [x] AC3 — **Page:** `npm run demo` (or one stated command) starts a local web page. It has a topic field, a page-count
  choice, a progress state while the book is written and rendered, an error state that shows what failed (missing
  key, API error, render error), and a download link when the PDF is ready.
- [ ] AC4 — **Proof:** three demo books are made on this machine, one each at 24, 60 and 120 pages, on three topics.
  For each, the README records the time taken, the page count against N, the tokens and the cost. The PDFs are not
  committed. A few unit tests cover the word budget and page-count check.
- [x] AC5 — Lives under `ebook-app/demo/` on branch `card/demo-01-course-workbook` in its own worktree
  (`factory/scripts/worktree.sh`). It is marked as a demo in its README, and it touches no other module.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `projects/ebook-generator/prototypes/page-fit/README.md` | §Q1, §Q2: words per page, the fit loop |
| `projects/ebook-generator/prototypes/page-fit/templates/course.css` | the theme |
| `projects/ebook-generator/prototypes/page-fit/fit_prototype.py` | page assembly and fit loop to port (`grep -n "def "` first) |
| `projects/ebook-generator/prototypes/renderer-bench/README.md` | §Answers: Chrome's measured run |

## Out of scope

- Sign-in, payments, refunds, deletion, the editor, admin, other book types, images, Hindi/Urdu, Vercel, the ₹20
  cost target. All of these stay with the spec'd process.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-code` (one round planned; Opus `high`)
- Round 1: pending

## Handoff log

- 2026-12-27 s-Prashants-MacBook-Pro-312bee73: filed on the owner's choices of 2026-12-27: narrow demo by 31 Dec,
  Course workbook, Sonnet 5.5, local on this Mac, staying on Pro. Waits for the owner to put an Anthropic API key with
  a spending cap in `ebook-app/.env.local` (as `ANTHROPIC_API_KEY`). Runs first after the weekly reset on 2026-12-29.
  `p0f-54` and `p0f-55` wait until after it.
- 2026-12-27 s-Ashishs-MacBook-Air-bc642d6c: claimed.
- 2026-12-27 s-Ashishs-MacBook-Air-bc642d6c: built on app branch `card/demo-01-course-workbook` (`d606103`, pushed): AC3 and AC5 done,
  26 unit tests pass, checked in the browser with sample text. **Not met yet:** AC1, AC2 and AC4 wait for the owner's API key;
  no real API call has been made. With sample text 30 of 30 books landed in N to N+2 (`demo/README.md`).
  **This card's sources were wrong:** 177.5 words a page, `fit_prototype.py` and `templates/course.css` exist only on `bench/deepseek-p4-03`,
  which failed its review. The demo uses the reviewed `p4-03…m2` loop, the Phase 3 `theme.css` and its own measured 400 words a page.
  AC2 reading for the reviewer: at most 2 fit renders, plus 1 that prints the contents page numbers.
  Next: key in `ebook-app/.env.local`, run the three proof books, fill the README table, pre-flight, release to review.
- 2026-12-28 s-Prashants-MacBook-Pro-312bee73: STALE CLAIM BROKEN by s-Prashants-MacBook-Pro-312bee73 (was 's-Ashishs-MacBook-Air-bc642d6c'). Owner asked this checkout to take the card on 2026-12-28; claim from s-Ashishs-MacBook-Air-bc642d6c passed 24h. Its work is pushed on card/demo-01-course-workbook and continues here.
- 2026-12-28 s-Prashants-MacBook-Pro-312bee73: claimed.
