---
id: p6-f02-08-form-complete-and-pages
title: "Be told of a missing field or an out-of-range page count; find the draft as entered"
phase: 6
agent: implementer
reviewer: reviewer-code
status: review
modules: [ebook-app/src/app, ebook-app/src/modules/languages, ebook-app/src/modules/orders, ebook-app/test/orders-form-complete.test.ts, ebook-app/test/orders-draft.test.ts, ebook-app/test/orders-form.test.ts, ebook-app/test/order-form-app.test.ts, ebook-app/test/languages.test.ts, ebook-app/test/helpers/conditionals.ts, ebook-app/test/helpers/explore.ts, ebook-app/test/helpers/rendered.ts, ebook-app/test/rendered-words.test.ts, ebook-app/src/modules/ui-kit, ebook-app/test/orders-topic-refusal.test.ts, ebook-app/test/ui-kit.test.ts]
depends_on: [p6-f02-05-topic-refusal-on-form, p6-f02-06-catalog-quote]
milestone: M1
repo: ebook-app
claimed_by: s-Prashants-MacBook-Pro-c8968afb
claimed_at: 2026-12-30T00:04:06+0530
branch: card/p6-f02-08-form-complete-and-pages
created: 2026-12-29
review_round: 1
review_lines: 1
---

# p6-f02-08-form-complete-and-pages — Be told of a missing field or an out-of-range page count; find the draft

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

An order cannot go on to its price until it is complete and its page count is a whole number inside the tier's range,
taken from `catalog`; the user is told exactly which field or what range. The draft carries the type's default reader
level and every extra chosen, and is found as entered when the user comes back.

## Why these dependencies

`p6-f02-05-topic-refusal-on-form` (the form's go-on and the same modules; through it `p6-f02-05a-order-draft-kept`,
which builds `orders.draft`), `p6-f02-06-catalog-quote` (each tier's page
limits and which tiers are for sale).

## Acceptance criteria

- [ ] AC1 — Given an empty topic, or no type, language, tier or page count, or a book language the core does not offer
  (any but English and Hindi, sent by a crafted request), when the user asks for the price, then it is refused with the
  field named, the topic check is not run and nothing is charged (f02 AC3; plan Risk 13).
- [ ] AC2 — Given tier T from `catalog` and N with 24 ≤ N ≤ T's maximum, when entered, then N is accepted; given N
  below 24 or above it, or a change to a tier whose maximum is below N, then N is refused with the range shown ("Basic:
  24 to 50 pages") and no price is offered (f02 AC4, AC5; A07 `#s-recov`).
- [ ] AC3 — Given a page count that is not a whole number ("30.5", "abc"), when entered, then it is refused as not a
  whole number with the range shown (f02 AC5a); given a whole number typed in a script's own digits ("३०"), then it is
  read as that number, checked against the range, and shown back in 0-9 (known-issues-f12 m4; owner 2026-12-22, 0 to 9
  on every screen; owner-delegated 2026-12-28: recommended option, plan Risk 14).
- [ ] AC4 — Given the user chose no reader level, when the draft is recorded, then it carries the type's default (child
  for a picture book, expert for a reference / case book, adult for a course / workbook and a how-to / guide), with
  every extra chosen (f02 AC8, AC6).
- [ ] AC5 — Given a stored draft, when the user leaves and opens the order again, then every field is as entered; and the
  tiers offered are those `catalog` sells (Standard not, while not for sale; plan Risk 2).

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `factory/standards/definition-of-done.md` §Code — an implementation card | the gate |
| `factory/standards/design-principles.md` §Tests first, §Module boundaries | rules the code is reviewed against |
| `projects/ebook-generator/plans/feature-02-order.md` §Phase table, §Risks rows 2, 13, 14 | where this card sits; Standard; English and Hindi; native digits |
| `projects/ebook-generator/specs/features/feature-02-order.md` §Acceptance criteria (AC3-AC5a, AC6, AC8), §Data in / data out | the behaviour |
| `projects/ebook-generator/architecture/module-map.md` §Modules (rows `orders`, `catalog`), §Boundary test (rows "Basic's image count or maximum pages", "The order form's fields") | which module owns what |
| `projects/ebook-generator/design/app/direction-2/a07-order-form.html` (`#s-shape`, `#s-recov`) | the screen |
| `projects/ebook-generator/specs/features/feature-12-languages.md` §Acceptance criteria (AC9) | digits shown 0-9 |
| `projects/ebook-generator/specs/features/known-issues-f02.md` INDEX only | every entry is accounted in the plan |
| `projects/ebook-generator/specs/features/known-issues-f12.md` whole | by the rule (its header names `languages`); m4 is AC3, every other entry is accounted in the plan |

