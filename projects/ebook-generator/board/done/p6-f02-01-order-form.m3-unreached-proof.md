---
id: p6-f02-01-order-form.m3-unreached-proof
title: "Rendered check: an unreached conditional names a test that reads its words, and the draws cache survives mutual recursion"
phase: 6
agent: implementer
reviewer: reviewer-code
status: done
modules: [ebook-app/test/helpers/conditionals.ts, ebook-app/test/conditionals.test.ts, ebook-app/src/modules/orders/conditionals.known.ts]
depends_on: [p6-f02-01-order-form.m2-gathered]
milestone: side
repo: ebook-app
claimed_by: s-Prashants-MacBook-Pro-999d211c
claimed_at: 2026-12-31T02:44:57+0530
branch: card/p6-f02-01-order-form.m3-unreached-proof
created: 2026-12-31
review_round: 1
review_lines: 1
---

# p6-f02-01-order-form.m3-unreached-proof — An unreached conditional's reason is proof, and the draws cache is sound

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Gathered from `p6-f02-01-order-form.m2-gathered` (PASS, round 1, 2026-12-31): its findings 1 (Medium) and 2 (Low), copied word for
word below. An `unreached` entry must carry a proof, not only a sentence, so it cannot silence a conditional the way R2-2 could; and
`draws` must not keep a wrong `false` for a function visited in the middle of a cycle.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | test/helpers/conditionals.ts:24, 402-404; test/rendered-words.test.ts:172, 210-212; test/conditionals.test.ts:140 | The `unreached` mark brings back the hole that R2-2 / AC2 was meant to close ("a listed conditional is proved reached"). An entry with `unreached` is dropped from the must-be-seen check. The only guard is that the reason is at least 40 characters long. Nothing checks that the test the reason names exists, or that it reads the words on a page. The card's own test at :140 accepts a reason that cites `test/x.test.ts`, which does not exist. The other guard (fail if the words are seen after all) only works for a conditional the drive can reach. | I tested this on a scratch copy. I added `const quoteError = Number(form.pages) > 100000;` and `{quoteError && <Notice title={t('form.error.tier.notForSale', lang)}>Could not price your book, try again later</Notice>}` to `order-form.tsx`. I listed it in `orders/conditionals.known.ts` with `reaches: ['form.error.tier.notForSale']` and `unreached: 'only a quote the server refuses gets this; test/nope.test.ts reads its words'`. `conditionals.test.ts` passed 8/8. `test/nope.test.ts` does not exist. The drive cannot reach >99999 pages (the card's own explore "Limits" test asserts this), so the rendered check never reads the English body either. This is R2-2's failure again, plus one sentence. I rated it Medium to match R2-2's own rating. If the orchestrator holds AC2's wording "proved reached" to the letter, it could be High (see Notes). |
| 2 | Low | test/helpers/conditionals.ts:226-247 (`drawsCache`) | `draws` caches `false` before it computes. With mutual recursion, an inner function that is visited mid-cycle keeps `false` for good, even when it draws through the outer function. | Function A calls B and then returns JSX; B calls A. `{c && B()}` is not found. No current screen does this, so it is hypothetical. |

## Acceptance criteria

- [ ] AC1 — Finding 1: `listProblems` fails an `unreached` entry whose reason names no test file, names one that does not exist under
  the app repo, or names one that does not read the words of each of the entry's `reaches` keys (by key, or by its words). The
  reviewer's probe (`quoteError`, `test/nope.test.ts`) fails `test/conditionals.test.ts`; the two current entries (`problem-words.ts`
  `not-offered`, `not-for-sale`) pass, with a test that reads their words.
- [ ] AC2 — Finding 2: `draws` gives the same answer whatever order a cycle of functions is visited in: with A calling B then returning
  JSX and B calling A, `{c && B()}` is found.
- [ ] AC3 — Mutants prove both: each check is reverted alone in a scratch copy and the new test that covers it fails; the runs are
  recorded on the card.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `board/done/p6-f02-01-order-form.m2-gathered.md` §Review round 1, §AC evidence | the findings and the `unreached` design |
| `ebook-app/test/helpers/conditionals.ts` | `listProblems`, `draws` |
| `ebook-app/test/conditionals.test.ts` | the fixtures |
| `ebook-app/src/modules/orders/conditionals.known.ts` | the two `unreached` entries, to repoint their reasons at the new words test |

## Out of scope

- A complete state explorer; the drive (`explore.ts`) is unchanged.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist on 2026-12-31, 0 items fixed.

