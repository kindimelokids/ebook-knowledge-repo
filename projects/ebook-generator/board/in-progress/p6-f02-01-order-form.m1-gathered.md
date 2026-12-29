---
id: p6-f02-01-order-form.m1-gathered
title: "Order form follow-ups: no hung suite on a regressed refusal, undeclared exports, map and ADR gaps"
phase: 6
agent: implementer
reviewer: reviewer-code
status: in-progress
modules: [ebook-app/package.json, ebook-app/test, ebook-app/src/modules/accounts, ebook-app/src/modules/languages]
depends_on: [p6-f02-01-order-form.f1-no-word-outside-t]
repo: ebook-app
claimed_by: s-Prashants-MacBook-Pro-a20c58c3
claimed_at: 2026-12-29T13:53:21+0530
branch: card/p6-f02-01-order-form.m1-gathered
created: 2026-12-29
---

# p6-f02-01-order-form.m1-gathered — Order form follow-ups: no hung suite on a regressed refusal, undeclared exports, map and ADR gaps

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Gathered from `p6-f02-01-order-form` round 1 (FAIL, 2026-12-29): its Mediums 4-8 and Lows 9-10, round 2's Medium 2 (AC8), the fix card's round 1 findings 2-6 (AC9-AC13), and its round 2 findings 1-5 (AC14-AC18, finding 2 first), each row verbatim as the
reviewer wrote it (the verdict is on that card's `## Review`). Round 1's Highs 1-3 were fixed on that card; round 2's High 1 split into `p6-f02-01-order-form.f1-no-word-outside-t`.
Findings 8 and 9 name a gap in documents outside the app repo: the card says what to hand to the coordinator and
changes no document.

## Acceptance criteria

- [ ] AC1 — Finding 4 (Medium), `test/helpers/server.ts:44-45; test/startup-refusal.test.ts:6`: "`startApp` returns as
  soon as `/sign-in` sends any reply, a 500 included. If the start-up refusal regresses, it hands back a running server
  that the test never stops." Concrete failure: "I emptied `register()`: both AC3 start-up tests failed (good), but
  `npm test` never exited. An orphaned `next dev` and `next-server` held a port until I killed them by pid. A later card
  that breaks the refusal gets a hung suite instead of a clean failure." Done when: with `register()` emptied, the suite
  fails and exits, and no `next` process is left.
- [ ] AC2 — Finding 5 (Medium), `package.json:10`: "`"start": "APP_MODE=local next start"` hard-codes the one value that
  turns on the stand-in. ADR 0002 uses `next start` for local end-to-end runs, so this is no defect today. No failure
  scenario identified while hosting stays deferred." Concrete failure: "If any self-hosted deploy runs `npm start`, every
  visitor is signed in as `local-test-user` and the start-up refusal never fires." Done when: `npm start` does not set
  `APP_MODE`, and a script the local end-to-end run uses does (name it in the README line or the card's log).
- [ ] AC3 — Finding 6 (Medium), `test/helpers/chrome.ts:6; package.json`: "Deviation 1: no ADR records TypeScript,
  `node:test`, or the reliance on a system Google Chrome at a fixed macOS path. Next.js is from KICKOFF §3, and no npm
  package was added for testing, so the DoD rule "No new dependency without an ADR" is bent rather than broken."
  Concrete failure: "On a Linux runner or a Vercel build host without `CHROME_PATH`, the 7 browser tests fail with
  "Chrome did not start"." Done when: the browser tests, finding no Chrome, fail with a message that names `CHROME_PATH`
  and where Chrome was looked for. The ADR is the coordinator's (a document outside this repo): file it as a card.
- [ ] AC4 — Finding 7 (Medium), `src/modules/accounts/index.ts:11; src/modules/languages/index.ts:21`: "Deviation 3:
  `accounts.refuseStandInUnlessLocal`, `languages.OFFERED` and the `Lang`/`Key`/`LangInfo` types are public exports the
  map does not declare (map rule 7). `OrderFormScreen` is not a finding: the map's `orders` row lists "screens"."
  Concrete failure: "The next card trusts the map, does not see `OFFERED`, and builds a second list of offered
  languages." Done when: either the map names each of these exports (a coordinator edit, reviewed as the map is) or the
  export is gone; the card records which, for each.
- [ ] AC5 — Finding 8 (Medium), `architecture/module-map.md:90` (`orders` row of Allowed calls): "A map gap, not the
  author's defect. The card requires `orders` to draw its screen through `languages.t` and `ui-kit`. Both are rank 0, so
  the general rule allows it, but the `orders` "May call" list names neither." Concrete failure: "A reviewer of a later
  `orders` card who goes by the table flags lawful imports, or an author avoids `t` and writes literals." Done when: the
  coordinator has the map row edited; this card changes no document and only records the hand-off.
- [ ] AC6 — Finding 9 (Low), `tsconfig.json, src/instrumentation.ts, .gitignore, package-lock.json`: "Deviation 2: files
  outside the declared modules. The scaffolding exception applies: the root card has to create them, and no other card
  can run at the same time because every p6 card depends on this one. The map still names no owner for root config
  files." Concrete failure: "The fix for #1 (a `next.config.ts`) and any later config change will again fall in no
  declared module." Done when: the coordinator names an owner for root config files (`next.config.ts` among them) in the
  map or a standard; this card changes no document and only records the hand-off.
- [ ] AC7 — Finding 10 (Low), `test/startup-refusal.test.ts`: "This test arrived in the implementation commit d6d72df,
  not in a tests-first commit. `instrumentation.test.ts`, which did fail first, already covered the refusal." Concrete
  failure: "Nothing breaks now. The evidence that this particular test failed first is missing." Done when: the card shows
  `test/startup-refusal.test.ts` failing with the refusal removed (the run is the evidence), and keeps it.
- [ ] AC8 — Round 2 finding 2 (Medium), `test/helpers/literals.ts` (`PLAIN_ATTRS`: `value`): "The allow-list exempts `value`
  on every element, but a browser shows it as text on `<input type="submit|button|reset">` and as pre-filled text on a
  text input. The other allowed names are not shown to the reader, or tsc limits them to codes (`kind`, `tone`, `icon`);
  `goto` and `marker` only reach `data-*`. No failure in the current files, which use `<button>`." Concrete failure: "A
  later screen that writes `<input type="submit" value="Send" />` puts English on the Hindi page, and the helper returns
  no finding (checked in memory)." Done when: `<input type="submit" value="Send" />` is found by the check. The split
  fix card `p6-f02-01-order-form.f1-no-word-outside-t` carries the same case in its AC1, so this closes there: confirm it
  and tick, or fix it here.
- [ ] AC9 — `p6-f02-01-order-form.f1-no-word-outside-t` round 1 finding 2 (Medium), `test/helpers/literals.ts:16-20, 28-29,
  74-81`: "The check flags many ordinary strings that never reach the screen. Each new idiom either fails the suite or gets
  rewritten. This diff already rewrote three: `setStep('shape')` became destructured `STEPS`, `set('topic', …)` became
  `update({...})`, and the `tone = 'info'` default was dropped. That is the pressure that pushes strings into files the
  check does not read (#1)." Concrete failure: "Run in memory, each of these is flagged although none is shown: `export
  const dynamic = 'force-dynamic'`; `fetch('/api/orders', { method: 'POST', headers: { 'content-type': 'application/json'
  } })`; `router.push('/library')`; `useState<Step>('topic')`; `new Intl.NumberFormat('en-IN', { style: 'currency',
  currency: 'INR' })` (the price step will need this); `cookies().set('lang', …, { sameSite: 'lax' })` (the f12 `POST
  /api/lang`); `throw new Error('missing lang')`; `<form method="post" action="/api/x">`, `autoComplete="off"`,
  `src="/logo.svg"`, `target="_blank"`, `rel="noopener"`; `<path strokeLinecap="round" fillRule="evenodd">`; `<select
  value="en">`; `<b>&nbsp;</b>`; `style={{ display: 'none' }}`; `addEventListener('resize')`. The next f02 card that sends
  the form fails the check for no wrong text." **Closed by the rendered check if the source check is gone** (round 1 fix
  of the fix card deletes `test/helpers/literals.ts` and `test/no-literal-words.test.ts`): tick with the evidence that
  none of these idioms fails the suite, and that `rendered-words.test.ts` is the only guard.
- [ ] AC10 — Same round, finding 3 (Medium), `test/helpers/literals.ts:6-10, 16, 70, 72, 77`: "The allow-list still has paths
  a word can take to the screen. Object keys are allowed (AC2 allows them by design), but `Object.keys` or
  `Object.entries` turns a key into text on the screen. An `id` or `key` property value is allowed and can be rendered.
  `PLAIN_ATTRS` skips any component prop named `name`, `type`, `id`, `goto` or `marker`, not only HTML attributes. Every
  argument of a `.get()` call is allowed." Concrete failure: "Each of these is shown, and each returned no finding:
  `const P = { 'New book': 1 }; … Object.keys(P).map((k) => <li>{k}</li>)`; `[{ id: 'Overview' }].map((x) =>
  <li>{x.id}</li>)`; `<Avatar name="Guest" />` (a later ui-kit component); `{labels.get('Hello')}`. The rare ones (a regex
  `.source`, `aria-braillelabel`, `class X extends mix('Hello')`) are also missed." **Closed by the rendered check**:
  the check reads what is shown, so each is found when it reaches a driven state (the fix card's log lists the runs of
  `Object.keys`, an `id` and `<Avatar name=…>` written into the real files). Tick with that evidence.
- [ ] AC11 — Same round, finding 4 (Medium), `test/no-literal-words.test.ts:17-21`: "The screen-file list names two modules
  by hand. The module map gives screens to `billing`, `library`, `edits`, `fixes`, `admin` and `account-closure`, and
  `languages` gets the language switcher in `ui-kit`. No current file is missed." Concrete failure: "A later card that adds,
  say, `src/modules/library/library-screen.tsx` with `<h2>My books</h2>` passes "no word outside languages.t" unless that
  card remembers to extend the list." **Closed in part by the rendered check**: routes are read from `src/app` and every
  screen is reached through one; what stays by hand is the interactions in `DRIVE` of `test/rendered-words.test.ts` (a
  state no test drives is not read), so a card adding states to a screen adds them there. Tick with that said.
- [ ] AC12 — Same round, finding 5 (Low), `src/modules/ui-kit/ui-kit.css` (not read by the check): "CSS generated text is a
  way for ui-kit to show words that the check does not see." Concrete failure: "I added `.notice b::after { content: "
  (note)"; }`: the screen tests and `ui-kit.test.ts` passed, and `next dev` served the rule to the Hindi page." **Closed by
  the rendered check** (it reads `::before` and `::after` content); the fix card's log lists the run. Tick with that.
- [ ] AC13 — Same round, finding 6 (Low), `test/no-literal-words.test.ts:97, 138`: "At the tests-first commit 6ddebb2, two
  of the five failing tests failed on a precondition, not on the missing behaviour. One failed on "no longer holds const
  steps = [t(…)…]" (that line exists only after the fix). The other failed on "found only 7 screen files" (`>= 8`, which
  the fix commit relaxed to `>= 7`). The round 2 case test is also tied to exact source text, so any edit of those lines
  fails it loudly with "no longer holds"." Concrete failure: "Nothing breaks: the new tests run against the old helper
  (dfcc2c2) with f4b5517's sources fail 4 of 7 on deep-equal, so the regression check is real. The record that the tests
  failed first is weaker than the card says." **Not closed by the rendered check**, and moot once the source test is
  deleted: tick by recording that, or by nothing to do.
- [ ] AC14 — `p6-f02-01-order-form.f1-no-word-outside-t` round 2 finding 2 (Medium), test/helpers/rendered.ts:56-67 (`routes`): "Routes are found only through `page.tsx`. So `not-found.tsx`, `error.tsx`, `global-error.tsx` and `loading.tsx` under `src/app` are never shown to the check. Next's built-in 404 is not checked either, and it is English." Concrete failure: "`src/app/not-found.tsx` with `<h1>Page not found</h1>` passes; Hindi `/no-such-page` then shows "Page not found". `src/app/error.tsx` with "Something went wrong. Try again." also passes. At the unchanged head, `/` with `accept-language: hi` returns 404 with `<title>404: This page could not be found.</title>` in English (there is no `src/app/page.tsx`). Every Hindi visitor who opens the app root sees English." **Most visible: do this first.** Done when `/` (and any unknown address) in Hindi shows a Hindi 404 from `not-found.tsx` words in `languages`, and the rendered check also reads `not-found`, `error`, `global-error` and `loading` states.
- [ ] AC15 — `p6-f02-01-order-form.f1-no-word-outside-t` round 2 finding 1 (Medium), test/rendered-words.test.ts:46-61, 86 (`DRIVE`): "The check reads only the states that `DRIVE` reaches. Nothing fails if a later card adds a state and leaves it out of `DRIVE`. Nothing checks that every `[data-step]` was shown, and nothing checks for text sitting in hidden sections. The test's name says "in any state", which is more than it checks. Today every existing state is reached: I listed every conditional text in `order-form.tsx` and found none missed. This is the limit of the owner-delegated design, and the card's handoff log records it, so I grade it Medium. The next f02 card (the price step on `/new`) is the concrete risk." Concrete failure: "Each of these was written into the real files and `node --test test/rendered-words.test.ts` passed. (a) `{form.tier === 'basic' && <Hint>Cheapest option</Hint>}`. (b) A pages error, `{Number(form.pages) > 500 && <Notice tone="warn" title="Too many pages">Choose at most 500.</Notice>}`. (c) A new step `<section data-step="price" hidden={ready}><h3>Your price</h3>`. (d) A closed `<details>` whose body reads "Tell us more about your reader". I then drove Hindi `/new` in headless Chrome. Choosing Basic showed "Cheapest option", and pages 600 showed "Too many pages / Choose at most"." Done when the rendered check fails if a `[data-step]` section or a conditional state is not reached by `DRIVE` (e.g. every `[data-step]` is shown at least once and each conditional notice or error is driven), so a state added later is read or the suite names it.
- [ ] AC16 — `p6-f02-01-order-form.f1-no-word-outside-t` round 2 finding 3 (Medium), test/rendered-words.test.ts:32-35 (`width: 1280` only): "The check reads at one width. Text that only the phone view shows is never read. By the owner's decision of 2026-12-24 (parent AC5), the phone matters." Concrete failure: "I added `<a href="/help">Help</a>` inside `.bottomnav` (`display: none` above 40rem). The suite passed. The same probe at 360 px found `text: Help` on Hindi `/new`." Done when the rendered check also reads at 360 px (the phone view, parent AC5).
- [ ] AC17 — `p6-f02-01-order-form.f1-no-word-outside-t` round 2 finding 4 (Low), test/helpers/rendered.ts:28 (`innerText`): "Text a screen reader reads, or a no-JS visitor sees, but `innerText` leaves out, is missed." Concrete failure: "`aria-describedby="topic-err"` pointing at `<span id="topic-err" hidden>Required field</span>` passed; a screen reader reads "Required field" on the Hindi page. `<noscript>Please turn on JavaScript to order a book</noscript>` in `layout.tsx` passed, and it is in the served HTML. Text in a `.sr` (visually hidden) element is caught." Done when the check also reads `aria-describedby`/`aria-labelledby` targets and `<noscript>` text from the served HTML.
- [ ] AC18 — `p6-f02-01-order-form.f1-no-word-outside-t` round 2 finding 5 (Low), src/app/layout.tsx:9 (not read by any check): "A wrong page language tag is not a Latin word, so nothing checks it." Concrete failure: "`<html lang="en" dir="ltr">` hard-coded passed the suite. The Hindi page then declares English, so a screen reader reads the Hindi text with an English voice." Done when a test asserts `<html lang>` and `dir` equal the page's language for each offered language.

- [ ] AC19 — `npm test` runs every test under `test/` and `tests/**` (p6-f02-03 round 1 Medium 6; `tests/f02-quote` is run by nothing else).
- [ ] AC20 — `node --test` can load a module whose `index.ts` re-exports a `.tsx` screen (`src/modules/orders/index.ts`), with the loader choice recorded with the tooling-ADR AC (p6-f02-03 round 1 High 3).

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `board/review/p6-f02-01-order-form.md` or its `done/` copy §Review | the verdict these rows come from |
| `ebook-app/test/helpers/server.ts`, `test/helpers/chrome.ts`, `test/startup-refusal.test.ts` | AC1, AC3, AC7 |
| `ebook-app/package.json` | AC2 |
| `ebook-app/src/modules/accounts/index.ts`, `src/modules/languages/index.ts` | AC4 |
| `projects/ebook-generator/architecture/module-map.md` §Modules (rows `accounts`, `languages`, `orders`), §Allowed calls | AC4-AC6 |

## Out of scope

- Highs 1-3 of the parent card (`next.config.ts`, the structural literal check, an async `session`): fixed there.
- Editing the module map, an ADR or a standard: the coordinator's, from AC3-AC6.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

`release.sh <id> review` refuses without this — see `factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-code`
- Round 1: pending

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: written from `p6-f02-01-order-form` round 1, Mediums 4-8 and Lows 9-10. Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: AC8 (round 2 Medium 2) added when `p6-f02-01-order-form` split. Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: `depends_on` now names `p6-f02-01-order-form.f1-no-word-outside-t`, the open card of the split chain, in place of the closed `p6-f02-01-order-form` (split-code-cards.md §The held scope step 2). No criterion changed.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: AC9-AC13 added from `p6-f02-01-order-form.f1-no-word-outside-t` round 1 (findings 2-6), each with a note on whether the rendered-output check closes it. Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: AC14-AC18 added from `p6-f02-01-order-form.f1-no-word-outside-t` round 2 PASS (findings 1-5; AC14 is the English 404 at `/`, the most visible). Not claimed.
- 2026-12-29 coordinator: coordinator edit 2026-12-29 (p6-f02-03 round 1): AC19 and AC20 added.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: claimed.