Known-issues lists by the rule for `orders`, `languages`, `app` (re-run 2026-12-29): `known-issues-f12.md` above; no
section of any other list is tagged with them.

## Out of scope

- The price → `p6-f02-09`; the preview path of AC3 and AC5 → the later previews plan.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist on 2026-12-30, 1 item fixed (a second migration file made `test/start-up-database.test.ts` count two `orders` migrations; the level is now derived from the form, no migration).

Branch `card/p6-f02-08-form-complete-and-pages` in ebook-app, off `origin/master` 5fb0163. Tests first: commit `c9fe9e9` (failing), then the code. Full `npm test` 427 tests, 426 pass; the one failure is `test/start-up-database-app.test.ts` "AC4: a server on LOCAL_PG_PORT with another folder's data ... its temporary folder is removed" (the first run failed `start-up-database.test.ts` AC4 on my own second migration, fixed). It fails with the same message run alone, and it compares the `ebook-app-pg-*` folders of the shared temporary directory, which other sessions' test apps add and remove at the same time: the known race of the todo card `p6-f02-05a-start-up-test-tmpdir-race`, not this card. `tsc --noEmit` clean; `npm run build` clean (the four `instrumentation.ts` Edge-runtime warnings are old); `git status` clean.

| AC | Evidence |
|---|---|
| AC1 | `test/orders-form-complete.test.ts`: each of topic, type, language, tier, pages missing is named alone and all together; an unoffered language ('fr', 'mr', 'ur', 'EN', '') is `{refused: 'incomplete', problems: [{field: 'language', reason: 'not-offered'}]}`; the topic check is never called (a counting `checkTopic`), no outcome kept; the form is stored as entered and the next try on that order goes on. `test/order-form-app.test.ts`: the rendered form names every field in a notice and at the topic, language and pages, no `data-order-id`, `metering_usage` unchanged. `test/orders-topic-refusal.test.ts`: `parseForm` passes 'fr' through |
| AC2 | 24 and the tier's maximum accepted, 23 and max+1 refused with `range: [24, max]`, the range is catalog's now (a changed maximum is the new range), a change to a tier below N refused and back accepted (module test); rendered: "Basic: 24 to 50 pages" at the pages as soon as typed, gone when the count or tier fits; go-on stopped |
| AC3 | "30.5", "abc", "3 0" are `not-whole` with the range; "३०" is read, stored as "30", "५१" is `too-many` and kept as "51"; rendered, Hindi page: typing "३०" shows "30", the range message is Hindi (बेसिक: 24 से 50 पन्ने।) with no Latin letter and no Devanagari digit; `digitsToAscii` for the eight digit sets (`test/languages.test.ts`) |
| AC4 | `draftOf(...).level` is child / expert / adult / adult for picture / reference / course / howto, a chosen level stays, follows a change of type, null with no type; every extra kept (module test); `form.level` stays null in the stored form so a screen shows what the user chose. Derived, not stored: no migration |
| AC5 | `draftOf` finds the user's open order as entered (not another user's, unknown or accepted ones); `/new?order=<id>` shows every field as entered, asks again on the same order; an unknown id shows an empty form; `orders.tiers()` is `{basic: 50, premium: 300}`, Standard absent, and the rendered form offers only those two (catalog seeded by `seedLocal` in local mode, after `next build` + `next start` too: the existing built-app test) |

