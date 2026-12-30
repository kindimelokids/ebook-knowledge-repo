---
id: p6-f12-05-public-pages-in-my-language
title: "A visitor's public pages are in their browser's language or the one they pick, carried into sign-up"
phase: 6
agent: implementer
reviewer: reviewer-code
status: todo
modules: [ebook-app/src/app/page.tsx, ebook-app/src/app/layout.tsx, ebook-app/src/app/page-context.ts, ebook-app/src/app/api/lang, ebook-app/src/modules/languages/index.ts, ebook-app/src/modules/languages/catalogue/f12, ebook-app/src/modules/ui-kit, ebook-app/src/modules/accounts, ebook-app/src/modules/orders, ebook-app/src/modules/catalog]
depends_on: [p6-f04-11-characters-show, p6-f05-11-case-and-picture-off-sale, p6-languages-catalogue-per-feature]
milestone: D
repo: ebook-app
claimed_by:
claimed_at:
branch:
created: 2026-12-29
---

# p6-f12-05-public-pages-in-my-language — Public pages, the switcher, and the choice carried into sign-up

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

A visitor opens the public home (A01), the prices (B01, `p6-f09-06`), the refused-topics page (`p6-f02-05`), sign-up and
sign-in (A02, A03, `p6-f01-06`) in the first offered language of their browser's list, else English (feature-12 AC1); a
switcher on every public page lists English and हिन्दी, and the one picked holds for every public page they open next
(AC2) and is already selected when they sign up (AC3). This card adds `languages.pickLang`, the `lang` cookie, the route
`POST /api/lang`, the switcher, and the A01 home page, which no earlier card builds, by
`plans/feature-12-languages.md` §Languages interface.

## Why these dependencies

`p6-f04-11-characters-show` (D) is the card before this one on `languages/index.ts`. `p6-f05-11-case-and-picture-off-sale` (C), the last card before this one on `orders` and `catalog`, is a direct edge now that `p6-f04-11` no longer waits on it (README §Edge list, ADR 0013). Through them `p6-f04-12` and every open screen card of A, B and C, with the last cards on `src/app`, `ui-kit`, `accounts`, `orders` and `catalog`: every public page this card reaches is built before it (plan Risk 12; f08 plan Risk 14). E's admin screens, none public, follow `p6-f12-08` (`p5-reorder-milestones-b-to-e` round 2: B before C before D before E).

Re-moduled 2026-12-30 by `p5-a22-remodule-screens` (ADR 0011, ADR 0013): `src/app` is now `src/app/page.tsx`, `src/app/layout.tsx`, `src/app/page-context.ts`, `src/app/api/lang`; `languages` is now `index.ts`, `catalogue/f12`. Where a sentence above says `src/app` or `languages`, read these entries. The entry behind each edge it keeps, as it now stands: `p6-f04-11-characters-show` (`languages/index.ts`); `p6-f05-11-case-and-picture-off-sale` (`catalog`, `orders`); `p6-languages-catalogue-per-feature` (it moves the words into the catalogue folders named here, ADR 0011 Follow-ups).

## Acceptance criteria

- [ ] AC1 — Given a visitor with no `lang` cookie whose browser sends `Accept-Language: fr-FR, hi;q=0.8, en;q=0.5`, when
  they open each public page (A01 `/`, B01, the refused-topics page, A02, A03), then each is in Hindi with
  `<html lang="hi">`; with `fr-FR, de` each is in English; visitor cases run as `p6-f02-01` AC3's visitor case does
  (plan Risk 19).
- [ ] AC2 — Given any public page, when the visitor uses the switcher (A01 `#s-loading`), then it lists English and हिन्दी
  each in its own name, picking one posts `POST /api/lang` as a plain form, which answers `303` back to the same page with
  the `lang` cookie as the interface row says, so the page shows again in the language picked (no client code), and every public page opened next is in it although the browser's list says otherwise; a code
  not offered gets `400 {error: 'not-offered'}` and no cookie.
- [ ] AC3 — Given a visitor whose pages are in Hindi (by the browser or the switcher), when they open A02, then Hindi
  is selected in its picker (`p6-f01-06` AC1) and picking there posts the same route; when they sign up by email link
  from the local log, then the account's language is Hindi and My Library shows in Hindi (feature-12 AC3; `p6-f01-06` AC2).
- [ ] AC4 — Given `languages.pickLang`, then unit tests show the order account > cookie > browser > English: `q`
  ordering with ties in written order, `hi-IN` matched as `hi`, a cookie or tag naming a language not offered ignored,
  an empty or malformed header giving English, and a signed-in user's account language winning over a cookie
  (`p6-f01-06` AC3); `p6-f02-01`'s and `p6-f01-06`'s tests pass with no edit.
- [ ] AC5 — Given A01 (`#s-success`, `#s-phone`), then the home page links to prices, the refused-topics page, sign-up
  and sign-in, every word comes from `languages` (a test finds no literal string in its files), and at 360 px and
  1280 px it has no sideways scroll, as `p6-f02-01` AC5.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `factory/standards/definition-of-done.md` §Code — an implementation card | the gate |
