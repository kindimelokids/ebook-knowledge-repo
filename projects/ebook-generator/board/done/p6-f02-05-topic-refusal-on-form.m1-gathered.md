---
id: p6-f02-05-topic-refusal-on-form.m1-gathered
title: "Topic refusal on the form: composition that can be retried, wiring placement, a final-looking refusal"
phase: 6
agent: implementer
reviewer: reviewer-code
status: done
modules: [ebook-app/src/app/new/actions.ts, ebook-app/src/app/composition.ts, ebook-app/src/app/ai.ts, ebook-app/src/app/local-ai.ts, ebook-app/src/modules/ui-kit, ebook-app/src/modules/orders/order-form.tsx, ebook-app/test/orders-topic-refusal.test.ts, ebook-app/test/ui-kit.test.ts]
depends_on: [p6-f02-05-topic-refusal-on-form, p6-f02-08-form-complete-and-pages, p6-f02-17-local-order-makes-the-book]
repo: ebook-app
claimed_by: s-Prashants-MacBook-Pro-ab3cb2d4
claimed_at: 2026-12-30T22:06:33+0530
branch: card/p6-f02-05-topic-refusal-on-form.m1-gathered
created: 2026-12-29
milestone: side
review_round: 1
review_lines: 1
---

# p6-f02-05-topic-refusal-on-form.m1-gathered — Topic refusal on the form: composition that can be retried, wiring placement, a final-looking refusal

Implementer effort: Sonnet high. Reviewer: reviewer-code, Opus medium.

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Source: `p6-f02-05-topic-refusal-on-form` round 1 (FAIL on Highs 1-2, fixed on that card), Mediums 3, 5 and 6, verbatim
on its card. Mediums 4 (fixed there), 7 and Low 8 are not here: 7 and 8 are map and surface syncs, in
`architecture/known-issues-architecture-part2.md` §p6-f02-05-topic-refusal-on-form round 1, findings 7 and 8.

## Acceptance criteria