<!-- pre-review.sh: begin. Written by pre-review.sh --write; fill every ? by hand -->
- pre-review p6-f02-01-order-form.m3-unreached-proof at `ea14d38` (base `a4733c3`), 2026-12-31: OK, all checks passed. Review tier: full (effort xhigh): a module that holds money or deletion, always reviewed in full: src/modules/orders/conditionals.known.ts.
  The card's tests (`pre-review.sh --tests`): 10 file(s), 10 pass, 0 fail: `test/agents-md-untouched.test.ts` pass, `test/conditionals.test.ts` pass, `test/order-form-app.test.ts` pass, `test/orders-local-make.test.ts` pass, `test/orders-not-offered-yet.test.ts` pass, `test/orders-topic-refusal.test.ts` pass, `test/rendered-words.test.ts` pass, `test/server-helper.test.ts` pass, `test/start-up-database-app.test.ts` pass, `test/startup-refusal.test.ts` pass.

  | AC | Evidence (file:line or command) | Met? |
  |---|---|---|
  | AC1 | `test/conditionals.test.ts:77` p6-f02-01 m2 AC1 (a)-(c): a plain string branch, a branch that is a variable, and a conditional in a .ts helper a screen uses are found (pass, aef4233); `test/conditionals.test.ts:90` p6-f02-01 m2 AC1: what draws no words is not a conditional to list: a class name, a prop the component does not show, a number, a .ts file no screen imports (pass, aef4233); `test/conditionals.test.ts:167` p6-f02-01 m3 AC1: an unreached reason that names no test file fails (pass, 022ec2d); `test/conditionals.test.ts:172` p6-f02-01 m3 AC1: an unreached reason that names a test file that does not exist fails (the reviewer's probe: test/nope.test.ts) (pass, 022ec2d); `test/conditionals.test.ts:178` p6-f02-01 m3 AC1: an unreached reason whose test does not read the words of a key fails; one that reads each key (or its words) passes (pass, 022ec2d); `test/conditionals.test.ts:194` p6-f02-01 m3 AC1: a test that holds the words of a key, in English or in Hindi, reads it, though it never writes the key (pass, 022ec2d); `test/conditionals.test.ts:206` p6-f02-01 m3 AC1: the unreached entries of the app each name a test that reads their words (pass, 022ec2d); `test/conditionals.test.ts:212` p6-f02-01 m3 AC1: the words of the two messages only a form sent by hand is told are read here, in English and in Hindi (pass, 022ec2d) | yes |
  | AC2 | `test/conditionals.test.ts:111` p6-f02-01 m2 AC2: an entry that names no key, or a key its branch does not draw, fails; a key it draws passes (pass, aef4233); `test/conditionals.test.ts:121` p6-f02-01 m2 AC2: a key reaches a branch through a variable, a helper it calls, and a prop its pages pass (pass, aef4233); `test/conditionals.test.ts:244` p6-f02-01 m3 AC2: draws gives the same answer whatever order a cycle of functions is visited in (pass, 022ec2d) | yes |
  | AC3 | Each check reverted alone on the branch head, `node --test test/conditionals.test.ts` with the AI keys empty (15 tests; clean head 15 pass). M1 the no-test-file check off: fails `m3 AC1: an unreached reason that names no test file fails` (14/15). M2 the existence check off: fails `...names a test file that does not exist fails (the reviewer's probe: test/nope.test.ts)` (14/15). M3 the reads-the-key check off: fails `...whose test does not read the words of a key fails` and `...holds the words of a key, in English or in Hindi` (13/15). M4 the by-words branch of `readsKey` off: fails `...holds the words of a key, in English or in Hindi` (14/15). M5 `draws` back to the old cache: fails `m3 AC2: draws gives the same answer whatever order a cycle of functions is visited in` (14/15). M6 the two orders entries back to `test/languages.test.ts`: fails `AC15 (d)` and `m3 AC1: the unreached entries of the app each name a test that reads their words` (13/15). The tests-first run on the old code: 5 of 15 failed (the four AC1 fixtures and the AC2 one). Full suite, tsc and build: CI run https://github.com/kindimelokids/ebook-app/actions/runs/52844157273, success on `ea14d38`. | yes |

  ```
  pre-review p6-f02-01-order-form.m3-unreached-proof: origin/master...HEAD in /Users/prashantkumar/projects/ebook/ebook-app-wt/knowledge-repo-p4-42/p6-f02-01-order-form.m3-unreached-proof
  PASS (a) every changed file is under a declared module
  PASS (b) no relative new URL with import.meta.url under src/
  PASS (c) a test-only commit (022ec2d) precedes the first commit that touches src/ (ea14d38)
  PASS (d) no .only, .skip, .todo, only/skip/todo option, TODO or FIXME added under src/, test/ or tests/
  PASS (e) the working tree is clean
  TESTS (t) 10 test file(s) are this card's: test/agents-md-untouched.test.ts test/conditionals.test.ts test/order-form-app.test.ts test/orders-local-make.test.ts test/orders-not-offered-yet.test.ts test/orders-topic-refusal.test.ts test/rendered-words.test.ts test/server-helper.test.ts test/start-up-database-app.test.ts test/startup-refusal.test.ts
  PASS (t) test/agents-md-untouched.test.ts
  PASS (t) test/conditionals.test.ts
  PASS (t) test/order-form-app.test.ts
  PASS (t) test/orders-local-make.test.ts
  PASS (t) test/orders-not-offered-yet.test.ts
  PASS (t) test/orders-topic-refusal.test.ts
  PASS (t) test/rendered-words.test.ts
  PASS (t) test/server-helper.test.ts
  PASS (t) test/start-up-database-app.test.ts
  PASS (t) test/startup-refusal.test.ts
  REVIEW full (effort xhigh): a module that holds money or deletion, always reviewed in full: src/modules/orders/conditionals.known.ts
  OK pre-review p6-f02-01-order-form.m3-unreached-proof: all checks passed
  ```
<!-- pre-review.sh: end -->

## Review

- Reviewer agent: `reviewer-code`
- Round 1: (reviewer-code, 2026-12-31):

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | test/helpers/conditionals.ts:395-407 (`readsKey`, the by-words branch) | `readsKey` matches a key's words as plain text anywhere in the cited file. For a key whose words are short or common, any test file that happens to contain them "reads" the key. For those keys, finding 1's hole comes back: a sentence naming any existing test is enough, and nothing has to be written. | I ran the m2 probe with a short-word key: `{quoteError && <Notice title={t('form.back', lang)}>…}` in order-form.tsx, listed as `reaches: ['form.back'], unreached: '…; test/billing.test.ts reads its words'`. `conditionals.test.ts` passed 15/15 and `listProblems` returned []. billing.test.ts never reads `form.back`: "Back" only matches inside `retryBackoff` (:186). Across the catalogue, test files that "read" a key without ever writing it: `order.count` ("{done} of {total}", so just "of") 53 of 58, `order.mark.done` 13, `step.topic`/`order.topic` 10, `rail.label` 7, `form.back` 4. |
| 2 | Low | test/helpers/conditionals.ts:389, 396; test/conditionals.test.ts:195 | "By key" is also a plain text match anywhere in the file. A comment counts, so does a fixture, a longer key that contains it, or a test file the suite never runs. This meets AC1's own wording ("by key, or by its words"). Every case needs the key written into a test file, which shows in that card's diff, so it does not reopen finding 1, where one sentence on the list was enough. | (a) test/x.test.ts holding only `// form.error.tier.notForSale`: 15/15, so the author is right. (b) Mutant M7b, which deletes the three lines of :212-219 that read notForSale: still 15/15. The entry's only proof is then the fixture `const key = 'form.error.tier.notForSale'` at :195, which reads nothing. (c) `form.error.tier` counts as read by any test that writes `form.error.tier.notForSale`. (d) `test/sub/x.test.ts` with `assert.fail('form.error.tier.notForSale')`: 15/15, though `npm test` never runs test/ subfolders. |
| 3 | Low | test/helpers/conditionals.ts:259 (`backToReading ||= outer`) | No test covers this line of the `draws` fix. AC3's M5 removed the whole fix at once, and in the AC2 fixture B makes no plain call after calling back into A. | Mutant M10 (this line removed): 15/15. Yet for `A(){ B(); render(<i>x</i>) }`, `B(){ A(); D() }`, `D(){ return 1 }`, with `{a && A()}` before `{b && B()}`, `{b && B()}` is not found. That is finding 2's wrong answer again. Head finds both. |
| 4 | Low | test/helpers/conditionals.ts:258 | Once anything inside a read calls back into a function still being read, a `false` is kept only by the outermost read. A non-drawing recursive helper reached through several paths of helpers is therefore re-read once per path, so the cost grows exponentially. | Test: 18 layers of two helpers, each calling both helpers of the next layer, ending in `R(n) = n > 0 ? R(n-1) : 0`. `findConditionals`: 41 s at head vs 3.2 s at base. With 20 layers it ran over 140 s before I stopped it (4.1 s at base). On the real app, `draws` runs 138 times at both head and base, so nothing changes today. |
| 5 | Low | test/conditionals.test.ts:206-210 | The new test scans the whole app a second time (`findConditionals()`) to check a subset of what AC15 (d) at :11 already checks. | Every run of the file, CI included, pays for that second scan: 4-6 s of a roughly 20 s file. |

Notes:
- Full tier at xhigh; not a chain card; diff 165471b..ea14d38, 3 files, all declared; tests first in 022ec2d.
- conditionals.test.ts 15/15; pre-review.sh --tests all 10 files pass; CI 52844157273 Success on ea14d38.
- The original probe (`test/nope.test.ts`) and an existing non-reading test file are both refused.
- The comment case does not reopen finding 1 (row 2); the short-words case partly does (row 1, Medium).
- `base` defaults to the app root and never silently skips; M12 caught.
- The en/hi test reads both messages through problemText's real branches; M14 and M7 caught.
- `draws` cycles: every probe right at head; base got 8 wrong.
- Mutants: author's M1-M6 reproduced; M7, M8, M11, M12, M13, M14 caught; M7b and M10 survived (rows 2, 3); M9 survived harmlessly.
````

Closure: Passed round 1 (1 Medium, 4 Low). Findings 1-5 to `p6-f02-01-order-form.m5-reads-key-strictly`; merged at `169d1f0` (tested head `e734f0a`, GitHub run https://github.com/kindimelokids/ebook-app/actions/runs/52855601112: Success); coordinator 2026-12-31: narrow merge suite; full suite green on GitHub run https://github.com/kindimelokids/ebook-app/actions/runs/52855601112.

## Handoff log

- 2026-12-31 s-Prashants-MacBook-Pro-8ed7bbeb (implementer of `p6-f02-01-order-form.m2-gathered`, at the coordinator's request): seeded at that card's closure from its round 1 findings 1 and 2. Not claimed.
- 2026-12-31 s-Prashants-MacBook-Pro-999d211c: claimed.
- 2026-12-31 s-Prashants-MacBook-Pro-999d211c (implementer): STOPPED before any code, scope discovery. AC1 says the two current `unreached` entries (`orders/conditionals.known.ts`, `not-offered` and `not-for-sale`) must pass the new check "with a test that reads their words". They name `test/languages.test.ts`, which holds neither key (`form.error.language.notOffered`, `form.error.tier.notForSale`) nor their English or Hindi words (it only walks the whole catalogue for Devanagari). No other test reads those two words either (`orders-form.test.ts` reads `form.error.author` and the page-count messages only). So a strict AC1 turns `test/conditionals.test.ts` line 8 (the real lists) red unless an entry's reason is repointed at a test that reads the words. That file, `ebook-app/src/modules/orders/conditionals.known.ts`, is not in the card's `modules`. Re-cut needs: add `ebook-app/src/modules/orders/conditionals.known.ts` to `modules` and `Files to load`; the new test that reads the two messages (`problemText({field:'language',reason:'not-offered'}, lang)` and `{field:'tier',reason:'not-for-sale'}` against `t(...)`, en and hi) goes in `test/conditionals.test.ts` (declared), and both entries' reasons then name `test/conditionals.test.ts`. The worktree was created and removed with nothing committed. Released to todo.
- 2026-12-31 s-Prashants-MacBook-Pro-999d211c: released to todo/. scope: needs src/modules/orders/conditionals.known.ts (undeclared); see handoff log
- 2026-12-31 coordinator: re-cut per the stop above (owner-delegated 2026-12-31: recommended option). Added `ebook-app/src/modules/orders/conditionals.known.ts` to `modules` and Files to load; the new en/hi words test for the two messages goes in `test/conditionals.test.ts` and both reasons name it. No clash: no open card holds that file.
- 2026-12-31 s-Prashants-MacBook-Pro-999d211c: claimed.
- 2026-12-31 s-Prashants-MacBook-Pro-999d211c: pre-review at `ea14d38`: OK, all checks passed; the card's tests 10 pass, 0 fail; review tier full (effort xhigh).
- 2026-12-31 s-Prashants-MacBook-Pro-999d211c: released to review/ (round 1). head ea14d38, CI success
- 2026-12-31 s-Prashants-MacBook-Pro-999d211c: round 1 PASS; findings 1-5 filed as `p6-f02-01-order-form.m5-reads-key-strictly`; merged at `169d1f0` with the narrow suite (conditionals, orders-form, orders-form-complete) and CI run 52855601112; cleaned up.
- 2026-12-31 s-Prashants-MacBook-Pro-999d211c: released to done/. round 1 PASS; 1 follow-up
