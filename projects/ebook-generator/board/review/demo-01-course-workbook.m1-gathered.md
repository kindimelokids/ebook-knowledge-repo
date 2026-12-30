---
id: demo-01-course-workbook.m1-gathered
title: "Demo: tokens of in-flight calls, fillOrder and download tests, README and naming leftovers"
phase: 6
agent: implementer
reviewer: reviewer-code
status: review
modules: [ebook-app/demo]
depends_on: []
milestone: side
repo: ebook-app
claimed_by: s-Prashants-MacBook-Pro-54179e75
claimed_at: 2026-12-30T14:59:52+0530
branch: card/demo-01-course-workbook.m1-gathered
created: 2026-12-28
review_round: 1
review_lines: 1
---

# demo-01-course-workbook.m1-gathered — Demo: tokens of in-flight calls, fillOrder and download tests, README and naming leftovers

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Gathered per speed-up (b). Source: `demo-01-course-workbook` round 1 (PASS), findings 1-7, verbatim on its done card.
Run only if the demo is used past 31 Dec; nothing else waits for it.

## Acceptance criteria

- [ ] AC1 — Finding 1 (Medium): when one parallel chapter call fails, the book waits for (or aborts) the calls in flight
  before the record is written and the server frees itself, so every billed call's tokens are in the failed book's record.
  A test shows it with a writer whose first chapter fails while others are still running.
- [ ] AC2 — Finding 2 (Medium): tests cover `fillOrder` (tokens summed, cost, provider and model, record kept on failure)
  and the server's ready state and PDF download.
- [ ] AC3 — Findings 3, 4 (Low): the README's stale "How far Claude really misses is unknown" line is corrected;
  `ClaudeWriter` and the test fixtures are named for any provider.
- [ ] AC4 — Findings 5-7 (Low): a reload during a job finds the job again (or the page says where the PDF is);
  `parseEnv` drops an inline ` # comment`; growing a chapter does not repeat its own section topics (or the README
  states that it may).

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `board/done/demo-01-course-workbook.md` | §Review: the seven findings |
| `ebook-app/demo/README.md` | what the demo does |

## Out of scope

- The 120-page overshoot itself: the owner kept it as is on 2026-12-28.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist (implementation card) on 2026-12-30, 1 item fixed
  (README sentence about the reload and the repeat-topics note added so the README matches the behaviour).

App branch `card/demo-01-course-workbook.m1-gathered`, tests-first commit `7150afb` (9 new tests failing), code `fd2ebbd`.
`demo/` has its own `npm test`: **52 of 52 pass** (43 before; +9). Only `demo/` changed; `tsconfig.json` excludes `demo`, so the
app's `tsc`, `next build` and `npm test` do not see it (not re-run). `pre-review.sh`: all 5 checks PASS.
No live AI call in any test (every one takes a fake client, writer and render). The page check below used
`DEMO_SAMPLE_TEXT=1`, no key.

| AC | Evidence | Met? |
|---|---|---|
| AC1 | `demo/src/book.js` `inParallel` waits for the calls in flight, then throws the first error. `test/book.test.js` "when one chapter fails, the book waits..." (writer whose chapter 1 fails at 1 ms while chapters 2-4 take 40 ms: none still running when `makeBook` rejects, chapters 5-8 never started). `test/order.test.js` "when a chapter fails while others run, every billed call is in the failed book's record" (5 calls billed, 5 in the record, tokens summed) | Yes |
| AC2 | `test/order.test.js`: tokens summed, cost to 4 places, provider, model (finished book); price not set gives `costUsd: null`; failed book keeps its record with the error and tokens. `test/server.test.js`: ready state fields, PDF download (status, content type, file name, bytes), no PDF before ready. `fillOrder` takes `deps` for this | Yes |
| AC3 | `demo/README.md` "How far a real writer misses" replaces the stale line; `ClaudeWriter` is `BookWriter` (`src/writer.js`, `src/order.js`, `test/writer.test.js`); `test/server.test.js` fixture error no longer says Claude; `src/sample-writer.js` header | Yes |
| AC4 | Reload: `GET /books` returns the latest id (`test/server.test.js` "the page can find the latest book again"); `public/index.html` follows it on load. Checked with headless Chrome against the sample-text server: reload mid-job shows the working section and its step, reload after the job shows the ready section and the PDF link. `parseEnv`: `test/ai-config.test.js` "an inline comment is not part of the value" (`KEY=v # c`, quoted values with `#`, `a#b` kept). Repeated section topics: README states that it may happen (not fixed; no live call to check a prompt change) | Yes (repeat-topics by the README option) |

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-code`
- Round 1: pending

## Handoff log

- 2026-12-28 s-Prashants-MacBook-Pro-312bee73: filed from `demo-01-course-workbook` round 1 findings 1-7.
- 2026-12-30 s-Prashants-MacBook-Pro-54179e75: claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-54179e75: built on app branch `card/demo-01-course-workbook.m1-gathered` (`7150afb` tests, `fd2ebbd` code,
  pushed). Process note: the first run of the new `order.test.js`, before `fillOrder` took `deps`, ran the real `fillOrder` and so
  made 2 small live DeepSeek books (about $0.02 by the records, 10 calls in all) from the key in `.env.local`; I killed it,
  deleted the `out/` files, and ran the suite with the key variables emptied until the seam existed. The final tests make no live call.
  Also: this board checkout had no `core.sshCommand`, so `git pull` failed; I set the same one the main checkout has.
- 2026-12-30 s-Prashants-MacBook-Pro-54179e75: released to review/ (round 1). AC1-AC4 met; 52 of 52 demo tests; branch card/demo-01-course-workbook.m1-gathered fd2ebbd
