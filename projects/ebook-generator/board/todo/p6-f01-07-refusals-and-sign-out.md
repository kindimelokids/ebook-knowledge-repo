---
id: p6-f01-07-refusals-and-sign-out
title: "See why a link, a Google sign-in or a request was refused, with a way on; sign out"
phase: 6
agent: implementer
reviewer: reviewer-code
status: todo
modules: [ebook-app/src/app/sign-in, ebook-app/src/app/account, ebook-app/src/app/api/auth, ebook-app/src/modules/accounts, ebook-app/src/modules/languages/catalogue/f01, ebook-app/src/modules/ui-kit, ebook-app/test/accounts-refusals-sign-out.test.ts, ebook-app/test/accounts.test.ts, ebook-app/test/languages.test.ts, ebook-app/test/ui-kit.test.ts, ebook-app/test/helpers/explore.ts, ebook-app/test/helpers/rendered.ts, ebook-app/test/rendered-words.test.ts]
depends_on: [p6-f01-06-sign-in-screens, p6-languages-catalogue-per-feature]
milestone: C
repo: ebook-app
claimed_by:
claimed_at:
branch:
created: 2026-12-29
---

# p6-f01-07-refusals-and-sign-out — See why a link, a Google sign-in or a request was refused, with a way on; sign out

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

Every way sign-in can fail ends on the sign-in screen's recovery state (A03 `#s-recov`) with the reason and a way on: an
expired or used link offers a new one to the same address, an unknown one asks for the address; a cancelled Google sign-in leaves the visitor signed out with every
method offered; a limit or a failed bot check says when to try again. A signed-in user can sign out (A05 `#s-success`).

## Why these dependencies

`p6-f01-06-sign-in-screens` makes the screens and the route this card adds states to, and holds `src/app`, `accounts`,
`languages` and `ui-kit` before it.

Re-moduled 2026-12-30 by `p5-a22-remodule-screens` (ADR 0011, ADR 0013): `src/app` is now `src/app/sign-in`, `src/app/account`, `src/app/api/auth`; `languages` is now `catalogue/f01`. Where a sentence above says `src/app` or `languages`, read these entries. The entry behind each edge it keeps, as it now stands: `p6-f01-06-sign-in-screens` (`accounts`, `languages/catalogue/f01`, `src/app/api/auth`, `src/app/sign-in`, `ui-kit` and 7 shared test files); `p6-languages-catalogue-per-feature` (it moves the words into the catalogue folders named here, ADR 0011 Follow-ups).

## Acceptance criteria

- [ ] AC1 — Given a link refused as `expired` or `used`, when it is opened, then A03 `#s-recov` shows that reason and a
  "send a new link" action that posts the redirect's `resend` reference (`{resendOf}`, `p6-f01-04` AC1, AC3), so a new
  link goes to the same address through the limits of `p6-f01-05` with no address on the screen or in the URL; given
  `invalid`, or a reference answered `resend-unknown`, the screen shows the reason and asks for the address instead
  (feature-01 AC13; plan Risk 16).
- [ ] AC2 — Given a visitor who cancels or fails the Google sign-in (the local fake answering a cancel), when they return,
  then they are on the sign-in screen, signed out, no account was made, and Google and the email link are both offered
  (feature-01 AC16).
- [ ] AC3 — Given a request refused by L2 or L3, or by the bot check, then the screen names the reason and, for a limit,
  the time left until `retryAt` in the screen's language; nothing is sent.
- [ ] AC4 — Given a signed-in user, when they sign out (A05 `#s-success`), then their database session is deleted, the
  next request is a visitor's, and their other sessions are untouched; signing in again reaches the same account.
- [ ] AC5 — Given English or Hindi and a 360 px window, then every word of these states comes from `languages` and the
  phone view has no sideways scroll, as `p6-f02-01` AC5; the full suite passes.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `factory/standards/definition-of-done.md` §Per-card-kind gates (**Code — an implementation card**) | the gate |
