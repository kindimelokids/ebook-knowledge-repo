---
id: p6-f02-01-order-form.m2-gathered
title: "Rendered check follow-ups: the shapes it misses, a KNOWN list each module owns, the hook on registerHooks, and four Lows"
phase: 6
agent: implementer
reviewer: reviewer-code
status: in-progress
modules: [ebook-app/test/helpers/conditionals.ts, ebook-app/test/helpers/explore.ts, ebook-app/test/helpers/rendered.ts, ebook-app/test/helpers/tsx-hooks.ts, ebook-app/test/helpers/tsx-register.ts, ebook-app/test/conditionals.test.ts, ebook-app/test/explore.test.ts, ebook-app/test/rendered-words.test.ts, ebook-app/test/tsx-modules.test.ts, ebook-app/test/package-scripts.test.ts, ebook-app/src/app, ebook-app/src/modules/orders, ebook-app/src/modules/ui-kit]
depends_on: [p6-f02-01-order-form.m1-gathered, p6-f02-17-local-order-makes-the-book]
milestone: side
repo: ebook-app
claimed_by: s-Prashants-MacBook-Pro-8ed7bbeb
claimed_at: 2026-12-31T00:43:40+0530
branch: card/p6-f02-01-order-form.m2-gathered
created: 2026-12-29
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

- [ ] AC1 — Round 2 finding 1 (Medium), word for word. Done when each of (a)-(d) is found by the check or named as a limit in the
  test's own description, and the stated limit about 5000 pages is corrected (99999 is tried).

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| R2-1 | Medium | test/helpers/conditionals.ts:18-29, 47-51 (`draws`, `visit`); test/helpers/explore.ts:72, 78 (button scope); card AC15 "Limits, plainly" | Some shapes are missed both by the parser and by the drive, and the card does not state all of them as limits. It states `switch`, `.map` over state and lookup tables. It does not state four others. (a) A branch that is a plain string, with no JSX and no `t(`: `{c && 'x'}`, or `hint={c ? 'x' : ''}`. (b) A branch that is a variable: `{c && msg}`, where `msg` holds JSX. (c) A conditional inside a `.ts` helper, because only `.tsx` files are parsed. (d) A button inside the form but outside every `[data-step]`: the drive never presses it. The stated limit "a rule at 5000 pages is not found" is also wrong, because the value 99999 reaches it. | I wrote each probe into the real `order-form.tsx` and `form-model.ts`, with the condition `Number(form.pages) > 100000` (no value the drive tries is that large). Neither `conditionals.test.ts` nor the rendered check reported any of these: `{c && 'LiteralFar words'}`; `const revMsg = <p>…</p>; {c && revMsg}`; `probeHelper()` in `form-model.ts` returning English; a `switch (true)` component; `[…].filter().map()`. With the condition at `> 500` each one was read. `<Hint>{lit ? 'Retry soon' : ''}</Hint>` was read after the button press but never listed. A `<button>` placed in the form outside the steps was never pressed. "Could not send" behind it was not read, and was reported only because `sent &&` draws JSX. |

- [ ] AC2 — Round 2 finding 2 (Medium), word for word. Done when an empty `reaches`, or a key the branch does not own, fails the
  suite, and a listed conditional is proved reached.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| R2-2 | Medium | test/helpers/conditionals.ts:63 (`reaches: Key[]`); test/rendered-words.test.ts:161-166 | `reaches` may be an empty list, and nothing ties a key to the branch it is listed for. The "reached" test passes if the key's Hindi text appears anywhere in any reading of any page. So once a conditional is reported, a `KNOWN` entry can silence it without the drive ever reaching it. | A later card adds `{quoteError && <Notice title="Could not price">…</Notice>}` behind a button outside the step (#1d). `conditionals.test.ts` reports it. The English text has no catalogue key, so the author lists `{ condition: 'quoteError', reaches: [] }`, or names a key that is always shown (`'form.back'`). Both AC15 tests pass, and the English is never read. No current entry does this. |