| `factory/standards/design-principles.md` §Tests first, §Module boundaries | rules the code is reviewed against |
| `projects/ebook-generator/plans/feature-12-languages.md` §Languages interface (rows `pickLang`, cookie, `POST /api/lang`, switcher), §Risks (rows 6, 11, 12, 19) | the shapes and the options weighed |
| `projects/ebook-generator/specs/features/feature-12-languages.md` §Acceptance criteria (AC1-AC3) | the behaviour |
| `projects/ebook-generator/plans/feature-01-accounts.md` §Accounts interface (rows `session`, `profile`), §Risks (row 3) | the session's language; the stand-in user |
| `projects/ebook-generator/board/done/p6-f02-01-order-form.md` §Acceptance criteria (AC1, AC3, AC4, AC5) | offered languages, the visitor case, the browser rule, phone views |
| `projects/ebook-generator/board/done/p6-f01-06-sign-in-screens.md` §Acceptance criteria (AC1-AC3, AC5) | the sign-in screens, their picker, the stand-in |
| `projects/ebook-generator/design/app/direction-2/a01-public-home.html` (`#s-success`, `#s-loading`, `#s-phone`) | the home page and the switcher |
| `projects/ebook-generator/architecture/module-map.md` §Modules (rows `languages`, `ui-kit`, `accounts`, `app`) | interfaces |
| `projects/ebook-generator/specs/features/known-issues-f12.md` whole | by the rule (the feature planned); m7 is AC1; its §p5-08-plan-f12-languages round 1, findings 3, 6-9, 12-13 included, findings 7, 13 (`accounts`, `app`, `ui-kit`): 13 is AC2 |
| `projects/ebook-generator/specs/features/known-issues-f01.md` whole | by the rule (its header names `accounts`); §6 finding 1 is AC1's visitor rule |
| `projects/ebook-generator/specs/features/known-issues-f02.md` whole | by the rule (its header names `order`); accounted in the plan |
| `projects/ebook-generator/specs/features/known-issues-f04.md` §4-§8 | by the rule (tagged `app`, `orders`, `languages`); accounted in the plan |
| `projects/ebook-generator/specs/features/known-issues-f03.md` §4, §5 | by the rule (tagged `app`; `orders`, `catalog`); accounted in the plan |
| `projects/ebook-generator/specs/features/known-issues-f05.md` §4, §5, §6 | by the rule (tagged `orders`, `app`, `catalog`); accounted in the plan |
| `projects/ebook-generator/specs/features/known-issues-f09.md` §4, §5 | by the rule (tagged `catalog`, `orders`, `languages`, `app`); accounted in the plan |
| `projects/ebook-generator/specs/features/known-issues-f11.md` §4 | by the rule (tagged `orders`, `accounts`, `languages`); finding 2 is AC1's visitor rule |
| `projects/ebook-generator/adr/known-issues-adr.md` §4 | by the rule (tagged `catalog`); accounted in the plan |
| `projects/ebook-generator/architecture/known-issues-architecture.md` §3, §4 | by the rule (INDEX names `catalog`); accounted in the plan |
| `projects/ebook-generator/specs/features/known-issues-f08.md` §p5-06-plan-f08-library round 1, findings 1-14 | by the rule (tagged `app`, `languages`, `orders`); accounted in the plan |

Known-issues lists by the rule for `app`, `languages`, `ui-kit`, `accounts`, `orders`, `catalog` (re-run 2026-12-29): the
eleven above.

## Out of scope

- A signed-in user changing the app language, and the switcher setting the account → `p6-f12-06`.
- The other seven languages and Urdu's mirrored pages → their launches (feature 12).

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high` (not payment, refund or deletion code: HANDOFF §Decisions 2026-12-28). Author: `implementer`, Sonnet 5.5 at `medium` (app code, HANDOFF §Decisions 2026-12-27, 2026-12-28).
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-29c28627: written by `p5-08-plan-f12-languages` (plan `plans/feature-12-languages.md`). Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: coordinator edit 2026-12-29 (p5-11 round 1, High 2): Files to load names these 2 upstream cards in `board/done/`, not `board/todo/` (`p6-f01-06`, `p6-f02-01`; each is upstream, so it is in `done/` when this card can be claimed). No criterion changed.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3 (planner, `p5-speedup-milestones` AC4): `milestone: M3`, but `depends_on` holds `p6-f08-10-admin-files-not-made` (M4), a shared-module serialisation edge; `p5-milestone-reorder` re-orders it (`plans/milestones.md` §Dependency conflicts). No criterion changed.
- 2026-12-30 s-Prashants-MacBook-Pro-312bee73 (planner, `p5-reorder-milestones-b-to-e`): depends_on `p6-f08-10` (E) → `p6-f08-07` (B's last card on `src/app` and `languages`). Why rewritten; no criterion changed.
- 2026-12-30 s-Prashants-MacBook-Pro-312bee73 (planner, `p5-reorder-milestones-b-to-e` round 2): depends_on → `p6-f04-11` (D's card before it on `languages`); E's admin screens follow D. Why rewritten; no criterion changed.
- 2026-12-30 s-Prashants-MacBook-Pro-cf9b085a (planner, `p5-a22-remodule-screens` AC3, AC5, AC6; ADR 0011 and ADR 0013 accepted): modules: `src/app`, `languages` → `src/app/page.tsx`, `src/app/layout.tsx`, `src/app/page-context.ts`, `src/app/api/lang`; `index.ts`, `catalogue/f12`. depends_on: + `p6-f05-11-case-and-picture-off-sale` (README §Edge list, ADR 0013); + `p6-languages-catalogue-per-feature`. Why gains the entry behind each edge. No criterion changed.
