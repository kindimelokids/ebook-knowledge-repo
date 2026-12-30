---
id: p6-f12-08-every-word-in-english-and-hindi
title: "Every screen, email and notice has its words in English and Hindi, none missing or in the other language; the Hindi reader's sheet"
phase: 6
agent: implementer
reviewer: reviewer-code
status: todo
modules: [ebook-app/src/modules/languages/index.ts, ebook-app/src/modules/languages/catalogue/core, ebook-app/src/modules/languages/catalogue/f01, ebook-app/src/modules/languages/catalogue/f02, ebook-app/src/modules/languages/catalogue/f03, ebook-app/src/modules/languages/catalogue/f04, ebook-app/src/modules/languages/catalogue/f05, ebook-app/src/modules/languages/catalogue/f08, ebook-app/src/modules/languages/catalogue/f09, ebook-app/src/modules/languages/catalogue/f12, ebook-app/src/app/account, ebook-app/src/app/api/auth, ebook-app/src/app/api/lang, ebook-app/src/app/api/library, ebook-app/src/app/api/payments, ebook-app/src/app/billing, ebook-app/src/app/blob, ebook-app/src/app/d, ebook-app/src/app/layout.tsx, ebook-app/src/app/library, ebook-app/src/app/link-refused, ebook-app/src/app/new, ebook-app/src/app/notices, ebook-app/src/app/orders, ebook-app/src/app/page-context.ts, ebook-app/src/app/page.tsx, ebook-app/src/app/pay, ebook-app/src/app/prices, ebook-app/src/app/receipts, ebook-app/src/app/sign-in, ebook-app/src/app/sign-up, ebook-app/src/app/terms, ebook-app/src/app/refused-topics, ebook-app/src/app/not-found.tsx, ebook-app/src/app/error.tsx, ebook-app/src/app/global-error.tsx, ebook-app/src/app/error-screen.tsx, ebook-app/src/app/client-lang.ts, ebook-app/tests/f12-catalogue, ebook-app/package.json]
depends_on: [p6-f12-07-titles-in-their-own-script, p6-f12-04-theme-fonts-draw-every-character, p6-languages-catalogue-per-feature]
milestone: D
repo: ebook-app
claimed_by:
claimed_at:
branch:
created: 2026-12-29
---

# p6-f12-08-every-word-in-english-and-hindi — The catalogue complete in both languages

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

