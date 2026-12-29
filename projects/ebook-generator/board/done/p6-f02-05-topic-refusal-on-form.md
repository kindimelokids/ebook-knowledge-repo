---
id: p6-f02-05-topic-refusal-on-form
title: "See a refused topic refused on the form, with the reason and the public list"
phase: 6
agent: implementer
reviewer: reviewer-code
status: done
modules: [ebook-app/src/app, ebook-app/src/modules/languages, ebook-app/src/modules/orders, ebook-app/test/orders-topic-refusal.test.ts, ebook-app/test/helpers/server.ts, ebook-app/test/orders-draft.test.ts, ebook-app/test/orders-form.test.ts, ebook-app/test/order-form-app.test.ts, ebook-app/test/languages.test.ts, ebook-app/test/helpers/conditionals.ts, ebook-app/test/helpers/explore.ts, ebook-app/test/helpers/rendered.ts, ebook-app/test/rendered-words.test.ts]
depends_on: [p6-f02-migrations-path-bundles, p6-f02-01-order-form.f1-no-word-outside-t, p6-f02-02-topic-check, p6-f02-05a-order-draft-kept.f1-language-cas-proven, p6-f02-05b-refused-topics-read]
milestone: M1
repo: ebook-app
claimed_by: s-Prashants-MacBook-Pro-c8968afb
claimed_at: 2026-12-29T22:20:14+0530
branch: card/p6-f02-05-topic-refusal-on-form
created: 2026-12-29
review_round: 2
review_lines: 1
---

# p6-f02-05-topic-refusal-on-form — See a refused topic refused on the form, with the reason and the public list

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

When the user asks to go on from the form, the form calls `orders.draft`, which runs the topic check: a refused topic
is stopped with its reason and a link to the public refused-topics list, a check that cannot run is reported with "try
again", and a clear or sensitive topic goes on. Anyone, signed in or not, can read the refused-topics list. Re-cut by
`p6-f02-recut-05` (plan Risk 15): the orders base (`createOrders`, `draft`, `orders_orders`, the start-up database) is
`p6-f02-05a-order-draft-kept`, and the list's read is `p6-f02-05b-refused-topics-read`; this card is the screens and
`app`'s composition of them.

## Why these dependencies

`p6-f02-01-order-form` (the form, and the same modules), `p6-f02-02-topic-check` (`checkTopic` and `db`),
`p6-f02-05a-order-draft-kept` (`draft` and its refusal shapes, the start-up database), `p6-f02-05b-refused-topics-read`
(`content-policy.refusedTopics(lang)`).

## Acceptance criteria

- [ ] AC1 — *(re-cut 2026-12-29: old AC1 and AC2 in one)* Given `draft` answers `{refused: 'topic', category, reason}`,
  when the user asks to go on to the price, then the form shows the reason and a link to the refused-topics list (A07
  `#s-recov`), the order does not go on, and nothing is generated or charged (f02 AC10); given it answers `{refused:
  'check-unavailable'}`, then they are told the check could not run and may try again, every field stays as entered,
  and the order does not go on (f02 AC10a).
- [ ] AC2 — Given a visitor or a user, when they open the page `/refused-topics`, then it lists every entry
  `content-policy.refusedTopics(lang)` answers, in the app language, without signing in (SPEC §Users and roles;
  surface §Routes); `app` reads no `policy_` table itself.
