---
id: p6-f02-01-order-form.m2-gathered
title: "Rendered check follow-ups: the shapes it misses, a KNOWN list each module owns, the hook on registerHooks, and four Lows"
phase: 6
agent: implementer
reviewer: reviewer-code
status: done
modules: [ebook-app/test/helpers/conditionals.ts, ebook-app/test/helpers/explore.ts, ebook-app/test/helpers/rendered.ts, ebook-app/test/helpers/tsx-hooks.ts, ebook-app/test/helpers/tsx-register.ts, ebook-app/test/conditionals.test.ts, ebook-app/test/explore.test.ts, ebook-app/test/rendered-words.test.ts, ebook-app/test/tsx-modules.test.ts, ebook-app/test/package-scripts.test.ts, ebook-app/src/app, ebook-app/src/modules/orders, ebook-app/src/modules/ui-kit]
depends_on: [p6-f02-01-order-form.m1-gathered, p6-f02-17-local-order-makes-the-book]
milestone: side
repo: ebook-app
claimed_by: s-Prashants-MacBook-Pro-8ed7bbeb
claimed_at: 2026-12-31T00:43:40+0530
branch: card/p6-f02-01-order-form.m2-gathered
created: 2026-12-29
review_round: 1
review_lines: 1
---

# p6-f02-01-order-form.m2-gathered — Rendered check follow-ups

