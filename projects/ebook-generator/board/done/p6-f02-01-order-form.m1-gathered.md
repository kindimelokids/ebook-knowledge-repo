---
id: p6-f02-01-order-form.m1-gathered
title: "Order form follow-ups: no hung suite on a regressed refusal, undeclared exports, map and ADR gaps"
phase: 6
agent: implementer
reviewer: reviewer-code
status: done
modules: [ebook-app/package.json, ebook-app/test, ebook-app/src/modules/accounts, ebook-app/src/modules/languages, ebook-app/src/app]
depends_on: [p6-f02-01-order-form.f1-no-word-outside-t]
repo: ebook-app
claimed_by: s-Prashants-MacBook-Pro-a20c58c3
claimed_at: 2026-12-29T13:53:21+0530
branch: card/p6-f02-01-order-form.m1-gathered
created: 2026-12-29
review_round: 2
review_lines: 1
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

- [x] AC1 — Finding 4 (Medium), `test/helpers/server.ts:44-45; test/startup-refusal.test.ts:6`: "`startApp` returns as
  soon as `/sign-in` sends any reply, a 500 included. If the start-up refusal regresses, it hands back a running server
  that the test never stops." Concrete failure: "I emptied `register()`: both AC3 start-up tests failed (good), but
  `npm test` never exited. An orphaned `next dev` and `next-server` held a port until I killed them by pid. A later card
  that breaks the refusal gets a hung suite instead of a clean failure." Done when: with `register()` emptied, the suite
  fails and exits, and no `next` process is left.