pre-review.sh output (all checks passed):
```
PASS (a) every changed file is under a declared module
PASS (b) no relative new URL with import.meta.url under src/
PASS (c) a test-only commit precedes the first commit that touches src/
PASS (d) no .only(, .skip(, TODO or FIXME added under src/, test/ or tests/
PASS (e) the working tree is clean
OK pre-review p6-f02-08-form-complete-and-pages: all checks passed
```

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high`. Author: `implementer`, Sonnet 5.5 at `medium`.
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: written by `p5-01-plan-f02-order` (plan `plans/feature-02-order.md`). Not claimed.
- 2026-12-29 coordinator edit 2026-12-29 (m1 round 2 finding 3): `ebook-app/test` appended to `modules:`. A card that adds a conditional that draws words must add it to `KNOWN` in `ebook-app/test/helpers/conditionals.ts` (and sometimes extend `test/helpers/explore.ts`), or the suite stays red. This serialises it with the other screen cards until `p6-f02-01-order-form.m2-gathered` moves `KNOWN` into the modules; that card removes this entry.
- 2026-12-29 s-Prashants-MacBook-Pro-c8968afb (planner, `p6-f02-recut-05`): `orders.draft`, `createOrders`, `orders_orders` and the start-up database are built by the new `p6-f02-05a-order-draft-kept`, which `p6-f02-05` now depends on; this card reaches it through `05`. "Why these dependencies" reworded to say so. `draft`'s refusal shapes (`{refused: 'topic' | 'check-unavailable' | 'not-found', ...}`) are in map row `orders`; this card adds the missing-field and page-range refusals beside them. No criterion changed.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3 (planner, `p5-speedup-milestones` AC1): `ebook-app/test` in `modules:` replaced by the exact test files this card creates or edits, so cards on other test files can run beside it (`claim.sh` compares exact strings). The new test file is named `ebook-app/test/orders-form-complete.test.ts`. The shared helpers `test/helpers/conditionals.ts`, `explore.ts`, `rendered.ts` and `test/rendered-words.test.ts` stay named (the coordinator's note above: `KNOWN` and the drive); the module's existing test files are named because this card already holds that module. A test file or helper not in `modules:` is an undeclared module: claim-protocol §Module exclusivity. No criterion changed.
- 2026-12-29 s-Prashants-MacBook-Pro-c8968afb: claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-c8968afb (implementer): STOPPED on scope, no code written, no commit in the app repo (worktree on `origin/master` 5fb0163, nothing changed). Undeclared module needed: `ebook-app/test/orders-topic-refusal.test.ts`. Its `askToGoOn` fills only the topic and the book language and presses "go on", then waits for `form[data-order-id]` or a topic notice (8 tests: AC1 x5, AC3 x2, AC4 x2, the built-app test, round 1 Medium 4). With this card's AC1 an order with no type, tier or page count is refused at go-on, so each of those tests fails (the form never goes on, the topic check never runs). They need `askToGoOn` to choose a type, a tier and a page count first (and, for the Hindi cases, not type them as Latin). That file belongs to the todo card `p6-f02-05-topic-refusal-on-form.m1-gathered` (modules include the same file, `order-form.tsx`, `composition.ts`), so the two cards must be sequenced or the planner must re-cut. Also found, for the re-cut: (1) the card's `modules:` has no `ebook-app/src/modules/ui-kit` and `Field` has no error prop, so a field message is drawn as a `Notice` only (the same limit as m1-gathered AC3's `err` tone); (2) `composition.ts` passes the `catalog` namespace (no `tier`); the app needs `createCatalog({now})` and, in local mode only, `seedLocal()` (the start-up file `src/instrumentation.ts` is outside `modules:`), else no tier has a maximum and the form offers none; (3) the page-count box must become `type="text" inputMode="numeric"` ("abc" and "३०" cannot be typed into `type=number`), so `test/helpers/explore.ts` must treat an `inputmode=numeric` input as a number (it is in `modules:`); (4) `orders` `draft` will need `catalog.tier(id)` in `OrdersDeps` (today `catalog: object`), so the `catalog = {}` fakes of `orders-draft.test.ts` change; (5) `parseForm` returns null for a language the core does not offer (a tested contract in `orders-topic-refusal.test.ts`), so AC1's "crafted language refused with the field named" holds in `draft` (module level) while the action throws "not an order form" for it; the planner should say which. Released to `todo/`.
- 2026-12-30 s-Prashants-MacBook-Pro-c8968afb: released to todo/. needs test/orders-topic-refusal.test.ts (undeclared module); see handoff log
- 2026-12-30 coordinator re-cut (owner-delegated 2026-12-29: recommended option), after the implementer's STOP above:
  - `modules:` gains `ebook-app/src/modules/ui-kit`, `ebook-app/test/orders-topic-refusal.test.ts` and `ebook-app/test/ui-kit.test.ts`. This card now owns them, and `p6-f02-05-topic-refusal-on-form.m1-gathered` depends on this card, so the two run one after the other.
  - (1) Add an error prop to ui-kit `Field` and draw field messages next to their field.
  - (2) `composition.ts` builds the catalog with `createCatalog({now})`, and in local mode only calls `seedLocal()` there. `src/instrumentation.ts` stays untouched.
  - (3) The page-count box becomes `type="text" inputMode="numeric"`. `explore.ts` treats `inputmode=numeric` as a number.
  - (4) `OrdersDeps.catalog` gets `tier(id)`. Update the `catalog = {}` fakes.
  - (5) Wanted behaviour: a crafted, unoffered language is refused with the language field named, in the app as well as in `draft`. `parseForm` passes it through rather than returning null, so the action never throws "not an order form" for it. Update the `orders-topic-refusal.test.ts` case to match.
  - Update the tests in `orders-topic-refusal.test.ts` that the complete-form rule breaks (`askToGoOn` picks a type, a tier and a page count first). Keep what each one checks.
  - Map gap: the `orders.draft` refusal shapes for a missing field and a page range go to `architecture/known-issues-architecture-part2.md` as a map-sync note.
- 2026-12-30 s-Prashants-MacBook-Pro-c8968afb: claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-c8968afb (implementer): built after the coordinator re-cut; released to review. Decisions and shapes for the map sync (`architecture/known-issues-architecture-part2.md` §p6-f02-08-form-complete-and-pages): `draft` answers `{refused: 'incomplete', problems: Problem[], orderId}` (a `Problem` is `{field, reason: 'missing'}`, `{field: 'language', reason: 'not-offered'}`, `{field: 'tier', reason: 'not-for-sale'}` or `{field: 'pages', reason: 'not-whole' | 'too-few' | 'too-many', tier, range: [24, max] | null}`), after the store and before the topic check; `createOrders` gains `tiers() -> {basic?, standard?, premium?: maxPages}` (the tiers `catalog.tier` sells) and `draftOf(orderId, {userId}) -> {orderId, form, level} | null` (an open order of that user; `level` the one chosen, else the type's default); `OrdersDeps.catalog` is `{tier}`; `FormState.language` is `string | null`. The level is derived, not stored: a second migration made `start-up-database.test.ts` (not in `modules:`) count two `orders` migrations. The minimum 24 is `MIN_PAGES` in `orders/form-model.ts`, as `catalog` keeps its own unexported one. `/new?order=<id>` is how a kept order is opened again (the form sets the address when the server answers; `p6-f02-09`'s `reopen` may take over). Check for the reviewer: the app-level refusal of a crafted unoffered language goes through `goOn` -> `parseForm` -> `draft`; it is tested at `draft` and `parseForm`, not by posting to the server action.
- 2026-12-30 s-Prashants-MacBook-Pro-c8968afb: released to review/ (round 1). built; tests first c9fe9e9, code 0ef9bd2; pre-review all PASS
