---
id: p5-04-plan-f05-book-types.f1-off-sale-card-payment-depth
title: "Grade card p6-f05-11 as payment code, and keep the payment-confirmed path free of the for-sale check"
phase: 5
agent: planner
status: review
modules: [projects/ebook-generator/specs/features/feature-05-book-types.md, projects/ebook-generator/plans/feature-05-book-types.md, projects/ebook-generator/board/todo/p6-f05-11-case-and-picture-off-sale.md]
depends_on: []
repo: knowledge-repo
severity: High
parent: p5-04-plan-f05-book-types
depth: 1
source: review of p5-04-plan-f05-book-types round 2, 2026-12-29
created: 2026-12-29
claimed_by: s-Prashants-MacBook-Pro-b497c1a2
claimed_at: 2026-12-29T08:22:47+0530
branch: 
review_round: 1
review_lines: 1
---

# p5-04-plan-f05-book-types.f1-off-sale-card-payment-depth — fix surviving finding: off-sale-card-payment-depth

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

Paste the reviewer's row and its concrete failure from `p5-04-plan-f05-book-types`'s round-2 verdict,
**unedited**. Rewriting it is how a finding becomes a different, easier problem.

> | 1 | High | board/todo/p6-f05-11-case-and-picture-off-sale.md §Review ("`reviewer-code`, Opus 5.5 at `high` … `implementer`, Sonnet 5.5 at `medium`"); plans/feature-05-book-types.md:36 (row 11: "implementer (medium) \| high"); card p5-04 AC5 | Card 11 is payment code, but it is graded as ordinary app code. It adds a refusal to the payment-start route behind `p6-f02-11` and refuses a held quote whose type has gone off sale. AC3 also tells it what `orders`' `PaymentConfirmed` path must do ("never refused"). The board grades every card that decides whether, or in what currency, a payment is made as payment code: `p6-f02-07`, `-11`, `p6-f09-08` ("it sets what currency is charged") and `-10` are all Opus `xhigh` with Sonnet `high`. This card's own AC5 and HANDOFF §Decisions 2026-12-28 require the same. The card gives no reason for the lower grade. | A Sonnet-`medium` author adds a second for-sale check inside `orders`' `PaymentConfirmed` handler, a natural "belt and braces" step. A type turned off while a checkout is open then gives a captured payment with no accepted order and no refund, which breaks f09-11 AC5's "delivered, refunded or refund-owed" rule. That is the money-loss bug the `xhigh` rule exists to catch, and an Opus-`high` review is not what this plan's AC5 promised. |

## Reproduction

```sh
grep -n 'Reviewer agent' projects/ebook-generator/board/todo/p6-f05-11-case-and-picture-off-sale.md
grep -n '^| 1 | p6-f05-11' projects/ebook-generator/plans/feature-05-book-types.md
grep -n 'Reviewer agent' projects/ebook-generator/board/todo/p6-f02-11-pay-accepts-order.md
```

Observed 2026-12-29: card 11 reads `reviewer-code`, Opus 5.5 at `high`, author `implementer` Sonnet 5.5 at `medium`, and plan row 11 reads "implementer (medium) | high", while `p6-f02-11` reads Opus 5.5 at `xhigh` (payment code), Sonnet 5.5 at `high`. No criterion of card 11 forbids a for-sale check in `orders`' `PaymentConfirmed` path, and none tests a type switched off between payment start and capture.

## Acceptance criteria

- [ ] AC1 — Given the reproduction, when it is run, then card 11's §Review and plan row 11 read `reviewer-code`, Opus
      5.5 at `xhigh` (payment code), author `implementer`, Sonnet 5.5 at `high`, citing HANDOFF §Decisions 2026-12-28
      and its peers `p6-f02-07`, `-11`, `p6-f09-08`, `-10`.
- [ ] AC2 — Given card 11, then one criterion says `orders`' `PaymentConfirmed` path never reads `typeForSale`, so a
      captured payment always ends delivered, refunded or refund-owed (`p6-f09-11` AC5), with a test for a type switched
      off between payment start and capture; the card keeps 5 criteria or fewer.
- [ ] AC3 — The class: every other card of this plan is checked for deciding whether or in what currency a payment is
      made, or refunding; the result is recorded in the handoff log.
- [ ] AC4 — The regression check: the reproduction's greps, run on the parent's text, show the old grade; on this card's
      text, the new one; the exclusivity script, `any-tool.sh` and `known-issues-rule.sh` pass.

If the finding is disputed, AC1 becomes "determine whether the finding is real,
with evidence"; closing with "it was not, and here is why" is a valid outcome.

## Files to load

