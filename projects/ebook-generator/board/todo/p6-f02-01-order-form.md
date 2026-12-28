---
id: p6-f02-01-order-form
title: "Open the order form when signed in; be sent to sign in otherwise"
phase: 6
agent: implementer
reviewer: reviewer-code
status: todo
modules: [ebook-app/package.json, ebook-app/src/app, ebook-app/src/modules/ui-kit, ebook-app/src/modules/languages, ebook-app/src/modules/accounts, ebook-app/src/modules/orders]
depends_on: []
repo: ebook-app
claimed_by:
claimed_at:
branch:
created: 2026-12-29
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

None: the first card of `plans/feature-02-order.md`. Every other card of the plan depends on it, directly or through
another, because it creates the app and `package.json`.

## Acceptance criteria

- [ ] AC1 — Given a signed-in user (the local stand-in), when they open "new book", then the form (A07 `#s-empty`,
  `#s-shape`) offers topic, book type (course / workbook, reference / case book, how-to / guide, children's picture
  book), book language (the nine), tier (Basic, Standard, Premium) and pages, with no upload control and no price
  (f02 AC1; uploads are feature 06's).
- [ ] AC2 — Given book type course / workbook, reference / case book or how-to / guide, when the user fills the form,
  then reader level (child, teen, adult, expert), MCQs, QnA, checklist, tips, worksheets and the "medical, legal or
  financial" tick are offered (f02 AC6 without uploads; A07 `#s-extras`).
- [ ] AC3 — Given book type children's picture book, when the form is shown, then the checklist is not offered; and
  given the checklist was chosen and the type is switched to children's picture book, then it is no longer chosen
  (f02 AC7; A07 `#s-progress`).
- [ ] AC4 — Given a visitor with no session, when they open "new book" by link or button, then no form is shown, they
  are sent to sign in (A01 `#s-recov`), and nothing is written anywhere (f02 AC2); and given the app started in any
  mode but local, then start-up refuses the local sign-in stand-in, tested.
- [ ] AC5 — Given the app language English or Hindi and a 360 px or a 1280 px wide window, when the form is shown,
  then every word comes from `languages.t` (a test finds no literal string in the screen's files), Hindi shows the
  Hindi entries, and the 360 px view follows direction 2's phone view of A07 with no sideways scroll (owner
  2026-12-24, phone matters).

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `factory/standards/definition-of-done.md` §Code — an implementation card | the gate |
| `factory/standards/design-principles.md` §Tests first, §Module boundaries, §No premature abstraction | rules the code is reviewed against |
| `projects/ebook-generator/plans/feature-02-order.md` §Phase table, §Risks rows 1, 7 | where this card sits; the sign-in stand-in |
| `projects/ebook-generator/specs/features/feature-02-order.md` §Acceptance criteria (AC1, AC2, AC6, AC7), §States and edge cases | the behaviour |
| `projects/ebook-generator/architecture/module-map.md` §Modules (rows `ui-kit`, `languages`, `accounts`, `orders`, `app`), §Choices this map makes (A1, A2), §Rules every module keeps | boundaries |
| `projects/ebook-generator/adr/0002-hosting-and-jobs.md` §Decision (item 1, the web process) | how the app runs locally |
| `projects/ebook-generator/adr/0007-sign-in.md` §Decision (item 5, the boundary) | `session` stays the interface the real sign-in keeps |
| `projects/ebook-generator/design/app/direction-2/a07-order-form.html` (`#s-empty`, `#s-shape`, `#s-extras`, `#s-progress`) | the screen, phone view included |
| `projects/ebook-generator/design/app/direction-2/a01-public-home.html` (`#s-recov`) | the sign-in prompt |
| `projects/ebook-generator/design/app/direction-2/tokens.md` | the tokens `ui-kit` turns into components |
| `projects/ebook-generator/specs/features/known-issues-f02.md` INDEX only | every entry is accounted in the plan; nothing more to act on |

Known-issues lists by `review-loop.md` §Finding every list for this card's modules (2026-12-29): no section is tagged
`ui-kit`, `languages`, `accounts`, `orders` or `app`.

## Out of scope

- Real sign-in (email link, Google), the sign-in screens and app-language choice → feature 01's plan (`p5-07`).
- Uploads, the preset image style → feature 06's plan; plan Risk 7.
- Saving the draft, required fields, page ranges → `p6-f02-08`; the topic check → `p6-f02-02`, `p6-f02-05`.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high` (app code, not payment). Author: `implementer`, Sonnet 5.5 at
  `medium` (HANDOFF §Decisions 2026-12-27, 2026-12-28).
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: written by `p5-01-plan-f02-order` (plan `plans/feature-02-order.md`). Not claimed.
