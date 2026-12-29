---
id: p6-f02-01-order-form.f1-no-word-outside-t
title: "Fix surviving finding: a word written outside languages.t must fail the check wherever it sits"
phase: 6
agent: implementer
reviewer: reviewer-code
status: in-progress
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

- [ ] AC1 — Given the reproduction's two edits (and the module `const`, the local `const` and the default
      parameter above), when `npm test` runs, then `test/no-literal-words.test.ts` fails on each, and on
      `<input type="submit" value="Send" />` (parent Medium 2): shown by running each against the real files in the test.
- [ ] AC2 — The **class** is addressed, not only this instance. Owner-delegated 2026-12-29, recommended option: the
      check is inverted. Every string literal and template-literal text containing a letter in the screen files
      (`src/app/**`, the `orders` screen files, the `ui-kit` components) is a finding, wherever it sits, except in these
      non-text positions: import and export specifiers, `t()` and `dir()` arguments, plain attributes that are not
      shown (`value` only on non-text input types, or not at all), object keys, comparisons, type positions,
      directives such as `'use client'`, and test ids. The real files have no finding: any English left is moved into
      `languages` keys (both catalogues, with the Hindi entry).
- [ ] AC3 — A regression check fails without the fix: the six cases above fail against the real files, and pass again
      once reverted; `npm test`, `npx tsc --noEmit` and `APP_MODE=local npx next build` pass, and `AGENTS.md` stays clean.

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

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high`
- Round 1: pending — **not** a reviewer who graded either round of `p6-f02-01-order-form`
- Round 2: pending — fresh

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: created by split.sh from p6-f02-01-order-form round 2 (depth 1).
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: claimed.