| `factory/standards/design-principles.md` §Tests first, §Error handling | rules the code is reviewed against |
| `projects/ebook-generator/plans/feature-01-accounts.md` §Accounts interface, §Risks row 16 | the refusal codes and the resend reference |
| `projects/ebook-generator/specs/features/feature-01-accounts.md` §Acceptance criteria (AC13, AC16), §States and edge cases | the behaviour |
| `projects/ebook-generator/design/app/direction-2/a03-sign-in.html` (`#s-recov`, `#s-phone`) | the recovery state |
| `projects/ebook-generator/design/app/direction-2/a05-account-settings.html` (`#s-success`) | sign out |
| `projects/ebook-generator/board/done/p6-f01-06-sign-in-screens.md` §Acceptance criteria | the screens this card extends |
| `projects/ebook-generator/specs/features/known-issues-f01.md` whole | by the rule (its header names `accounts`); every entry is accounted in the plan |
| `projects/ebook-generator/specs/features/known-issues-f12.md` whole | by the rule (its header names `languages`); accounted in the plan |
| `projects/ebook-generator/specs/features/known-issues-f02.md` §p5-01-plan-f02-order round 1, findings 4-7 (and its round 2 finding 1) | by the rule (tagged `accounts`, `ui-kit`, `languages`, `app`); accounted in the plan |
| `projects/ebook-generator/specs/features/known-issues-f03.md` §p5-02-plan-f03-generation round 1, findings 4-9 | by the rule (tagged `app`); accounted in the plan |

Known-issues lists by the rule for `app`, `accounts`, `languages`, `ui-kit` (re-run 2026-12-29): the four above.

## Out of scope

- Signing out everywhere at account deletion (feature-01 AC23) → the deletion plan (`accounts.eraseUser`).
- The rest of A05 (changing the app language) → feature 12 (`p5-08`).

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high`. Author: `implementer`, Sonnet 5.5 at `medium` (UI and app code;
  HANDOFF §Decisions 2026-12-27, 2026-12-28).
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-29c28627: written by `p5-07-plan-f01-accounts` (plan `plans/feature-01-accounts.md`). Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: coordinator edit 2026-12-29 (p5-11 round 1, High 2): Files to load names this upstream card in `board/done/`, not `board/todo/` (`p6-f01-06`; each is upstream, so it is in `done/` when this card can be claimed). No criterion changed.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3 (planner, `p5-speedup-milestones` AC1): `ebook-app/test` in `modules:` replaced by the exact test files this card creates or edits, so cards on other test files can run beside it (`claim.sh` compares exact strings). The new test file is named `ebook-app/test/accounts-refusals-sign-out.test.ts`. The shared helpers `test/helpers/conditionals.ts`, `explore.ts`, `rendered.ts` and `test/rendered-words.test.ts` stay named (the coordinator's note above: `KNOWN` and the drive); the module's existing test files are named because this card already holds that module. A test file or helper not in `modules:` is an undeclared module: claim-protocol §Module exclusivity. No criterion changed.
- 2026-12-30 s-Prashants-MacBook-Pro-cf9b085a (planner, `p5-a22-remodule-screens` AC3, AC5, AC6; ADR 0011 and ADR 0013 accepted): modules: `src/app`, `languages` → `src/app/sign-in`, `src/app/account`, `src/app/api/auth`; `catalogue/f01`. depends_on: + `p6-languages-catalogue-per-feature`. Why gains the entry behind each edge. No criterion changed.
- 2026-12-31 s-Prashants-MacBook-Pro-8ed7bbeb (implementer, `p6-f02-01-order-form.m2-gathered` AC5): the list of conditionals that draw words moved out of `test/helpers/conditionals.ts` into a list each module owns: `src/modules/<m>/conditionals.known.ts`, and for `src/app` one `src/app/<route>/conditionals.known.ts` in each route folder that has one (never at `src/app`'s root). A conditional this card adds goes in the list of the module or route folder it is in, which this card already holds. `ebook-app/test/helpers/conditionals.ts` is off `modules:`, and the coordinator's 2026-12-29 line (m1 round 2 finding 3) is removed, as that AC asks. `explore.ts`, `rendered.ts` and `rendered-words.test.ts` stay: the drive, the seeded orders and the sample addresses of a new route are still edited there. No criterion changed.
