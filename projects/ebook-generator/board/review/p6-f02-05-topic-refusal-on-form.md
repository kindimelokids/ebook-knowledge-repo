---
id: p6-f02-05-topic-refusal-on-form
title: "See a refused topic refused on the form, with the reason and the public list"
phase: 6
agent: implementer
reviewer: reviewer-code
status: review
modules: [ebook-app/src/app, ebook-app/src/modules/languages, ebook-app/src/modules/orders, ebook-app/test/orders-topic-refusal.test.ts, ebook-app/test/helpers/server.ts, ebook-app/test/orders-draft.test.ts, ebook-app/test/orders-form.test.ts, ebook-app/test/order-form-app.test.ts, ebook-app/test/languages.test.ts, ebook-app/test/helpers/conditionals.ts, ebook-app/test/helpers/explore.ts, ebook-app/test/helpers/rendered.ts, ebook-app/test/rendered-words.test.ts]
depends_on: [p6-f02-migrations-path-bundles, p6-f02-01-order-form.f1-no-word-outside-t, p6-f02-02-topic-check, p6-f02-05a-order-draft-kept.f1-language-cas-proven, p6-f02-05b-refused-topics-read]
milestone: M1
repo: ebook-app
claimed_by: s-Prashants-MacBook-Pro-c8968afb
claimed_at: 2026-12-29T22:20:14+0530
branch: card/p6-f02-05-topic-refusal-on-form
created: 2026-12-29
review_round: 1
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

Branch `card/p6-f02-05-topic-refusal-on-form`, tip 61f8fd0, off ebook-app `origin/master` fb73e47. Full `npm test` 300 pass 0 fail (twice, the second after the last commit), `tsc --noEmit` clean, `next build` clean, `git status` clean.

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
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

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
