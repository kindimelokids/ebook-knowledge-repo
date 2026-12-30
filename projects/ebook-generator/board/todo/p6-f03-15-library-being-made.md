---
id: p6-f03-15-library-being-made
title: "See a book being made in My Library, and nothing left there from an order that ended"
phase: 6
agent: implementer
reviewer: reviewer-code
status: todo
modules: [ebook-app/src/app, ebook-app/src/modules/library, ebook-app/src/modules/orders, ebook-app/src/modules/languages, ebook-app/src/modules/ui-kit, ebook-app/test/library-being-made.test.ts, ebook-app/test/orders-draft.test.ts, ebook-app/test/orders-form.test.ts, ebook-app/test/order-form-app.test.ts, ebook-app/test/languages.test.ts, ebook-app/test/ui-kit.test.ts, ebook-app/test/helpers/conditionals.ts, ebook-app/test/helpers/explore.ts, ebook-app/test/helpers/rendered.ts, ebook-app/test/rendered-words.test.ts]
depends_on: [p6-f05-07-lay-out-picture-book]
milestone: B
repo: ebook-app
claimed_by:
claimed_at:
branch:
created: 2026-12-29
---

# p6-f03-15-library-being-made — See a book being made in My Library; nothing left from an ended order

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

My Library (A11) lists the user's books: one being made links to its order's page; a made one shows its title as ready. An order that ends unmade leaves no book there: in `p6-f02-15`'s `db.tx` that marks it failed, `orders` calls `library.dropUnmade(bookId)`, which removes a book with no version (plan Risk 9). It edits the refund handler's transaction, so it is reviewed as refund-path code.

## Why these dependencies

`p6-f05-07-lay-out-picture-book` is the card before this one on `languages`, and through `p6-f05-04` → `p6-f02-17` (A) on `src/app`, `orders` and `ui-kit`. `library` was last edited by `p6-f03-02`. B's library cards and then C's chain (from `p6-f02-09`) follow this card (`p5-reorder-milestones-b-to-e` round 2: B before C before D before E).

## Acceptance criteria

- [ ] AC1 — Given a signed-in user with a book being made and a made book, when they open My Library, then the first shows "being made" with a link to its order's page and the second its title, ready (feature-03 AC3; A11 `#s-progress`, `#s-success`).
- [ ] AC2 — Given a running order, when the user signs out and in again, then My Library still lists it as being made and its link shows the stage reached (AC3).
- [ ] AC3 — Given its own job's `JobEnded`, when `p6-f02-15`'s handler marks the order failed, then in that same `db.tx` `orders` calls `library.dropUnmade(bookId)` and My Library holds no book, version or file from it (the order itself may still be listed, marked "refunded": feature-08 AC4); a redelivered `JobEnded` does nothing; an answer of `has-version` (which plan Risk 3 makes impossible for an ended job) alerts the owner and never rolls the refund back, and no provider call joins the transaction (feature-03 AC16; provider-calls.md §The rule).
- [ ] AC4 — Given an order that ended, then nothing that existed before it, another book or version included, is changed or removed (AC16).
- [ ] AC5 — Given English or Hindi and a 360 px window, then the words come from `languages` and the phone view has no sideways scroll, as `p6-f02-01` AC5.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `factory/standards/definition-of-done.md` §Code — an implementation card | the gate |
| `factory/standards/design-principles.md` §Tests first, §Module boundaries, §Error handling | rules the code is reviewed against |
| `projects/ebook-generator/plans/feature-03-generation.md` §Generation interface (`dropUnmade`), §Risks rows 3, 9 | the call and why |
| `projects/ebook-generator/specs/features/feature-03-generation.md` §Acceptance criteria (AC3, AC16) | the behaviour |
| `projects/ebook-generator/board/done/p6-f02-15-failed-order-refund.md` §Acceptance criteria | the handler this card extends |
| `projects/ebook-generator/architecture/provider-calls.md` §The rule | no provider call in the transaction |
| `projects/ebook-generator/design/app/direction-2/a11-my-library.html` | A11: being made, success |
| `projects/ebook-generator/design/app/direction-2/tokens.md` | the only values a screen uses |
| `projects/ebook-generator/architecture/module-map.md` §Modules (rows `library`, `orders`), §Rules every module keeps (2, 9) | interfaces |
| `projects/ebook-generator/specs/features/known-issues-f03.md` INDEX only | every entry is accounted in the plan |
| `projects/ebook-generator/specs/features/known-issues-f02.md` whole | by the rule (its header names `order`, so `orders`); accounted in the plan |
| `projects/ebook-generator/specs/features/known-issues-f08.md` whole | by the rule (its header names `library`); accounted in the plan |
| `projects/ebook-generator/specs/features/known-issues-f12.md` whole | by the rule (its header names `languages`); accounted in the plan |

Known-issues lists by the rule for `library`, `orders`, `languages`, `ui-kit`, `app` (re-run 2026-12-29): the three above, whole.

## Out of scope

- The book page, versions list, downloads, file remake, deleting a book → `p5-06`. The credit balance on the screen → feature 09.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `xhigh` (refund path: it joins the failed order's refund transaction). Author: `implementer`, Sonnet 5.5 at `high`.
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: written by `p5-02-plan-f03-generation` (plan `plans/feature-03-generation.md`). Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: `p5-02-plan-f03-generation.f2-fence-decides-outcome`: AC3: `has-version` alerts the owner and never rolls the refund back (plan Risk 3).
- 2026-12-29 p5-10-pre-build-coordinator-edits: AC3 "the book is gone from My Library" → "My Library holds no book, version or file from it", the order may still be listed as refunded, feature-08 AC4 (known-issues-f08 §4 finding 4; `p5-06` handoff log, coordinator item; f08 plan Risk 6). No other criterion changed.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: coordinator edit 2026-12-29 (p5-11 round 1, High 2): Files to load names this upstream card in `board/done/`, not `board/todo/` (`p6-f02-15`; each is upstream, so it is in `done/` when this card can be claimed). No criterion changed.
- 2026-12-29 coordinator edit 2026-12-29 (m1 round 2 finding 3): `ebook-app/test` appended to `modules:`. A card that adds a conditional that draws words must add it to `KNOWN` in `ebook-app/test/helpers/conditionals.ts` (and sometimes extend `test/helpers/explore.ts`), or the suite stays red. This serialises it with the other screen cards until `p6-f02-01-order-form.m2-gathered` moves `KNOWN` into the modules; that card removes this entry.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3 (planner, `p5-speedup-milestones` AC1): `ebook-app/test` in `modules:` replaced by the exact test files this card creates or edits, so cards on other test files can run beside it (`claim.sh` compares exact strings). The new test file is named `ebook-app/test/library-being-made.test.ts`. The shared helpers `test/helpers/conditionals.ts`, `explore.ts`, `rendered.ts` and `test/rendered-words.test.ts` stay named (the coordinator's note above: `KNOWN` and the drive); the module's existing test files are named because this card already holds that module. A test file or helper not in `modules:` is an undeclared module: claim-protocol §Module exclusivity. No criterion changed.
- 2026-12-30 s-Prashants-MacBook-Pro-312bee73 (planner, `p5-reorder-milestones-b-to-e`): depends_on `p6-f03-14` (C) → `p6-f05-07` (B's last card before it on `languages`, `src/app`, `orders`); `p6-f03-14` now follows this card. Why rewritten; no criterion changed.
- 2026-12-30 s-Prashants-MacBook-Pro-312bee73 (planner, `p5-reorder-milestones-b-to-e` round 2): Why: C's cards now follow B's library (round 2); depends_on unchanged; no criterion changed.
