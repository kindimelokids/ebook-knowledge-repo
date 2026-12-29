---
id: p6-f02-01-order-form.f1-no-word-outside-t
title: "Fix surviving finding: a word written outside languages.t must fail the check wherever it sits"
phase: 6
agent: implementer
reviewer: reviewer-code
status: done
modules: [ebook-app/test, ebook-app/src/app, ebook-app/src/modules/ui-kit, ebook-app/src/modules/languages, ebook-app/src/modules/orders]
depends_on: []
repo: ebook-app
severity: High
parent: p6-f02-01-order-form
depth: 1
source: review of p6-f02-01-order-form round 2, 2026-12-29
created: 2026-12-29
claimed_by: s-Prashants-MacBook-Pro-a20c58c3
claimed_at: 2026-12-29T12:39:00+0530
branch: card/p6-f02-01-order-form.f1-no-word-outside-t
review_round: 2
review_lines: 1
---

# p6-f02-01-order-form.f1-no-word-outside-t — fix surviving finding: no-word-outside-t

## INDEX
1. [The finding, verbatim](#the-finding-verbatim) — the contract
2. [Reproduction](#reproduction)
3. [Acceptance criteria](#acceptance-criteria)
4. [Files to load](#files-to-load)
5. [Out of scope](#out-of-scope)
6. [Pre-flight](#pre-flight)
7. [Review](#review)
8. [Handoff log](#handoff-log)

## The finding, verbatim

Paste the reviewer's row and its concrete failure from `p6-f02-01-order-form`'s round-2 verdict,
**unedited**. Rewriting it is how a finding becomes a different, easier problem.

> | 1 | High | test/helpers/literals.ts (the `metadata` test and the `if (inJsx \|\| metadata)` gate at the end of `visit`); test/no-literal-words.test.ts | Round 1 High 2 is only partly fixed. The AC4 guard "a test finds no literal string in the screen's files" still lets words through. It reports a string only if the string sits inside JSX, or if it is a plain string whose direct parent is a `title`/`description` key. So it misses words held in a variable, a constant, an array or a default parameter value outside JSX and then rendered. It also misses a metadata title written as a template literal, which is the form both real `generateMetadata` functions use, although the helper's own comment says "Anywhere: a `title` or `description` key". The round 1 mutations (props, conditionals, templates inside JSX, `.map` callbacks, `aria-label`) are now found. | I ran this in a clean worktree at dfcc2c2. In src/modules/orders/order-form-screen.tsx I set `const steps = ['Idea', 'Price', 'Making', 'Ready']` in place of the `t(...)` map. In src/app/new/page.tsx I set `title: \`New book · ${t('app.name', lang)}\``. Then `npm test` gave 46 of 46 passing and `tsc` was clean. `/new` with `accept-language: hi` then served `<title>New book · बुक वर्कशॉप</title>` and the rail read "Idea \| Price \| Making \| Ready". That is English on the Hindi page, and the test named "every word comes from languages.t" passed. Run in memory against the real files, the helper also missed: a module-level `const HEAD = 'Extras'` rendered as `{HEAD}`, a local `const head = 'Extras'` in the component body, and `title = 'Notice'` as a default parameter in ui-kit's `Notice`. |

## Reproduction

From a clean worktree at the parent's last commit `dfcc2c2` (the reviewer's steps, round 2):

```sh
# 1. in src/modules/orders/order-form-screen.tsx, put a literal array in place of the t(...) map:
#      const steps = ['Idea', 'Price', 'Making', 'Ready'];
# 2. in src/app/new/page.tsx make the title a template literal:
#      title: `New book · ${t('app.name', lang)}`
npm test && npx tsc --noEmit
curl -s -H 'accept-language: hi' -b '' http://127.0.0.1:<port>/new   # against `npm run dev`
```

Observed 2026-12-29 (reviewer): `npm test` 46 of 46 pass and `tsc` clean; the Hindi `/new` serves
`<title>New book · बुक वर्कशॉप</title>` and the rail "Idea | Price | Making | Ready". A module `const HEAD = 'Extras'` shown as
`{HEAD}`, a local `const head = 'Extras'` and a default parameter `title = 'Notice'` in ui-kit's `Notice` are also not found.

## Acceptance criteria

- [x] AC1 — Given the reproduction's two edits (and the module `const`, the local `const` and the default
      parameter above), when `npm test` runs, then `test/no-literal-words.test.ts` fails on each, and on
      `<input type="submit" value="Send" />` (parent Medium 2): shown by running each against the real files in the test.
- [x] AC2 — The **class** is addressed, not only this instance. Owner-delegated 2026-12-29, recommended option: the
      check is inverted. Every string literal and template-literal text containing a letter in the screen files
      (`src/app/**`, the `orders` screen files, the `ui-kit` components) is a finding, wherever it sits, except in these
      non-text positions: import and export specifiers, `t()` and `dir()` arguments, plain attributes that are not
      shown (`value` only on non-text input types, or not at all), object keys, comparisons, type positions,
      directives such as `'use client'`, and test ids. The real files have no finding: any English left is moved into
      `languages` keys (both catalogues, with the Hindi entry).
- [x] AC3 — A regression check fails without the fix: the six cases above fail against the real files, and pass again
      once reverted; `npm test`, `npx tsc --noEmit` and `APP_MODE=local npx next build` pass, and `AGENTS.md` stays clean.

**Changed in round 1 (owner-delegated 2026-12-29, recommended option):** the source scan of AC2 was a list of positions,
and each round found another path round it (round 1 findings 1-5). The guard is now what the visitor **sees**:
`test/rendered-words.test.ts` drives every route of `src/app` (read from the filesystem) in each non-English offered
language, as a visitor and as the signed-in user, through each step of the form and a picture book, and fails on any
word in Latin letters in the title, the text, `aria-label`/`title`/`alt`/`placeholder`, input values, option text, svg
text or `::before`/`::after` content, bar a two-entry commented allow-list (`English`, `QnA`). The source scan and its
helper are deleted. AC1 and AC2 read as met by that check; the six cases and the round 1 cases are run against the real
files below.

If the finding is disputed, AC1 becomes "determine whether the finding is real,
with evidence"; closing with "it was not, and here is why" is a valid outcome.

## Files to load

| Path | Why |
|---|---|
| `ebook-app/test/helpers/literals.ts`, `ebook-app/test/no-literal-words.test.ts` | the defect |
| `ebook-app/src/app/**`, `src/modules/orders/*.tsx`, `src/modules/ui-kit/components.tsx` | the screen files the check scans |
| `ebook-app/src/modules/languages/catalogue/en.ts`, `hi.ts` | where any English moves to |
| `projects/ebook-generator/board/done/p6-f02-01-order-form.md` §Review | the parent's round-2 verdict |

## Out of scope

- The parent card's other scope: it passed and is closed.
- The parent's Mediums and Lows: `p6-f02-01-order-form.m1-gathered` (its `value` finding is closed here by AC1/AC2).

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist (implementation card) on 2026-12-29, 1 item fixed
  in the first pass (`Notice`'s default `tone`), and after the round 1 FAIL re-walked on 2026-12-29 (the source scan
  deleted, no further item).
  Base check, from this worktree: `chain.sh --check-base p6-f02-01-order-form.f1-no-word-outside-t` printed `ok: HEAD holds
  every closed card of chain 'p6-f02-01-order-form'` (exit 0). Branch started from `chain.sh --tip` (`origin/card/p6-f02-01-order-form`).

Evidence: round 1 fix, tests in their own commit `0da684d` (`test/rendered-words.test.ts`, `test/helpers/rendered.ts`),
fix at `aca3c5a`. `npm test` gives 46 tests, 46 pass (Chrome headless); `npx tsc --noEmit` and `APP_MODE=local npx next
build` are clean; `git status` after the suite is clean, `AGENTS.md` untouched. Real-file mutations, each written into the
real source, `node --test test/rendered-words.test.ts` run at `0da684d`, then reverted with `git checkout`: 11 of 11
CAUGHT, each failing only "no English word on any page...": a `RAIL` const in `form-model.ts` imported by the screen,
`Object.keys` of an object, an `id` rendered, `<Avatar name="Guest" />`, CSS `.notice b::after { content: " (note)" }`
(message `::after: note` on four pages), and round 2's `steps` array, template metadata title, module `const`, local
`const`, default parameter `title = 'Notice'` and `<input type="submit" value="Send" />`. The collector itself is proved on a
fixed page (`the check collects every way text reaches a visitor`): title, description, text, `aria-label`, `title`,
`alt`, `placeholder`, input value, option, textarea, svg text, `::before`, `::after`; not radio or checkbox values, not hidden text.

| AC | Evidence (file:line or command) | Met? |
|---|---|---|
| AC1 the cases fail, the submit button too | the eleven mutations above; `<input type="submit" value="Send" />` found as `value: Send` | yes |
| AC2 the class: any word that reaches the page | `test/rendered-words.test.ts` "no English word on any page, in any state, in any other offered language" over `routes()` from `src/app`; `test/helpers/rendered.ts` `COLLECT_SEEN`, `latinWords`, `LATIN_ALLOWED` (2 entries, each with its reason); real pages: zero findings | yes |
| AC3 a check fails without the fix; suite, `tsc`, build pass; `AGENTS.md` clean | the eleven mutations; `npm test` 46/46, `tsc`, `build` clean; `git status` clean | yes |

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high`
- Round 1: FAIL, 2026-12-29 (not a reviewer who graded either round of `p6-f02-01-order-form`)

````
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | test/no-literal-words.test.ts:17-21 (`screenFiles`) | The class is still open, one file over. The check reads only the `.tsx` files of `orders` and `ui-kit`. A word kept in a constant in a `.ts` file of the same module, then imported and shown by the screen, is never read. The round 2 failure was exactly this: a word in a constant outside JSX, then shown. The card's title says "wherever it sits", and AC2 says "the class is addressed, not only this instance". This diff takes the same route itself: it moved the step codes out of `order-form.tsx` into `form-model.ts`, a file the check does not read, because the check flagged them. `form-model.ts` already feeds text to the screen (`bookLanguages().name`). AC2's list says "the `orders` screen files". If the orchestrator reads `form-model.ts` as outside that list, this is Medium; I grade it High because the concrete failure is the round 2 one. | Run in a throwaway worktree at f4b5517. I added `export const RAIL = ['Idea', 'Price', 'Making', 'Ready'];` to `src/modules/orders/form-model.ts`. In `order-form-screen.tsx` I imported it and set `steps: RAIL` in `rail`. Result: `npm test` passed 49 of 49 and `tsc` was clean. `next dev` served `/new` with `accept-language: hi` as `<title>नई किताब · बुक वर्कशॉप</title>`, and the rail read "1 Idea 2 Price 3 Making 4 Ready". That is English on the Hindi page while the test "no word outside languages.t in the screen files" passes. |
| 2 | Medium | test/helpers/literals.ts:16-20, 28-29, 74-81 | The check flags many ordinary strings that never reach the screen. Each new idiom either fails the suite or gets rewritten. This diff already rewrote three: `setStep('shape')` became destructured `STEPS`, `set('topic', …)` became `update({...})`, and the `tone = 'info'` default was dropped. That is the pressure that pushes strings into files the check does not read (#1). | Run in memory, each of these is flagged although none is shown: `export const dynamic = 'force-dynamic'`; `fetch('/api/orders', { method: 'POST', headers: { 'content-type': 'application/json' } })`; `router.push('/library')`; `useState<Step>('topic')`; `new Intl.NumberFormat('en-IN', { style: 'currency', currency: 'INR' })` (the price step will need this); `cookies().set('lang', …, { sameSite: 'lax' })` (the f12 `POST /api/lang`); `throw new Error('missing lang')`; `<form method="post" action="/api/x">`, `autoComplete="off"`, `src="/logo.svg"`, `target="_blank"`, `rel="noopener"`; `<path strokeLinecap="round" fillRule="evenodd">`; `<select value="en">`; `<b>&nbsp;</b>`; `style={{ display: 'none' }}`; `addEventListener('resize')`. The next f02 card that sends the form fails the check for no wrong text. |
| 3 | Medium | test/helpers/literals.ts:6-10, 16, 70, 72, 77 | The allow-list still has paths a word can take to the screen. Object keys are allowed (AC2 allows them by design), but `Object.keys` or `Object.entries` turns a key into text on the screen. An `id` or `key` property value is allowed and can be rendered. `PLAIN_ATTRS` skips any component prop named `name`, `type`, `id`, `goto` or `marker`, not only HTML attributes. Every argument of a `.get()` call is allowed. | Each of these is shown, and each returned no finding: `const P = { 'New book': 1 }; … Object.keys(P).map((k) => <li>{k}</li>)`; `[{ id: 'Overview' }].map((x) => <li>{x.id}</li>)`; `<Avatar name="Guest" />` (a later ui-kit component); `{labels.get('Hello')}`. The rare ones (a regex `.source`, `aria-braillelabel`, `class X extends mix('Hello')`) are also missed. |
| 4 | Medium | test/no-literal-words.test.ts:17-21 | The screen-file list names two modules by hand. The module map gives screens to `billing`, `library`, `edits`, `fixes`, `admin` and `account-closure`, and `languages` gets the language switcher in `ui-kit`. No current file is missed. | A later card that adds, say, `src/modules/library/library-screen.tsx` with `<h2>My books</h2>` passes "no word outside languages.t" unless that card remembers to extend the list. |
| 5 | Low | src/modules/ui-kit/ui-kit.css (not read by the check) | CSS generated text is a way for ui-kit to show words that the check does not see. | I added `.notice b::after { content: " (note)"; }`: the screen tests and `ui-kit.test.ts` passed, and `next dev` served the rule to the Hindi page. |
| 6 | Low | test/no-literal-words.test.ts:97, 138 | At the tests-first commit 6ddebb2, two of the five failing tests failed on a precondition, not on the missing behaviour. One failed on "no longer holds const steps = [t(…)…]" (that line exists only after the fix). The other failed on "found only 7 screen files" (`>= 8`, which the fix commit relaxed to `>= 7`). The round 2 case test is also tied to exact source text, so any edit of those lines fails it loudly with "no longer holds". | Nothing breaks: the new tests run against the old helper (dfcc2c2) with f4b5517's sources fail 4 of 7 on deep-equal, so the regression check is real. The record that the tests failed first is weaker than the card says. |

Notes: chain.sh --check-base from the app worktree at f4b5517: ok (exit 0). chain.sh --may-merge after git pull --rebase: ok, no other card open (exit 0). Throwaway worktree at f4b5517 after npm ci: npm test 49/49 (44 s), git status --porcelain empty incl. AGENTS.md; tsc clean; APP_MODE=local next build clean. Parent AC1-AC5 tests pass. Refactors keep behaviour (update = set, STEPS same order and values, Notice with no tone renders notice/info). Diff touches only declared modules (test, orders, ui-kit); tests committed first. Every asked mutation found when written into the real files (module const, local const, array, default param, template metadata title, input submit value incl. type={var}, helper's returned string, concatenation, variable to brand, English in ui-kit: JSX text, || fallback, aria-label, <title>, alt); also useState initial value, handler argument, enum, Map, String.raw, \u escapes. Parent Medium 2 (value) closed. Not verified: Hindi wording. No paid call, no outside service, .env.local not read; dev server stopped, worktree removed, repos clean.
````
- Round 2: PASS, 2026-12-29

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | test/rendered-words.test.ts:46-61, 86 (`DRIVE`) | The check reads only the states that `DRIVE` reaches. Nothing fails if a later card adds a state and leaves it out of `DRIVE`. Nothing checks that every `[data-step]` was shown, and nothing checks for text sitting in hidden sections. The test's name says "in any state", which is more than it checks. Today every existing state is reached: I listed every conditional text in `order-form.tsx` and found none missed. This is the limit of the owner-delegated design, and the card's handoff log records it, so I grade it Medium. The next f02 card (the price step on `/new`) is the concrete risk. | Each of these was written into the real files and `node --test test/rendered-words.test.ts` passed. (a) `{form.tier === 'basic' && <Hint>Cheapest option</Hint>}`. (b) A pages error, `{Number(form.pages) > 500 && <Notice tone="warn" title="Too many pages">Choose at most 500.</Notice>}`. (c) A new step `<section data-step="price" hidden={ready}><h3>Your price</h3>`. (d) A closed `<details>` whose body reads "Tell us more about your reader". I then drove Hindi `/new` in headless Chrome. Choosing Basic showed "Cheapest option", and pages 600 showed "Too many pages / Choose at most". |
| 2 | Medium | test/helpers/rendered.ts:56-67 (`routes`) | Routes are found only through `page.tsx`. So `not-found.tsx`, `error.tsx`, `global-error.tsx` and `loading.tsx` under `src/app` are never shown to the check. Next's built-in 404 is not checked either, and it is English. | `src/app/not-found.tsx` with `<h1>Page not found</h1>` passes; Hindi `/no-such-page` then shows "Page not found". `src/app/error.tsx` with "Something went wrong. Try again." also passes. At the unchanged head, `/` with `accept-language: hi` returns 404 with `<title>404: This page could not be found.</title>` in English (there is no `src/app/page.tsx`). Every Hindi visitor who opens the app root sees English. |
| 3 | Medium | test/rendered-words.test.ts:32-35 (`width: 1280` only) | The check reads at one width. Text that only the phone view shows is never read. By the owner's decision of 2026-12-24 (parent AC5), the phone matters. | I added `<a href="/help">Help</a>` inside `.bottomnav` (`display: none` above 40rem). The suite passed. The same probe at 360 px found `text: Help` on Hindi `/new`. |
| 4 | Low | test/helpers/rendered.ts:28 (`innerText`) | Text a screen reader reads, or a no-JS visitor sees, but `innerText` leaves out, is missed. | `aria-describedby="topic-err"` pointing at `<span id="topic-err" hidden>Required field</span>` passed; a screen reader reads "Required field" on the Hindi page. `<noscript>Please turn on JavaScript to order a book</noscript>` in `layout.tsx` passed, and it is in the served HTML. Text in a `.sr` (visually hidden) element is caught. |
| 5 | Low | src/app/layout.tsx:9 (not read by any check) | A wrong page language tag is not a Latin word, so nothing checks it. | `<html lang="en" dir="ltr">` hard-coded passed the suite. The Hindi page then declares English, so a screen reader reads the Hindi text with an English voice. |

Notes: Round 1 High 1 fixed: the RAIL const in form-model.ts now fails ("hi /new signed in, opened: text: Idea/Price/Making/Ready"); also caught a literal on the sign-in page, .sr text, <title> inside an svg, ::after content: attr(data-tag). Allow-list right (English is the picker endonym; QnA follows f02 and the f12 rule). chain.sh --check-base at aca3c5a: ok, exit 0; --may-merge after pull: ok, no other card open, exit 0, so this card merges the chain. npm test 46/46 three times (77/75/74 s), not flaky; parent AC1-AC5 pass each run; tsc clean; APP_MODE=local next build clean; git status clean; diff touches only test/. Failing-first evidence is the mutations. Not verified: Hindi wording. No paid call, no outside service, .env.local not read; processes stopped, worktree removed, repos clean.
````

Closure: Passed. Findings 1-5 to `p6-f02-01-order-form.m1-gathered`; chain merged at `75e3e5a` (merge commit on `ebook-app` master, `--no-ff`)

- Fix (round 1, High 1; Mediums and Lows 2-6 went to `p6-f02-01-order-form.m1-gathered` AC9-AC13, each with a note on what the rendered check closes):

| # | Reproduced | Changed | Verified |
|---|---|---|---|
| 1 | a `RAIL` const in `form-model.ts` shown on the Hindi page with the old source test green | the source scan and its helper deleted; `test/rendered-words.test.ts` reads what is shown | the `RAIL` case and ten more, each written into the real files, fail the suite and pass again once reverted |

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: created by split.sh from p6-f02-01-order-form round 2 (depth 1).
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3 (implementer): done: the word check inverted as the delegated design says; step codes to `form-model.ts`, handlers no longer carry string keys, `Notice` default dropped; 49 of 49 tests, `tsc` and `build` clean; branch `card/p6-f02-01-order-form.f1-no-word-outside-t` pushed at `f4b5517` from the chain tip, not merged (the chain merges when its last card passes; `chain.sh --may-merge` decides). Next: a fresh `reviewer-code` (graded neither round of the parent), who runs `chain.sh --check-base` from the worktree. The parent's Medium 2 (`value`) is closed here; `p6-f02-01-order-form.m1-gathered` AC8 can be ticked on confirming it.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: released to review/ (round 1). built; 49 tests pass; branch pushed from the chain tip, not merged
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: released to in-progress/. round 1 FAIL: fix High 1
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3 (implementer, round 2): done: High 1 fixed as the class, not one more path: a rendered-output word check (tests in `0da684d`, fix `aca3c5a`), the source scan deleted, 46 of 46 tests, `tsc`, `build`, `git status` clean, `--check-base` ok; branch pushed from the chain tip, not merged. Findings 2-6 gathered on `p6-f02-01-order-form.m1-gathered` (AC9-AC13). Limits: only states the tests drive are read (`DRIVE` in the test); the allow-list is `English` and `QnA`. Next: a fresh `reviewer-code` for round 2, base check included.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: released to review/ (round 2). round 1 High 1 fixed as a rendered-output check; 46 tests pass; branch pushed, not merged
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: closure: Passed (round 2). `chain.sh --may-merge` exit 0 after `git pull --rebase`; merged `origin/card/p6-f02-01-order-form.f1-no-word-outside-t` (it holds the parent's commits, which `--tip` printed as the closed parent's branch `origin/card/p6-f02-01-order-form`; the fix branch is a superset of it) into `ebook-app` master with a merge commit `75e3e5a`, pushed. On main: `npm test` 46/46, `tsc` and `APP_MODE=local next build` clean; `demo/` 43/43. Findings 1-5 to `p6-f02-01-order-form.m1-gathered` (AC14-AC18, AC14 the English 404 at `/` first). HANDOFF chain line removed. Next: `p6-f02-02-topic-check` and the other dependents (re-pointed to this card, now done); `p6-f02-01-order-form.m1-gathered`.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: released to done/. Passed: round 2 VERDICT: PASS; chain merged
