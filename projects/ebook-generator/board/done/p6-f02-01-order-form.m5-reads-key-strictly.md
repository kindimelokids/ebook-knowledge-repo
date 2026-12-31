---
id: p6-f02-01-order-form.m5-reads-key-strictly
title: "An unreached reason's test reads a key only by the key itself, a read of draws is bounded, and the tests are lean"
phase: 6
agent: implementer
reviewer: reviewer-code
status: done
modules: [ebook-app/test/helpers/conditionals.ts, ebook-app/test/conditionals.test.ts, ebook-app/src/modules/orders/conditionals.known.ts]
depends_on: [p6-f02-01-order-form.m3-unreached-proof]
milestone: side
repo: ebook-app
claimed_by: s-Prashants-MacBook-Pro-999d211c
claimed_at: 2026-12-31T04:26:49+0530
branch: card/p6-f02-01-order-form.m5-reads-key-strictly
created: 2026-12-31
review_round: 1
review_lines: 1
---

# p6-f02-01-order-form.m5-reads-key-strictly — A test reads a key only by writing it, and `draws` stays cheap

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Gathered from `p6-f02-01-order-form.m3-unreached-proof` (PASS, round 1, 2026-12-31): its five findings, copied word for word below.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | test/helpers/conditionals.ts:395-407 (`readsKey`, the by-words branch) | `readsKey` matches a key's words as plain text anywhere in the cited file. For a key whose words are short or common, any test file that happens to contain them "reads" the key. For those keys, finding 1's hole comes back: a sentence naming any existing test is enough, and nothing has to be written. | I ran the m2 probe with a short-word key: `{quoteError && <Notice title={t('form.back', lang)}>…}` in order-form.tsx, listed as `reaches: ['form.back'], unreached: '…; test/billing.test.ts reads its words'`. `conditionals.test.ts` passed 15/15 and `listProblems` returned []. billing.test.ts never reads `form.back`: "Back" only matches inside `retryBackoff` (:186). Across the catalogue, test files that "read" a key without ever writing it: `order.count` ("{done} of {total}", so just "of") 53 of 58, `order.mark.done` 13, `step.topic`/`order.topic` 10, `rail.label` 7, `form.back` 4. |
| 2 | Low | test/helpers/conditionals.ts:389, 396; test/conditionals.test.ts:195 | "By key" is also a plain text match anywhere in the file. A comment counts, so does a fixture, a longer key that contains it, or a test file the suite never runs. This meets AC1's own wording ("by key, or by its words"). Every case needs the key written into a test file, which shows in that card's diff, so it does not reopen finding 1, where one sentence on the list was enough. | (a) test/x.test.ts holding only `// form.error.tier.notForSale`: 15/15, so the author is right. (b) Mutant M7b, which deletes the three lines of :212-219 that read notForSale: still 15/15. The entry's only proof is then the fixture `const key = 'form.error.tier.notForSale'` at :195, which reads nothing. (c) `form.error.tier` counts as read by any test that writes `form.error.tier.notForSale`. (d) `test/sub/x.test.ts` with `assert.fail('form.error.tier.notForSale')`: 15/15, though `npm test` never runs test/ subfolders. |
| 3 | Low | test/helpers/conditionals.ts:259 (`backToReading ||= outer`) | No test covers this line of the `draws` fix. AC3's M5 removed the whole fix at once, and in the AC2 fixture B makes no plain call after calling back into A. | Mutant M10 (this line removed): 15/15. Yet for `A(){ B(); render(<i>x</i>) }`, `B(){ A(); D() }`, `D(){ return 1 }`, with `{a && A()}` before `{b && B()}`, `{b && B()}` is not found. That is finding 2's wrong answer again. Head finds both. |
| 4 | Low | test/helpers/conditionals.ts:258 | Once anything inside a read calls back into a function still being read, a `false` is kept only by the outermost read. A non-drawing recursive helper reached through several paths of helpers is therefore re-read once per path, so the cost grows exponentially. | Test: 18 layers of two helpers, each calling both helpers of the next layer, ending in `R(n) = n > 0 ? R(n-1) : 0`. `findConditionals`: 41 s at head vs 3.2 s at base. With 20 layers it ran over 140 s before I stopped it (4.1 s at base). On the real app, `draws` runs 138 times at both head and base, so nothing changes today. |
| 5 | Low | test/conditionals.test.ts:206-210 | The new test scans the whole app a second time (`findConditionals()`) to check a subset of what AC15 (d) at :11 already checks. | Every run of the file, CI included, pays for that second scan: 4-6 s of a roughly 20 s file. |

