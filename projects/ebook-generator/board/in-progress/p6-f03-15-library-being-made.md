---
id: p6-f03-15-library-being-made
title: "See a book being made in My Library"
phase: 6
agent: implementer
reviewer: reviewer-code
status: in-progress
modules: [ebook-app/src/app/library, ebook-app/src/modules/library, ebook-app/src/modules/orders, ebook-app/src/modules/languages/catalogue/f03, ebook-app/src/modules/ui-kit, ebook-app/test/library-being-made.test.ts, ebook-app/test/orders-draft.test.ts, ebook-app/test/orders-form.test.ts, ebook-app/test/order-form-app.test.ts, ebook-app/test/languages.test.ts, ebook-app/test/ui-kit.test.ts, ebook-app/test/helpers/explore.ts, ebook-app/test/helpers/rendered.ts, ebook-app/test/rendered-words.test.ts]
depends_on: [p6-f05-04-lay-out-case-book.f1-case-table-shape.f1-label-order-on-page, p6-languages-catalogue-per-feature]
milestone: B
repo: ebook-app
claimed_by: s-Prashants-MacBook-Pro-f3ccb5d7
claimed_at: 2026-12-31T09:30:05+0530
branch: card/p6-f03-15-library-being-made
created: 2026-12-29
---

# p6-f03-15-library-being-made — See a book being made in My Library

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

My Library (A11) lists the user's books: one being made links to its order's page; a made one shows its title as ready. That an order which ends unmade leaves no book there is `p6-f02-15`'s (C): in its `db.tx` that marks the order failed, `orders` calls `library.dropUnmade(bookId)` (`p6-f03-02`, done; plan Risk 9). Until C, a B order that ends unmade still shows here as being made, linking to its order's page (`plans/milestones.md` §B).

## Why these dependencies

`p6-f05-04-lay-out-case-book` stays upstream as a direct edge, as it was through `p6-f05-07` (this text names it, so the re-module pass keeps it: README §Rules, reliance); through it `p6-f02-17` (A, done), the card before this one on `orders` and `ui-kit`. `p6-f05-07` no longer comes first (README §Edge list, ADR 0013): it was here only as the card before this one on `languages`, and B's type cards now hold `catalogue/f05`, this card `catalogue/f03`. `library` was last edited by `p6-f03-02`. B's library cards and then C's chain (from `p6-f02-09`) follow this card (`p5-reorder-milestones-b-to-e` round 2: B before C before D before E). No criterion needs a C card: the drop on a failed order, which needs `p6-f02-15`'s handler, is `p6-f02-15` AC2 (`p5-reorder-milestones-b-to-e.f1-f03-15-waits-on-failed-order`).

Re-moduled 2026-12-30 by `p5-a22-remodule-screens` (ADR 0011, ADR 0013): `src/app` is now `src/app/library`; `languages` is now `catalogue/f03`. Where a sentence above says `src/app` or `languages`, read these entries. The entry behind each edge it keeps, as it now stands: `p6-f05-04-lay-out-case-book` (no shared entry: the need above); `p6-languages-catalogue-per-feature` (it moves the words into the catalogue folders named here, ADR 0011 Follow-ups).

## Acceptance criteria

