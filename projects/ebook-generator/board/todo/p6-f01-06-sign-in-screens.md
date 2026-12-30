---
id: p6-f01-06-sign-in-screens
title: "Sign up or in from the sign-in screens by Google or an email link, in my language, and land where I was going"
phase: 6
agent: implementer
reviewer: reviewer-code
status: todo
modules: [ebook-app/src/app/sign-in, ebook-app/src/app/sign-up, ebook-app/src/app/api/auth, ebook-app/src/app/composition.ts, ebook-app/src/worker, ebook-app/src/modules/accounts, ebook-app/src/modules/orders, ebook-app/src/modules/languages/catalogue/f01, ebook-app/src/modules/ui-kit, ebook-app/test/accounts-sign-in-screens.test.ts, ebook-app/test/accounts.test.ts, ebook-app/test/orders-draft.test.ts, ebook-app/test/orders-form.test.ts, ebook-app/test/order-form-app.test.ts, ebook-app/test/languages.test.ts, ebook-app/test/ui-kit.test.ts, ebook-app/test/helpers/explore.ts, ebook-app/test/helpers/rendered.ts, ebook-app/test/rendered-words.test.ts]
depends_on: [p6-f01-05-limits-on-link-requests, p6-f04-01-dated-disclaimer-wording.m3-gathered, p6-f03-worker-adapters, p6-f03-14-ready-notice, p6-languages-catalogue-per-feature]
milestone: C
repo: ebook-app
claimed_by:
claimed_at:
branch:
created: 2026-12-29
---

# p6-f01-06-sign-in-screens — Sign up or in from the sign-in screens by Google or an email link, in my language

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

