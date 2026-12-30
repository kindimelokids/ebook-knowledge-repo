---
id: p6-f12-06-change-app-language
title: "A signed-in user changes the app language; every screen and message after is in it, books unchanged"
phase: 6
agent: implementer
reviewer: reviewer-code
status: todo
modules: [ebook-app/src/app/account, ebook-app/src/app/api/lang, ebook-app/src/modules/accounts, ebook-app/src/modules/languages/index.ts, ebook-app/src/modules/languages/catalogue/f12, ebook-app/src/modules/ui-kit]
depends_on: [p6-f12-05-public-pages-in-my-language, p6-languages-catalogue-per-feature]
milestone: D
repo: ebook-app
claimed_by:
claimed_at:
branch:
created: 2026-12-29
---

# p6-f12-06-change-app-language — Change the app language when signed in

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

A signed-in user picks English or Hindi on account settings (A05 `#s-success`, beside `p6-f01-07`'s sign out) or on any
page's switcher, and from then on every screen they open and every email and in-app notice made for them is in it;
their books and their books' languages do not change (feature-12 AC4, AC6). The card adds
`accounts.setAppLanguage(userId, lang)` and makes `POST /api/lang` call it for a signed-in user, by
`plans/feature-12-languages.md` §Languages interface.

## Why these dependencies

`p6-f12-05-public-pages-in-my-language` creates `POST /api/lang`, the cookie, `pickLang` and the switcher, and holds
`src/app`, `languages`, `ui-kit` and `accounts` before this card. The `accounts_users` language column is `p6-f01-02`'s
(AC5), the A05 page `p6-f01-07`'s, `notify` reading the language at sending `p6-f03-09`'s (AC2): all in its closure.

Re-moduled 2026-12-30 by `p5-a22-remodule-screens` (ADR 0011, ADR 0013): `src/app` is now `src/app/account`, `src/app/api/lang`; `languages` is now `index.ts`, `catalogue/f12`. Where a sentence above says `src/app` or `languages`, read these entries. The entry behind each edge it keeps, as it now stands: `p6-f12-05-public-pages-in-my-language` (`accounts`, `languages/catalogue/f12`, `languages/index.ts`, `src/app/api/lang`, `ui-kit`); `p6-languages-catalogue-per-feature` (it moves the words into the catalogue folders named here, ADR 0011 Follow-ups).

## Acceptance criteria

- [ ] AC1 — Given a signed-in English user on A05, when they pick हिन्दी, then `accounts.setAppLanguage(userId, 'hi')`
  returns `{lang: 'hi'}`, the next `session` and `profile` return `hi`, and My Library, the order form, the progress
  page, the book page, the receipt and A05 then open in Hindi although the browser's list and the `lang` cookie say
  English (account > cookie, `pickLang`).
- [ ] AC2 — Given that change, when `notifications.notify` runs for the user afterwards (a ready notice), then the
  in-app notice and the email in the local log are in Hindi; an email written before the change stays as written
  (feature-12 AC6; `p6-f03-09` AC2 reads the language at sending).
- [ ] AC3 — Given the user's books before and after the change, then `library.list(userId)`, each book's
  `profile.language` and each version are unchanged, and nothing but the language column of `accounts_users` changed
  (feature-12 AC4).
- [ ] AC4 — Given a signed-in user who uses the switcher on a public page, then `POST /api/lang` sets the cookie and
  calls `setAppLanguage` in the same request, with AC1's outcome; given a code not offered, then
  `{error: 'not-offered'}`, `400`, and neither the cookie nor the account changes; a visitor's post changes no
  account (visitor cases as `p6-f02-01` AC3's, plan Risk 19).
- [ ] AC5 — Given English or Hindi and a 360 px window, then A05's language control's words come from `languages` and
  the phone view (A05 `#s-phone`) has no sideways scroll; `p6-f01-07`'s and `p6-f12-05`'s tests pass with no edit.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `factory/standards/definition-of-done.md` §Code — an implementation card | the gate |
| `factory/standards/design-principles.md` §Tests first, §Module boundaries | rules the code is reviewed against |
| `projects/ebook-generator/plans/feature-12-languages.md` §Languages interface (rows `POST /api/lang`, `accounts.setAppLanguage`), §Risks (rows 6, 19) | the shapes |
| `projects/ebook-generator/specs/features/feature-12-languages.md` §Acceptance criteria (AC4, AC6) | the behaviour |
| `projects/ebook-generator/plans/feature-01-accounts.md` §Accounts interface (rows `session`, `profile`) | where the language is read |
| `projects/ebook-generator/board/done/p6-f01-02-google-sign-in.md` §Acceptance criteria (AC5) | the language column |
| `projects/ebook-generator/board/done/p6-f01-07-refusals-and-sign-out.md` §Acceptance criteria (AC4, AC5) | the A05 page |
| `projects/ebook-generator/board/done/p6-f03-09-notify-by-email-and-in-app.md` §Acceptance criteria (AC1, AC2, AC4) | notices in the language at sending |
| `projects/ebook-generator/board/done/p6-f12-05-public-pages-in-my-language.md` §Acceptance criteria | the route and switcher this card extends |
| `projects/ebook-generator/design/app/direction-2/a05-account-settings.html` (`#s-success`, `#s-phone`) | the screen |
| `projects/ebook-generator/architecture/module-map.md` §Modules (rows `accounts`, `notifications`, `languages`) | interfaces |
| `projects/ebook-generator/specs/features/known-issues-f12.md` whole | by the rule (the feature planned); accounted in the plan; its §p5-08-plan-f12-languages round 1, findings 3, 6-9, 12-13 included, findings 7, 13 (`accounts`, `app`): 7 open, for the deletion slice |
| `projects/ebook-generator/specs/features/known-issues-f01.md` whole | by the rule (its header names `accounts`); §6 finding 1 is AC4's visitor rule |
| `projects/ebook-generator/specs/features/known-issues-f02.md` §p5-01-plan-f02-order round 1, findings 4-7 | by the rule (tagged `accounts`, `ui-kit`, `languages`, `app`); accounted in the plan |
| `projects/ebook-generator/specs/features/known-issues-f04.md` §4-§8 | by the rule (tagged `app`, `languages`); accounted in the plan |
| `projects/ebook-generator/specs/features/known-issues-f03.md` §4 | by the rule (tagged `app`); accounted in the plan |
| `projects/ebook-generator/specs/features/known-issues-f05.md` §5 | by the rule (tagged `app`); accounted in the plan |
| `projects/ebook-generator/specs/features/known-issues-f09.md` §5 | by the rule (tagged `languages`, `app`); accounted in the plan |
| `projects/ebook-generator/specs/features/known-issues-f11.md` §4 | by the rule (tagged `accounts`, `languages`); accounted in the plan |
| `projects/ebook-generator/specs/features/known-issues-f08.md` §p5-06-plan-f08-library round 1, findings 1-14 | by the rule (tagged `app`, `languages`); accounted in the plan |

Known-issues lists by the rule for `app`, `accounts`, `languages`, `ui-kit` (re-run 2026-12-29): the nine above.

## Out of scope

- Credits on the account (feature-12 AC4's "their credits") → feature 09's credits slice: no credits exist in the core.
- Text messages in the new language → feature 01/03's phone part. Urdu's mirrored screens (A05 `#s-urdu`) → the Urdu launch.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high` (not payment, refund or deletion code: HANDOFF §Decisions 2026-12-28). Author: `implementer`, Sonnet 5.5 at `medium` (app code, HANDOFF §Decisions 2026-12-27, 2026-12-28).
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-29c28627: written by `p5-08-plan-f12-languages` (plan `plans/feature-12-languages.md`). Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: coordinator edit 2026-12-29 (p5-11 round 1, High 2): Files to load names these 4 upstream cards in `board/done/`, not `board/todo/` (`p6-f01-02`, `p6-f01-07`, `p6-f03-09`, `p6-f12-05`; each is upstream, so it is in `done/` when this card can be claimed). No criterion changed.
- 2026-12-30 s-Prashants-MacBook-Pro-cf9b085a (planner, `p5-a22-remodule-screens` AC3, AC5, AC6; ADR 0011 and ADR 0013 accepted): modules: `src/app`, `languages` → `src/app/account`, `src/app/api/lang`; `index.ts`, `catalogue/f12`. depends_on: + `p6-languages-catalogue-per-feature`. Why gains the entry behind each edge. No criterion changed.