After every core screen, email and notice exists, a user whose app language is English or Hindi sees every heading,
label, button, message and help text in it, none missing, none in the other language and none as an internal name
(feature-12 AC5, AC6, the automated half of AC27), with every number in 0-9 (AC9). The card fills any gap in the
`languages` catalogue, keeps a test that fails on the next one, and adds `npm run strings:export`, the sheet the Hindi
native speaker reads at the Phase 7 launch checklist (plan Risk 14). It also tests that each disclaimer topic has a
wording in both languages (AC26a's core half, plan Risk 9).

## Why these dependencies

`p6-f12-07-titles-in-their-own-script` is the card before this one on `src/app` (after `p6-f12-06` on `languages`, and through `p6-f12-05` every open screen card of A to D: plan Risk 12). E's `p6-f08-09` and `-10` follow this card on `catalogue/f08`; the f11 admin screens no longer do (README §Edge list, ADR 0013: `p6-f11-01` now waits on `p6-f12-07`): each carries its own words in both languages, and this card's test reads the whole catalogue and every `page.tsx`, so an admin page is checked whichever lands first (ADR 0011 Decision 4; not an upstream test need, `known-issues-plans.md` §7). `p6-f12-04-theme-fonts-draw-every-character` is the card before this one on `package.json`. The six wordings are `p6-f04-01`'s seed (AC1), in its closure.

Re-moduled 2026-12-30 by `p5-a22-remodule-screens` (ADR 0011, ADR 0013): `src/app` is now `src/app/account`, `src/app/api/auth`, `src/app/api/lang`, `src/app/api/library`, `src/app/api/payments`, `src/app/billing`, `src/app/blob`, `src/app/d`, `src/app/layout.tsx`, `src/app/library`, `src/app/link-refused`, `src/app/new`, `src/app/notices`, `src/app/orders`, `src/app/page-context.ts`, `src/app/page.tsx`, `src/app/pay`, `src/app/prices`, `src/app/receipts`, `src/app/sign-in`, `src/app/sign-up`, `src/app/terms`, `src/app/refused-topics`, `src/app/not-found.tsx`, `src/app/error.tsx`, `src/app/global-error.tsx`, `src/app/error-screen.tsx`, `src/app/client-lang.ts`; `languages` is now `index.ts`, `catalogue/core`, `catalogue/f01`, `catalogue/f02`, `catalogue/f03`, `catalogue/f04`, `catalogue/f05`, `catalogue/f08`, `catalogue/f09`, `catalogue/f12`. Where a sentence above says `src/app` or `languages`, read these entries. The entry behind each edge it keeps, as it now stands: `p6-f12-07-titles-in-their-own-script` (28 route folders and root files of `src/app`); `p6-f12-04-theme-fonts-draw-every-character` (`package.json`); `p6-languages-catalogue-per-feature` (it moves the words into the catalogue folders named here, ADR 0011 Follow-ups).

## Acceptance criteria

- [ ] AC1 — Given the `languages` catalogue and `ebook-app/src`, when the test runs, then every key has an entry in each
  offered language (English and Hindi in the core), none empty, all with the same `{param}` names; every key named by a
  literal in a `t(` call under `ebook-app/src` exists, and every catalogue key is named by one or is
  `<prefix>.<kind>` for a kind in a list of email, notice, text and state kinds
  kept in `languages` (08 adds it there if no earlier card did; round 1 finding 8); a Hindi entry equal to
  its English one is allowed only for keys on the catalogue's own "same in every language" list (the product's name,
  "PDF", and the switcher's language names, each written in its own script).
- [ ] AC2 — Given this card's fixture (a Hindi user and an English user, each with a delivered book, a receipt and a
  notice, and the admin), when every `page.tsx` under `ebook-app/src/app` is opened in Hindi and in English, then no
  page shows a catalogue key, the Hindi pages show no English entry of 4 or more letters that differs from its Hindi
  entry, and the English pages no Hindi entry, outside text a person typed (topic, title as stored).
- [ ] AC3 — Given every email and in-app notice kind in the catalogue, sent through `notifications.notify` (or
  `messaging.send` for sign-in kinds) to a Hindi and an English user with sample params, then each subject, plain part,
  HTML part and notice meets AC2's rule in its user's language (feature-12 AC6).
- [ ] AC4 — Given numbers, prices, dates and page counts shown through `languages` in Hindi and English, then they use
  only 0-9, and AC2's walk finds no Devanagari digit (U+0966-U+096F) outside typed text (feature-12 AC9).
- [ ] AC5 — Given `npm run strings:export -- --lang hi`, then standard output is a CSV with header `key,en,hi,used_in`
  and one row per key, run with no database and no adapter; and `content-policy.disclaimer(kind, lang, now)` returns a
  wording, never `{error: 'no-wording'}`, for each of medical, legal and financial in English and Hindi.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `factory/standards/definition-of-done.md` §Code — an implementation card | the gate |
