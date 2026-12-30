---
id: p6-f12-07-titles-in-their-own-script
title: "A Hindi title shows in Devanagari in an English app, on screens and in emails, and the other way round"
phase: 6
agent: implementer
reviewer: reviewer-code
status: todo
modules: [ebook-app/src/app/account, ebook-app/src/app/api/auth, ebook-app/src/app/api/lang, ebook-app/src/app/api/library, ebook-app/src/app/api/payments, ebook-app/src/app/billing, ebook-app/src/app/blob, ebook-app/src/app/d, ebook-app/src/app/layout.tsx, ebook-app/src/app/library, ebook-app/src/app/link-refused, ebook-app/src/app/new, ebook-app/src/app/notices, ebook-app/src/app/orders, ebook-app/src/app/page-context.ts, ebook-app/src/app/page.tsx, ebook-app/src/app/pay, ebook-app/src/app/prices, ebook-app/src/app/receipts, ebook-app/src/app/sign-in, ebook-app/src/app/sign-up, ebook-app/src/app/terms, ebook-app/src/app/refused-topics, ebook-app/src/app/not-found.tsx, ebook-app/src/app/error.tsx, ebook-app/src/app/global-error.tsx, ebook-app/src/app/error-screen.tsx, ebook-app/src/app/client-lang.ts, ebook-app/src/modules/ui-kit, ebook-app/src/modules/messaging]
depends_on: [p6-f12-06-change-app-language]
milestone: D
repo: ebook-app
claimed_by:
claimed_at:
branch:
created: 2026-12-29
---

# p6-f12-07-titles-in-their-own-script — Book titles in their own script, whatever the app language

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

A user whose app language is English and who owns a Hindi book sees its title and text in Devanagari, with no boxes,
question marks or broken letters, in My Library, on the book page, the progress page, the receipt, the notices list and
in every email about it; a Hindi app shows an English title in English letters (feature-12 AC7, English and Hindi).
`ui-kit`'s screen font stacks carry the Hindi faces the app tokens name (`--font-hindi`), so the browser sets
Devanagari in them wherever it appears, and `messaging`'s emails keep a title's code points exactly.

## Why these dependencies

`p6-f12-06-change-app-language` holds `src/app` and `ui-kit` before this card and lets a test switch a user's app
language; `messaging` was last changed by `p6-f01-04`, in its closure, and the screens AC1 opens are all upstream.

Re-moduled 2026-12-30 by `p5-a22-remodule-screens` (ADR 0011, ADR 0013): `src/app` is now `src/app/account`, `src/app/api/auth`, `src/app/api/lang`, `src/app/api/library`, `src/app/api/payments`, `src/app/billing`, `src/app/blob`, `src/app/d`, `src/app/layout.tsx`, `src/app/library`, `src/app/link-refused`, `src/app/new`, `src/app/notices`, `src/app/orders`, `src/app/page-context.ts`, `src/app/page.tsx`, `src/app/pay`, `src/app/prices`, `src/app/receipts`, `src/app/sign-in`, `src/app/sign-up`, `src/app/terms`, `src/app/refused-topics`, `src/app/not-found.tsx`, `src/app/error.tsx`, `src/app/global-error.tsx`, `src/app/error-screen.tsx`, `src/app/client-lang.ts`. Where a sentence above says `src/app`, read these entries. The entry behind each edge it keeps, as it now stands: `p6-f12-06-change-app-language` (`src/app/account`, `src/app/api/lang`, `ui-kit`).

## Acceptance criteria

- [ ] AC1 — Given an English user owning a Hindi book titled "हिन्दी व्याकरण: क्ष, त्र, ज्ञ", when My Library (A11), the
  book page (A12), the progress page (A10), the receipt (B06) and the notices list (A18) show it, then the title's DOM
  text equals the stored title code point for code point, and its computed `font-family` lists the `--font-hindi` faces
  (design tokens §Fonts) before the generic family.
- [ ] AC2 — Given a Hindi user owning an English book, then the same screens show its title in English letters, the
  page keeps `--lh-hindi` for its Hindi text, and the title's computed `font-family` lists the UI's Latin face first.
- [ ] AC3 — Given the ready email and the receipt email for AC1's book, when they land in the local log, then the
  subject and both parts hold the title byte for byte in UTF-8, each part declares `charset=utf-8`, and the HTML part
  carries `lang` and `dir` from `languages.dir` (ADR 0008 Decision 2); no character is replaced by `?` or U+FFFD.