- [ ] AC1 — Given a signed-in user with a book being made and a made book, when they open My Library, then the first shows "being made" with a link to its order's page and the second its title, ready (feature-03 AC3; A11 `#s-progress`, `#s-success`).
- [ ] AC2 — Given a running order, when the user signs out and in again, then My Library still lists it as being made and its link shows the stage reached (AC3).
- AC3, AC4 — moved to `p6-f02-15` AC2 (C), which reaches this card: the drop of an ended order's unmade book in the refund `db.tx`, and that nothing else changes (2026-12-30, handoff log).
- [ ] AC5 — Given English or Hindi and a 360 px window, then the words come from `languages` and the phone view has no sideways scroll, as `p6-f02-01` AC5.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `factory/standards/definition-of-done.md` §Code — an implementation card | the gate |
| `factory/standards/design-principles.md` §Tests first, §Module boundaries, §Error handling | rules the code is reviewed against |
| `projects/ebook-generator/plans/feature-03-generation.md` §Risks row 9 | why an ended order's book goes, in `p6-f02-15` (C), not here |
| `projects/ebook-generator/specs/features/feature-03-generation.md` §Acceptance criteria (AC3) | the behaviour |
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
- Dropping an ended order's unmade book in the refund `db.tx`, and that nothing else changes → `p6-f02-15` AC2 (C).

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high` (no longer on the refund path: the drop in the refund transaction is `p6-f02-15` AC2). Author: `implementer`, Sonnet 5.5 at `high`.
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: written by `p5-02-plan-f03-generation` (plan `plans/feature-03-generation.md`). Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: `p5-02-plan-f03-generation.f2-fence-decides-outcome`: AC3: `has-version` alerts the owner and never rolls the refund back (plan Risk 3).
- 2026-12-29 p5-10-pre-build-coordinator-edits: AC3 "the book is gone from My Library" → "My Library holds no book, version or file from it", the order may still be listed as refunded, feature-08 AC4 (known-issues-f08 §4 finding 4; `p5-06` handoff log, coordinator item; f08 plan Risk 6). No other criterion changed.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: coordinator edit 2026-12-29 (p5-11 round 1, High 2): Files to load names this upstream card in `board/done/`, not `board/todo/` (`p6-f02-15`; each is upstream, so it is in `done/` when this card can be claimed). No criterion changed.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3 (planner, `p5-speedup-milestones` AC1): `ebook-app/test` in `modules:` replaced by the exact test files this card creates or edits, so cards on other test files can run beside it (`claim.sh` compares exact strings). The new test file is named `ebook-app/test/library-being-made.test.ts`. The shared helpers `test/helpers/conditionals.ts`, `explore.ts`, `rendered.ts` and `test/rendered-words.test.ts` stay named (the coordinator's note above: `KNOWN` and the drive); the module's existing test files are named because this card already holds that module. A test file or helper not in `modules:` is an undeclared module: claim-protocol §Module exclusivity. No criterion changed.
- 2026-12-30 s-Prashants-MacBook-Pro-312bee73 (planner, `p5-reorder-milestones-b-to-e`): depends_on `p6-f03-14` (C) → `p6-f05-07` (B's last card before it on `languages`, `src/app`, `orders`); `p6-f03-14` now follows this card. Why rewritten; no criterion changed.
- 2026-12-30 s-Prashants-MacBook-Pro-312bee73 (planner, `p5-reorder-milestones-b-to-e` round 2): Why: C's cards now follow B's library (round 2); depends_on unchanged; no criterion changed.
- 2026-12-30 s-Prashants-MacBook-Pro-5f62ec3d (planner, `p5-reorder-milestones-b-to-e.f1-f03-15-waits-on-failed-order`; criterion change by coordinator decision, the fix card's AC1 (b), an exception to the parent's "no criteria change"): AC3 (the drop in `p6-f02-15`'s `db.tx`) and AC4 (nothing else changed by it) moved word for word to `p6-f02-15` AC2, which reaches this card; numbers kept, AC3 and AC4 left as a pointer. `library.dropUnmade` is `p6-f03-02`'s (done), so nothing of it is left here. Goal, title, Why, Files to load (the `p6-f02-15`, provider-calls and §Generation interface rows) and Out of scope follow; reviewer `xhigh` → `high` (off the refund path). depends_on unchanged.
- 2026-12-30 s-Prashants-MacBook-Pro-cf9b085a (planner, `p5-a22-remodule-screens` AC3, AC5, AC6; ADR 0011 and ADR 0013 accepted): modules: `src/app`, `languages` → `src/app/library`; `catalogue/f03`. depends_on: − `p6-f05-07-lay-out-picture-book`, + `p6-f05-04-lay-out-case-book` (README §Edge list, ADR 0013); + `p6-languages-catalogue-per-feature`. Why gains the entry behind each edge. No criterion changed.
- 2026-12-31 s-Prashants-MacBook-Pro-8ed7bbeb (implementer, `p6-f02-01-order-form.m2-gathered` AC5): the list of conditionals that draw words moved out of `test/helpers/conditionals.ts` into a list each module owns: `src/modules/<m>/conditionals.known.ts`, and for `src/app` one `src/app/<route>/conditionals.known.ts` in each route folder that has one (never at `src/app`'s root). A conditional this card adds goes in the list of the module or route folder it is in, which this card already holds. `ebook-app/test/helpers/conditionals.ts` is off `modules:`, and the coordinator's 2026-12-29 line (m1 round 2 finding 3) is removed, as that AC asks. `explore.ts`, `rendered.ts` and `rendered-words.test.ts` stay: the drive, the seeded orders and the sample addresses of a new route are still edited there. No criterion changed.
- 2026-12-31 s-Prashants-MacBook-Pro-f3ccb5d7: claimed.