- [ ] AC3 — Round 1 Lows 6-9, word for word (row 7, the `process.execArgv` rule, is carried by `p6-f02-tooling-adr-and-map-rows`
  AC2: confirm it is there and tick it):

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| R1-6 | Low | test/helpers/tsx-hooks.ts:3 | `typescript` is imported eagerly in every Node process that has the hook, even when no `.tsx` is loaded. | `node --import ./test/helpers/tsx-register.ts -e ""` takes 0.45 s, against 0.05 s without the hook. Over 17 test files that is about 7 s per `npm test`. Every child spawned with `childExecArgv` (f02-04) pays it again. |
| R1-7 | Low | card §Handoff log item 1 (proposed ADR); app repo docs | The rule that a process spawned from a test must be given the hook through `process.execArgv` appears in neither the proposed ADR text nor the app repo. The hand-run command is only in the card's log and in f02-04's VERIFY.md. | Verified: from a test under the hook, `spawn(process.execPath, [script])` that imports `orders/index.ts` exits 1 with `ERR_UNKNOWN_FILE_EXTENSION ".tsx"`. With `...process.execArgv` it loads. f02-04 at head 1da538a already does this (`childExecArgv`). The next suite that spawns a child would find out by failing. |
| R1-8 | Low | test/package-scripts.test.ts:22, 35 | The cleanup removes only `tests/throwaway-<pid>`. | In a checkout that has no `tests/`, every `npm test` leaves an empty `tests/` directory. Git does not track it, so nothing breaks. |
| R1-9 | Low | commits 0114e8d, fb796ad, b030e25, 930dbfe | In three commits the tests went in together with the fix. I reverted to base 14e521c locally, and the new tests do fail there: package-scripts fails 3/3, tsx-modules fails with `ERR_UNKNOWN_FILE_EXTENSION`, and chrome-finder fails on a missing export, which is an import error. 930dbfe also changes `TEXTS` from `'x'` to `'क'`, so at 5c8ebd8 the "no English word" test also failed on the letter the test itself typed. | Nothing breaks now. The record that the tests failed first is weaker than the log says. |

- [ ] AC4 — Move the tsx hook from `module.register` to `module.registerHooks` (DEP0205; ADR 0010's follow-up;
  `known-issues-architecture.md` §14).
- [ ] AC5 — Move `KNOWN` out of `test/helpers/conditionals.ts` into a list each module owns (e.g.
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

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`, Opus at `high`
- Round 1: pending

## Handoff log

- 2026-12-29 coordinator (via the implementer of `p6-f02-01-order-form.m1-gathered`): seeded at that card's closure. Implementer Sonnet `high`; reviewer-code Opus `high`. `modules:` names `src/app`, `orders` and `ui-kit` besides `ebook-app/test`, because AC5 puts a list into each; the coordinator asked for `ebook-app/test` only: trim it if AC5 is cut. `package.json` is not declared: Low 8 needs only the test. Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3 (planner, `p5-speedup-milestones` AC1): `ebook-app/test` in `modules:` replaced by the exact test files this card creates or edits, so cards on other test files can run beside it (`claim.sh` compares exact strings). A test file or helper not in `modules:` is an undeclared module: claim-protocol §Module exclusivity. No criterion changed. AC5's removal of the screen cards' `ebook-app/test` entries now reads: remove `ebook-app/test/helpers/conditionals.ts` from them, and `explore.ts`, `rendered.ts`, `rendered-words.test.ts` where the card no longer edits them.
- 2026-12-30 s-Prashants-MacBook-Pro-a20c58c3 (planner, `p5-replan-milestones-a-f`): `milestone: side`. `depends_on` adds `p6-f02-17-local-order-makes-the-book`, the last A card on `src/app`, `orders` and the shared screen test files, so this hardening runs after A on them (collision check, `plans/milestones.md` §A); its findings do not change A's behaviour. No criterion changed.
- 2026-12-30 s-Prashants-MacBook-Pro-cf9b085a (planner, `p5-a22-remodule-screens` AC3, AC5; ADR 0011 and ADR 0013 accepted): modules unchanged: `src/app` stays whole (ADR 0013 Decisions 3 and 5, owner-delegated: recommended option). Why gains the entry behind each edge. No criterion changed.
- 2026-12-30 s-Prashants-MacBook-Pro-cf9b085a (planner, `p5-a22-remodule-screens` round 1 Medium 3; coordinator exception to rule 6, owner-delegated 2026-12-30: recommended option): AC5's list for `src/app` is pinned to `src/app/<route>/conditionals.known.ts` (a route folder this card holds through `src/app`), not a new root file, so neither this card nor `p6-languages-catalogue-per-feature` (AC4, the root-files test) has to stop and release whichever lands first. AC5's intent is unchanged; only the path is fixed.
- 2026-12-31 s-Prashants-MacBook-Pro-8ed7bbeb: claimed.