## Acceptance criteria

- [ ] AC1 — Finding 1 (Medium): `readsKey` counts a key as read only by the literal key: the whole key as a quoted token (`'form.back'`,
  `"form.back"` or a backtick one), never its words. Why this one and not "a whole phrase of at least N significant words": any N is a
  guess that a short or common key (`order.count`, `form.back`, `order.mark.done`) either passes by accident or fails for no reason, and
  a test that checks a page's words writes the key it checks (`t('<key>', lang)`, `problemText`), as the m3 test does. The reviewer's
  probe (`form.back` with `test/billing.test.ts`) fails `test/conditionals.test.ts`; the two orders entries still pass. The words branch
  of `readsKey` and its Hindi/English test go.
- [ ] AC2 — Finding 2 (Low): a key inside a comment, one that is only a prefix of a longer key written in the file, and one in a file
  under a subfolder of `test/` (which `npm test` does not run) do not count. A test file named in a reason sits directly in `test/`.
- [ ] AC3 — Finding 3 (Low): a test kills mutant M10 (`backToReading ||= outer` removed): `A(){ B(); render(<i>x</i>) }`,
  `B(){ A(); D() }`, `D(){ return 1 }`, with `{a && A()}` before `{b && B()}`, finds `{b && B()}`.
- [ ] AC4 — Finding 4 (Low): the cost of `draws` is bounded where a non-drawing recursive helper is reached through many paths (for
  example by memoising per outermost read): the reviewer's 18 layers of two helpers read in about the time of the base (3.2 s, not
  41 s), and 20 layers do not run away. A test with a time bound, or a count of the calls of `draws`, shows it.
- [ ] AC5 — Finding 5 (Low): the m3 test "the unreached entries of the app each name a test that reads their words" no longer scans the
  whole app a second time: it reads the one scan AC15 (d) already makes, or is folded into it.
- [ ] AC6 — Test first, with mutants: each check is reverted alone in a scratch copy and the test that covers it fails; the runs are
  recorded on the card.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `board/done/p6-f02-01-order-form.m3-unreached-proof.md` §Review round 1, §Pre-flight | the findings and the mutants |
| `ebook-app/test/helpers/conditionals.ts` | `readsKey`, `draws` |
| `ebook-app/test/conditionals.test.ts` | the fixtures |
| `ebook-app/src/modules/orders/conditionals.known.ts` | the two `unreached` entries |

## Out of scope