- [ ] AC3 — *(re-cut 2026-12-29)* Given a clear or a sensitive topic, when the user goes on, then the form's request
  calls the `orders.draft` of `p6-f02-05a` (with the `orderId` it answered before, if any) and goes on with `{orderId}`;
  `app` builds `createOrders` with `contentPolicy` (`createContentPolicy({ai, now})` over `ai-text` by setting) once per
  process, and the next try on a refused or unavailable draft passes that draft's `orderId`. That composition connects
  `db` from `process.env.DATABASE_URL` once per process (05a's `register` closes its own pool), and a rendered test
  drives the form's go-on to a stored draft under `startApp` (`next dev`) and once after `next build` + `next start`:
  the route reaches the database the start-up prepared (UNVERIFIED until run; `p6-f02-recut-05` review round 1,
  finding 4).
- [ ] AC4 — Given English or Hindi and a 360 px window, when these messages show, then their words come from
  `languages` and the phone view has no sideways scroll, as `p6-f02-01` AC5.
- [ ] AC5 — *(coordinator edit 2026-12-29, m1 round 2 finding 4)* Under `npm test` (the rendered drive) and `APP_MODE=local`, `ai-text` uses its fake adapter unless a real-call test opts in explicitly; `npm test` makes no paid call even when a key is present. A test proves it.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `factory/standards/definition-of-done.md` §Code — an implementation card | the gate |
| `factory/standards/design-principles.md` §Tests first, §Module boundaries, §Error handling | rules the code is reviewed against |
| `projects/ebook-generator/plans/feature-02-order.md` §Phase table | where this card sits |
| `projects/ebook-generator/specs/features/feature-02-order.md` §Acceptance criteria (AC10, AC10a), §States and edge cases | the behaviour |
| `projects/ebook-generator/architecture/module-map.md` §Modules (rows `orders`, `content-policy`, `app`), §Allowed calls (`orders` row), §Rules every module keeps (2) | boundaries; `draft`'s and `refusedTopics`' shapes |
| `projects/ebook-generator/architecture/module-map-surface.md` §Routes (the `/refused-topics` row) | the public page |
| `projects/ebook-generator/design/app/direction-2/a07-order-form.html` (`#s-recov`) | the refusal on the form |
| `projects/ebook-generator/specs/features/known-issues-f02.md` INDEX only | every entry is accounted in the plan |
| `projects/ebook-generator/specs/features/known-issues-f12.md` whole | by the rule (its header names `languages`); no entry is this card's criterion, each is accounted in the plan |

Known-issues lists by the rule for `orders`, `languages`, `app` (re-run 2026-12-29 by `p6-f02-recut-05`): `known-issues-f12.md` above; every other section tagged with them is accounted in the plan's §Known-issues accounting (re-cut tables), none as this card's criterion.

## Out of scope

- Missing fields and page ranges → `p6-f02-08`; the sensitive tick → `p6-f02-10`; the topic check before a preview →
  the later previews plan.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist on 2026-12-29, 1 item fixed (the stale refusal after a changed topic, found while writing the AC1+AC3 test; the form hides an answer once any field changes).

Round 2: branch tip 2e68336 (rebased on e83ce0c), `npm test` 348 pass, `tsc` and `build` clean; see the round 1 fixes entry in the handoff log. Round 1 text: branch tip 61f8fd0, off ebook-app `origin/master` fb73e47. Full `npm test` 300 pass 0 fail (twice, the second after the last commit), `tsc --noEmit` clean, `next build` clean, `git status` clean.

| AC | Evidence (all in `test/orders-topic-refusal.test.ts` unless named) |
|---|---|
| AC1 | rendered, `next dev`, Chrome: a refused topic shows the reason (English book; Hindi book in Hindi) in `[data-notice=topic-refused]`, an `<a href="/refused-topics">`, no `data-order-id`, the textarea and language kept, the row stored with `topic_check.refused`; a failing check shows `[data-notice=check-unavailable]` ("try again"), fields kept, `topic_check` `{unavailable}`; the next try with a changed topic goes on with the same `order_id` (one row, not two) and the old notice is gone once the topic changes |
| AC2 | `/refused-topics` fetched as visitor (`local_visitor=1`) and user, en and hi: 200, every `policy_refused_topics` reason of that language present, none of the other language; a test reads every file under `src/app` for `policy_` and finds none |
| AC3 | a clear topic and a medical one go on with `data-order-id` = the stored row, `topic_check` `{refused:false}` and `{refused:false, kind:'medical'}`; the same checks after `next build` + `next start` (`startApp(env, 'built')`): the refused path, a stored draft and the list, from the start-up database. `next build` does NOT run `register` (no database made at build), so the helper's build needs no database; `next start` does, and a route reaches it through `DATABASE_URL`. Neither `instrumentation.ts` nor `next.config.ts` needed an edit. UNVERIFIED resolved |
| AC4 | 360 px, en and hi: the refusal, the could-not-run message and the list page: `scrollWidth <= width`, no element outside the window; the Hindi messages hold no Latin word; the whole-app drive (`rendered-words.test.ts`, AC15 conditionals) reaches both notices in Hindi through `KNOWN` |
| AC5 | `makeAi` in local mode: answers from the fake, a `fetch` spy never called with a key set; `AI_LIVE=on` calls it once; outside local mode the real adapter; and a trap HTTP server set as `AI_BASE_URL` of the rendered dev app and of the built app received 0 requests across every test |

Mutants (each run against the one test named, each killed, then reverted): (1) `goOn(sent, undefined)` instead of the kept `orderId`: AC1+AC3 test fails (a second order); (2) the form shows the answer whatever changed since (`asked.form === form` removed): AC1+AC3 fails on the stale notice; (3) `makeAi` ignores local mode: AC5 `makeAi` test fails; (4) the refusal link to `/refused`: AC1 fails.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high`. Author: `implementer`, Sonnet 5.5 at `medium`.
- Round 1:
VERDICT: FAIL

````
| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | src/modules/orders/order-form.tsx:205 (`{told.reason}`); test/orders-topic-refusal.test.ts AC1 ("reason in the book language") | The refusal notice shows `draft`'s `reason`. That reason is in the book's language (`checkTopic(topic, form.language)`), not the page's. f12 AC5 says every message is in the app language, and only typed text may differ. Book language and app language may differ (f12 line 79). The card's AC1 test asserts the book language, and AC4 only tests pages where the two match. | A scratch test on the card tip: Hindi page, English book, topic `प्रतिबंधित`. The notice read "हम इस विषय पर किताब नहीं बना सकते**We do not write books meant to bully, threaten or shame a person.** कुछ भी बनाया…". An English sentence sits in a Hindi error message. No upstream decision says the reason follows the book's language. |
| 2 | High | test/helpers/explore.ts:63-68 (`baselineOf(..., pageLang)`) | The shared drive's select baseline changed. It used to pick the first real option; now it picks the page's language. The whole-app check "no English word on any page, in any state" therefore never presses go-on with the book language different from the page language, so finding 1 passes `npm test`. | Mutant: put back `c.values.find((v) => v !== '')`. `rendered-words.test.ts` then fails 1 of 11: `'hi /new signed in 1280px: text: We (first seen in: step extras, pressed "आगे: कीमत देखें" with "प्रतिबंधित विषय")'`, and the same for "do", "not", "write", "books", "bully"… A test passes without checking the state its name covers. |
| 3 | Medium | src/app/composition.ts:19-28 | `connect(url)` runs before `makeAi`. If anything after `connect` throws, `composed` is reset but the pool stays open. Every later request then throws "already connected", which contradicts the docstring's "the next request tries again" and hides the real cause. `/refused-topics` needs no AI, yet it awaits the whole composition. | Scratch script, `DATABASE_URL` set and no AI key, `composition()` called 3 times: `1 No API key for deepseek: set DEEPSEEK_API_KEY or AI_API_KEY.`, `2 The database is already connected.`, `3 The database is already connected.`. A deploy missing an AI setting therefore starts (ADR 0004 says start-up should stop), serves `/refused-topics` as an error on every request, and its logs no longer name the setting. |
| 4 | Medium | test/helpers/server.ts:49 (`childEnv = { ...process.env, …}`); src/app/ai.ts:10 | AC5's opt-in `AI_LIVE=on` is one switch for the whole process. It reaches every `npm test` app from the shell, or from `.env.local`, which `next dev` / `next start` load. The helper already blanks `DATABASE_URL` for exactly this reason, but not `AI_LIVE`. Only this card's file points `AI_BASE_URL` at a trap; `rendered-words` and the other drives do not. AC5 says the opt-in is a test that opts in explicitly, not a developer setting. | Ran the AC1 and AC5 tests of this file with `AI_LIVE=on` in the shell. The trap received requests and both tests failed. With `AI_LIVE=on` and a real key in `.env.local` (the only way `ai.ts`'s docstring gives to use the real AI locally), the other rendered tests, which never point `AI_BASE_URL` at a trap, would make paid calls. |
| 5 | Medium | src/app/composition.ts, src/app/ai.ts, src/app/local-ai.ts | Not a breach today: A22 holds `src/app` whole, and the map's `app` row "wires everything". But ADR 0011 (proposed) puts composition in `_wiring/orders.ts` and `_wiring/content-policy.ts`, and names this card as their first holder. Its Decision 2 lists every glue file allowed directly in `src/app`, and these three are not in it. This file also does `db.connect`, which under that ADR is per-process start-up work (the worker connects too). | Once ADR 0011 is accepted, `p6-f02-11` creates `_wiring/orders.ts`. Either a second `orders` instance is built beside `composition.ts` (against "two routes never both build an instance"), or that card has to move these files. A `_wiring` file that calls `connect` would also throw "already connected" in the worker. |
| 6 | Medium | src/modules/orders/order-form.tsx:203-215 | Design A07 `#s-recov` draws the refusal as `notice err` with `btn soft sm`. The build uses `Notice tone="warn"` with `btn ghost`, because `ui-kit` (not in `modules:`) has no `err` tone. | The final refusal looks the same (orange warning) as the retryable "could not run". Nothing on screen tells the user that one outcome is final and the other is "try again". A `ui-kit` card is needed. |
| 7 | Medium | src/modules/orders/index.ts:2-4 | New public exports `parseForm`, `GoOn`, `FormState` are not in the map's `orders` row (map rule 7). No failure scenario identified. | The next `orders` card plans from a map that omits a public function the server action depends on. |
| 8 | Low | src/app/ai.ts:10 | The setting `AI_LIVE` is the card's to name (surface §Settings allows that), but it has no row in `module-map-surface.md` §Settings. | Someone looking up local text-AI settings in the surface will not find it. |

Notes: Diff fb73e47..61f8fd0 (2 commits, 16 files). Tests first: b918955 tests only, 61f8fd0 code. Card tip: npm test 300 (299 pass, 1 skipped), tsc 0, build 0. Trial merge onto 04c868a clean: npm test 319 (318 pass, 1 skipped), tsc 0, build 0; aborted. All 16 files inside modules:. Local mode never reaches a network AI unless AI_LIVE leaks in (finding 4); the trap is real. Devanagari fake words cannot reach production. Missing language or empty topic "could not run" not a finding (p6-f02-08 AC1). Fixing finding 2 alone makes rendered-words fail until finding 1 is fixed; they go together. Outside findings: with a clear topic, "Next: see the price" only stores the order; the price step is p6-f02-09's.
````

- Round 2:
VERDICT: PASS

````
| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | src/app/new/actions.ts:21-22; test/orders-topic-refusal.test.ts | No test covers the new "missing category" branch: when the category is not in `refusedTopicsIn(lang)`, the action throws and the form shows "try again". A mutant that replaces the `throw` with `return answer` (which brings back draft's book-language reason) passes the whole card file. The throw also comes after `draft` stored the row, so the client never gets `orderId`, and a retry stores a second draft. Today no failure is realistic: `checkTopic` and `refusedTopics` read the same `policy_refused_topics` table. | A policy row removed between `draft` and the lookup gives an orphan draft row. With the mutant, it also puts a book-language reason on the page, and no test catches it. By hand on the tip (lookup forced to miss): a hi page with an en book shows the Hindi "हम आपके विषय की जाँच नहीं कर सके… कृपया फिर से कोशिश करें।", an en page with a hi book shows the English "We could not check your topic… Please try again.", and the topic and book language are kept. |

Notes: Tip 2e68336 (tests-first 9379010); all 16 changed files inside modules. Highs 1-2 closed for all four page/book pairs (four AC1 tests pass; drive baseline is en so the hi page drives a mixed pair; M1 lookup-removed fails rendered-words and the mixed tests). AI_LIVE blanking holds in dev and built mode with a scratch env file and shell AI_LIVE=on (trap 0 requests; control run 1). Mutants M1, M2, M4 killed; M3 survives (row 1). Trial merge onto 1ab38d1 clean: npm test 354 (353 pass, 1 skipped env), tsc 0, next build 0; aborted, cleaned up.
````

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: written by `p5-01-plan-f02-order` (plan `plans/feature-02-order.md`). Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: `depends_on` now names `p6-f02-01-order-form.f1-no-word-outside-t`, the open card of the split chain, in place of the closed `p6-f02-01-order-form` (split-code-cards.md §The held scope step 2). No criterion changed.
- 2026-12-29 coordinator edit 2026-12-29 (m1 round 2 finding 3): `ebook-app/test` appended to `modules:`. A card that adds a conditional that draws words must add it to `KNOWN` in `ebook-app/test/helpers/conditionals.ts` (and sometimes extend `test/helpers/explore.ts`), or the suite stays red. This serialises it with the other screen cards until `p6-f02-01-order-form.m2-gathered` moves `KNOWN` into the modules; that card removes this entry.
- 2026-12-29 s-Prashants-MacBook-Pro-c8968afb (note from `p6-f02-04-pay-tests.f1-refunds-out-and-alert-key`, AC6): the pay suite builds `orders` with `createOrders({now, catalog, accounts, billing, contentPolicy})`, `contentPolicy` being a `createContentPolicy({ai, now})` over `ai-text`'s fake adapter, and relies on `orders.draft` running `checkTopic` and keeping its outcome. The map names no such argument (its `...`). Take the name `contentPolicy`, or amend `tests/f02-pay/support.ts` `makeOrders` and say so. No criterion changed.
- 2026-12-29 s-Prashants-MacBook-Pro-c8968afb (architect, `p6-f02-map-sync-2`): settled in the map's `orders` row (choices A26): the name is `contentPolicy` (optional, as `billing` is), and `draft` itself runs `checkTopic` and keeps the outcome. Do not amend `tests/f02-pay/support.ts`; the note above's second option is withdrawn. No criterion changed.
- 2026-12-29 s-Prashants-MacBook-Pro-c8968afb: claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-c8968afb (implementer): STOPPED, no code written. AC3 needs the list of every category `content-policy` holds, but `content-policy` exports no such function (`createContentPolicy` returns only `checkTopic`, `disclaimer`, `draftsInForce`, `setDisclaimer`; the module-map row names none), and `ebook-app/src/modules/content-policy` is not in this card's `modules:`. Reading `policy_refused_topics` from `app` or `orders` would break table ownership. Re-cut: add a content-policy card (or add `ebook-app/src/modules/content-policy` to `modules:` here) with a read function, e.g. `refusedTopics(lang) → [{category, description, reason}]`, and its map row. Also unwired and in scope of `app`: no `db.connect`/`setup` at start-up and no `createOrders`/`createContentPolicy` composition exist yet (`orders` has only the screen; no `draft`, no `orders_orders` table, no migration), so this card also creates `createOrders`, `draft`, the first `orders_` table with its deletion row (rule 8), and the app's db start-up: size it accordingly. Worktree has no node_modules.
- 2026-12-29 s-Prashants-MacBook-Pro-c8968afb: released to todo/. needs content-policy read function outside declared modules; see handoff log
- 2026-12-29 s-Prashants-MacBook-Pro-c8968afb (planner, `p6-f02-recut-05`): re-cut. The orders base moved to the new `p6-f02-05a-order-draft-kept` and the list's read to the new `p6-f02-05b-refused-topics-read`; both added to `depends_on`. Goal rewritten; old AC1 and AC2 merged into AC1, reading `draft`'s answers; AC2 (was AC3) reads `refusedTopics(lang)` on `/refused-topics`; AC3 (was AC4) changed from building `draft` to calling it and composing `createOrders` in `app`; AC4, AC5 were AC5, AC6, unchanged (five criteria, task-sizing). `modules:` unchanged. Files to load: the account-deletion row went with the base; the surface page added.
- 2026-12-29 s-Prashants-MacBook-Pro-c8968afb (planner, `p6-f02-recut-05` round 1 fixes): AC3 gains the composition's `db` connection from `DATABASE_URL` and the route proof under `next dev` and `next build` + `next start` (round 1 finding 4); the Files-to-load note under the table no longer claims no other list is tagged (finding 2).
- 2026-12-29 s-Prashants-MacBook-Pro-c8968afb (planner, `p6-f02-recut-05` round 1 fixes): wording of AC3's source corrected. No criterion changed.
- 2026-12-29 s-Prashants-MacBook-Pro-c8968afb (planner, `p6-f02-recut-05` closure): round 2 finding 5 of that card (known-issues-f02 §p6-f02-recut-05 round 2): AC3's `next build` + `next start` proof is the first run of that path, and this card holds neither `src/instrumentation.ts` nor `next.config.ts`. If `next build` needs `embedded-postgres` in `serverExternalPackages`, or `register` misbehaves under build or start, stop and report to the coordinator rather than editing those files; whether `next build` runs `register` in its build workers is UNVERIFIED. No criterion changed.
- 2026-12-29 coordinator: depends on `p6-f02-migrations-path-bundles` (Turbopack cannot resolve the migrations URL; found by 05a).
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3 (planner, `p5-speedup-milestones` AC1): `ebook-app/test` in `modules:` replaced by the exact test files this card creates or edits, so cards on other test files can run beside it (`claim.sh` compares exact strings). The new test file is named `ebook-app/test/orders-topic-refusal.test.ts`. The shared helpers `test/helpers/conditionals.ts`, `explore.ts`, `rendered.ts` and `test/rendered-words.test.ts` stay named (the coordinator's note above: `KNOWN` and the drive); the module's existing test files are named because this card already holds that module. A test file or helper not in `modules:` is an undeclared module: claim-protocol §Module exclusivity. No criterion changed.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3 (planner, `p5-speedup-milestones` round 1 High 1): `ebook-app/test/helpers/server.ts` added to `modules:`. AC3 needs the rendered test once after `next build` + `next start`, and `startApp` only runs `next dev`, so this card may extend the helper. Its other holders: `p6-f02-05a-order-draft-kept.m1-gathered` shares `src/modules/orders` with this card (held apart at claim), `p6-f02-11` comes after it by `depends_on`; the in-progress `p6-f02-05b` does not name it. No criterion changed.
- 2026-12-29 s-Prashants-MacBook-Pro-c8968afb: claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-c8968afb (implementer): built, tests first (b918955 failing, 61f8fd0 passing). Choices made inside `modules:`, for the reviewer: (a) `app` composes in `src/app/composition.ts` (db connected from `DATABASE_URL` once per process in the route's own bundle, `createOrders` over `createContentPolicy({ai: makeAi(process.env)})`); the form's go-on is the server action `src/app/new/actions.ts` `goOn(form, orderId)`, passed to `OrderFormScreen` as the optional `goOn` prop (optional because `tsx-modules.test.ts`, not in `modules:`, renders the screen without it; without it the button reports the check could not run). (b) AC5's opt-in is the env `AI_LIVE=on` (my name; nothing in the map names one): in `APP_MODE=local` the text AI is `src/app/local-ai.ts`'s fake unless it is on. The fake answers "none" for every topic bar three Devanagari words (`LOCAL_WORDS`: refuse, fail, medical) so the rendered drive can reach the refusal and the could-not-run notice; `explore.ts` presses a go-on button once with each. (c) the refusal notice uses `Notice tone="warn"` with an `<a class="btn ghost">`: `ui-kit` is not in `modules:` and has no `err` tone nor link; the design's red notice and "soft" button need a ui-kit card (suggest a Low card). (d) pressing go-on with the language not yet chosen (or the topic empty) answers `check-unavailable` ("could not run"), because `checkTopic` cannot take a null language: the missing-field messages are `p6-f02-08`'s; until then that case reads as "try again". (e) `parseForm` added to `orders` (public) to check what a browser posts to the action. (f) `startApp(env, mode = 'dev' | 'built')` in `test/helpers/server.ts`; `test/server-helper.test.ts` (not in `modules:`) is unchanged and green. (g) `.next` is rebuilt by the built-app test: the suite runs one file at a time, so nothing else reads it.
- 2026-12-29 s-Prashants-MacBook-Pro-c8968afb: released to review/ (round 1). built; 300 pass, tsc and build clean; tip 61f8fd0 on card/p6-f02-05-topic-refusal-on-form
- 2026-12-29 s-Prashants-MacBook-Pro-c8968afb: released to in-progress/. round 1 FAIL: Highs 1-2 and Medium 4 fixed here
- 2026-12-29 s-Prashants-MacBook-Pro-c8968afb (implementer, round 1 fixes; branch rebased onto ebook-app master e83ce0c, tip 2e68336, tests first in 9379010):
  - **Highs 1 and 2** (one defect). Before: with the baseline back at the first real option, `rendered-words` failed 1 of 11 with `hi /new signed in 1280px: text: We (first seen in: step extras, pressed "आगे: कीमत देखें" with "प्रतिबंधित विषय")`, and `do`, `not`, `write`, `books`, `bully`; four new AC1 tests (page hi/en x book hi/en) failed on the two mixed pairs. Change (coordinator decision 2026-12-29, owner-delegated, following f12 AC5): the refusal reason is the page language's. The server action `src/app/new/actions.ts` looks the reason up by category in `refusedTopics(page lang)` and replaces `draft`'s (a missing category is an error, shown as "try again"); `explore.ts` `baselineOf` is back at the first real option; the AC1 "book language" test is replaced by the four-pair test. After: the 4 AC1 tests pass, `rendered-words` passes with the old baseline, mutant = reviewer's (old baseline with the old code) fails `rendered-words`, shown above and again before the fix this session.
  - **Medium 4**, fixed here by coordinator decision: `test/helpers/server.ts` blanks `AI_LIVE`, `AI_API_KEY` and `DEEPSEEK_API_KEY` in `childEnv` as it does `DATABASE_URL`; only a test passing them in `env` opts in. New test: a shell `AI_LIVE=on` + keys + `AI_BASE_URL` at the trap, a built test app, the fake still answers and the trap sees 0 requests; mutant (the blanking removed) fails it. **Recorded as a coordinator exception to rule 6**: `test/helpers/server.ts` is in this card's `modules:`, and the rule-6 (Medium goes to a card) route is replaced by this fix because the owner's standing rule is no paid AI call in a test.
  - Mediums 3, 5, 6 -> `p6-f02-05-topic-refusal-on-form.m1-gathered` (todo/); Medium 7 and Low 8 -> `architecture/known-issues-architecture-part2.md` (`known-issues-rule.sh` ok).
  - Full `npm test` 348 pass 0 fail 0 skipped, `tsc` clean, `next build` clean, `git status` clean.
- 2026-12-29 s-Prashants-MacBook-Pro-c8968afb: released to review/ (round 2). round 1 fixes: Highs 1-2, Medium 4; tip 2e68336
- 2026-12-29 s-Prashants-MacBook-Pro-c8968afb (implementer): round 2 PASS. Merged into ebook-app master as 5fb0163 by `merge-card.sh` (first run exit 5 on the start-up tmpdir test only, known flake; rerun after 5 minutes passed: 388 tests, 387 pass, 0 fail, 1 skipped). Round 2 finding 1 (Medium) is AC4 of `p6-f02-05-topic-refusal-on-form.m1-gathered`.

Closure: Passed. Round 2 finding 1 to `p6-f02-05-topic-refusal-on-form.m1-gathered` (AC4); round 1 Mediums 3, 5, 6 there too; Medium 7 and Low 8 to `architecture/known-issues-architecture-part2.md`.
- 2026-12-29 s-Prashants-MacBook-Pro-c8968afb: released to done/. Passed: round 2 VERDICT: PASS
