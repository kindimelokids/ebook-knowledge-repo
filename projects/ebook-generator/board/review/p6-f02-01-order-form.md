---
id: p6-f02-01-order-form
title: "Open the order form when signed in; be sent to sign in otherwise"
phase: 6
agent: implementer
reviewer: reviewer-code
status: review
modules: [ebook-app/package.json, ebook-app/src/app, ebook-app/src/modules/ui-kit, ebook-app/src/modules/languages, ebook-app/src/modules/accounts, ebook-app/src/modules/orders]
depends_on: [p5-10-pre-build-coordinator-edits]
repo: ebook-app
claimed_by: s-Prashants-MacBook-Pro-a20c58c3
claimed_at: 2026-12-29T11:57:02+0530
branch: card/p6-f02-01-order-form
created: 2026-12-29
review_round: 1
review_lines: 1
---

# p6-f02-01-order-form — Open the order form when signed in; be sent to sign in otherwise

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

A signed-in user can start a new book and see the order form with its fields and extras, on a phone or a computer,
in English or Hindi; a visitor is sent to sign in instead. This is the first card of the app: it creates the Next.js
app (`src/app/` routes, `src/modules/` per module-map A1) and its test runner, and only the modules this behaviour
needs: `ui-kit` (direction 2's tokens), `languages` (English and Hindi words of this screen), `accounts` with only
`session(req)` on a local stand-in for the sign-in port (a fixed local test user, local mode only; feature 01's plan
replaces it), and `orders` with the form screen. Nothing is stored yet.

## Why these dependencies

`p5-10-pre-build-coordinator-edits`, so no build card starts before the module map declares every interface the plans' cards build (DoD §Code); it is the only open `p6-` card with no `p6-` dependency, so every other build card waits on it through this one. Otherwise none: the first card of `plans/feature-02-order.md`. Every other card of the plan depends on it, directly or through
another, because it creates the app and `package.json`.

## Acceptance criteria

- [x] AC1 — Given a signed-in user (the local stand-in), when they open "new book", then the form (A07 `#s-empty`,
  `#s-shape`) offers topic, book type (course / workbook, reference / case book, how-to / guide, children's picture
  book), book language (English and Hindi only, the languages `languages` marks offered in the core; the other seven
  are not shown), tier (Basic, Standard, Premium) and pages, with no upload control and no price (f02 AC1; owner
  2026-12-23, core first in English and Hindi; plan Risk 13; uploads are feature 06's).
- [x] AC2 — Given book type course / workbook, reference / case book or how-to / guide, when the user fills the form,
  then reader level (child, teen, adult, expert), MCQs, QnA, checklist, tips, worksheets and the "medical, legal or
  financial" tick are offered (f02 AC6 without uploads; A07 `#s-extras`); given children's picture book, the checklist
  is not offered, and one chosen before switching to it is no longer chosen (f02 AC7; A07 `#s-progress`).
- [x] AC3 — Given a visitor with no session, when they open "new book" by link or button, then no form is shown, they
  are sent to sign in (A01 `#s-recov`), and nothing is written anywhere (f02 AC2); and given the app started in any
  mode but local, then start-up refuses the local sign-in stand-in, tested.
- [x] AC4 — Given a visitor or the local user who has never picked an app language, and a browser's ordered language
  list, when a page shows, then it is in the first language of that list the app offers (English or Hindi in the
  core), else English (known-issues-f12 m7), and the local user's account language is the language the page was shown
  in (known-issues-f01 m7); every word comes from `languages.t` (a test finds no literal string in the screen's files),
  and Hindi shows the Hindi entries. Both choices: owner-delegated 2026-12-28, recommended option (plan Risk 14).
- [x] AC5 — Given a 360 px or a 1280 px wide window, when the form is shown, then the 360 px view follows direction 2's
  phone view of A07 with no sideways scroll, checked by a test at both widths (owner 2026-12-24, phone matters).

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `factory/standards/definition-of-done.md` §Code — an implementation card | the gate |
| `factory/standards/design-principles.md` §Tests first, §Module boundaries, §No premature abstraction | rules the code is reviewed against |
| `projects/ebook-generator/plans/feature-02-order.md` §Phase table, §Risks rows 1, 7, 13, 14 | where this card sits; the sign-in stand-in; English and Hindi; the language choices |
| `projects/ebook-generator/specs/features/feature-02-order.md` §Acceptance criteria (AC1, AC2, AC6, AC7), §States and edge cases | the behaviour |
| `projects/ebook-generator/architecture/module-map.md` §Modules (rows `ui-kit`, `languages`, `accounts`, `orders`, `app`), §Choices this map makes (A1, A2), §Rules every module keeps | boundaries |
| `projects/ebook-generator/adr/0002-hosting-and-jobs.md` §Decision (item 1, the web process) | how the app runs locally |
| `projects/ebook-generator/adr/0007-sign-in.md` §Decision (item 5, the boundary) | `session` stays the interface the real sign-in keeps |
| `projects/ebook-generator/design/app/direction-2/a07-order-form.html` (`#s-empty`, `#s-shape`, `#s-extras`, `#s-progress`) | the screen, phone view included |
| `projects/ebook-generator/design/app/direction-2/a01-public-home.html` (`#s-recov`) | the sign-in prompt |
| `projects/ebook-generator/design/app/direction-2/tokens.md` | the tokens `ui-kit` turns into components |
| `projects/ebook-generator/specs/features/feature-12-languages.md` §Acceptance criteria (AC1, AC2) | the app language a visitor gets |
| `projects/ebook-generator/specs/features/known-issues-f02.md` INDEX only | every entry is accounted in the plan; nothing more to act on |
| `projects/ebook-generator/specs/features/known-issues-f12.md` whole | by the rule (its header names `languages`); m7 is AC4, every other entry is accounted in the plan |
| `projects/ebook-generator/specs/features/known-issues-f01.md` whole | by the rule (its header names `accounts`); m7 is AC4, every other entry is accounted in the plan |

Known-issues lists by `review-loop.md` §Finding every list for this card's modules (re-run 2026-12-29): the two lists
above, whose headers name `languages` and `accounts`; no section of any other list is tagged `ui-kit`, `languages`,
`accounts`, `orders` or `app`.

## Out of scope

- Real sign-in (email link, Google), the sign-in screens and the language switcher → feature 01's and 12's plans (`p5-07`, `p5-08`).
- Book languages beyond English and Hindi → each language's launch under feature 12 (plan Risk 13).
- Uploads, the preset image style → feature 06's plan; plan Risk 7.
- Saving the draft, required fields, page ranges → `p6-f02-08`; the topic check → `p6-f02-02`, `p6-f02-05`.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist (implementation card) on 2026-12-29, 3 items fixed
  (an unused icon and two unused style rules removed; the form-model tests, left out of the first commit by a failed
  shell chain, were written and watched fail before the model was restored; a mistyped `test()` options argument).

Evidence: branch `card/p6-f02-01-order-form` in `ebook-app`, tests first at `0863fa4` and `471d6e0` (every one failing:
missing modules, `Couldn't find any pages or app directory`), code at `d6d72df`. Run from the worktree: `npm test`
(`node --test` on `test/*.test.ts`, Node 24 type stripping; Chrome headless for the screen tests, `CHROME_PATH` to
override its place) gives 42 tests, 42 pass; `npx tsc --noEmit` and `APP_MODE=local npx next build` are clean. The
older `demo/` suite (`cd demo && npm test`) is separate and gives 43 of 43. Mutation checks: widening `.wrap` fails the
360 px tests; dropping the checklist filter in `chooseType` fails the switch-type test.

| AC | Evidence (file:line or command) | Met? |
|---|---|---|
| AC1 form fields, no upload, no price, book language en and hi only | `test/order-form-app.test.ts` "AC1: a signed-in user sees topic, type, language, tier and pages, no upload and no price"; `test/orders-form.test.ts` "book language: English and Hindi only"; `test/languages.test.ts` "knows nine languages and offers English and Hindi only" | yes |
| AC2 level, five extras and the tick; picture book drops the checklist | `test/order-form-app.test.ts` "AC2: reader level, the five extras..." (server HTML) and "AC2: a checklist chosen before switching..." (real Chrome, clicks); `test/orders-form.test.ts` "a checklist chosen before switching to a picture book is no longer chosen" | yes |
| AC3 visitor sent to sign in, nothing written; start-up refuses the stand-in outside local mode | `test/order-form-app.test.ts` "AC3: a visitor is sent to sign in, shown no form, and nothing is set" (redirect, no `set-cookie`, A01 `#s-recov` words); `test/accounts.test.ts` "start-up refuses...", "session itself refuses..."; `test/instrumentation.test.ts`; `test/startup-refusal.test.ts` (the real `next dev` exits naming the stand-in) | yes |
| AC4 language from the browser list, else English; account language is the page's; every word from `languages.t`; Hindi entries | `test/languages.test.ts` (pickLang cases, `t`, every key in both, Devanagari in each Hindi entry); `test/accounts.test.ts` "the account language of the local user is the language the page is shown in"; `test/order-form-app.test.ts` "AC4" (two tests, `<html lang>` and Hindi words); `test/no-literal-words.test.ts` (TypeScript syntax tree of `src/app`, `orders`, `ui-kit`) | yes |
| AC5 360 px and 1280 px, no sideways scroll, phone view of A07 | `test/order-form-app.test.ts` "AC5: at 360 px / 1280 px (English / Hindi) every step fits..." (Chrome over its DevTools socket: page width and every box inside the window, each of three steps) and "AC5: the phone view follows direction 2..." (only the current rail step named at 360 px); `test/ui-kit.test.ts` (tokens equal tokens.md, no raw value outside `:root`) | yes |


## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high` (app code, not payment). Author: `implementer`, Sonnet 5.5 at
  `medium` (HANDOFF §Decisions 2026-12-27, 2026-12-28).
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: written by `p5-01-plan-f02-order` (plan `plans/feature-02-order.md`). Not claimed.
- 2026-12-29 p5-10-pre-build-coordinator-edits: `depends_on` gains `p5-10-pre-build-coordinator-edits` (that card's AC5: the one root build card gated on the map edits). No criterion changed.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3 (implementer): done: the app scaffold (`package.json`, `tsconfig.json`, `src/instrumentation.ts`, `src/app/` with `/new` and `/sign-in`), modules `ui-kit`, `languages`, `accounts` (`session`, start-up refusal), `orders` (form screen and model), 42 tests green, branch `card/p6-f02-01-order-form` pushed (not merged), released to review. Next: `reviewer-code` (Opus 5.5 high). The sign-in page shows A01's notice with no Sign in / Make an account buttons (feature 01's screens do not exist; a dead link was worse). Rail has four steps (no free preview in the core, map A6). Credits pill and the nav items My Library, Notices, Account are left out (no module behind them yet). Hindi wording is the author's and needs the native reader (owner 2026-12-23; known-issues-f12 m9).
- 2026-12-29 discoveries for the coordinator, no edit made: (1) no ADR names TypeScript, React, a test runner or a headless browser; used only Next.js, React and TypeScript (KICKOFF §3, the map's `index.ts`) and Node's own `node:test`, with Chrome headless over its DevTools socket and no package; an ADR should record them before a second card adds any. (2) Files outside the declared modules that creating a Next.js app needs: `tsconfig.json`, `src/instrumentation.ts` (the start-up hook), `.gitignore` lines, `package-lock.json`; the card names `package.json` and `src/app` only. (3) `LANGS`, `OFFERED`, `Lang` and `pickLang` are shaped from f12 plan §Languages interface (the map row names `LANGS` only); the `orders` row lists no screens, but the card has `orders` hold the form screen and `OrderFormScreen` is its one export; `accounts` also exports `refuseStandInUnlessLocal` for start-up. (4) The stand-in needs a way to be a visitor: the cookie `local_visitor=1` (the map says "with none, the stand-in user"); `p6-f01-06` should keep or replace it. (5) `next dev` rewrites `ebook-app/AGENTS.md` (an agent-rules block), so it was reverted before every commit; the owner may want `experimental` agent files turned off or the block accepted. (6) Setting `APP_MODE=local` is set by `npm run dev` and `npm start`; any other value, or none, refuses to start.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: released to review/ (round 1). built; 42 tests pass; branch pushed, not merged
