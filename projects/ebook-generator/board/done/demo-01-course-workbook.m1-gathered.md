---
id: demo-01-course-workbook.m1-gathered
title: "Demo: tokens of in-flight calls, fillOrder and download tests, README and naming leftovers"
phase: 6
agent: implementer
reviewer: reviewer-code
status: done
modules: [ebook-app/demo]
depends_on: []
milestone: side
repo: ebook-app
claimed_by: s-Prashants-MacBook-Pro-54179e75
claimed_at: 2026-12-30T14:59:52+0530
branch: card/demo-01-course-workbook.m1-gathered
created: 2026-12-28
review_round: 2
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

- [x] AC1 — Finding 1 (Medium): when one parallel chapter call fails, the book waits for (or aborts) the calls in flight
  before the record is written and the server frees itself, so every billed call's tokens are in the failed book's record.
  A test shows it with a writer whose first chapter fails while others are still running.
- [x] AC2 — Finding 2 (Medium): tests cover `fillOrder` (tokens summed, cost, provider and model, record kept on failure)
  and the server's ready state and PDF download.
- [x] AC3 — Findings 3, 4 (Low): the README's stale "How far Claude really misses is unknown" line is corrected;
  `ClaudeWriter` and the test fixtures are named for any provider.
- [x] AC4 — Findings 5-7 (Low): a reload during a job finds the job again (or the page says where the PDF is);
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
`demo/` has its own `npm test`: **54 of 54 pass** after the round 1 fix (43 before; +11). Only `demo/` changed; `tsconfig.json` excludes `demo`, so the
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
- Round 1: `reviewer-code`, fresh agent, 2026-12-30. PASS with one Medium, folded in by the coordinator as a recorded exception to rule 6.

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | demo/src/order.js (fillOrder: `deps.config ?? (sampleText ? null : loadAiConfig(DEMO))`, `deps.client ?? ...makeClient(config)`, `deps.writer ?? ...`); demo/src/server.js `createApp({ fill = fillOrder })` | Each dependency in the test seam falls back on its own to the real config, client and writer. The fallback is not guarded. `readEnvFiles` also reads the main checkout's `.env.local` through `git --git-common-dir`, so running from a worktree does not help. No committed test reaches it today. `order.test.js` always passes config, client, writer, render and outDir together. Every `serve()` in `server.test.js` passes an explicit `fill`. | A later test that passes `{ deps: { writer } }` with no `client`, or `deps: { config: null }` to mean sample mode, hits the fallback. `null ?? loadAiConfig` loads the real key and makes paid calls. `serve(t)` with no fill does the same through `createApp`'s default `fillOrder`. This is the way the author's first run made paid calls. The suite does not prevent it, but nothing committed triggers it. |

Notes:
- No-live-call check.
  - I ran the demo suite from a throwaway worktree of fd2ebbd. It has no `.env.local`; the main checkout's is not read, because no test calls `loadAiConfig`.
  - I set `DEEPSEEK_API_KEY=`, `AI_API_KEY=`, `ANTHROPIC_API_KEY=`, `OPENAI_API_KEY=`, `AI_PROVIDER=` and `DEMO_SAMPLE_TEXT=` all empty. The shell wins over the file in `loadAiConfig`, so empty values would also have blocked a key from the file.
  - Result: 52 of 52 pass, 0 fail.
  - `claude.test.js` and `openai-client.test.js` inject a fake `fetch`. `order.test.js` injects config, client, writer, render and outDir. `server.test.js` injects `fill`. I found no path to a live provider in the committed tests, so I did not raise it as High. Finding 1 is the latent trap. Making the seam all-or-nothing would close it: if any dep is given, none falls back to real.
- Test-first and mutation.
  - Git history shows the tests committed (7150afb) before the code (fd2ebbd).
  - I reverted `inParallel` to its previous version in my scratch copy and ran `book.test.js` and `order.test.js`. Both in-flight tests failed ("waits for the calls in flight", "every billed call is in the failed book's record"), so they test the fix. I restored the file and removed the worktree.
  - I did not run 7150afb's `order.test.js` because it would call the real `fillOrder`.