| Path | Why |
|---|---|
| `projects/ebook-generator/board/todo/p6-f05-11-case-and-picture-off-sale.md` | the defect |
| `projects/ebook-generator/plans/feature-05-book-types.md` §Phase table | row 11 |
| `projects/ebook-generator/board/HANDOFF.md` §Decisions (row 2026-12-28, Review depth by risk) | the rule |
| `projects/ebook-generator/board/todo/p6-f02-11-pay-accepts-order.md` §Acceptance criteria, §Review | a peer; the `PaymentConfirmed` path |
| `projects/ebook-generator/board/todo/p6-f09-11-pay-and-refund-e2e.md` §Acceptance criteria (AC5) | delivered, refunded or refund-owed |
| `projects/ebook-generator/specs/features/known-issues-f05.md` §p5-04-plan-f05-book-types round 2, findings 2-5 | the round's other findings (not fixed here) |
| `projects/ebook-generator/board/done/p5-04-plan-f05-book-types.md` | the parent's round-2 verdict |

## Out of scope

- The parent card's other scope — it passed and is closed. Round 2's Mediums 2-4 and Low 5 (in `known-issues-f05.md`).

## Pre-flight

- [x] Checked against `factory/agents/reviewer-plan.md`'s checklist on 2026-12-29, 1 item fixed (the payment-rule test
  placed in AC3, so card 11 keeps 5 criteria).

| Finding | Reproduced? | Change | Verified by |
|---|---|---|---|
| 1 (High): card 11 graded as ordinary app code | Yes: the reproduction's greps showed `reviewer-code` Opus 5.5 `high`, author Sonnet 5.5 `medium`, plan row 11 "implementer (medium) \| high", against `p6-f02-11`'s `xhigh` / `high` | Card 11 §Review: `reviewer-code`, Opus 5.5 `xhigh` (payment code), author `implementer`, Sonnet 5.5 `high`, citing HANDOFF §Decisions 2026-12-28 and `p6-f02-07`, `-11`, `p6-f09-08`, `-10`; plan row 11 "implementer (high) \| xhigh". AC3 gains the rule: `orders`' `PaymentConfirmed` path never reads `typeForSale`, so a captured payment ends delivered, refunded or refund-owed (`p6-f09-11` AC5), with a test for a type turned off between payment start and capture. Card 11 loads `p6-f09-11` AC5 | `board/todo/p6-f05-11-case-and-picture-off-sale.md:55-60` (AC3), :106 (§Review), Files to load; `plans/feature-05-book-types.md:36` |

| AC | Evidence | Met? |
|---|---|---|
| AC1 | the reproduction's greps now show `xhigh` / Sonnet `high` on card 11 and plan row 11 | yes |
| AC2 | card 11 AC3 (the rule and its test); `grep -c '^- \[ \] AC'` on card 11 gives 5 | yes |
| AC3 | the class, checked over the plan's other cards: 01-09 touch no `billing`, `orders` payment path or refund; 10 is a test suite that reads an order's refund (f02-15's code) and decides none. Card 11 is the only payment card | yes |
| AC4 | on the parent's text (`git show 9964b549:projects/ebook-generator/board/todo/p6-f05-11-case-and-picture-off-sale.md`) the greps show `high` / `medium`; on this card's, `xhigh` / `high`. The exclusivity script over all 109 open cards (parent and child paths shared) finds 0 pairs among app cards, no cycle and no missing dependency; 9 pairs among factory and planning cards. `any-tool.sh` exit 0; `known-issues-rule.sh` exit 0 | yes |

Suite walk for card 11, both directions. Forward: the new test needs `p6-f02-11`'s `PaymentConfirmed` path and
`p6-f02-07`'s fake provider, both upstream of `p6-f04-12`, and no later card's code. Backward: nothing else changes.
The rule forbids adding a check to the confirmed path, so `p6-f02-04`'s and `p6-f02-11`'s groups stay as they are.

## Review

- Reviewer agent: `reviewer-plan`, Opus 5.5 at `high` (a plan is paper: HANDOFF §Decisions 2026-12-28). Author: `planner`, Opus 5.5 at `high`.
- Round 1: pending — **not** a reviewer who graded either round of `p5-04-plan-f05-book-types`
- Round 2: pending — fresh

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-b497c1a2: created by split.sh from p5-04-plan-f05-book-types round 2 (depth 1).
- 2026-12-29 s-Prashants-MacBook-Pro-b497c1a2: claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-b497c1a2: claimed and fixed: card 11 regraded to payment code, AC3's confirmed-path rule and its test, plan row 11. Edited `p6-f05-11` (declared in `modules`). Not reviewed by its author. Next: `reviewer-plan`, Opus 5.5 `high`, a reviewer who graded neither round of the parent.
- 2026-12-29 s-Prashants-MacBook-Pro-b497c1a2: released to review/ (round 1). High fixed: card 11 regraded to payment code, confirmed-path rule and test
