---
id: demo-01-course-workbook
title: "31 Dec demo: topic in, Course workbook PDF out, locally"
phase: 6
agent: implementer
reviewer: reviewer-code
status: review
modules: [ebook-app/demo]
depends_on: []
repo: both
severity: High
source: owner decision 2026-12-27 (HANDOFF §Decisions, "Narrow Dec 31 demo")
created: 2026-12-27
review_round: 1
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

- [x] AC1 — **Text:** from a topic and a page count N (24, 60 or 120), the app asks Claude Sonnet 5.5 for an outline,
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
- [x] AC4 — **Proof:** three demo books are made on this machine, one each at 24, 60 and 120 pages, on three topics.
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

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist (implementation card) on 2026-12-28, 0 items fixed.
  Full suite: 43 of 43 pass (`cd demo && npm test`). `npm run calibrate 2` re-run: 30 of 30, as the README states.
  Diff `master..card/demo-01-course-workbook` touches only `demo/`; no dependency added; no TODO, `.only` or skip.
  Tests before code: `33ba413` (failing tests) precedes `787d1f5`; the provider change (`1fb3160`) had its 4 new test
  files fail first (module not found, then 1 fail), see the handoff log. Tests are named after behaviour, not after AC
  numbers (author's style from round 0); the table below maps them.

| AC | Evidence (file:line or command) | Met? |
|---|---|---|
| AC1 | Owner changed the model 2026-12-28 (HANDOFF §Decisions; README "Where this differs"): DeepSeek `deepseek-flash` by default, Sonnet 5.5 with `AI_PROVIDER=anthropic`. Outline then chapters: `src/writer.js`. Key from `.env.local`: `src/ai-config.js:36`; never in an error: `src/openai-client.js:76`, `test/openai-client.test.js:54`, `test/claude.test.js:38`; `.env*.local` git-ignored (`ebook-app/.gitignore:12`). Tokens per call: `src/openai-client.js:44`, `src/claude.js:31`, kept in `out/<id>.json` (`src/order.js:42-43`). Cost of each book: `demo/README.md:72-81`. Words: 400 a page measured here, not 177.5 (handoff log 2026-12-27) | Yes, with the owner's model change |
| AC2 | Headless Chrome `src/pdf.js:23`; theme `demo/theme/course.css`; at most 2 fit renders plus 1 contents render (`src/book.js`). Proof: 24 met, 60 met (62), **120 missed (125)**, reported in the record, on the page, CLI exit 2, and `demo/README.md:81` | **2 of 3 in range**; the miss is reported. Owner kept it as is, 2026-12-28 |
| AC3 | `npm run demo`, http://localhost:4310; states in `public/index.html`; `test/server.test.js` | Yes (round 0) |
| AC4 | Three books on this Mac, 2026-12-28: `demo/README.md:72-81` (time, pages vs N, tokens, cost); PDFs in git-ignored `demo/out/`; budget and page-check tests `test/budget.test.js:7-18` | Yes |
| AC5 | Everything under `ebook-app/demo/`, branch `card/demo-01-course-workbook`, worktree `ebook-app-wt/demo-01-course-workbook`; README line 3 marks it a demo | Yes |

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
- 2026-12-28 s-Prashants-MacBook-Pro-312bee73: owner has no Anthropic API budget; chose DeepSeek for now, any provider by setting
  (HANDOFF §Decisions). App `1fb3160`: `src/ai-config.js`, `src/ai.js`, `src/openai-client.js`, `src/schema-check.js`, 4 test files
  written first (failed: modules missing), then the code; 43 of 43 pass. Proof books with DeepSeek (`12a8379`): 24 met, 60 met at 62,
  **120 missed at 125** (first draft short, the growth correction overshoots). Owner: keep as is. Pre-flight done; to review.
- 2026-12-28 s-Prashants-MacBook-Pro-312bee73: released to review/ (round 1). Pre-flight done; AC1, AC3-AC5 met, AC2 2 of 3 (120 at 125, owner kept as is). Next: reviewer-code round 1.