- A complete state explorer; the drive (`explore.ts`) is unchanged.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist on 2026-12-31, 1 item fixed (pre-review's AC table matched other cards' `ACn` tests: AC1, AC2 and AC5 rows rewritten to this card's tests).

<!-- pre-review.sh: begin. Written by pre-review.sh --write; fill every ? by hand -->
- pre-review p6-f02-01-order-form.m5-reads-key-strictly at `97d5f12` (base `1f02336`), 2026-12-31: OK, all checks passed. Review tier: full (effort xhigh): a module that holds money or deletion, always reviewed in full: src/modules/orders/conditionals.known.ts.
  The card's tests (`pre-review.sh --tests`): 10 file(s), 10 pass, 0 fail: `test/agents-md-untouched.test.ts` pass, `test/conditionals.test.ts` pass, `test/order-form-app.test.ts` pass, `test/orders-local-make.test.ts` pass, `test/orders-not-offered-yet.test.ts` pass, `test/orders-topic-refusal.test.ts` pass, `test/rendered-words.test.ts` pass, `test/server-helper.test.ts` pass, `test/start-up-database-app.test.ts` pass, `test/startup-refusal.test.ts` pass.

  | AC | Evidence (file:line or command) | Met? |
  |---|---|---|
  | AC1 | `test/helpers/conditionals.ts` `writtenStrings` (parsed with `ts.createSourceFile`: string literals and templates with no hole; the words branch and `readsKey` are gone, `hi` no longer imported). `test/conditionals.test.ts:209` m5 AC1: `'m.hello'`, `"m.hello"`, a backtick one and an array element count; the English and the Hindi words of `form.error.type` without the key do not (pass, f5865c3). `:219` m5 AC1, the reviewer's probe: `form.back` with `test/billing.test.ts` fails with `"form.back": no test it names reads` (pass, f5865c3). The two orders entries still pass: `:15` AC15 (d) and `:247` m3 (pass). The m3 words test (`a test that holds the words of a key, in English or in Hindi, reads it`) is deleted. | yes |
  | AC2 | `test/conditionals.test.ts:225` m5 AC2: `// m.hello`, `// t('m.hello')`, `/* ... */`, a JSDoc, `'m.hello.more'`, `'m.hellos'`, `` `m.hello${x}` `` and the regex `/m.hello/` are not read (pass, f5865c3). `:240` m5 AC2: a reason naming `test/sub/x.test.ts` fails with `is in a subfolder of test/, which npm test does not run`; `test/x.test.ts` passes (pass, f5865c3). The fixture `const key = 'form.error.tier.notForSale'` is gone: the two orders keys are now written only by the m3 test at :254-261. | yes |
  | AC3 | `test/conditionals.test.ts:294` m5 AC3: the reviewer's fixture (`late.tsx`: `A(){ B(); render(<i>x</i>) }`, `B(){ A(); D() }`, `D(){ return 1 }`, `{a && A()}` before `{b && B()}`) finds both `a` and `b`; plus a three-function cycle (`deep.tsx`: P -> Q -> R -> P, P draws) finds `q` (pass, f5865c3). On the old helper (169d1f0) with M10 (`backToReading ||= outer` deleted): fails, `late.tsx: b was not found`; old helper unmutated: passes. `draws` is rewritten (Tarjan: numbered reads, lowest number gone back to, waiting falses settled with their cycle's first read), so M10's line no longer exists; its analogues M6-M8 below are each killed. | yes |
  | AC4 | `test/conditionals.test.ts:364` m5 AC4: 20 layers of two helpers plus `R(n) = n > 0 ? R(n-1) : 0`: `COUNTS.drawsReads` <= 4 x 41 + 10, and under 60 s (pass, f5865c3). Measured with a scratch bench of the reviewer's probe (`findConditionals` on a temp app): head 18 layers 0.9 s / 40 reads of `draws`, 20 layers 1.2 s / 44 reads, 30 layers 0.9 s / 64 reads. The old helper on the 20-layer test: 87.9 s (tests-first run); mutant M9 (the old rule) 3,145,730 reads, 108 s. | yes |
  | AC5 | `test/conditionals.test.ts:11-16`: one lazy `appConditionals()` scan shared by the file; `:247` m3 `the unreached entries of the app each name a test that reads their words` reads it and asserts `COUNTS.appScans === 1` (pass, f5865c3). `COUNTS.appScans` counts `findConditionals()` calls on the app root (`test/helpers/conditionals.ts`). Mutant M10 (the m3 test calls `findConditionals()` again) fails it. File time at head: 18.9 s for 20 tests (it was 15 tests, roughly 20 s, at m3). | yes |
  | AC6 | Tests first: f5865c3 (tests only) before 97d5f12 (helper). Tests-first run on the old helper (plus a scratch `COUNTS` stub so the file loads): 6 of 20 fail, the four m5 AC1/AC2 tests, the m3 AC5 one (`0 !== 1` scans) and m5 AC4 (87.9 s, `draws read 0 times`); m5 AC3 passes there and fails with M10. Mutants, each alone in a scratch copy of the worktree, `node --test test/conditionals.test.ts` with the AI keys empty (head 20/20): M1 the words branch back: fails m5 AC1 words and m5 AC1 reviewer's probe (18/20). M2 a plain-text match of the key (comments count): fails m5 AC2 comment/prefix/template (19/20). M3 a longer key that starts with it counts: same test (19/20). M4 the head of a template with a hole counts: same test (19/20). M5 the subfolder check off: fails m5 AC2 subfolder (19/20). M6 a settled read does not restore the outer read's lowest number (M10's analogue): fails m5 AC3, `late.tsx: b was not found` (19/20). M7 a waiting read does not pass its lowest number up: fails m5 AC3, `deep.tsx: q was not found` (19/20). M8 waiting reads not settled with their cycle: fails m3 AC2 and m5 AC3 (18/20). M9 the old rule (a false kept only with no way back or by the outermost read, else read again): fails m5 AC4, 3,145,730 reads, 108 s (19/20). M10 the m3 test scans the app again: fails m3 `the unreached entries...` (19/20). `npx tsc --noEmit`: exit 0. Full suite, tsc and build: CI run https://github.com/kindimelokids/ebook-app/actions/runs/52859031043, Success on `97d5f12`. | yes |

  ```
  pre-review p6-f02-01-order-form.m5-reads-key-strictly: origin/master...HEAD in /Users/prashantkumar/projects/ebook/ebook-app-wt/knowledge-repo-p4-42/p6-f02-01-order-form.m5-reads-key-strictly
  PASS (a) every changed file is under a declared module
  PASS (b) no relative new URL with import.meta.url under src/
  PASS (c) no commit touches src/, so there is nothing the tests must precede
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
  OK pre-review p6-f02-01-order-form.m5-reads-key-strictly: all checks passed
  ```
<!-- pre-review.sh: end -->

## Review

- Reviewer agent: `reviewer-code`
- Round 1: (reviewer-code, 2026-12-31):

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Low | test/conditionals.test.ts:213, :220-221 | The card's own fixtures write two real catalogue keys whole as strings: `'form.error.type'` and `'form.back'`. Under the new rule, test/conditionals.test.ts therefore "reads" both keys. So AC1's probe gets past the conditionals check again if its reason names this file instead of billing.test.ts. Nothing new has to be written. | I added m3's probe to a plain copy of master with the card's files: `quoteError`, then `<Notice title={t('form.back', lang)}>` in order-form.tsx, listed as `unreached`. With the reason naming test/billing.test.ts, conditionals.test.ts gives 18/20 (AC15 (d) and m3 AC1 fail, as AC1 asks). With the reason naming test/conditionals.test.ts, it gives 20/20. Only rendered-words AC15 catches the probe ("named as unreached, and the drive shows its words"). It does so only because form.back's words are on every form, and the drive reaches typeError. |
| 2 | Low | test/helpers/conditionals.ts:246-248, :271; test/conditionals.test.ts:364-373 | No test checks the false side of the rewritten `draws`: that a cycle or self-recursion that draws nothing is not reported. Every cycle fixture draws (m3 AC2, m5 AC3). AC4's layered app has the self-recursive `R` but ignores what `probe` returns. | Mutant R2 (`low >= mine` changed to `low > mine`) passes 20/20. So does mutant R3 (a back edge returns `true`). Test case: `{d && T()}{c && S()}`, with `T(){ S(); render(<i>x</i>) }` and `S(){ S(); return 1 }`. Head finds only `d`. R2 also finds `c`. R3 finds `c`, and also `{c && R(3)}` and `n > 0` for a self-recursive `R`. Neither mutant changes the real app (the same 32 conditionals). A wrong `true` fails loudly: it shows up as a conditional with no key to list. |

Notes:
- Full tier at xhigh; not a chain card; diff 169d1f0..97d5f12 only the two declared test files; tests first (f5865c3), 6/20 fail on the old helper; CI 52859031043 passed.
- conditionals.test.ts 20/20; pre-review --tests all 10 files; on origin/master conditionals + rendered-words 33/33.
- The two real `unreached` entries both pass under the strict rule.
- `draws` checked against plain reachability on ~23k random graphs and 90 named scenarios (56,706 conditionals): 0 misses, 0 extras; identical to m3 on the real app (32 conditionals, 138 reads). Cost linear.
- COUNTS safe under --test-concurrency (one process per file; only conditionals.test.ts calls findConditionals).
- Mutants: author's M2, M5-M8 killed; R1, R4, R5, R7, R9, S1-S6, S9, C1 killed; R2, R3 survive (row 2).
````

Lows folded test-first (coordinator exception to rule 6, 2026-12-31), at `36858f5` (tests) and `54476a0` (fixtures): L1: the test `p6-f02-01 m5 round 1 L1` asserts this file writes no catalogue key whole but the two its m3 test reads, and that the probe (`form.back`) naming test/conditionals.test.ts fails; it failed at `36858f5` with `['form.back', 'form.error.type']`, and passes once both fixtures build their key (`['form', 'back'].join('.')`). L2: the test `p6-f02-01 m5 round 1 L2` (`{d && T()}{c && S()}{e && U()}{f && R(3)}`: T draws and calls the self-recursive S; U and V a non-drawing cycle; R counts down) finds only `d`; R2 (`low > mine`) fails it with `c`, R3 (a back edge returns true) with `c`, `e`, `f` and `n > 0`. conditionals.test.ts 22/22.
Closure: Passed round 1 (2 Low, both folded test-first above, coordinator exception to rule 6). Merged at `5a63684` (tested head `a4c99cd`, GitHub run https://github.com/kindimelokids/ebook-app/actions/runs/52866615842: Success); coordinator 2026-12-31: narrow merge suite; full suite green on GitHub run https://github.com/kindimelokids/ebook-app/actions/runs/52866615842.

## Handoff log

- 2026-12-31 s-Prashants-MacBook-Pro-999d211c (implementer of `p6-f02-01-order-form.m3-unreached-proof`, at the coordinator's request): seeded at that card's closure from its round 1 findings 1 to 5. Not claimed.
- 2026-12-31 s-Prashants-MacBook-Pro-999d211c: claimed.
- 2026-12-31 s-Prashants-MacBook-Pro-999d211c: pre-review at `97d5f12`: OK, all checks passed; the card's tests 10 pass, 0 fail; review tier full (effort xhigh).
- 2026-12-31 s-Prashants-MacBook-Pro-999d211c (implementer): head `97d5f12` on card/p6-f02-01-order-form.m5-reads-key-strictly (tests first f5865c3); CI https://github.com/kindimelokids/ebook-app/actions/runs/52859031043 Success. `src/modules/orders/conditionals.known.ts` is unchanged: both reasons already name test/conditionals.test.ts, whose m3 test writes both keys. Residual: `namedTests` still takes `src/test/x.test.ts` as `test/x.test.ts` (the `\b` before `test/`), not in this card's findings; `COUNTS` is new test-helper state, per process.
- 2026-12-31 s-Prashants-MacBook-Pro-999d211c: released to review/ (round 1). round 1; head 97d5f12, CI success
- 2026-12-31 s-Prashants-MacBook-Pro-999d211c: released to done/. round 1 PASS; Lows folded