- AC verdicts.
  - AC1 and AC2 are met. The `fillOrder` tests assert tokens summed, cost to 4 places, provider, model, a null cost when no price is set, and the record kept on failure. The server tests assert the ready state and the PDF headers and bytes.
  - AC3 is met: the README line is corrected and `BookWriter` replaces `ClaudeWriter`.
  - AC4 is met. The card allows "or the README states that it may". The README documents the repeated topics, so the deviation is within the card.
  - AC4 reload: `GET /books` returns the latest id and the page follows it on load. A new test covers it.
  - AC4 `parseEnv`: inline `# comment` is dropped; `a#b` and `#` inside quotes are kept.
- Boundary. Only `demo/` changed, which matches `modules: [ebook-app/demo]`. I did not run the app-level `tsc`, `next build` or `npm test`, because `tsconfig.json` excludes `demo`. I did not trial-merge: the branch is based on current origin/master (c969741), so there was nothing to merge.
- Not verified. The README's example of repeated topics ("Opening, middle, close" then "Opening with clarity") comes from a 120-page proof book that I did not re-check. I did not run the headless Chrome reload check, so I did not re-verify the author's claim from it.
````

- Round 2: `reviewer-code`, fresh agent, 2026-12-30. PASS

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Low | demo/src/order.js `fillOrder` (`const given = deps !== undefined`, default `live`) | Calling `fillOrder(order, { id, progress })` with no `deps` still runs the real path, as the production caller and `cli.js` do. A helper that forwards `deps: opts.deps` when `opts.deps` is undefined also lands there. The card's wording is "give every piece, or none", so this is by design, and no committed test does it. | A future test that forgets `deps` entirely, or passes an undefined one, reads the key from `.env.local` and makes paid calls. This is not a path today. Closing it would need the real path split out of `fillOrder`. |

Notes:
- Round 1 Medium 1 is closed.
  - A given `deps` must have all five of config, client, writer, render and outDir. A missing or null piece throws before anything real is read or made. This covers a lone writer, `config: null`, and `deps: null` or `{}`.
  - `createApp` throws unless `fill` is a function. `server.test.js` checks both `createApp()` and `createApp({})`.
  - I replaced `loadAiConfig` and `makeClient` in `src/ai.js` with throwing traps in a scratch worktree. With the traps in, the full demo suite still passed 54 of 54, so no test reaches either. I did not reach `readEnvFiles` or `.env.local` from any test either: `readEnvFiles` is only called from `loadAiConfig`. I restored `ai.js` afterwards.
- Full suite: `cd demo && npm test` on fe0be10 gave 54 of 54 pass, 0 fail, with DEEPSEEK_API_KEY, AI_API_KEY, AI_LIVE, ANTHROPIC_API_KEY, OPENAI_API_KEY, AI_PROVIDER and DEMO_SAMPLE_TEXT emptied. No live AI call was made.
- Entry check: I ran `DEMO_SAMPLE_TEXT=1 PORT=48731 node src/server.js` with every AI key emptied. It printed "Open http://localhost:48731 (sample text, no API calls)". `GET /` returned 200 text/html with the page, and `GET /books` returned 200 `{"id":null}`. SIGTERM stopped it.
  - The `curl` calls hung in this sandbox, so I used node `fetch` for the GETs. I killed the hung curl processes, which I had started.
