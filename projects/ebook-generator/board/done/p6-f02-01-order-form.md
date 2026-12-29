---
id: p6-f02-01-order-form
title: "Open the order form when signed in; be sent to sign in otherwise"
phase: 6
agent: implementer
reviewer: reviewer-code
status: done
modules: [ebook-app/package.json, ebook-app/src/app, ebook-app/src/modules/ui-kit, ebook-app/src/modules/languages, ebook-app/src/modules/accounts, ebook-app/src/modules/orders]
depends_on: [p5-10-pre-build-coordinator-edits]
repo: ebook-app
claimed_by: s-Prashants-MacBook-Pro-a20c58c3
claimed_at: 2026-12-29T11:57:02+0530
branch: card/p6-f02-01-order-form
created: 2026-12-29
review_round: 2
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
- [ ] AC4 — Given a visitor or the local user who has never picked an app language, and a browser's ordered language
  list, when a page shows, then it is in the first language of that list the app offers (English or Hindi in the
  core), else English (known-issues-f12 m7), and the local user's account language is the language the page was shown
  in (known-issues-f01 m7); every word comes from `languages.t` (a test finds no literal string in the screen's files),
  and Hindi shows the Hindi entries. Both choices: owner-delegated 2026-12-28, recommended option (plan Risk 14).
  (Unticked: round 2 High 1, the every-word-from-`languages.t` guard, is carried by `p6-f02-01-order-form.f1-no-word-outside-t`.)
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

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist (implementation card) on 2026-12-29, 3 items fixed in
  round 1's first pass and, after the round 1 FAIL, re-walked on 2026-12-29 with Highs 1-3 fixed (0 further items).
  Scaffolding exception, as the reviewer found: `tsconfig.json`, `src/instrumentation.ts`, `.gitignore` lines,
  `package-lock.json` and now `next.config.ts` sit outside the declared modules because the root card creates the app
  and no other card can run beside it.

Evidence: branch `card/p6-f02-01-order-form` in `ebook-app`. Round 1: tests first at `0863fa4` and `471d6e0`, code at
`d6d72df`. Round 2 fixes, each with its failing test committed first: High 1 test then `next.config.ts`; High 2 test
then `test/helpers/literals.ts`; High 3 test then `accounts.session`; head `dfcc2c2`. Run from the worktree: `npm test`
(`node --test` on `test/*.test.ts`, Node 24 type stripping; Chrome headless for the screen tests, `CHROME_PATH` to
override its place) gives 46 tests, 46 pass; `npx tsc --noEmit` and `APP_MODE=local npx next build` are clean; `git
status` after the suite shows only the card's own files, `AGENTS.md` untouched. The older `demo/` suite is separate.
Mutation checks: widening `.wrap` fails the 360 px tests; dropping the checklist filter in `chooseType` fails the
switch-type test; the reviewer's three literal mutations (`hint=`, `brand=`, the conditional `'Extras'`) are now run
against the real files by `test/no-literal-words.test.ts` and each is found.

| AC | Evidence (file:line or command) | Met? |
|---|---|---|
| AC1 form fields, no upload, no price, book language en and hi only | `test/order-form-app.test.ts` "AC1: a signed-in user sees topic, type, language, tier and pages, no upload and no price"; `test/orders-form.test.ts` "book language: English and Hindi only"; `test/languages.test.ts` "knows nine languages and offers English and Hindi only" | yes |
| AC2 level, five extras and the tick; picture book drops the checklist | `test/order-form-app.test.ts` "AC2: reader level, the five extras..." (server HTML) and "AC2: a checklist chosen before switching..." (real Chrome, clicks); `test/orders-form.test.ts` "a checklist chosen before switching to a picture book is no longer chosen" | yes |
| AC3 visitor sent to sign in, nothing written; start-up refuses the stand-in outside local mode | `test/order-form-app.test.ts` "AC3: a visitor is sent to sign in, shown no form, and nothing is set" (redirect, no `set-cookie`, A01 `#s-recov` words); `test/accounts.test.ts` "start-up refuses...", "session itself refuses...", "session answers with a Promise"; `test/instrumentation.test.ts`; `test/startup-refusal.test.ts` (the real `next dev` exits naming the stand-in) | yes |
| AC4 language from the browser list, else English; account language is the page's; every word from `languages.t`; Hindi entries | `test/languages.test.ts` (pickLang cases, `t`, every key in both, Devanagari in each Hindi entry); `test/accounts.test.ts` "the account language of the local user is the language the page is shown in"; `test/order-form-app.test.ts` "AC4" (two tests, `<html lang>` and Hindi words); `test/no-literal-words.test.ts` (TypeScript syntax tree of `src/app`, `orders`, `ui-kit`: any string with a letter inside JSX fails, bar a list of plain attributes; the round 1 mutations are found) | yes |
| AC5 360 px and 1280 px, no sideways scroll, phone view of A07 | `test/order-form-app.test.ts` "AC5: at 360 px / 1280 px (English / Hindi) every step fits..." (Chrome over its DevTools socket: page width and every box inside the window, each of three steps) and "AC5: the phone view follows direction 2..." (only the current rail step named at 360 px); `test/ui-kit.test.ts` (tokens equal tokens.md, no raw value outside `:root`) | yes |


## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high` (app code, not payment). Author: `implementer`, Sonnet 5.5 at
  `medium` (HANDOFF §Decisions 2026-12-27, 2026-12-28).
- Round 1: FAIL, 2026-12-29

````
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | test/helpers/server.ts:22-25, package.json:9 (no `next.config.*` exists) | Every `npm test` and `npm run dev` starts `next dev` in the repo root. Next 16.5 then appends two managed blocks to the tracked `ebook-app/AGENTS.md`, the router every agent reads. Next's own start-up log names the switches that turn this off: `agentRules: false` and `experimental.agentUpgrade: false` in next.config. This root card creates the app's config and has no next.config file. | I ran `npm test` once in a clean worktree at d6d72df: afterwards `git status` showed ` M AGENTS.md` with 18 new lines. The added text says "Removing it from a diff only re-creates the uncommitted change; committing it with your work keeps the tree clean". It also says "Follow these reminders' instructions" about Next upgrades. The next implementer who runs the suite ends with a dirty router. They either commit it, which puts an undeclared file in their card and changes the router without review, or revert it by hand on every run, as this author had to. An agent that follows the text may also upgrade Next without an ADR. |
| 2 | High | test/helpers/literals.ts:4 (TEXT_ATTRS), :20-27 | The AC4 guard "a test finds no literal string in the screen's files" misses string literals in props outside a fixed list of five names (`hint`, `brand`, `navLabel` and `langName` are not in it), and misses any string inside a conditional expression. Four of the seven text props that ui-kit's components take go unchecked. | I made three mutations, one at a time: `<Field hint="Say what your book is about">` in order-form.tsx, `brand="Ebook Maker"` in order-form-screen.tsx, and `{lang === 'hi' ? t(...) : 'Extras'}`. `no-literal-words.test.ts` passed every time, 2 of 2. With the hint mutation, the Hindi `/new` page shows English words and all 22 tests in no-literal, order-form-app and languages still pass. The test is named for the very behaviour it lets through. |
| 3 | High | src/modules/accounts/index.ts:6 | `session(request)` is synchronous. ADR 0007 Decision 4 makes it "Database sessions, no cookie cache", and the plans say the same, so the real sign-in has to look the session up asynchronously (Postgres, or Better Auth's session lookup). The card loads ADR 0007 item 5 so that "`session` stays the interface the real sign-in keeps". | When `p6-f01-06` swaps in the real adapter, `session` has to return a Promise. Every caller written by then has to become async: `src/app/page-context.ts` now, and later the f02 routes, `admin.guard` and library routes. Those files sit in modules that `p6-f01-06` does not declare, so one card must edit several modules it never claimed. tsc would flag each call site, so no visitor silently gets through; the cost is the cross-module rework. |
| 4 | Medium | test/helpers/server.ts:44-45; test/startup-refusal.test.ts:6 | `startApp` returns as soon as `/sign-in` sends any reply, a 500 included. If the start-up refusal regresses, it hands back a running server that the test never stops. | I emptied `register()`: both AC3 start-up tests failed (good), but `npm test` never exited. An orphaned `next dev` and `next-server` held a port until I killed them by pid. A later card that breaks the refusal gets a hung suite instead of a clean failure. |
| 5 | Medium | package.json:10 | `"start": "APP_MODE=local next start"` hard-codes the one value that turns on the stand-in. ADR 0002 uses `next start` for local end-to-end runs, so this is no defect today. No failure scenario identified while hosting stays deferred. | If any self-hosted deploy runs `npm start`, every visitor is signed in as `local-test-user` and the start-up refusal never fires. |
| 6 | Medium | test/helpers/chrome.ts:6; package.json | Deviation 1: no ADR records TypeScript, `node:test`, or the reliance on a system Google Chrome at a fixed macOS path. Next.js is from KICKOFF §3, and no npm package was added for testing, so the DoD rule "No new dependency without an ADR" is bent rather than broken. | On a Linux runner or a Vercel build host without `CHROME_PATH`, the 7 browser tests fail with "Chrome did not start". |
| 7 | Medium | src/modules/accounts/index.ts:11; src/modules/languages/index.ts:21 | Deviation 3: `accounts.refuseStandInUnlessLocal`, `languages.OFFERED` and the `Lang`/`Key`/`LangInfo` types are public exports the map does not declare (map rule 7). `OrderFormScreen` is not a finding: the map's `orders` row lists "screens". | The next card trusts the map, does not see `OFFERED`, and builds a second list of offered languages. |
| 8 | Medium | architecture/module-map.md:90 (`orders` row of Allowed calls) | A map gap, not the author's defect. The card requires `orders` to draw its screen through `languages.t` and `ui-kit`. Both are rank 0, so the general rule allows it, but the `orders` "May call" list names neither. | A reviewer of a later `orders` card who goes by the table flags lawful imports, or an author avoids `t` and writes literals. |
| 9 | Low | tsconfig.json, src/instrumentation.ts, .gitignore, package-lock.json | Deviation 2: files outside the declared modules. The scaffolding exception applies: the root card has to create them, and no other card can run at the same time because every p6 card depends on this one. The map still names no owner for root config files. | The fix for #1 (a `next.config.ts`) and any later config change will again fall in no declared module. |
| 10 | Low | test/startup-refusal.test.ts | This test arrived in the implementation commit d6d72df, not in a tests-first commit. `instrumentation.test.ts`, which did fail first, already covered the refusal. | Nothing breaks now. The evidence that this particular test failed first is missing. |

Notes: Scope: diff master...d6d72df (33 files), the card, f02 AC1/AC2/AC6/AC7, plan risks 1/7/13/14, map rows and Allowed calls, ADR 0002 item 1, ADR 0007 items 4 and 5, A01 #s-recov. Not a chain card (chain.sh exit 3). Throwaway worktree at d6d72df: npm test 42/42 (37 s); tsc clean; build with no APP_MODE clean; npm run dev served /new 200, local_visitor=1 → 307 /sign-in?next=/new. Start-up refusal does not break test runner or dev. No paid call, no outside service, .env.local not read. Tests first: at 471d6e0, 17 of 18 fail on missing modules. Mutations caught: checklist filter (4), visitor cookie (2), redirect (1), first browser language only (3), third offered language (2), .grid widened (both 360 px), phone rail rule (1), start-up refusal (2, suite hangs: #4); literals not caught (#2). Boundaries: every cross-module import through index.ts to a lower rank; no vendor types, TODOs or skipped tests. Deviations: 1→#6; 2→#9; 3→#7; 4 no finding; 5→#1; 6 no finding. Not verified: Devanagari digits in type="number" (p6-f02-08's work). Review worktree removed; ebook-app clean; leaked processes stopped.
````

- Fix (round 1, Highs only; Mediums 4-8 and Lows 9-10 went to `p6-f02-01-order-form.m1-gathered`):

| # | Reproduced | Changed | Verified |
|---|---|---|---|
| 1 | `test/agents-md-untouched.test.ts` failed first: `next dev` wrote 18 lines into `AGENTS.md` | `next.config.ts`: `agentRules: false`, `experimental.agentUpgrade: false` (names read in `node_modules/next` `start-server.js` log text and `config-shared.d.ts`) | the test passes; `git status` after `npm test` shows `AGENTS.md` clean |
| 2 | `test/no-literal-words.test.ts` failed first on `hint`, `brand`, `navLabel`, `langName`, a conditional and a template | `test/helpers/literals.ts` rewritten: every string or template text with a letter inside JSX is a finding unless in a plain attribute, a `t()`/`dir()` argument, a comparison or a plain object key | the three mutations are found in the real files; the real files have none |
| 3 | `test/accounts.test.ts` failed first: `session` was not a Promise, and threw before returning one | `accounts.session` is `async` and returns `Promise<Session \| null>`; `src/app/page-context.ts` awaits it | tests pass; `tsc` clean (no other caller) |

- Round 2: FAIL, 2026-12-29

````
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | test/helpers/literals.ts (the `metadata` test and the `if (inJsx \|\| metadata)` gate at the end of `visit`); test/no-literal-words.test.ts | Round 1 High 2 is only partly fixed. The AC4 guard "a test finds no literal string in the screen's files" still lets words through. It reports a string only if the string sits inside JSX, or if it is a plain string whose direct parent is a `title`/`description` key. So it misses words held in a variable, a constant, an array or a default parameter value outside JSX and then rendered. It also misses a metadata title written as a template literal, which is the form both real `generateMetadata` functions use, although the helper's own comment says "Anywhere: a `title` or `description` key". The round 1 mutations (props, conditionals, templates inside JSX, `.map` callbacks, `aria-label`) are now found. | I ran this in a clean worktree at dfcc2c2. In src/modules/orders/order-form-screen.tsx I set `const steps = ['Idea', 'Price', 'Making', 'Ready']` in place of the `t(...)` map. In src/app/new/page.tsx I set `title: \`New book · ${t('app.name', lang)}\``. Then `npm test` gave 46 of 46 passing and `tsc` was clean. `/new` with `accept-language: hi` then served `<title>New book · बुक वर्कशॉप</title>` and the rail read "Idea \| Price \| Making \| Ready". That is English on the Hindi page, and the test named "every word comes from languages.t" passed. Run in memory against the real files, the helper also missed: a module-level `const HEAD = 'Extras'` rendered as `{HEAD}`, a local `const head = 'Extras'` in the component body, and `title = 'Notice'` as a default parameter in ui-kit's `Notice`. |
| 2 | Medium | test/helpers/literals.ts (`PLAIN_ATTRS`: `value`) | The allow-list exempts `value` on every element, but a browser shows it as text on `<input type="submit\|button\|reset">` and as pre-filled text on a text input. The other allowed names are not shown to the reader, or tsc limits them to codes (`kind`, `tone`, `icon`); `goto` and `marker` only reach `data-*`. No failure in the current files, which use `<button>`. | A later screen that writes `<input type="submit" value="Send" />` puts English on the Hindi page, and the helper returns no finding (checked in memory). |

Notes: Scope: diff d6d72df..dfcc2c2 (7 files) and the claimed fixes for Highs 1-3. Not a chain card (chain.sh exit 3). Throwaway worktree at dfcc2c2 after npm ci: npm test 46/46 in 41 s, then git status --porcelain empty, AGENTS.md included; direct APP_MODE=local next dev also left AGENTS.md clean; tsc clean; build clean. Tests-first: 88d73d9 (AGENTS.md test 0/1), adffe33 (2 of 4 fail), 2078d37 (2 of 6 fail). High 1 fixed: agentRules and experimental.agentUpgrade are real Next 16.5.3 keys; when off Next only strips its own marked blocks; agentFeedback defaults false; next.config.ts adds nothing else (outside modules, Low 9). High 3 fixed: page-context.ts the only caller, awaits; no shared state, no race; visitor 307 to /sign-in?next=/new with no set-cookie; removing await caught by tsc and AC3 test. t key typo caught by tsc and t throwing. .m1-gathered holds Mediums 4-8 and Lows 9-10 verbatim. No paid call, no outside service, .env.local not read; worktree removed, processes stopped, repos clean.
````

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: written by `p5-01-plan-f02-order` (plan `plans/feature-02-order.md`). Not claimed.
- 2026-12-29 p5-10-pre-build-coordinator-edits: `depends_on` gains `p5-10-pre-build-coordinator-edits` (that card's AC5: the one root build card gated on the map edits). No criterion changed.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3 (implementer): done: the app scaffold (`package.json`, `tsconfig.json`, `src/instrumentation.ts`, `src/app/` with `/new` and `/sign-in`), modules `ui-kit`, `languages`, `accounts` (`session`, start-up refusal), `orders` (form screen and model), 42 tests green, branch `card/p6-f02-01-order-form` pushed (not merged), released to review. Next: `reviewer-code` (Opus 5.5 high). The sign-in page shows A01's notice with no Sign in / Make an account buttons (feature 01's screens do not exist; a dead link was worse). Rail has four steps (no free preview in the core, map A6). Credits pill and the nav items My Library, Notices, Account are left out (no module behind them yet). Hindi wording is the author's and needs the native reader (owner 2026-12-23; known-issues-f12 m9).
- 2026-12-29 discoveries for the coordinator, no edit made: (1) no ADR names TypeScript, React, a test runner or a headless browser; used only Next.js, React and TypeScript (KICKOFF §3, the map's `index.ts`) and Node's own `node:test`, with Chrome headless over its DevTools socket and no package; an ADR should record them before a second card adds any. (2) Files outside the declared modules that creating a Next.js app needs: `tsconfig.json`, `src/instrumentation.ts` (the start-up hook), `.gitignore` lines, `package-lock.json`; the card names `package.json` and `src/app` only. (3) `LANGS`, `OFFERED`, `Lang` and `pickLang` are shaped from f12 plan §Languages interface (the map row names `LANGS` only); the `orders` row lists no screens, but the card has `orders` hold the form screen and `OrderFormScreen` is its one export; `accounts` also exports `refuseStandInUnlessLocal` for start-up. (4) The stand-in needs a way to be a visitor: the cookie `local_visitor=1` (the map says "with none, the stand-in user"); `p6-f01-06` should keep or replace it. (5) `next dev` rewrites `ebook-app/AGENTS.md` (an agent-rules block), so it was reverted before every commit; the owner may want `experimental` agent files turned off or the block accepted. (6) Setting `APP_MODE=local` is set by `npm run dev` and `npm start`; any other value, or none, refuses to start.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: released to review/ (round 1). built; 42 tests pass; branch pushed, not merged
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: released to in-progress/. round 1 FAIL: fix Highs 1-3
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3 (implementer, round 2): done: Highs 1-3 fixed test-first (above), 46 of 46 tests, `tsc` and `build` clean, branch pushed at `dfcc2c2`, not merged; Mediums and Lows moved to `p6-f02-01-order-form.m1-gathered` in `todo/`. Next: `reviewer-code`, a fresh reviewer for round 2.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: released to review/ (round 2). round 1 Highs 1-3 fixed test-first; 46 tests pass; branch pushed, not merged

## Review — round 2 outcome: SPLIT

VERDICT: FAIL (round 2). The surviving finding(s) were moved to their own
cards with fresh review loops. This card's remaining scope passed and is
closed — it is **not** parked.

| Surviving finding | Fix card |
|---|---|
| no-word-outside-t | `p6-f02-01-order-form.f1-no-word-outside-t` |

See standards/review-loop.md#the-split.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: round 2 FAIL; split into 1 fix card(s). Remaining scope closed, not parked.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: round 2 FAIL (High 1: the literal-word check still lets words through) split into `p6-f02-01-order-form.f1-no-word-outside-t`; round 2 Medium 2 went to `p6-f02-01-order-form.m1-gathered` (AC8). Highs 1-3 of round 1 stay fixed. Closes as split: branch `card/p6-f02-01-order-form` is pushed at `dfcc2c2` and NOT merged (`chain.sh --may-merge` exit 2: open `p6-f02-01-order-form.f1-no-word-outside-t`); the gate's merge item stays unticked. The fix card starts from `chain.sh --tip` (this branch). Chain listed in HANDOFF Known gaps; dependents 02, 03, 04, 05 and m1 re-pointed to the fix card. Next: the fix card, then the card that passes last merges the chain.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: released to done/. round 2 split into 1 fix card