- [x] AC2 — Finding 5 (Medium), `package.json:10`: "`"start": "APP_MODE=local next start"` hard-codes the one value that
  turns on the stand-in. ADR 0002 uses `next start` for local end-to-end runs, so this is no defect today. No failure
  scenario identified while hosting stays deferred." Concrete failure: "If any self-hosted deploy runs `npm start`, every
  visitor is signed in as `local-test-user` and the start-up refusal never fires." Done when: `npm start` does not set
  `APP_MODE`, and a script the local end-to-end run uses does (name it in the README line or the card's log).
- [x] AC3 — Finding 6 (Medium), `test/helpers/chrome.ts:6; package.json`: "Deviation 1: no ADR records TypeScript,
  `node:test`, or the reliance on a system Google Chrome at a fixed macOS path. Next.js is from KICKOFF §3, and no npm
  package was added for testing, so the DoD rule "No new dependency without an ADR" is bent rather than broken."
  Concrete failure: "On a Linux runner or a Vercel build host without `CHROME_PATH`, the 7 browser tests fail with
  "Chrome did not start"." Done when: the browser tests, finding no Chrome, fail with a message that names `CHROME_PATH`
  and where Chrome was looked for. The ADR is the coordinator's (a document outside this repo): file it as a card.
- [x] AC4 — Finding 7 (Medium), `src/modules/accounts/index.ts:11; src/modules/languages/index.ts:21`: "Deviation 3:
  `accounts.refuseStandInUnlessLocal`, `languages.OFFERED` and the `Lang`/`Key`/`LangInfo` types are public exports the
  map does not declare (map rule 7). `OrderFormScreen` is not a finding: the map's `orders` row lists "screens"."
  Concrete failure: "The next card trusts the map, does not see `OFFERED`, and builds a second list of offered
  languages." Done when: either the map names each of these exports (a coordinator edit, reviewed as the map is) or the
  export is gone; the card records which, for each.
- [x] AC5 — Finding 8 (Medium), `architecture/module-map.md:90` (`orders` row of Allowed calls): "A map gap, not the
  author's defect. The card requires `orders` to draw its screen through `languages.t` and `ui-kit`. Both are rank 0, so
  the general rule allows it, but the `orders` "May call" list names neither." Concrete failure: "A reviewer of a later
  `orders` card who goes by the table flags lawful imports, or an author avoids `t` and writes literals." Done when: the
  coordinator has the map row edited; this card changes no document and only records the hand-off.
- [x] AC6 — Finding 9 (Low), `tsconfig.json, src/instrumentation.ts, .gitignore, package-lock.json`: "Deviation 2: files
  outside the declared modules. The scaffolding exception applies: the root card has to create them, and no other card
  can run at the same time because every p6 card depends on this one. The map still names no owner for root config
  files." Concrete failure: "The fix for #1 (a `next.config.ts`) and any later config change will again fall in no
  declared module." Done when: the coordinator names an owner for root config files (`next.config.ts` among them) in the
  map or a standard; this card changes no document and only records the hand-off.
- [x] AC7 — Finding 10 (Low), `test/startup-refusal.test.ts`: "This test arrived in the implementation commit d6d72df,
  not in a tests-first commit. `instrumentation.test.ts`, which did fail first, already covered the refusal." Concrete
  failure: "Nothing breaks now. The evidence that this particular test failed first is missing." Done when: the card shows
  `test/startup-refusal.test.ts` failing with the refusal removed (the run is the evidence), and keeps it.
- [x] AC8 — Round 2 finding 2 (Medium), `test/helpers/literals.ts` (`PLAIN_ATTRS`: `value`): "The allow-list exempts `value`
  on every element, but a browser shows it as text on `<input type="submit|button|reset">` and as pre-filled text on a
  text input. The other allowed names are not shown to the reader, or tsc limits them to codes (`kind`, `tone`, `icon`);
  `goto` and `marker` only reach `data-*`. No failure in the current files, which use `<button>`." Concrete failure: "A
  later screen that writes `<input type="submit" value="Send" />` puts English on the Hindi page, and the helper returns
  no finding (checked in memory)." Done when: `<input type="submit" value="Send" />` is found by the check. The split
  fix card `p6-f02-01-order-form.f1-no-word-outside-t` carries the same case in its AC1, so this closes there: confirm it
  and tick, or fix it here.
- [x] AC9 — `p6-f02-01-order-form.f1-no-word-outside-t` round 1 finding 2 (Medium), `test/helpers/literals.ts:16-20, 28-29,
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
- [x] AC10 — Same round, finding 3 (Medium), `test/helpers/literals.ts:6-10, 16, 70, 72, 77`: "The allow-list still has paths
  a word can take to the screen. Object keys are allowed (AC2 allows them by design), but `Object.keys` or
  `Object.entries` turns a key into text on the screen. An `id` or `key` property value is allowed and can be rendered.
  `PLAIN_ATTRS` skips any component prop named `name`, `type`, `id`, `goto` or `marker`, not only HTML attributes. Every
  argument of a `.get()` call is allowed." Concrete failure: "Each of these is shown, and each returned no finding:
  `const P = { 'New book': 1 }; … Object.keys(P).map((k) => <li>{k}</li>)`; `[{ id: 'Overview' }].map((x) =>
  <li>{x.id}</li>)`; `<Avatar name="Guest" />` (a later ui-kit component); `{labels.get('Hello')}`. The rare ones (a regex
  `.source`, `aria-braillelabel`, `class X extends mix('Hello')`) are also missed." **Closed by the rendered check**:
  the check reads what is shown, so each is found when it reaches a driven state (the fix card's log lists the runs of
  `Object.keys`, an `id` and `<Avatar name=…>` written into the real files). Tick with that evidence.
- [x] AC11 — Same round, finding 4 (Medium), `test/no-literal-words.test.ts:17-21`: "The screen-file list names two modules
  by hand. The module map gives screens to `billing`, `library`, `edits`, `fixes`, `admin` and `account-closure`, and
  `languages` gets the language switcher in `ui-kit`. No current file is missed." Concrete failure: "A later card that adds,
  say, `src/modules/library/library-screen.tsx` with `<h2>My books</h2>` passes "no word outside languages.t" unless that
  card remembers to extend the list." **Closed in part by the rendered check**: routes are read from `src/app` and every
  screen is reached through one; what stays by hand is the interactions in `DRIVE` of `test/rendered-words.test.ts` (a
  state no test drives is not read), so a card adding states to a screen adds them there. Tick with that said.
- [x] AC12 — Same round, finding 5 (Low), `src/modules/ui-kit/ui-kit.css` (not read by the check): "CSS generated text is a
  way for ui-kit to show words that the check does not see." Concrete failure: "I added `.notice b::after { content: "
  (note)"; }`: the screen tests and `ui-kit.test.ts` passed, and `next dev` served the rule to the Hindi page." **Closed by
  the rendered check** (it reads `::before` and `::after` content); the fix card's log lists the run. Tick with that.
- [x] AC13 — Same round, finding 6 (Low), `test/no-literal-words.test.ts:97, 138`: "At the tests-first commit 6ddebb2, two
  of the five failing tests failed on a precondition, not on the missing behaviour. One failed on "no longer holds const
  steps = [t(…)…]" (that line exists only after the fix). The other failed on "found only 7 screen files" (`>= 8`, which
  the fix commit relaxed to `>= 7`). The round 2 case test is also tied to exact source text, so any edit of those lines
  fails it loudly with "no longer holds"." Concrete failure: "Nothing breaks: the new tests run against the old helper
  (dfcc2c2) with f4b5517's sources fail 4 of 7 on deep-equal, so the regression check is real. The record that the tests
  failed first is weaker than the card says." **Not closed by the rendered check**, and moot once the source test is
  deleted: tick by recording that, or by nothing to do.
- [x] AC14 — `p6-f02-01-order-form.f1-no-word-outside-t` round 2 finding 2 (Medium), test/helpers/rendered.ts:56-67 (`routes`): "Routes are found only through `page.tsx`. So `not-found.tsx`, `error.tsx`, `global-error.tsx` and `loading.tsx` under `src/app` are never shown to the check. Next's built-in 404 is not checked either, and it is English." Concrete failure: "`src/app/not-found.tsx` with `<h1>Page not found</h1>` passes; Hindi `/no-such-page` then shows "Page not found". `src/app/error.tsx` with "Something went wrong. Try again." also passes. At the unchanged head, `/` with `accept-language: hi` returns 404 with `<title>404: This page could not be found.</title>` in English (there is no `src/app/page.tsx`). Every Hindi visitor who opens the app root sees English." **Most visible: do this first.** Done when `/` (and any unknown address) in Hindi shows a Hindi 404 from `not-found.tsx` words in `languages`, and the rendered check also reads `not-found`, `error`, `global-error` and `loading` states.
- [x] AC15 — `p6-f02-01-order-form.f1-no-word-outside-t` round 2 finding 1 (Medium), test/rendered-words.test.ts:46-61, 86 (`DRIVE`): "The check reads only the states that `DRIVE` reaches. Nothing fails if a later card adds a state and leaves it out of `DRIVE`. Nothing checks that every `[data-step]` was shown, and nothing checks for text sitting in hidden sections. The test's name says "in any state", which is more than it checks. Today every existing state is reached: I listed every conditional text in `order-form.tsx` and found none missed. This is the limit of the owner-delegated design, and the card's handoff log records it, so I grade it Medium. The next f02 card (the price step on `/new`) is the concrete risk." Concrete failure: "Each of these was written into the real files and `node --test test/rendered-words.test.ts` passed. (a) `{form.tier === 'basic' && <Hint>Cheapest option</Hint>}`. (b) A pages error, `{Number(form.pages) > 500 && <Notice tone="warn" title="Too many pages">Choose at most 500.</Notice>}`. (c) A new step `<section data-step="price" hidden={ready}><h3>Your price</h3>`. (d) A closed `<details>` whose body reads "Tell us more about your reader". I then drove Hindi `/new` in headless Chrome. Choosing Basic showed "Cheapest option", and pages 600 showed "Too many pages / Choose at most"." Done when the rendered check fails if a `[data-step]` section or a conditional state is not reached by `DRIVE` (e.g. every `[data-step]` is shown at least once and each conditional notice or error is driven), so a state added later is read or the suite names it.
- [x] AC16 — `p6-f02-01-order-form.f1-no-word-outside-t` round 2 finding 3 (Medium), test/rendered-words.test.ts:32-35 (`width: 1280` only): "The check reads at one width. Text that only the phone view shows is never read. By the owner's decision of 2026-12-24 (parent AC5), the phone matters." Concrete failure: "I added `<a href="/help">Help</a>` inside `.bottomnav` (`display: none` above 40rem). The suite passed. The same probe at 360 px found `text: Help` on Hindi `/new`." Done when the rendered check also reads at 360 px (the phone view, parent AC5).
- [x] AC17 — `p6-f02-01-order-form.f1-no-word-outside-t` round 2 finding 4 (Low), test/helpers/rendered.ts:28 (`innerText`): "Text a screen reader reads, or a no-JS visitor sees, but `innerText` leaves out, is missed." Concrete failure: "`aria-describedby="topic-err"` pointing at `<span id="topic-err" hidden>Required field</span>` passed; a screen reader reads "Required field" on the Hindi page. `<noscript>Please turn on JavaScript to order a book</noscript>` in `layout.tsx` passed, and it is in the served HTML. Text in a `.sr` (visually hidden) element is caught." Done when the check also reads `aria-describedby`/`aria-labelledby` targets and `<noscript>` text from the served HTML.
- [x] AC18 — `p6-f02-01-order-form.f1-no-word-outside-t` round 2 finding 5 (Low), src/app/layout.tsx:9 (not read by any check): "A wrong page language tag is not a Latin word, so nothing checks it." Concrete failure: "`<html lang="en" dir="ltr">` hard-coded passed the suite. The Hindi page then declares English, so a screen reader reads the Hindi text with an English voice." Done when a test asserts `<html lang>` and `dir` equal the page's language for each offered language.

- [x] AC19 — `npm test` runs every test under `test/` and `tests/**` (p6-f02-03 round 1 Medium 6; `tests/f02-quote` is run by nothing else).
- [x] AC20 — `node --test` can load a module whose `index.ts` re-exports a `.tsx` screen (`src/modules/orders/index.ts`), with the loader choice recorded with the tooling-ADR AC (p6-f02-03 round 1 High 3).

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

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist on 2026-12-29, 2 items fixed; rechecked after round 1 on 2026-12-29 (full suite, `tsc`, `build`, the reviewer's three probes run), 0 more (a probe edit left in the untracked `error-screen.tsx`, caught before commit; the word report that first listed a word once per state).

`release.sh <id> review` refuses without this — see `factory/standards/review-loop.md#pre-flight`.

## AC evidence

App repo `ebook-app`, branch `card/p6-f02-01-order-form.m1-gathered`, head `6e01f17` (pushed, not merged; rebased onto origin/master `2e769b0`, the disclaimer card's merge, after round 1). Full suite `npm test`: 109 tests, 109 pass; `tsc --noEmit` clean; `npm run build` ok (`/_not-found`, `/new`, `/sign-in`).

| AC | Evidence |
|---|---|
| 1 | `75aa508`: `startApp` runs `next dev` in its own process group, `stop()` kills the group, the pipes are unref'd, and an exit hook kills a server nobody stopped. `startup-refusal.test.ts` stops a server that did start, then fails. `test/server-helper.test.ts` (2 tests; the second runs `test/helpers/leak-probe.ts`, which starts the app and never stops it: it must end by itself and leave no process in the group). Before the fix the probe hung (killed by hand). Run with `register()` emptied: both start-up tests fail in 1.8 s, `node --test` exits, `ps` shows no process of the worktree. |
| 2 | `ff1a66a`: `"start": "next start"`; `"start:local": "APP_MODE=local next start"` is the script for the local end-to-end run (ADR 0002 names `next start`). `test/package-scripts.test.ts`. |
| 3 | `9c4b1f3`: `findChrome` / `chromeCandidates` in `test/helpers/chrome.ts`; with no Chrome the error reads "No Chrome found. Set CHROME_PATH ... Looked in:" and lists each path. `test/chrome-finder.test.ts` (3). The ADR: see the handoff log, "For the coordinator" item 1. |
| 4 | Each export is kept, and the map is to name each: `accounts.refuseStandInUnlessLocal` (used by `src/instrumentation.ts`), `languages.OFFERED` (used by `orders`, `form-model.ts`), `Lang`, `Key`, `LangInfo` (used by `orders` and the app). Map text proposed in the handoff log, item 2. |
| 5 | Hand-off only, item 3 of the log. No document changed. |
| 6 | Hand-off only, item 4 of the log. No document changed. |
| 7 | `test/startup-refusal.test.ts` run with `src/instrumentation.ts` replaced by `export function register(): void {}`: `AssertionError: the app started with {"APP_MODE":"production"}` (2 fail, 0 pass, with `instrumentation.test.ts`). The file is kept; `instrumentation.ts` restored (`git checkout`). |
| 8 | `test/helpers/literals.ts` is gone (f1 round 1). The rendered check reads `value` of every non-radio, non-checkbox `input`: the meta test in `rendered-words.test.ts` has `<input type="submit" value="Vv">` and requires `Vv` to be found. Ticked as the card allows. |
| 9 | `test/helpers/literals.ts` and `test/no-literal-words.test.ts` do not exist (`ls test test/helpers`): no source scan, so none of the listed idioms can fail the suite. The only guard is `rendered-words.test.ts`, which reads what the browser shows. |
| 10 | Same: a key, an `id`, `<Avatar name=...>` or `labels.get('Hello')` is found when it is shown, because the check reads the page, not the source. (f1's log lists the runs.) |
| 11 | Routes come from `src/app`. What stays by hand was the `DRIVE` table; it is gone. `explore()` (`test/helpers/explore.ts`) drives every `<form>` of every route by itself, with or without `data-order-form` or `[data-step]` (fixtures in `test/explore.test.ts`: a form with neither, a second form on a page). A screen with no form is read as opened only: an error that it shows after input is not a thing this check can cause. The conditionals that draw words are listed in `test/helpers/conditionals.ts` (AC15), so a state that a new screen adds and the drive does not reach is named. Round 1 said the first version of this row overstated it. |
| 12 | The check reads `::before` and `::after` content (the meta test has `.a::after` and `.b::before`, both found). |
| 13 | Nothing to do: the source test it was about is deleted. |
| 14 | `20c7a34` (tests first: `1535731`, failing on "src/app/not-found.tsx is missing" and "no Hindi on the page at all" for `/`). `src/app/not-found.tsx` (404 from the app, words `notfound.*` in `languages`, en and hi), `error.tsx` and `global-error.tsx` over `error-screen.tsx`, language chosen in the browser by `client-lang.ts`. The check opens `/` and `/no-such-page` in Hindi (status 404, Devanagari, no Latin word), and renders each `error`, `global-error` and `loading` file under `src/app` in Chrome in each other offered language at 1280 and 360 px. A nested `not-found.tsx` fails the test by name (it needs a sample address). A `loading.tsx` does not exist yet; any added is read. |
| 15 | Round 1 (High 1, Medium 2) fixed in `4904f7a` (tests first, 6 of 7 fail against a stub) and `6e01f17`. `test/helpers/explore.ts`: for each `<form>` of a page, (a) every control alone at each of its values, and, at 1280 px, every two controls together at every pair of values (radio, select, tick, number at 13 values, Hindi text at 3), hidden controls included, and the text of what is not shown is read too; (b) every enabled, visible button pressed in each step with each field at a plausible value (four number baselines tried in turn), and the page read after it; a submit that leaves the page opens it again; (c) every form, `[data-order-form]` or not, and every `[data-step]` reached through the buttons. A step no button opens with any plausible value is not a timeout: it is named in `stuck` with the button and the fields. (d) `test/helpers/conditionals.ts` finds, with the TypeScript parser, every `a && <X/>`, `a ? <X/> : <Y/>` and `if (a) return <X/>` in `src/**/*.tsx` whose branch draws something; `KNOWN` lists each with the catalogue keys it shows; `test/conditionals.test.ts` fails for one not listed or gone, and the rendered check fails if the Hindi words of a listed one were never seen. Probes written into the real `order-form.tsx` and run, then reverted: the reviewer's (i) `form.tier === 'basic' && Number(form.pages) > 50 && <Notice ...>` found at `tier=basic with pages=100`; (ii) a `<button onClick={() => setSent(true)}>` and `{sent && <Notice ...>}` found after the press; both also fail the listing test; Medium 2: `onClick={() => { if (Number(form.pages) >= 24) setStep(EXTRAS); }}` on the Next button: 11 of 11 pass, no timeout. Fixtures for (iii) a form without markers and a gated step in `test/explore.test.ts`. Earlier probes (basic hint, pages 501, hidden step, closed details) still caught. **Limits, plainly:** the drive tries pairs, not triples; the values it types are the lists above (a rule at 5000 pages is not found); a control that is not an input, select or textarea is not tried; a state needing a button pressed twice, or in a pair state, is reached only at the baseline and in each single control state; the conditional list is found by the shape of the code (`&&`, `?:`, `if` with JSX or `t(` in a branch): a state kept in a `switch`, a `.map` over state, or a lookup table is not listed; `reaches` names the words but the check does not tie them to the condition (it proves the words were seen, in Hindi, somewhere). |
| 16 | `WIDTHS = [1280, 360]`; every page and state is read at both. Probe: `<a href="/help">Help</a>` in `.bottomnav` reported as `hi /new signed in 360px: text: Help`. Meta test "AC16" with a phone-only element. |
| 17 | `aria-describedby`, `aria-labelledby`, `aria-errormessage` targets and `<noscript>` text (from the page and from the served HTML) are read. Probe: `aria-describedby="topic-err"` to a hidden "Required field" and a `<noscript>` in `layout.tsx` both reported. |
| 18 | The check asserts `<html lang>` and `dir` equal the page's language (`dir()` from `languages`) in every state, for the 404, the pages and the rendered error pages; a probe with `<html lang="en" dir="ltr">` hard-coded failed it. |
| 19 | `ff1a66a`/`398d51f`: `npm test` is `node --import ./test/helpers/tsx-register.ts --test --test-concurrency=1 'test/*.test.ts' 'tests/**/*.test.ts'`. `test/package-scripts.test.ts` writes a throwaway `tests/throwaway-<pid>/probe.test.ts` (and one a level deeper and a `support.ts`), expands the script's patterns, and requires both probes and no helper; the directory is removed after. `node --test 'test/accounts.test.ts' 'tests/**/*.test.ts'` also ran the throwaway file by hand (7 tests, 7 pass), and ran fine with no `tests/` directory. The `tests/f02-quote` and `tests/f02-pay` branches (`card/p6-f02-03-quote-tests`, `card/p6-f02-04-pay-tests`) hold `tests/<dir>/*.test.ts` and `support.ts`/`helpers/` files: the pattern takes their `*.test.ts` files and not `support.ts` or `helpers/`. |
| 20 | `ff1a66a`: `test/helpers/tsx-register.ts` registers `test/helpers/tsx-hooks.ts`, which turns `.tsx` into JavaScript with `typescript.transpileModule` (already a devDependency; `jsx: react-jsx`) and loads `.css` as an empty module. `test/tsx-modules.test.ts`: imports `src/modules/orders/index.ts` and renders `OrderFormScreen` in Hindi. Chosen over moving the screen export out of `orders/index.ts`: that breaks `src/app/new/page.tsx` importing it through the index (map rule 1) and is a change in `orders`, which this card does not declare. No package added. The record for the ADR: "For the coordinator", item 1. |

## Review

- Reviewer agent: `reviewer-code`
- Round 1: (reviewer-code, Opus 5.5 high, 2026-12-29):

````
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | test/rendered-words.test.ts:98-129 (`explore`), :148 (`hasForm`) | AC15 is ticked, but its done-when ("the rendered check fails if a `[data-step]` section or a conditional state is not reached ... so a state added later is read or the suite names it") holds only for `[data-step]`. If the drive never reaches a conditional state, the suite neither reads it nor names it. The drive sets each control once, one after another: radios first (the last one left on `premium`), then numbers. It never presses a button that has no `data-go`. It only drives pages that have `form[data-order-form]`. The handoff log's limits cover values outside the tried set and other control kinds. They do not cover combinations of two controls, button-triggered states or forms without the marker. | I wrote each of these into the real `order-form.tsx`, and `rendered-words.test.ts` passed 10/10. (i) `{form.tier === 'basic' && Number(form.pages) > 50 && <Notice tone="warn" title="Basic is 24 to 50 pages">Lower it.</Notice>}`, which is the per-tier range message that p6-f02-08 AC2 asks for. Basic is never on screen together with pages > 50. (ii) `<button type="button" onClick={() => setSent(true)}>` followed by `{sent && <Notice title="Could not send">Try later.</Notice>}`, which is the shape of the price and send requests in p6-f02-08 AC1 and p6-f02-09 AC2. (iii) From the code: a later screen whose `<form>` has neither `data-order-form` nor `[data-step]` (for example f01 sign-in) is read only as it is first opened. Any error it shows after input is not read and not named. So AC11's evidence ("a card that adds a screen with a form adds nothing by hand") is also overstated. |
| 2 | Medium | test/rendered-words.test.ts:120-123 | Before pressing `[data-go]`, the drive leaves the last value it tried in each field (pages `-5`, a 3000-character topic). Then it waits up to 30 s for the next step. A form that refuses to move on with invalid input breaks the whole rendered suite, and the message names a timeout, not the cause. | I gated Next in `order-form.tsx` with `onClick={() => { if (Number(form.pages) >= 24) setStep(EXTRAS); }}`, which is what p6-f02-08 AC2 implies. 4 of 10 tests failed with `timed out waiting for: document.querySelector('[data-step="extras"]') ...`, including the unrelated AC14 404 and AC18 tests. The next f02 card would have to edit `explore()`. |
| 3 | Medium | src/app/{not-found,error,global-error}.tsx, error-screen.tsx, client-lang.ts; card `modules:` | The diff edits `src/app`, which the card's `modules:` does not declare. The handoff log says "no module owns it", but module-map.md row 11 `app` owns `src/app/` as "route files only; no behaviour of its own". `not-found.tsx` is named by AC14, and `error.tsx`/`global-error.tsx` are needed (Next's defaults are English). Those three are route files and are contained. `error-screen.tsx` (a screen) and `client-lang.ts` (language choice in the browser) are not route files, though `page-context.ts` and `sign-in/page.tsx` set the precedent. No card in progress or review touches `src/app`, so I graded it below Critical. | A planner who checks parallel safety by `modules:` sees no `app` overlap. Any card that is running at the same time and edits `src/app/layout.tsx` (for example f12's language switcher) would collide with this branch without warning. The map row still says `app` has no behaviour. |
| 4 | Medium | card §Handoff log "For the coordinator" 1-4; AC3-AC6 | None of the four proposals is in the map after map-sync (knowledge b955a56). The `languages` row lacks `OFFERED`, `Lang`, `Key`, `LangInfo` and the `notfound.*`/`error.*` keys. The `accounts` row lacks `refuseStandInUnlessLocal`. The `orders` "May call" list (Allowed calls) still omits `languages` and `ui-kit`. No owner is named for root config files. There is no test-tooling ADR, and no card for it in `todo/`, although AC3 says "file it as a card". The named carrier `p6-f02-map-sync` was already in review when this card was released. AC4's done-when ("the map names each ... or the export is gone") is unmet. | This is the original finding 7 failure, still open. The next card trusts the map, does not see `languages.OFFERED`, and builds a second list. A reviewer of an `orders` card flags lawful `t`/`ui-kit` imports. Every proposal is now orphaned. |
| 5 | Medium | package.json:12 (`test` glob, AC19) | This is a planning hazard, not the author's defect: AC19 asked for this glob. I copied `tests/` from `card/p6-f02-03-quote-tests` and `card/p6-f02-04-pay-tests` into the scratch worktree. Both suites are picked up (no `support.ts` or `helpers/` file is run): `npm test` gives tests 187, pass 90, fail 97, exit 1. | p6-f02-04 is in review. Once it merges, `npm test` on master is red until p6-f02-07/-11 land. Until then, no implementation card (for example p6-f04-01) can meet the DoD line "Full test suite passes locally" without sorting out which failures are expected. No standard says how. Route to the planner or coordinator. |
| 6 | Low | test/helpers/tsx-hooks.ts:3 | `typescript` is imported eagerly in every Node process that has the hook, even when no `.tsx` is loaded. | `node --import ./test/helpers/tsx-register.ts -e ""` takes 0.45 s, against 0.05 s without the hook. Over 17 test files that is about 7 s per `npm test`. Every child spawned with `childExecArgv` (f02-04) pays it again. |
| 7 | Low | card §Handoff log item 1 (proposed ADR); app repo docs | The rule that a process spawned from a test must be given the hook through `process.execArgv` appears in neither the proposed ADR text nor the app repo. The hand-run command is only in the card's log and in f02-04's VERIFY.md. | Verified: from a test under the hook, `spawn(process.execPath, [script])` that imports `orders/index.ts` exits 1 with `ERR_UNKNOWN_FILE_EXTENSION ".tsx"`. With `...process.execArgv` it loads. f02-04 at head 1da538a already does this (`childExecArgv`). The next suite that spawns a child would find out by failing. |
| 8 | Low | test/package-scripts.test.ts:22, 35 | The cleanup removes only `tests/throwaway-<pid>`. | In a checkout that has no `tests/`, every `npm test` leaves an empty `tests/` directory. Git does not track it, so nothing breaks. |
| 9 | Low | commits 0114e8d, fb796ad, b030e25, 930dbfe | In three commits the tests went in together with the fix. I reverted to base 14e521c locally, and the new tests do fail there: package-scripts fails 3/3, tsx-modules fails with `ERR_UNKNOWN_FILE_EXTENSION`, and chrome-finder fails on a missing export, which is an import error. 930dbfe also changes `TEXTS` from `'x'` to `'क'`, so at 5c8ebd8 the "no English word" test also failed on the letter the test itself typed. | Nothing breaks now. The record that the tests failed first is weaker than the log says. |

Notes: Reviewed 930dbfe vs 14e521c in a throwaway worktree. npm test 90/90 three times (105/84/86 s); tsc 0; build ok (/_not-found, /new, /sign-in); git status clean; AGENTS.md and CLAUDE.md unchanged. Probes: the fix card's round 2 misses are all caught now (basic hint, Too many pages at 501, hidden data-step="price", closed <details>, 360 px bottom-nav Help, aria-describedby hidden text, noscript in page and served HTML, <html lang="en">). Still missed: a two-control state, a state behind a non-data-go button, a form without the marker (#1). Navigation gated on valid input times out (#2). AC1/AC7: startup-refusal with register() emptied fails in 4 s, exits 1, no leftover next. AC14 under a real failing request: 500, Hindi error screen with lang="hi", no SSR document error; Next's __next_error__ shell has no lang until hydration. Not a chain card. Linux Chrome path not verified.
````

- Round 2: (reviewer-code, Opus 5.5 high, 2026-12-29):

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | test/helpers/conditionals.ts:18-29, 47-51 (`draws`, `visit`); test/helpers/explore.ts:72, 78 (button scope); card AC15 "Limits, plainly" | Some shapes are missed both by the parser and by the drive, and the card does not state all of them as limits. It states `switch`, `.map` over state and lookup tables. It does not state four others. (a) A branch that is a plain string, with no JSX and no `t(`: `{c && 'x'}`, or `hint={c ? 'x' : ''}`. (b) A branch that is a variable: `{c && msg}`, where `msg` holds JSX. (c) A conditional inside a `.ts` helper, because only `.tsx` files are parsed. (d) A button inside the form but outside every `[data-step]`: the drive never presses it. The stated limit "a rule at 5000 pages is not found" is also wrong, because the value 99999 reaches it. | I wrote each probe into the real `order-form.tsx` and `form-model.ts`, with the condition `Number(form.pages) > 100000` (no value the drive tries is that large). Neither `conditionals.test.ts` nor the rendered check reported any of these: `{c && 'LiteralFar words'}`; `const revMsg = <p>…</p>; {c && revMsg}`; `probeHelper()` in `form-model.ts` returning English; a `switch (true)` component; `[…].filter().map()`. With the condition at `> 500` each one was read. `<Hint>{lit ? 'Retry soon' : ''}</Hint>` was read after the button press but never listed. A `<button>` placed in the form outside the steps was never pressed. "Could not send" behind it was not read, and was reported only because `sent &&` draws JSX. |
| 2 | Medium | test/helpers/conditionals.ts:63 (`reaches: Key[]`); test/rendered-words.test.ts:161-166 | `reaches` may be an empty list, and nothing ties a key to the branch it is listed for. The "reached" test passes if the key's Hindi text appears anywhere in any reading of any page. So once a conditional is reported, a `KNOWN` entry can silence it without the drive ever reaching it. | A later card adds `{quoteError && <Notice title="Could not price">…</Notice>}` behind a button outside the step (#1d). `conditionals.test.ts` reports it. The English text has no catalogue key, so the author lists `{ condition: 'quoteError', reaches: [] }`, or names a key that is always shown (`'form.back'`). Both AC15 tests pass, and the English is never read. No current entry does this. |
| 3 | Medium | test/helpers/conditionals.ts:58-71 (`KNOWN`); `board/todo/p6-f02-tooling-adr-and-map-rows.md` AC5; the `modules:` of later screen cards | Any card that adds a conditional must edit `test/helpers/conditionals.ts`, and sometimes `explore.ts` too. The only place that says so is the `KNOWN` docstring and the assertion message, which does point there when the test fails. No later screen card declares `ebook-app/test`: p6-f02-05, -08 to -12, -14 and -15, f01-06, f01-07 and f03-13 to -15 all declare only `src/app`, `languages`, `orders` and `ui-kit`. The tooling ADR card's AC5 makes `test/helpers` "owned by the tooling ADR" and does not say who may add to `KNOWN`. The app's AGENTS.md says nothing about it either. | p6-f02-08 adds its per-tier range Notice (its AC2). The suite stays red until `KNOWN` gains an entry, and adding that entry touches a module the card did not declare. reviewer-code grades that Critical by default. Two screen cards that run in parallel, for example f02-05 and f01-06, both append to the same array, and the planner cannot see the overlap because `modules:` does not show it. |
| 4 | Medium | test/helpers/explore.ts:153-189 (every visible button pressed with valid values); src/modules/ai-text/index.ts:35 (real adapter by default) | No failure today: no current page calls a paid service. The drive now presses every enabled button with plausible valid input, trying up to 4 baselines at both widths. It does this in `next dev`, which loads the checkout's env files, and `ai-text` uses the OpenAI adapter unless it is given another one. Nothing tells the next cards that the drive must run against stand-ins. | Once p6-f02-05 wires `checkTopic` to "go on to the price" (its AC1), every `npm test` in a checkout that has a key would press that button again and again and make paid calls, unless f02-05 chooses a stand-in in local mode. Neither the tooling ADR card nor f02-05 asks for one. |
| 5 | Medium | board/todo/p0f-63-test-first-branches-merge-with-implementer.md AC2; HANDOFF.md:221 | The decision assumes each test-first branch has one implementer card. f02-03's suite is made to pass by two cards: f02-06 (the quote) and f02-09 ("the orders-level hold tests", f02-09 card line 37). AC2 only covers several test cards feeding one implementer ("merge the others in first"). | f02-06 starts from `card/p6-f02-03-quote-tests` and merges the whole branch, as the rule says. Master is then red on the hold tests until f02-09 lands, which is round 1's Medium 5 failure again. Route to p0f-63 as a new AC. |
| 6 | Low | board/todo/p6-f02-04-pay-tests.md (coordinator note) | The note names "p6-f02-06 and the cards after it" as the implementer card. It should be p6-f02-07: f02-07 is the card whose `depends_on` names f02-04, and f02-06's does not. | An f02-06 author who follows the note branches from the pay tests too, and merges failing pay tests into master. |

Notes: Reviewed 20c7a34..6e01f17 on base 2e769b0. High 1 closed: probe (i) read at tier=basic pages=100; (ii) read with the button inside a step, only reported outside every step (#1d); (iii) read on a new /probe route without marker, visitor and signed-in, 1280 and 360 px. New escapes (reachable / beyond the drive's values): .ts helper read/missed; const el ternary read/reported; c && variable read/missed; switch read/missed; filter().map() read/missed; three controls read via leftover values at 1280 only, also reported; select read and reported; textarea read and reported (beyond 3000 chars reported only); useEffect sync read and reported; useEffect debounced 400 ms reported only; string-literal branch read when reached, never reported. Limits acceptable for the next f02 cards once written down; act on #3 before f02-05 or f02-08 is claimed. Tests first at 4904f7a: 6/7 explore tests fail on assertions. Full suite 3 runs 162/157/153 s, 109/109, no flakes (master alone 116 s, 85 tests; card adds about 40 s; the drive 21.7-27.8 s; pairs grow with the square of control values and with offered languages). Coordinator items present and well-formed. tsc 0; build ok; git status clean; AGENTS.md and CLAUDE.md untouched; not a chain card; processes stopped; no .env.local read; no paid call; Linux Chrome not checked.
````

Closure: Passed. Findings 1-2 to `.m2-gathered`; 3-6 coordinator edits (below); merged at c750d6a

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: written from `p6-f02-01-order-form` round 1, Mediums 4-8 and Lows 9-10. Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: AC8 (round 2 Medium 2) added when `p6-f02-01-order-form` split. Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: `depends_on` now names `p6-f02-01-order-form.f1-no-word-outside-t`, the open card of the split chain, in place of the closed `p6-f02-01-order-form` (split-code-cards.md §The held scope step 2). No criterion changed.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: AC9-AC13 added from `p6-f02-01-order-form.f1-no-word-outside-t` round 1 (findings 2-6), each with a note on whether the rendered-output check closes it. Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: AC14-AC18 added from `p6-f02-01-order-form.f1-no-word-outside-t` round 2 PASS (findings 1-5; AC14 is the English 404 at `/`, the most visible). Not claimed.
- 2026-12-29 coordinator: coordinator edit 2026-12-29 (p6-f02-03 round 1): AC19 and AC20 added.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-b497c1a2 (implementer, Sonnet 5.5): claimed, worked in `ebook-app-wt/knowledge-repo-p4-06/p6-f02-01-order-form.m1-gathered`; app head `20c7a34` pushed to `card/p6-f02-01-order-form.m1-gathered`, not merged. Test-first order: AC19 and AC20 tests failed, then `package.json` and the hook; AC1 probe hung before the fix; AC3 tests; the rendered-check tests (`1535731`) failed on AC14 and AC18 before the pages (`20c7a34`). Commit trailer used: `Co-Authored-By: Claude Sonnet 5.5` (the harness's), not Opus 5.5.
- Scope notes: AC14 needs files in `src/app` (route glue the root card made; no module owns it, as AC6 says), and words in `languages`; both were needed by the AC itself. `orders`, `ui-kit` and `accounts` were not edited (every probe edit in them was reverted before the commit). `tsconfig.json` was not changed: its `include` has `test/**/*.ts` and not `tests/**`, so `tsc` does not read `tests/`; whoever lands the f02-03 and f02-04 branches should add `"tests/**/*.ts"` to it.
- To run one test file by hand it now needs the hook: `node --import ./test/helpers/tsx-register.ts --test test/<file>`. `npm test` has it.
- Limits left, said plainly. AC15: the drive finds a conditional state only if some value it tries triggers it (a rule at pages > 5000 is not found); it reads a state the drive reaches by controls it knows (radio, select, number, text, checkbox) and `[data-go]` buttons. A control of another kind (a slider, a date picker, a custom widget) is not tried. Error pages: `error` and `global-error` are rendered by the test with the browser parts faked (`document.cookie`), not run through a failing request; `global-error` and `error` choose their language in the browser, so an account language set only on the server (not the layout's `<html lang>`, not the cookie) is not honoured for `global-error`.
- For the coordinator (nothing below is written by this card; each is text to carry, and the card to carry it):
  1. **Test-tooling ADR (AC3, AC20). Carrier: a new card, e.g. `p6-f02-adr-test-tooling` (architect).** Proposed text. Title: "Test tooling of the app: TypeScript, `node:test`, a `.tsx` hook, system Chrome". Decision: (a) app and tests are TypeScript run by Node's own type stripping (`erasableSyntaxOnly`), no build step for tests; (b) the runner is `node:test`, started by `npm test` as `node --import ./test/helpers/tsx-register.ts --test --test-concurrency=1 'test/*.test.ts' 'tests/**/*.test.ts'`; a test-first card puts its files under `tests/<feature>/`; (c) a module whose `index.ts` re-exports a `.tsx` screen loads under test through the hook in `test/helpers/tsx-hooks.ts`, which uses `typescript.transpileModule` (a devDependency already) with `jsx: react-jsx`, and loads `.css` as an empty module; the alternative of dropping the screen from `orders/index.ts` was refused because `src/app` imports screens through the index (map rule 1); (d) browser tests drive the system Chrome over its DevTools socket with Node's WebSocket, no package; Chrome is found by `CHROME_PATH`, else the macOS and Linux paths in `test/helpers/chrome.ts`, and with none the test fails naming `CHROME_PATH` and the paths tried. No npm package is added by any of this. Consequences: a CI runner or build host that runs `npm test` needs Chrome or `CHROME_PATH`; a Vercel build does not run tests. Refused: `tsx`, `jest`, `vitest`, `puppeteer`, `playwright` (each a new dependency).
  2. **Map rows (AC4). Carrier: `p6-f02-map-sync` (in `todo/`).** `accounts` public surface: add "`refuseStandInUnlessLocal(env)` (start-up check, called by `src/instrumentation.ts`; goes when the real sign-in replaces the stand-in)". `languages` public surface: add "`OFFERED` (the offered codes, the one list), `LANGS`, `dir`, `pickLang`, `t`, and the types `Lang`, `Key`, `LangInfo`; catalogue keys `notfound.*` and `error.*` for the 404 and error pages". `orders` public surface already lists screens (no change).
  3. **`orders` May call (AC5). Carrier: `p6-f02-map-sync`.** In the `orders` row of Allowed calls, add `languages` (`t`, `pickLang`) and `ui-kit` to "May call" (both rank 0, already lawful by the general rule): `orders` draws its screen through `languages.t` and `ui-kit` (the order form).
  4. **Root config owner (AC6). Carrier: `p6-f02-map-sync`, or a line in a standard (architect's choice).** Proposed text: "Root config files (`next.config.ts`, `tsconfig.json`, `package.json`, `package-lock.json`, `.gitignore`, `src/instrumentation.ts`, and `src/app` glue such as `layout.tsx`, `not-found.tsx`, `error.tsx`, `global-error.tsx`) belong to no module. A card may edit one only when its Acceptance criteria name the file; a root config change that no card names goes to the planner as its own card. `package.json` scripts and `test/helpers` are owned by the tooling ADR above."
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: released to review/ (round 1). 
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: released to in-progress/. 
- 2026-12-29 s-Prashants-MacBook-Pro-b497c1a2 (implementer): round 1 FAIL taken back to in-progress (`release.sh ... in-progress`). Fixed in the app repo, head `6e01f17`, rebased onto origin/master `2e769b0`, pushed (force-pushed once: own branch, rebased): High 1 (drive by pairs, every button, every form; the conditionals listed and compared) and Medium 2 (plausible value before a step button; a step that does not open is named, not a timeout), tests first in `4904f7a`. Full suite 109/109, `tsc` clean, `build` ok. Commit trailer: `Co-Authored-By: Claude Sonnet 5.5` (the harness's).
- 2026-12-29 coordinator edit (round 1, Medium 3, carried out by the implementer at the coordinator's instruction): `modules:` gains `ebook-app/src/app`. `error-screen.tsx` and `client-lang.ts` stay in `src/app`; a note for the next map pass was appended to `architecture/known-issues-architecture.md` §p6-f02-map-sync round 2.
- 2026-12-29 coordinator: Medium 4 is now card `p6-f02-tooling-adr-and-map-rows` (architect, in `todo/`), carrying "For the coordinator" items 1-4 above plus finding 7's `process.execArgv` rule and the hand-run command. Medium 5 is the coordinator decision in HANDOFF §Decisions (a test-first branch is not merged at closure) and `p0f-63-test-first-branches-merge-with-implementer`; notes added to `p6-f02-03-quote-tests` and `p6-f02-04-pay-tests`.
- For `p6-f02-01-order-form.m2-gathered`, to be seeded at closure (round 1 Lows, none fixed here): (6) `test/helpers/tsx-hooks.ts:3` imports `typescript` eagerly, 0.45 s in every process that has the hook (about 7 s per `npm test`, again for every child): load it on the first `.tsx`; (8) `test/package-scripts.test.ts` leaves an empty `tests/` directory when it had none: remove it if empty; (9) three commits put tests and fix together (`ff1a66a`, `75aa508`, `9c4b1f3`) and `TEXTS` changed in the implementation commit: the failing-first record is weaker than the log said (the reviewer confirmed the tests fail on the base); and (7) the `process.execArgv` rule and the hand-run command go into the ADR of `p6-f02-tooling-adr-and-map-rows` (done there, not here); plus the Medium 3 map note (done above, as a note, not a map edit).
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: released to review/ (round 2). 
- 2026-12-29 s-Prashants-MacBook-Pro-b497c1a2: round 2 PASS closed. Merged `--no-ff` into ebook-app master at `c750d6a` (full suite 109/109, `tsc` clean, `build` ok, `git status` clean), pushed; remote branch deleted. Findings 1-2 and round 1 Lows 6-9 are in `p6-f02-01-order-form.m2-gathered`. Coordinator edits: finding 3 (`ebook-app/test` added to 13 screen cards' `modules:`, each with a handoff-log line), finding 4 (AC on `p6-f02-05-topic-refusal-on-form`), finding 5 (AC6 on `p0f-63-test-first-branches-merge-with-implementer`), finding 6 (dated correction on `p6-f02-04-pay-tests`).
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: released to done/. Passed: round 2 VERDICT: PASS