## INDEX
1. [Goal](#goal)
2. [Why these dependencies](#why-these-dependencies)
3. [Acceptance criteria](#acceptance-criteria)
4. [Files to load](#files-to-load)
5. [Out of scope](#out-of-scope)
6. [Pre-flight](#pre-flight)
7. [Review](#review)
8. [Handoff log](#handoff-log)

## Goal

Gathered from `p6-f02-01-order-form.m1-gathered` (PASS, round 2, 2026-12-29): its round 2 Mediums 1 and 2, its round 1 Lows 6-9
(the rows are copied word for word below), and two coordinator items: the tsx hook moves to `module.registerHooks`
(DEP0205; ADR 0010's follow-up; `known-issues-architecture.md` §14) and `KNOWN` moves out of `test/helpers/conditionals.ts` into
a list each module owns, so a screen card edits only its own module.

## Why these dependencies

Re-module pass 2026-12-30 by `p5-a22-remodule-screens` (ADR 0011, ADR 0013): `src/app` stays whole (ADR 0013 Decisions 3 and 5: AC5 puts a list for `src/app` at a path the card leaves open, so the widest entry stays; owner-delegated 2026-12-30: recommended option). The entry behind each edge it keeps, as it now stands: `p6-f02-01-order-form.m1-gathered` (done); `p6-f02-17-local-order-makes-the-book` (done).

## Acceptance criteria

- [x] AC1 — Round 2 finding 1 (Medium), word for word. Done when each of (a)-(d) is found by the check or named as a limit in the
  test's own description, and the stated limit about 5000 pages is corrected (99999 is tried).

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| R2-1 | Medium | test/helpers/conditionals.ts:18-29, 47-51 (`draws`, `visit`); test/helpers/explore.ts:72, 78 (button scope); card AC15 "Limits, plainly" | Some shapes are missed both by the parser and by the drive, and the card does not state all of them as limits. It states `switch`, `.map` over state and lookup tables. It does not state four others. (a) A branch that is a plain string, with no JSX and no `t(`: `{c && 'x'}`, or `hint={c ? 'x' : ''}`. (b) A branch that is a variable: `{c && msg}`, where `msg` holds JSX. (c) A conditional inside a `.ts` helper, because only `.tsx` files are parsed. (d) A button inside the form but outside every `[data-step]`: the drive never presses it. The stated limit "a rule at 5000 pages is not found" is also wrong, because the value 99999 reaches it. | I wrote each probe into the real `order-form.tsx` and `form-model.ts`, with the condition `Number(form.pages) > 100000` (no value the drive tries is that large). Neither `conditionals.test.ts` nor the rendered check reported any of these: `{c && 'LiteralFar words'}`; `const revMsg = <p>…</p>; {c && revMsg}`; `probeHelper()` in `form-model.ts` returning English; a `switch (true)` component; `[…].filter().map()`. With the condition at `> 500` each one was read. `<Hint>{lit ? 'Retry soon' : ''}</Hint>` was read after the button press but never listed. A `<button>` placed in the form outside the steps was never pressed. "Could not send" behind it was not read, and was reported only because `sent &&` draws JSX. |

- [x] AC2 — Round 2 finding 2 (Medium), word for word. Done when an empty `reaches`, or a key the branch does not own, fails the
  suite, and a listed conditional is proved reached.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| R2-2 | Medium | test/helpers/conditionals.ts:63 (`reaches: Key[]`); test/rendered-words.test.ts:161-166 | `reaches` may be an empty list, and nothing ties a key to the branch it is listed for. The "reached" test passes if the key's Hindi text appears anywhere in any reading of any page. So once a conditional is reported, a `KNOWN` entry can silence it without the drive ever reaching it. | A later card adds `{quoteError && <Notice title="Could not price">…</Notice>}` behind a button outside the step (#1d). `conditionals.test.ts` reports it. The English text has no catalogue key, so the author lists `{ condition: 'quoteError', reaches: [] }`, or names a key that is always shown (`'form.back'`). Both AC15 tests pass, and the English is never read. No current entry does this. |

- [x] AC3 — Round 1 Lows 6-9, word for word (row 7, the `process.execArgv` rule, is carried by `p6-f02-tooling-adr-and-map-rows`
  AC2: confirm it is there and tick it):

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| R1-6 | Low | test/helpers/tsx-hooks.ts:3 | `typescript` is imported eagerly in every Node process that has the hook, even when no `.tsx` is loaded. | `node --import ./test/helpers/tsx-register.ts -e ""` takes 0.45 s, against 0.05 s without the hook. Over 17 test files that is about 7 s per `npm test`. Every child spawned with `childExecArgv` (f02-04) pays it again. |
| R1-7 | Low | card §Handoff log item 1 (proposed ADR); app repo docs | The rule that a process spawned from a test must be given the hook through `process.execArgv` appears in neither the proposed ADR text nor the app repo. The hand-run command is only in the card's log and in f02-04's VERIFY.md. | Verified: from a test under the hook, `spawn(process.execPath, [script])` that imports `orders/index.ts` exits 1 with `ERR_UNKNOWN_FILE_EXTENSION ".tsx"`. With `...process.execArgv` it loads. f02-04 at head 1da538a already does this (`childExecArgv`). The next suite that spawns a child would find out by failing. |
| R1-8 | Low | test/package-scripts.test.ts:22, 35 | The cleanup removes only `tests/throwaway-<pid>`. | In a checkout that has no `tests/`, every `npm test` leaves an empty `tests/` directory. Git does not track it, so nothing breaks. |
| R1-9 | Low | commits 0114e8d, fb796ad, b030e25, 930dbfe | In three commits the tests went in together with the fix. I reverted to base 14e521c locally, and the new tests do fail there: package-scripts fails 3/3, tsx-modules fails with `ERR_UNKNOWN_FILE_EXTENSION`, and chrome-finder fails on a missing export, which is an import error. 930dbfe also changes `TEXTS` from `'x'` to `'क'`, so at 5c8ebd8 the "no English word" test also failed on the letter the test itself typed. | Nothing breaks now. The record that the tests failed first is weaker than the log says. |

- [x] AC4 — Move the tsx hook from `module.register` to `module.registerHooks` (DEP0205; ADR 0010's follow-up;
  `known-issues-architecture.md` §14).
- [x] AC5 — Move `KNOWN` out of `test/helpers/conditionals.ts` into a list each module owns (e.g.
  `src/modules/<m>/conditionals.known.ts`; for `src/app`, one `src/app/<route>/conditionals.known.ts` in each route folder
  that has a listed conditional, never a file at `src/app`'s root, which `p6-languages-catalogue-per-feature` AC4's test
  holds to ADR 0013 Decision 2's list), so a screen card edits only its own module or route folder. Once it lands, remove
  the `ebook-app/test` entries the coordinator added to screen cards (`modules:` and the handoff-log line "coordinator edit
  2026-12-29 (m1 round 2 finding 3)" on p6-f02-05, p6-f02-08 to -12, -14, -15, p6-f01-06, p6-f01-07, p6-f03-13 to -15).

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `board/done/p6-f02-01-order-form.m1-gathered.md` §Review round 2, §AC evidence rows 11 and 15 | the verdicts and the limits stated |
| `ebook-app/test/helpers/conditionals.ts`, `explore.ts`, `tsx-hooks.ts`, `tsx-register.ts`, `test/conditionals.test.ts`, `test/rendered-words.test.ts` | AC1-AC5 |
| `ebook-app/test/package-scripts.test.ts` | Low 8 |
| `architecture/known-issues-architecture.md` §14 | AC4 |

## Out of scope

- A complete state explorer: the aim stays "read it or name it".
- The ADR text and map rows: `p6-f02-tooling-adr-and-map-rows`.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist on 2026-12-31, 1 item fixed (the card's own run found `test/orders-local-make.test.ts` failing: a `.tsx` asked for with `?runtime=` passed the new in-thread hook; fixed in `ae73a44`, test first in `2fcab54`).

<!-- pre-review.sh: begin. Written by pre-review.sh --write; fill every ? by hand -->
- pre-review p6-f02-01-order-form.m2-gathered at `ae73a44` (base `751642e`), 2026-12-31: OK, all checks passed. Review tier: full (effort xhigh): a module that holds money or deletion, always reviewed in full: src/modules/orders/conditionals.known.ts.
  The card's tests (`pre-review.sh --tests`): 24 file(s), 24 pass, 0 fail: `test/agents-md-untouched.test.ts` pass, `test/app-root-files.test.ts` pass, `test/book-model.test.ts` pass, `test/conditionals.test.ts` pass, `test/explore.test.ts` pass, `test/languages-catalogue.test.ts` pass, `test/layout.test.ts` pass, `test/library-download-local.test.ts` pass, `test/order-form-app.test.ts` pass, `test/orders-draft.test.ts` pass, `test/orders-form-complete.test.ts` pass, `test/orders-form.test.ts` pass, `test/orders-local-make.test.ts` pass, `test/orders-not-offered-yet.test.ts` pass, `test/orders-topic-refusal.test.ts` pass, `test/package-scripts.test.ts` pass, `test/rendered-words.test.ts` pass, `test/server-helper.test.ts` pass, `test/start-up-database-app.test.ts` pass, `test/start-up-database.test.ts` pass, `test/startup-refusal.test.ts` pass, `test/tsx-modules.test.ts` pass, `test/ui-kit.test.ts` pass, `test/worker-entry.test.ts` pass.

  | AC | Evidence (file:line or command) | Met? |
  |---|---|---|
  | AC1 | `test/conditionals.test.ts:74` p6-f02-01 m2 AC1 (a)-(c): a plain string branch, a branch that is a variable, and a conditional in a .ts helper a screen uses are found (pass, aef4233); `test/conditionals.test.ts:87` p6-f02-01 m2 AC1: what draws no words is not a conditional to list: a class name, a prop the component does not show, a number, a .ts file no screen imports (pass, aef4233); `test/explore.test.ts:72` p6-f02-01 m2 AC1 (d): a button in the form but outside every step is pressed with plausible values, and what it shows is read (pass, aef4233) | yes |
  | AC2 | `test/conditionals.test.ts:108` p6-f02-01 m2 AC2: an entry that names no key, or a key its branch does not draw, fails; a key it draws passes (pass, aef4233); `test/conditionals.test.ts:118` p6-f02-01 m2 AC2: a key reaches a branch through a variable, a helper it calls, and a prop its pages pass (pass, aef4233) | yes |
  | AC3 | Low 6: `test/tsx-modules.test.ts:46` Low 6 (p6-f02-01 m2): TypeScript is loaded only once a .tsx file is (fails at `f7cabc2`, passes at `a50b4ea`). Low 7: carried by `p6-f02-tooling-adr-and-map-rows` AC2, ticked there (done; ADR 0010 Decision 5, `process.execArgv`). Low 8: already fixed by `80c4831` (`p6-f02-pending-test-suites`: fixtures in `mkdtempSync(tmpdir())`); regression test `test/package-scripts.test.ts:53` (`35370d4`), passes at base as the fix is there. Low 9: process record only; this card commits every test before its code: `f7cabc2` before `a50b4ea`, `aef4233` before `3623572` (6 tests failing on assertions against the old logic kept behind the new interface), `2fcab54` before `ae73a44` | yes |
  | AC4 | `test/tsx-modules.test.ts:37` AC4 (p6-f02-01 m2): the hook is a module.registerHooks one (DEP0205): it runs in the thread that loads the module, not in a loader thread (pass, f7cabc2); `test/tsx-modules.test.ts:57` AC4 (p6-f02-01 m2): a .tsx file asked for with a query (a second copy of a module, '…?runtime=pdf') loads too, also behind a module.register hook (pass, 2fcab54) | yes |
  | AC5 | `test/conditionals.test.ts:125` p6-f02-01 m2 AC5: a conditional is listed in its own module's list; one not listed, one gone, a list at src/app's root and a screen file at src/app's root fail (pass, aef4233) | yes |

  ```
  pre-review p6-f02-01-order-form.m2-gathered: origin/master...HEAD in /Users/prashantkumar/projects/ebook/ebook-app-wt/knowledge-repo-p4-41/p6-f02-01-order-form.m2-gathered
  PASS (a) every changed file is under a declared module
  PASS (b) no relative new URL with import.meta.url under src/
  PASS (c) a test-only commit (f7cabc2) precedes the first commit that touches src/ (3623572)
  PASS (d) no .only, .skip, .todo, only/skip/todo option, TODO or FIXME added under src/, test/ or tests/
  PASS (e) the working tree is clean
  TESTS (t) 24 test file(s) are this card's: test/agents-md-untouched.test.ts test/app-root-files.test.ts test/book-model.test.ts test/conditionals.test.ts test/explore.test.ts test/languages-catalogue.test.ts test/layout.test.ts test/library-download-local.test.ts test/order-form-app.test.ts test/orders-draft.test.ts test/orders-form-complete.test.ts test/orders-form.test.ts test/orders-local-make.test.ts test/orders-not-offered-yet.test.ts test/orders-topic-refusal.test.ts test/package-scripts.test.ts test/rendered-words.test.ts test/server-helper.test.ts test/start-up-database-app.test.ts test/start-up-database.test.ts test/startup-refusal.test.ts test/tsx-modules.test.ts test/ui-kit.test.ts test/worker-entry.test.ts
  TESTS (t) skipped, under a directory tests/PENDING lists: tests/f02-pay/billing-events.test.ts tests/f02-pay/billing-invariants.test.ts tests/f02-pay/billing-pay.test.ts tests/f02-pay/jobs.test.ts tests/f02-pay/orders-pay.test.ts tests/f02-pay/worker-kill.test.ts tests/f02-quote/catalog-quote.test.ts tests/f02-quote/price-held.test.ts tests/f03-generation/attempts.test.ts tests/f08-download/address.test.ts tests/f08-download/invariants.test.ts tests/f08-download/link.test.ts tests/f08-download/who.test.ts tests/f09-refund/alerts.test.ts tests/f09-refund/answers.test.ts tests/f09-refund/capture-nudge-past-mark.test.ts tests/f09-refund/capture-nudge.test.ts tests/f09-refund/close-race.test.ts tests/f09-refund/decide.test.ts tests/f09-refund/invariants.test.ts tests/f09-refund/issue.test.ts tests/f09-refund/owner.test.ts tests/f09-refund/startup.test.ts tests/f09-refund/sweep-and-stop.test.ts
  PASS (t) test/agents-md-untouched.test.ts
  PASS (t) test/app-root-files.test.ts
  PASS (t) test/book-model.test.ts
  PASS (t) test/conditionals.test.ts
  PASS (t) test/explore.test.ts
  PASS (t) test/languages-catalogue.test.ts
  PASS (t) test/layout.test.ts
  PASS (t) test/library-download-local.test.ts
  PASS (t) test/order-form-app.test.ts
  PASS (t) test/orders-draft.test.ts
  PASS (t) test/orders-form-complete.test.ts
  PASS (t) test/orders-form.test.ts
  PASS (t) test/orders-local-make.test.ts
  PASS (t) test/orders-not-offered-yet.test.ts
  PASS (t) test/orders-topic-refusal.test.ts
  PASS (t) test/package-scripts.test.ts
  PASS (t) test/rendered-words.test.ts
  PASS (t) test/server-helper.test.ts
  PASS (t) test/start-up-database-app.test.ts
  PASS (t) test/start-up-database.test.ts
  PASS (t) test/startup-refusal.test.ts
  PASS (t) test/tsx-modules.test.ts
  PASS (t) test/ui-kit.test.ts
  PASS (t) test/worker-entry.test.ts
  REVIEW full (effort xhigh): a module that holds money or deletion, always reviewed in full: src/modules/orders/conditionals.known.ts
  OK pre-review p6-f02-01-order-form.m2-gathered: all checks passed
  ```
<!-- pre-review.sh: end -->

### AC evidence (by hand)

App repo `ebook-app`, branch `card/p6-f02-01-order-form.m2-gathered`, head `759ccb8` (an empty commit on `ae73a44` to run CI again), pushed, not merged.
Full suite: GitHub Actions https://github.com/kindimelokids/ebook-app/actions/runs/52829382197 on `759ccb8`: Success (tests 1219, pass 1107,
fail 0, skipped 112 under `tests/PENDING`). The run before it, https://github.com/kindimelokids/ebook-app/actions/runs/52827477569 on `ae73a44`,
failed one test only: `test/order-form-app.test.ts` `ENOTEMPTY` removing `/tmp/ebook-chrome-*` at Chrome's close, the known flake
(`p6-f05-03` run 95; `p0f-67…m3`). `npx tsc --noEmit` clean. `test/rendered-words.test.ts` also run here: 13/13.

| AC | What was done |
|---|---|
| 1 | (a) a plain string or any worded value as a JSX child, in a shown attribute (`title`, `alt`, `placeholder`, ...) or in a prop its component shows (`hint={c ? 'Retry soon' : ''}`); (b) a variable branch (`{c && revMsg}`), followed to its declaration; (c) a `.ts` helper a `.tsx` imports from its own module, transitively (orders' `problem-words.ts`, `order-words.ts` now found: 10 new conditionals); (d) `explore.ts` presses the form's buttons outside every `[data-step]` in each step's turn. Limits are named in the test descriptions and asserted (`test/conditionals.test.ts` "Limits, plainly", `test/explore.test.ts` "Limits, plainly"): `switch`, `.map`/`.filter` over state, lookup tables, `||`/`??`, a plain string a `.ts` helper returns, a `.ts` of another module or reached through an index. The 5000-page limit is corrected: a rule at 5000 and up is found (99999); one above 99999 or at exactly 5000 is not (asserted). |
| 2 | `listProblems` fails an entry with an empty `reaches`, a key not in the catalogue, and a key its branch does not draw. "Draws" (`owns`): keys written in the branch (a template stands for the keys it can make), through variables and called functions of the same module or route folder, and through one caller's props (ui-kit's `props.hint` owns what `<Field hint=…>` is given). The rendered check sees each listed key in Hindi; a conditional the drive cannot reach is named instead (`unreached`, a reason of 40+ characters), and the rendered check fails if it then sees its words. Two such: `problem-words.ts` `not-offered` and `not-for-sale` (only a form sent by hand gets them). |
| 3 | See the Pre-flight row. |
| 4 | `test/helpers/tsx-register.ts` calls `module.registerHooks({ load })`; `tsx-hooks.ts` is synchronous, reads the path without a query (`?runtime=`, orders-local-make's runtime copies). Asserted in a child Node with `--throw-deprecation`: TypeScript is in the main thread's `require.cache` once a `.tsx` loads (off-thread before). |
| 5 | `KNOWN` is gone from `test/helpers/conditionals.ts`; `src/modules/orders/conditionals.known.ts` and `src/modules/ui-kit/conditionals.known.ts` hold the entries (file paths from the list's folder); a `src/app/<route>/conditionals.known.ts` is read the same way; a list at `src/app`'s root or below a module's top, and a conditional in a `src/app` root file, fail by name. Board: the 11 todo screen cards (p6-f01-06, -07; p6-f02-09 to -12, -14, -15; p6-f03-13 to -15; p6-f02-05 and -08 are done) lose `ebook-app/test/helpers/conditionals.ts` from `modules:` and the coordinator's 2026-12-29 line, and gain a log line. `explore.ts`, `rendered.ts`, `rendered-words.test.ts` stay on them: the drive, seeded orders and a new route's sample addresses are still edited there. |

## Review

- Reviewer agent: `reviewer-code`, Opus at `high`
- Round 1: (reviewer-code, Opus 5.5 xhigh, 2026-12-31):

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | test/helpers/conditionals.ts:24, 402-404; test/rendered-words.test.ts:172, 210-212; test/conditionals.test.ts:140 | The `unreached` mark brings back the hole that R2-2 / AC2 was meant to close ("a listed conditional is proved reached"). An entry with `unreached` is dropped from the must-be-seen check. The only guard is that the reason is at least 40 characters long. Nothing checks that the test the reason names exists, or that it reads the words on a page. The card's own test at :140 accepts a reason that cites `test/x.test.ts`, which does not exist. The other guard (fail if the words are seen after all) only works for a conditional the drive can reach. | I tested this on a scratch copy. I added `const quoteError = Number(form.pages) > 100000;` and `{quoteError && <Notice title={t('form.error.tier.notForSale', lang)}>Could not price your book, try again later</Notice>}` to `order-form.tsx`. I listed it in `orders/conditionals.known.ts` with `reaches: ['form.error.tier.notForSale']` and `unreached: 'only a quote the server refuses gets this; test/nope.test.ts reads its words'`. `conditionals.test.ts` passed 8/8. `test/nope.test.ts` does not exist. The drive cannot reach >99999 pages (the card's own explore "Limits" test asserts this), so the rendered check never reads the English body either. This is R2-2's failure again, plus one sentence. I rated it Medium to match R2-2's own rating. If the orchestrator holds AC2's wording "proved reached" to the letter, it could be High (see Notes). |
| 2 | Low | test/helpers/conditionals.ts:226-247 (`drawsCache`) | `draws` caches `false` before it computes. With mutual recursion, an inner function that is visited mid-cycle keeps `false` for good, even when it draws through the outer function. | Function A calls B and then returns JSX; B calls A. `{c && B()}` is not found. No current screen does this, so it is hypothetical. |

Notes:
- Full tier (xhigh, orders); diff 2282d2b..759ccb8 read against each AC and the 11 todo screen cards; tests first, failing on assertions.
- Test runs: conditionals, tsx-modules, package-scripts, explore 55/55; rendered-words, orders-local-make, start-up-database, worker-entry 90/90. CI 52829382197 Success.
- Mutants A, C-H all caught; R2-1's six probes all reported.
- No previously caught untranslated state is now missed; all 22 old entries listed, none `unreached`.
- registerHooks change does not alter other tests' loading.
- CI failure on ae73a44 is the Chrome `ENOTEMPTY` flake in `chrome.ts:162`, untouched by this card.
- Out of scope: `architecture/module-map.md:71` (c) and ADR 0010:77 still name `test/helpers/conditionals.ts` (`KNOWN`) as a shared screen file.
````

Closure: Passed round 1 (1 Medium, 1 Low). Findings 1-2 to `p6-f02-01-order-form.m3-unreached-proof`; the out-of-scope map note to `p6-f02-01-order-form.m4-map-names-known-lists`; the Chrome `ENOTEMPTY` flake to `bug-chrome-profile-rm-enotempty`; merged at `165471b` (tested head `3dc06f8`, GitHub run https://github.com/kindimelokids/ebook-app/actions/runs/52838133513: Success).

## Handoff log

- 2026-12-29 coordinator (via the implementer of `p6-f02-01-order-form.m1-gathered`): seeded at that card's closure. Implementer Sonnet `high`; reviewer-code Opus `high`. `modules:` names `src/app`, `orders` and `ui-kit` besides `ebook-app/test`, because AC5 puts a list into each; the coordinator asked for `ebook-app/test` only: trim it if AC5 is cut. `package.json` is not declared: Low 8 needs only the test. Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3 (planner, `p5-speedup-milestones` AC1): `ebook-app/test` in `modules:` replaced by the exact test files this card creates or edits, so cards on other test files can run beside it (`claim.sh` compares exact strings). A test file or helper not in `modules:` is an undeclared module: claim-protocol §Module exclusivity. No criterion changed. AC5's removal of the screen cards' `ebook-app/test` entries now reads: remove `ebook-app/test/helpers/conditionals.ts` from them, and `explore.ts`, `rendered.ts`, `rendered-words.test.ts` where the card no longer edits them.
- 2026-12-30 s-Prashants-MacBook-Pro-a20c58c3 (planner, `p5-replan-milestones-a-f`): `milestone: side`. `depends_on` adds `p6-f02-17-local-order-makes-the-book`, the last A card on `src/app`, `orders` and the shared screen test files, so this hardening runs after A on them (collision check, `plans/milestones.md` §A); its findings do not change A's behaviour. No criterion changed.
- 2026-12-30 s-Prashants-MacBook-Pro-cf9b085a (planner, `p5-a22-remodule-screens` AC3, AC5; ADR 0011 and ADR 0013 accepted): modules unchanged: `src/app` stays whole (ADR 0013 Decisions 3 and 5, owner-delegated: recommended option). Why gains the entry behind each edge. No criterion changed.
- 2026-12-30 s-Prashants-MacBook-Pro-cf9b085a (planner, `p5-a22-remodule-screens` round 1 Medium 3; coordinator exception to rule 6, owner-delegated 2026-12-30: recommended option): AC5's list for `src/app` is pinned to `src/app/<route>/conditionals.known.ts` (a route folder this card holds through `src/app`), not a new root file, so neither this card nor `p6-languages-catalogue-per-feature` (AC4, the root-files test) has to stop and release whichever lands first. AC5's intent is unchanged; only the path is fixed.
- 2026-12-31 s-Prashants-MacBook-Pro-8ed7bbeb: claimed.
- 2026-12-31 s-Prashants-MacBook-Pro-8ed7bbeb: pre-review at `759ccb8`: OK, all checks passed; the card's tests 24 pass, 0 fail; review tier full (effort xhigh).
- 2026-12-31 s-Prashants-MacBook-Pro-8ed7bbeb (implementer): released to review. For the coordinator: (1) `architecture/module-map.md:71` and ADR 0010 (line 77)
  still say `test/helpers/conditionals.ts` lists the conditionals: they now live in each module's or route folder's `conditionals.known.ts`
  (ADR 0010 is accepted: a superseding note or a map row, not an edit; the map row is `p6-f02-tooling-adr-and-map-rows`' kind). (2) Residual
  risks: `findConditionals` now builds a TypeScript program over `src` (about 2-8 s here under load); the key closure over-approximates
  (a template such as `form.error.${field}` owns every `form.error.*` key), so a wrong key of the same family still passes; a key two
  branches draw proves only one reached. (3) The `order-form-app.test.ts` Chrome `ENOTEMPTY` flake hit run 52827477569; a bug card for
  `test/helpers/chrome.ts`'s `rmSync` (retry on ENOTEMPTY) would stop it, if none is filed yet.
- 2026-12-31 s-Prashants-MacBook-Pro-8ed7bbeb: released to review/ (round 1). 
- 2026-12-31 s-Prashants-MacBook-Pro-8ed7bbeb: coordinator 2026-12-31: narrow merge suite; full suite green on GitHub run https://github.com/kindimelokids/ebook-app/actions/runs/52838133513 (head `3dc06f8`). `merge-card.sh --tested 3dc06f8`, suite `tsc` + conditionals, tsx-modules, package-scripts, orders-local-make (90 pass): merged at `165471b`.
- 2026-12-31 s-Prashants-MacBook-Pro-8ed7bbeb: released to done/. round 1 PASS; 3 follow-ups