- AC re-grade:
  - AC1 met. `inParallel` waits for the calls in flight, and the in-flight tests in `book.test.js` and `order.test.js` pass. Round 1 showed by mutation that they fail without the fix.
  - AC2 met. `order.test.js` asserts tokens summed, cost, provider and model, a null cost when no price is set, and the record kept on failure. `server.test.js` covers the ready state and the PDF download.
  - AC3 met: the README line is corrected and `BookWriter` replaces `ClaudeWriter`.
  - AC4 met. The reload test, the `parseEnv` inline-comment test, and the README note on repeated topics (allowed by the card's "or") are all in place. I did not re-run the headless Chrome check.
- Test-first: tests come before code in git (7150afb before fd2ebbd, e29d75c before fe0be10). I did not re-run the revert mutation for the new all-or-nothing tests.
- Boundary: the diff against c969741 touches only `demo/` (13 files), matching `modules: [ebook-app/demo]`. App-level `tsc`, `next build` and `npm test` were not run because `tsconfig.json` excludes `demo`. No trial merge was needed, since the branch is based on the current origin/master (c969741).
- All scratch worktrees and files I made are removed.
````

Closure: Passed. Low 1 to `demo-01-course-workbook.m2-gathered`.

## Handoff log

- 2026-12-28 s-Prashants-MacBook-Pro-312bee73: filed from `demo-01-course-workbook` round 1 findings 1-7.
- 2026-12-30 s-Prashants-MacBook-Pro-54179e75: claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-54179e75: built on app branch `card/demo-01-course-workbook.m1-gathered` (`7150afb` tests, `fd2ebbd` code,
  pushed). Process note: the first run of the new `order.test.js`, before `fillOrder` took `deps`, ran the real `fillOrder` and so
  made 2 small live DeepSeek books (about $0.02 by the records, 10 calls in all) from the key in `.env.local`; I killed it,
  deleted the `out/` files, and ran the suite with the key variables emptied until the seam existed. The final tests make no live call.
  Also: this board checkout had no `core.sshCommand`, so `git pull` failed; I set the same one the main checkout has.
- 2026-12-30 s-Prashants-MacBook-Pro-54179e75: released to review/ (round 1). AC1-AC4 met; 52 of 52 demo tests; branch card/demo-01-course-workbook.m1-gathered fd2ebbd
- 2026-12-30 s-Prashants-MacBook-Pro-54179e75: round 1 Medium 1 folded in (recorded exception to rule 6). Tests first, then code on app branch
  `card/demo-01-course-workbook.m1-gathered`, head `fe0be10` (pushed). `fillOrder`'s `deps` is all or nothing: if `deps` is given, a missing or null
  config, client, writer, render or outDir throws "fillOrder was given deps without ..." and nothing real is read or made; without `deps` it
  runs as before (the third argument `live` holds the real `loadAiConfig` and `makeClient`, so a test can prove they are not called).
  `createApp` throws unless it is given a `fill` function; the demo passes `fillOrder` explicitly. New tests: "deps given in part is refused ...
  nothing real is read or made" (6 partial cases, spies on `loadAiConfig` and `makeClient`, no file written) and "a server made with no fill is
  refused". `demo/` `npm test`: 54 of 54, run with DEEPSEEK_API_KEY, AI_API_KEY, AI_LIVE, ANTHROPIC_API_KEY and OPENAI_API_KEY emptied.
  No test calls `loadAiConfig`, so the main checkout's `.env.local` is never reached (it cannot be hidden from a worktree, as it is read
  through the git common dir). `pre-review.sh`: all 5 PASS. Back for round 2 with a fresh reviewer.
- 2026-12-30 s-Prashants-MacBook-Pro-54179e75: round 2 PASS and its verdict recorded; `.m2-gathered` seeded (Low 1). **Not merged, not in done/.**
  `merge-card.sh` (`FACTORY_MERGE_INSTALL='npm ci --offline'`, AI keys emptied) ran the app's `npm test` in its own worktree and the suite did
  not finish: the machine's load average was 500 to 1000 with about 24 other `node --test` runs, so many tests timed out at 90 to 120 s
  (the dev-server AGENTS.md test, ai-text-metering, pay, billing and others, which cascaded), and the explore test then hung at 0% CPU
  for 13 min, and another hung after it. I stopped the run with SIGTERM, nothing was pushed to app master, and I removed the throwaway
  merge worktree. `fe0be10` changes only `demo/`, which `tsconfig.json` and the app's `npm test` do not read. Retry
  `factory/scripts/merge-card.sh demo-01-course-workbook.m1-gathered` when the load is down, then Closure, `release.sh ... done`, `cleanup.sh --card ... --apply`.
- 2026-12-30 coordinator: merge suite is the demo's own (diff is demo/ only; app suite does not read it).
- 2026-12-30 s-Prashants-MacBook-Pro-54179e75: released to done/. round 2 PASS; Low 1 to .m2-gathered