| `factory/standards/design-principles.md` §Tests first, §Module boundaries | rules the code is reviewed against |
| `projects/ebook-generator/plans/feature-12-languages.md` §Languages interface (row `strings:export`), §Risks (rows 9, 12, 14) | the export, the launch step |
| `projects/ebook-generator/specs/features/feature-12-languages.md` §Acceptance criteria (AC5, AC6, AC9, AC26a, AC27) | the behaviour |
| `projects/ebook-generator/plans/feature-04-validator.md` §Validator interface (row `content-policy.disclaimer`) | the wording call |
| `projects/ebook-generator/board/done/p6-f04-01-dated-disclaimer-wording.md` §Acceptance criteria (AC1) | the six seeded wordings |
| `projects/ebook-generator/board/done/p6-f03-09-notify-by-email-and-in-app.md` §Acceptance criteria | notices, the local log |
| `projects/ebook-generator/adr/0008-email-and-sms.md` §Decision (1, 2) | email parts, every word from `languages` |
| `projects/ebook-generator/architecture/module-map.md` §Modules (rows `languages`, `notifications`, `messaging`, `content-policy`) | interfaces |
| `projects/ebook-generator/specs/features/known-issues-f12.md` whole | by the rule (the feature planned); m9 (native speaker) is the sheet's reader; its §p5-08-plan-f12-languages round 1, findings 3, 6-9, 12-13 included, findings 8, 13 (`languages`, `app`): 8 is AC1 |
| `projects/ebook-generator/specs/features/known-issues-f01.md` §4-§7 | by the rule (tagged `app`, `tests`); accounted in the plan |
| `projects/ebook-generator/specs/features/known-issues-f02.md` §p5-01-plan-f02-order round 1, findings 4-7 | by the rule (tagged `languages`, `app`); accounted in the plan |
| `projects/ebook-generator/specs/features/known-issues-f04.md` §4-§8 | by the rule (tagged `app`, `languages`); §4 finding 9 is AC5's "no adapter" |
| `projects/ebook-generator/specs/features/known-issues-f03.md` §4 | by the rule (tagged `app`); accounted in the plan |
| `projects/ebook-generator/specs/features/known-issues-f05.md` §5 | by the rule (tagged `app`); accounted in the plan |
| `projects/ebook-generator/specs/features/known-issues-f09.md` §5 | by the rule (tagged `languages`, `app`); accounted in the plan |
| `projects/ebook-generator/specs/features/known-issues-f11.md` §4 | by the rule (tagged `languages`); finding 4 (a state label shown raw) is what AC2 catches |
| `projects/ebook-generator/specs/features/known-issues-f08.md` §p5-06-plan-f08-library round 1, findings 1-14 | by the rule (tagged `app`, `languages`, `tests`); accounted in the plan |

Known-issues lists by the rule for `languages`, `app`, `tests/f12-catalogue`, `package.json` (re-run 2026-12-29): the nine above.

## Out of scope

- The native speaker's reading and sign-off → the Phase 7 launch checklist (plan Risk 14). The owner's approval of the six wordings → HANDOFF's owner items (f04 plan Risk 8).
- The other seven languages' entries → their launches; this test then requires them (AC1 reads the offered languages).

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high` (not payment, refund or deletion code: HANDOFF §Decisions 2026-12-28). Author: `implementer`, Sonnet 5.5 at `medium` (app code, HANDOFF §Decisions 2026-12-27, 2026-12-28).
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-29c28627: written by `p5-08-plan-f12-languages` (plan `plans/feature-12-languages.md`). Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: coordinator edit 2026-12-29 (p5-11 round 1, High 2): Files to load names these 2 upstream cards in `board/done/`, not `board/todo/` (`p6-f03-09`, `p6-f04-01`; each is upstream, so it is in `done/` when this card can be claimed). No criterion changed.
- 2026-12-30 s-Prashants-MacBook-Pro-312bee73 (planner, `p5-reorder-milestones-b-to-e`): Why: E's three admin screens now follow this card (`known-issues-plans.md` §7 applied); depends_on unchanged; no criterion changed.
- 2026-12-30 s-Prashants-MacBook-Pro-312bee73 (planner, `p5-reorder-milestones-b-to-e` round 2): Why: every E admin screen now follows this card (round 2); depends_on unchanged; no criterion changed.
- 2026-12-30 s-Prashants-MacBook-Pro-cf9b085a (planner, `p5-a22-remodule-screens` AC3, AC5, AC6; ADR 0011 and ADR 0013 accepted): modules: `languages`, `src/app` → `src/app/account`, `src/app/api/auth`, `src/app/api/lang`, `src/app/api/library`, `src/app/api/payments`, `src/app/billing`, `src/app/blob`, `src/app/d`, `src/app/layout.tsx`, `src/app/library`, `src/app/link-refused`, `src/app/new`, `src/app/notices`, `src/app/orders`, `src/app/page-context.ts`, `src/app/page.tsx`, `src/app/pay`, `src/app/prices`, `src/app/receipts`, `src/app/sign-in`, `src/app/sign-up`, `src/app/terms`, `src/app/refused-topics`, `src/app/not-found.tsx`, `src/app/error.tsx`, `src/app/global-error.tsx`, `src/app/error-screen.tsx`, `src/app/client-lang.ts`; `index.ts`, `catalogue/core`, `catalogue/f01`, `catalogue/f02`, `catalogue/f03`, `catalogue/f04`, `catalogue/f05`, `catalogue/f08`, `catalogue/f09`, `catalogue/f12`. depends_on: + `p6-languages-catalogue-per-feature`. Why gains the entry behind each edge. No criterion changed.