- [ ] AC4 — Given a 360 px window, when A11 lists AC1's book, then the title wraps with no sideways scroll and no
  Devanagari mark is clipped (its line box at least `--lh-hindi` × the font size); `p6-f03-09`'s, `p6-f01-04`'s and
  `p6-f12-06`'s tests pass with no edit.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `factory/standards/definition-of-done.md` §Code — an implementation card | the gate |
| `factory/standards/design-principles.md` §Tests first, §Module boundaries | rules the code is reviewed against |
| `projects/ebook-generator/specs/features/feature-12-languages.md` §Acceptance criteria (AC7) | the behaviour |
| `projects/ebook-generator/design/app/direction-2/tokens.md` §Fonts | `--font-ui`, `--font-display`, `--font-hindi`, `--lh-hindi` |
| `projects/ebook-generator/adr/0008-email-and-sms.md` §Decision (1, 2) | email parts, charset, `lang` and `dir` |
| `projects/ebook-generator/board/done/p6-f03-09-notify-by-email-and-in-app.md` §Acceptance criteria | the local log, the notice |
| `projects/ebook-generator/board/done/p6-f12-06-change-app-language.md` §Acceptance criteria (AC1) | switching a test user's language |
| `projects/ebook-generator/architecture/module-map.md` §Modules (rows `ui-kit`, `messaging`, `languages`) | interfaces |
| `projects/ebook-generator/specs/features/known-issues-f12.md` whole | by the rule (the feature planned); accounted in the plan; its §p5-08-plan-f12-languages round 1, findings 3, 6-9, 12-13 included, findings 8, 13 (`messaging`, `app`, `ui-kit`): accounted in the plan |
| `projects/ebook-generator/adr/known-issues-adr.md` §5 | by the rule (tagged `messaging`); accounted in the plan |
| `projects/ebook-generator/specs/features/known-issues-f01.md` §4, §5, §7 | by the rule (tagged `app`); accounted in the plan |
| `projects/ebook-generator/specs/features/known-issues-f02.md` §p5-01-plan-f02-order round 1, findings 4-7 | by the rule (tagged `ui-kit`, `app`); accounted in the plan |
| `projects/ebook-generator/specs/features/known-issues-f04.md` §4 | by the rule (tagged `app`); accounted in the plan |
| `projects/ebook-generator/specs/features/known-issues-f03.md` §4 | by the rule (tagged `app`); accounted in the plan |
| `projects/ebook-generator/specs/features/known-issues-f05.md` §5 | by the rule (tagged `app`); accounted in the plan |
| `projects/ebook-generator/specs/features/known-issues-f09.md` §5 | by the rule (tagged `app`); accounted in the plan |
| `projects/ebook-generator/specs/features/known-issues-f08.md` §p5-06-plan-f08-library round 1, findings 1-14 | by the rule (tagged `app`); accounted in the plan |

Known-issues lists by the rule for `app`, `ui-kit`, `messaging` (re-run 2026-12-29): the nine above.

## Out of scope

- Urdu, Tamil and the other scripts' titles, and Urdu's direction → their launches. A web font → none (ADR 0008: no web font in email; app tokens: system fonts until the production font choice, plan Risk 13).

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high` (not payment, refund or deletion code: HANDOFF §Decisions 2026-12-28). Author: `implementer`, Sonnet 5.5 at `medium` (app code, HANDOFF §Decisions 2026-12-27, 2026-12-28).
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-29c28627: written by `p5-08-plan-f12-languages` (plan `plans/feature-12-languages.md`). Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: coordinator edit 2026-12-29 (p5-11 round 1, High 2): Files to load names these 2 upstream cards in `board/done/`, not `board/todo/` (`p6-f03-09`, `p6-f12-06`; each is upstream, so it is in `done/` when this card can be claimed). No criterion changed.
- 2026-12-30 s-Prashants-MacBook-Pro-cf9b085a (planner, `p5-a22-remodule-screens` AC3, AC5; ADR 0011 and ADR 0013 accepted): modules: `src/app` → `src/app/account`, `src/app/api/auth`, `src/app/api/lang`, `src/app/api/library`, `src/app/api/payments`, `src/app/billing`, `src/app/blob`, `src/app/d`, `src/app/layout.tsx`, `src/app/library`, `src/app/link-refused`, `src/app/new`, `src/app/notices`, `src/app/orders`, `src/app/page-context.ts`, `src/app/page.tsx`, `src/app/pay`, `src/app/prices`, `src/app/receipts`, `src/app/sign-in`, `src/app/sign-up`, `src/app/terms`, `src/app/refused-topics`, `src/app/not-found.tsx`, `src/app/error.tsx`, `src/app/global-error.tsx`, `src/app/error-screen.tsx`, `src/app/client-lang.ts`. Why gains the entry behind each edge. No criterion changed.