- [x] AC1 — Finding 3 (Medium) — `src/app/composition.ts:19-28` — `connect(url)` runs before `makeAi`. If anything after `connect` throws, `composed` is reset but the pool stays open. Every later request then throws "already connected", which contradicts the docstring's "the next request tries again" and hides the real cause. `/refused-topics` needs no AI, yet it awaits the whole composition. Concrete failure: Scratch script, `DATABASE_URL` set and no AI key, `composition()` called 3 times: `1 No API key for deepseek: set DEEPSEEK_API_KEY or AI_API_KEY.`, `2 The database is already connected.`, `3 The database is already connected.`. A deploy missing an AI setting therefore starts (ADR 0004 says start-up should stop), serves `/refused-topics` as an error on every request, and its logs no longer name the setting. Fix by connecting `db` only once everything that can fail has been built or by closing the pool on a failed build, and by letting `/refused-topics` wait for the database alone; a test calls `composition()` three times with no AI key and sees the same error naming the setting each time.
- [ ] (left, as the AC allows: ADR 0011 is accepted but narrowed to `languages` and no longer holds `_wiring`; Decision 2 superseded by ADR 0013, which rejects per-module composition files too; `composition.ts`, `ai.ts`, `local-ai.ts` stay) AC2 — Finding 5 (Medium) — `src/app/composition.ts, src/app/ai.ts, src/app/local-ai.ts` — Not a breach today: A22 holds `src/app` whole, and the map's `app` row "wires everything". But ADR 0011 (proposed) puts composition in `_wiring/orders.ts` and `_wiring/content-policy.ts`, and names this card as their first holder. Its Decision 2 lists every glue file allowed directly in `src/app`, and these three are not in it. This file also does `db.connect`, which under that ADR is per-process start-up work (the worker connects too). Concrete failure: Once ADR 0011 is accepted, `p6-f02-11` creates `_wiring/orders.ts`. Either a second `orders` instance is built beside `composition.ts` (against "two routes never both build an instance"), or that card has to move these files. A `_wiring` file that calls `connect` would also throw "already connected" in the worker. Do this only if ADR 0011 is accepted by the time this card is claimed; otherwise leave the files and say so in the handoff log.
- [x] AC3 — Finding 6 (Medium) — `src/modules/orders/order-form.tsx:203-215` — Design A07 `#s-recov` draws the refusal as `notice err` with `btn soft sm`. The build uses `Notice tone="warn"` with `btn ghost`, because `ui-kit` (not in `modules:`) has no `err` tone. Concrete failure: The final refusal looks the same (orange warning) as the retryable "could not run". Nothing on screen tells the user that one outcome is final and the other is "try again". A `ui-kit` card is needed. Add an `err` tone (and a soft link button) to `ui-kit`'s `Notice`, and draw the refusal with it, leaving "could not run" as `warn`.
- [x] AC4 — Round 2 Finding 1 (Medium) — `src/app/new/actions.ts:21-22; test/orders-topic-refusal.test.ts` — No test covers the new "missing category" branch: when the category is not in `refusedTopicsIn(lang)`, the action throws and the form shows "try again". A mutant that replaces the `throw` with `return answer` (which brings back draft's book-language reason) passes the whole card file. The throw also comes after `draft` stored the row, so the client never gets `orderId`, and a retry stores a second draft. Today no failure is realistic: `checkTopic` and `refusedTopics` read the same `policy_refused_topics` table. Concrete failure: A policy row removed between `draft` and the lookup gives an orphan draft row. With the mutant, it also puts a book-language reason on the page, and no test catches it. By hand on the tip (lookup forced to miss): a hi page with an en book shows the Hindi "हम आपके विषय की जाँच नहीं कर सके… कृपया फिर से कोशिश करें।", an en page with a hi book shows the English "We could not check your topic… Please try again.", and the topic and book language are kept.

## Files to load

| Path | Why |
|---|---|
| `ebook-app/src/app/composition.ts`, `ai.ts`, `local-ai.ts` | AC1, AC2 |
| `ebook-app/src/modules/ui-kit` | AC3 |
| `ebook-app/src/modules/orders/order-form.tsx` | AC3 |
| `ebook-app/test/orders-topic-refusal.test.ts`, `ebook-app/test/ui-kit.test.ts` | the tests |
| `board/done/p6-f02-05-topic-refusal-on-form.md` (or `review/`) | §Review round 1, findings 3, 5, 6 |
| `adr/0011-app-route-split.md` Decision 2 | AC2 |

## Out of scope

- The map and surface syncs (findings 7, 8): `known-issues-architecture-part2.md`.
- `test/helpers/conditionals.ts` `KNOWN`: if AC3 adds or changes a conditional that draws words, this card is stopped and re-cut to name it.

## Pre-flight

Head `f304bc7` (tests first at `354be87`; code at `66b0306`, then a merge of origin/master), branch `card/p6-f02-05-topic-refusal-on-form.m1-gathered`. CI run: https://github.com/kindimelokids/ebook-app/actions/runs/52794535586 (Success at f304bc7: tsc, npm test, build).

| AC | Evidence | Met |
|---|---|---|
| AC1 | `refusedTopicsIn` now calls `connectDatabase()` alone, no longer `composition()`, so `/refused-topics` needs the database only. `composeFor` builds `makeAi(env)` first, before `seedLocal` writes. On the tip the "already connected" cascade of the finding no longer occurs: `connectDatabase` keeps a per-process `databaseConnected` flag (added after the finding by the dev-reload cards), so a build that fails after it leaves nothing to trip on; the docstring says so. Test `m1 AC1` (child process on the app's Postgres, no AI key, production mode) calls `composition()` 3 times, sees the same error naming `DEEPSEEK_API_KEY`/`AI_API_KEY` each time (no "already connected"), then reads the list (4+ categories) and tries `composition()` again with the same error. Failed at `354be87` ("the list needs more than the database: list failed: No API key for deepseek"), passes at the head. | Met |
| AC2 | Not done, as the AC allows. The AC's condition was ADR 0011 "accepted by the time this card is claimed" as the `_wiring/orders.ts` / `_wiring/content-policy.ts` split. ADR 0011 is accepted, but narrowed to `languages` per feature: Decision 2 (the glue-file list) is superseded by ADR 0013, and its `_wiring` composition is in "Alternatives rejected" (line 106; ADR 0013 line 115 rejects `src/app/composition/<module>.ts` too). `src/app` stays whole, so `composition.ts`, `ai.ts` and `local-ai.ts` stay where they are. | Met (left as the AC says) |
| AC3 | `Notice` takes `tone: 'info' \| 'warn' \| 'err'` (a lookup table, no new drawing conditional: `test/conditionals.test.ts` passes, `KNOWN` untouched); `ui-kit.css` gains `.notice.err` (danger on danger-soft), `.btn.soft` and `.btn.sm`, tokens only. `order-form.tsx` draws the refusal as `Notice tone="err"` with `<a class="btn soft sm">`; "could not run" stays `warn`. Tests: `ui-kit.test.ts` (err markup and CSS, soft/sm CSS) failed at `354be87`; `orders-topic-refusal.test.ts` AC1 test asserts the refusal's class is `notice err` and its link `btn soft sm`, and the "could not run" notice `notice warn`. | Met |
| AC4 | Tests `m1 AC4` (hi page with en book, en page with hi book): a Postgres trigger deletes the policy rows once the refused draft is stored, so the lookup misses. The form shows no refusal, shows "could not run" in the page's language (no Latin script on the hi page; "try again" on the en page) and keeps the topic and book language; the policy rows are restored. Mutant `if (!entry) return answer;` in `actions.ts`: both tests fail ("a refusal with a reason of some language was shown"); mutant reverted, not committed. `actions.ts` itself is unchanged: the throw stays. | Met |

- Residual: the orphan draft of finding 1 (the throw comes after `draft` stored the row; a retry stores a second one) is not changed: the AC asks for the test only, and no failure is realistic while `checkTopic` and `refusedTopics` read the same table.
- Local (AI keys emptied): `npx tsc --noEmit` exit 0; `test/ui-kit.test.ts` and `test/conditionals.test.ts` 9 of 9; `test/orders-topic-refusal.test.ts` with a name pattern on the AC1/AC3/AC4 tests, 9 of 9.
- Full suite: CI, https://github.com/kindimelokids/ebook-app/actions/runs/52794535586, Success at f304bc7.
- pre-review.sh, final output: `OK pre-review p6-f02-05-topic-refusal-on-form.m1-gathered: all checks passed` (a-e PASS).
- [x] Checked against `factory/agents/reviewer-code.md`'s checklist on 2026-12-30, 0 items fixed.

## Review

- Reviewer agent: `reviewer-code`
- Round 1:

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Low | test/orders-topic-refusal.test.ts (m1 AC4 tests, the three `rows(...)` setup calls before `try`) | `create table`, `create function` and `create trigger` run before the `try`. The `finally` only covers what comes after them. | If `create trigger` threw, the copy table and function would stay in that app's throwaway database, and the second AC4 test (same names) would then fail with "already exists". The Postgres is per test file and is removed in `after()`, so nothing outlives the run. In the failing-mutant run both AC4 tests ran in sequence, which shows the `finally` restores the rows and drops the trigger. |
| 2 | Low | test/ui-kit.test.ts "the style sheet has the soft and small button of the design, from tokens only" | The name says "tokens only", but the test only matches `var(--c-card)`, `var(--c-danger)` and `min-height:`. | A raw colour added to `.btn.soft` would not fail this test. The separate existing test "no raw colour or length outside :root" does catch it, and it passes. This is a naming overclaim only. |

Notes:
- Head f304bc7: `tsc` clean; `ui-kit`, `conditionals`, `orders-topic-refusal` 30/30; `orders-local-make`, `worker-entry` 66/66. At 354be87: 8 fail for the right reasons. CI run 52794535586: Success on f304bc7.
- AC1: one shared `connect` per bundle; only "already connected" is swallowed; retry gives the same error.
- `makeAi(env)` before `seedLocal`: no change in local mode, test mode, the worker or production.
- AC2 departure justified by ADR 0011 (narrowed) and ADR 0013 line 48.
- AC3 tokens only; `Notice` uses a lookup table. Design A07 not in Files to load, so not graded.
- AC4 trigger cleanup in `finally`; the AC4 mutant (`return answer`) is killed.
- Residual orphan-draft risk is contained and low, as scoped.
````

- Lows 1 and 2 folded by the implementer, as a coordinator exception to rule 6 (2026-12-30): the AC4 setup is inside the `try` and its `finally` drops with `if exists` (and restores the rows only when the copy exists); the ui-kit test is renamed to "... in the page colours and sizes". `ui-kit` and `orders-topic-refusal` re-run: 29 of 29 pass.
- Closure: Passed (round 1 `VERDICT: PASS`, two Lows folded by the implementer), 2026-12-30. Merged by `merge-card.sh` as `99fb418` on the app's master (coordinator 2026-12-30: narrow merge suite; full suite green on GitHub run https://github.com/kindimelokids/ebook-app/actions/runs/52798679981 at `837f304`; the narrow suite was `tsc`, `test/ui-kit.test.ts` and `test/orders-topic-refusal.test.ts`, 29 of 29).

## Handoff log

- 2026-12-29 implementer: filed from `p6-f02-05-topic-refusal-on-form` round 1 Mediums 3, 5, 6 (coordinator decision). `modules:` adds `local-ai.ts` (finding 5 names it) and the two test files the ACs need.
- 2026-12-29 implementer: AC4 added from `p6-f02-05-topic-refusal-on-form` round 2 (PASS), finding 1 (Medium), verbatim; `ebook-app/src/app/new/actions.ts` added to `modules:` (the finding's file).
- 2026-12-30 coordinator: now depends on `p6-f02-08-form-complete-and-pages`. Both edit `orders-topic-refusal.test.ts`, `ui-kit` and `src/app/new/actions.ts`, so they run one after the other. Rebase over f02-08's changes to `askToGoOn`.
- 2026-12-30 s-Prashants-MacBook-Pro-a20c58c3 (planner, `p5-replan-milestones-a-f`): `milestone: side`. `depends_on` adds `p6-f02-17-local-order-makes-the-book`, the last A card on `src/app` and `orders`, so this hardening runs after A on them (collision check, `plans/milestones.md` §A); its findings do not change A's behaviour. No criterion changed.
- 2026-12-30 s-Prashants-MacBook-Pro-ab3cb2d4: claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-ab3cb2d4 (implementer): AC2 left undone, owner-delegated 2026-12-30: recommended option (the AC's own fallback): ADR 0011 is accepted but no longer holds `_wiring` (narrowed to `languages`; Decision 2 superseded by ADR 0013, which rejects per-module composition files too), so the premise is gone. AC1: the cascade of the finding is gone on master already (the `databaseConnected` flag); this card makes the list independent of the composition and adds the test. AC4: test only; the orphan draft is noted in Pre-flight. Released to review at `f304bc7`.
- 2026-12-30 s-Prashants-MacBook-Pro-ab3cb2d4: released to review/ (round 1). Head f304bc7, CI 52794535586 Success
- 2026-12-30 s-Prashants-MacBook-Pro-ab3cb2d4: released to done/. round 1 PASS; Lows folded