A visitor opens the sign-up or sign-in screen (direction 2's A02, A03), in their browser's language with a picker, and
signs up or in by Google or by an email link from the local log; they land on My Library, or back on the page that sent
them to sign in. This card puts sign-in into the running app: the route file for `accounts.handle`, `accounts`'
migration at start-up, the adapters chosen by setting, `messaging.signin` in the worker entry (`src/worker/index.ts`), and the start-up refusal
of every local fake outside local mode (known-issues-f03 §4 finding 4). Since a person can now sign in for real on this
Mac, it switches `p6-f02-01`'s stand-in user off in local development, leaving it as it was for the test runner. The
screens are `accounts` screens (ADR 0007 Decision 5).

## Why these dependencies

`p6-f01-05-limits-on-link-requests` puts L1-L3 in place, so the link route never goes live without them (ADR 0007), and
holds `accounts` before it. `p6-f03-14-ready-notice` is the card before it on `src/app/composition.ts`, `orders`, `ui-kit` and the shared screen test files; it is a direct edge now that `p6-f01-04` no longer waits on it (README §Edge list, ADR 0013). `p6-f03-worker-adapters` is the card before it on `src/worker`. `p6-f03-16-every-order-ends-e2e` no longer waits here: it now runs after this card, with the local setting plan Risk 3 gives to turn the stand-in user back on (its criteria do not name the stand-in), so the need is removed (`p5-reorder-milestones-b-to-e` round 2: B before C before D before E).

Re-moduled 2026-12-30 by `p5-a22-remodule-screens` (ADR 0011, ADR 0013): `src/app` is now `src/app/sign-in`, `src/app/sign-up`, `src/app/api/auth`, `src/app/composition.ts`; `languages` is now `catalogue/f01`. Where a sentence above says `src/app` or `languages`, read these entries. The entry behind each edge it keeps, as it now stands: `p6-f01-05-limits-on-link-requests` (`accounts`); `p6-f04-01-dated-disclaimer-wording.m3-gathered` (done); `p6-f03-worker-adapters` (`src/worker`); `p6-f03-14-ready-notice` (`orders`, `src/app/composition.ts`, `ui-kit` and 9 shared test files); `p6-languages-catalogue-per-feature` (it moves the words into the catalogue folders named here, ADR 0011 Follow-ups).

## Acceptance criteria

- [ ] AC1 — Given a visitor whose browser lists languages in order, when A02 or A03 opens (`#s-empty`), then it is in the
  first language of that list the app offers (English or Hindi in the core), else English (known-issues-f12 m7; as
  `p6-f02-01` AC4), offers Google and the email link only (password and phone are a later part), and its picker (`#s-lang`)
  lists the offered languages and re-shows the screen in the one picked at once (feature-01 AC2); every word comes from
  `languages`, and at 360 px the phone view has no sideways scroll (owner 2026-12-24).
- [ ] AC2 — Given a visitor who asks for an email link, when they submit, then A02 `#s-code` says to check their email,
  and the link in the local log opens to My Library signed in; given Google through the local fake, likewise; a new
  account's language is the one the screen was shown in, picked or not (feature-01 AC3, D4); tested end to end through
  the running app.
- [ ] AC3 — Given a visitor sent to sign in from "new book" (`p6-f02-01` AC3, A01 `#s-recov`), when they sign in, then
  they are back on the order form, its author name starting with `accounts.profile`'s `name` (`p6-f01-02` AC5),
  empty when it is null (feature-02 D4); any other sign-in lands on My Library in the account's saved language, even when the
  browser's differs (feature-01 AC1, AC11); a return address outside the app's own paths is ignored, tested.
- [ ] AC4 — Given the app starts, then `src/app/api/auth/[...all]/route.ts` serves `accounts.handle`, `accounts`'
  migration runs, Better Auth, the Google fake, the bot-check stand-in and the local email log are chosen by setting,
  and `messaging.signin` and `accounts.links` (plan Risk 17's settings, its handler from `p6-f01-04`) are registered in the
  worker entry (`src/worker/index.ts`); in any mode but local, start-up refuses the Google fake and
  the bot-check stand-in, each tested (plan Risks 2, 7).
- [ ] AC5 — Given local development (the web and worker processes on this Mac) from this card on, then `p6-f02-01`'s
  stand-in user is off unless its local setting is on: a visitor opening "new book" is sent to this sign-in, and a
  person signed in by email link or Google gets the order form. In a process the test runner starts it answers as
  `p6-f02-01` left it, so every earlier card's tests pass with no edit to them; in any other mode start-up refuses it
  (plan Risk 3). Each case is tested.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `factory/standards/definition-of-done.md` §Per-card-kind gates (**Code — an implementation card**) | the gate |
| `factory/standards/design-principles.md` §Tests first, §Module boundaries | rules the code is reviewed against |
| `projects/ebook-generator/plans/feature-01-accounts.md` §Phase table, §Accounts interface, §Risks rows 1-3, 7, 9, 17 | where this card sits; the stand-ins |
| `projects/ebook-generator/specs/features/feature-01-accounts.md` §Acceptance criteria (AC1-AC3, AC11) | the behaviour |
| `projects/ebook-generator/adr/0007-sign-in.md` §Decision (item 5, the boundary and the route file) | where the route and the screens live |
| `projects/ebook-generator/architecture/module-map.md` §Modules (rows `accounts`, `messaging`, `app`), §Allowed calls (row `app`) | the wiring |
| `projects/ebook-generator/design/app/direction-2/a02-sign-up.html` (`#s-empty`, `#s-lang`, `#s-code`, `#s-phone`) | sign-up, phone view included |
| `projects/ebook-generator/design/app/direction-2/a03-sign-in.html` (`#s-empty`, `#s-lang`, `#s-phone`) | sign-in |
| `projects/ebook-generator/design/app/direction-2/a01-public-home.html` (`#s-recov`) | the prompt that sends a visitor here |
| `projects/ebook-generator/board/done/p6-f02-01-order-form.md` §Acceptance criteria (AC3, AC4) | the redirect and the page language |
| `projects/ebook-generator/board/done/p6-f03-15-library-being-made.md` §Goal | My Library's route |
| `projects/ebook-generator/board/done/p6-f03-16-every-order-ends-e2e.md` §Goal | the last run that relies on the stand-in |
| `projects/ebook-generator/specs/features/known-issues-f01.md` whole | by the rule (its header names `accounts`); every entry is accounted in the plan; §7 (`.f2-link-reason-after-24h` round 1) findings 1 and 4: defining and registering `accounts.links`, its settings |
| `projects/ebook-generator/specs/features/known-issues-f02.md` whole | by the rule (its header names feature 02, `orders`; §4 tagged `accounts`, `ui-kit`, `languages`, `app`); accounted in the plan |
| `projects/ebook-generator/specs/features/known-issues-f03.md` §p5-02-plan-f03-generation round 1, findings 4-9, and §… round 2, findings 3-7 | by the rule (tagged `app`; `orders`); round 1 finding 4 is AC4, the rest accounted in the plan |
| `projects/ebook-generator/specs/features/known-issues-f12.md` whole | by the rule (its header names `languages`); m7 is AC1 |

Known-issues lists by the rule for `app`, `accounts`, `orders`, `languages`, `ui-kit` (re-run 2026-12-29): the four above.

## Out of scope

- Refusals on screen, a cancelled Google sign-in and sign out → `p6-f01-07`.
- My Library's empty state with the sign-up credit balance → `p5-06` and feature 09's credits (plan Risk 9).
- The other seven languages in the picker → feature 12 (`p5-08`); changing the language when signed in (A05) → feature 12.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high`. Author: `implementer`, Sonnet 5.5 at `medium` (UI and app code;
  HANDOFF §Decisions 2026-12-27, 2026-12-28).
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-29c28627: written by `p5-07-plan-f01-accounts` (plan `plans/feature-01-accounts.md`). Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-29c28627: Files to load row for `known-issues-f01.md` names §7 (`.f2-link-reason-after-24h` round 1, findings 1-6), a loading edit delegated by the coordinator.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: coordinator edit 2026-12-29 (p5-11 round 1, High 2): Files to load names these 3 upstream cards in `board/done/`, not `board/todo/` (`p6-f02-01`, `p6-f03-15`, `p6-f03-16`; each is upstream, so it is in `done/` when this card can be claimed). No criterion changed.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3 (planner, `p5-speedup-milestones` AC1): `ebook-app/test` in `modules:` replaced by the exact test files this card creates or edits, so cards on other test files can run beside it (`claim.sh` compares exact strings). The new test file is named `ebook-app/test/accounts-sign-in-screens.test.ts`. The shared helpers `test/helpers/conditionals.ts`, `explore.ts`, `rendered.ts` and `test/rendered-words.test.ts` stay named (the coordinator's note above: `KNOWN` and the drive); the module's existing test files are named because this card already holds that module. A test file or helper not in `modules:` is an undeclared module: claim-protocol §Module exclusivity. No criterion changed.
- 2026-12-29 s-Prashants-MacBook-Pro-2f0ca3a9 (coordinator decision 2026-12-29, owner-delegated): `p6-f04-01-dated-disclaimer-wording.m3-gathered` added to `depends_on`, so it merges before this card. It adds the test that `register` refuses a non-local mode while a draft wording is in force; AC5 here stops the stand-in refusal outside local mode, which that refusal then stands in for. No criterion changed.
- 2026-12-30 s-Prashants-MacBook-Pro-5f62ec3d (planner, `p5-generation-interface-decisions` round 1 finding 1; coordinator decision D1 of 2026-12-30, owner-delegated): the worker entry is `ebook-app/src/worker/index.ts` (map row `app`), not in `src/app`; this card registers `messaging.signin` and `accounts.links` there, so `ebook-app/src/worker` is added to `modules:`; Goal and AC4 name the path. No criterion's behaviour changed.
- 2026-12-30 s-Prashants-MacBook-Pro-b497c1a2 (planner, `p5-author-name-on-the-book`; owner-delegated 2026-12-30: recommended option): AC3's order form starts the author name with the account's name.
- 2026-12-30 s-Prashants-MacBook-Pro-312bee73 (planner, `p5-reorder-milestones-b-to-e`): depends_on += `p6-f03-14` (the card before it on `src/app`, now that `p6-f03-15` comes first); the edge to `p6-f03-16` (E) is kept as a real test need. Why rewritten; no criterion changed.
- 2026-12-30 s-Prashants-MacBook-Pro-312bee73 (planner, `p5-reorder-milestones-b-to-e` round 2): depends_on: `p6-f03-16` (E) and `p6-f03-14` dropped (the e2e run now follows this card, using Risk 3's local setting; `p6-f03-14` is upstream through `p6-f01-04`); `p6-f03-worker-adapters` added (the card before it on `src/worker`). Why rewritten; no criterion changed.
- 2026-12-30 s-Prashants-MacBook-Pro-cf9b085a (planner, `p5-a22-remodule-screens` AC3, AC5, AC6; ADR 0011 and ADR 0013 accepted): modules: `src/app`, `languages` → `src/app/sign-in`, `src/app/sign-up`, `src/app/api/auth`, `src/app/composition.ts`; `catalogue/f01`. depends_on: + `p6-f03-14-ready-notice` (README §Edge list, ADR 0013); + `p6-languages-catalogue-per-feature`. Why gains the entry behind each edge. No criterion changed.
- 2026-12-31 s-Prashants-MacBook-Pro-8ed7bbeb (implementer, `p6-f02-01-order-form.m2-gathered` AC5): the list of conditionals that draw words moved out of `test/helpers/conditionals.ts` into a list each module owns: `src/modules/<m>/conditionals.known.ts`, and for `src/app` one `src/app/<route>/conditionals.known.ts` in each route folder that has one (never at `src/app`'s root). A conditional this card adds goes in the list of the module or route folder it is in, which this card already holds. `ebook-app/test/helpers/conditionals.ts` is off `modules:`, and the coordinator's 2026-12-29 line (m1 round 2 finding 3) is removed, as that AC asks. `explore.ts`, `rendered.ts` and `rendered-words.test.ts` stay: the drive, the seeded orders and the sample addresses of a new route are still edited there. No criterion changed.
