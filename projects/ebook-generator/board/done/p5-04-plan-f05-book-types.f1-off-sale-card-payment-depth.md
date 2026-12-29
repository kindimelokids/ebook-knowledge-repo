---
id: p5-04-plan-f05-book-types.f1-off-sale-card-payment-depth
title: "Grade card p6-f05-11 as payment code, and keep the payment-confirmed path free of the for-sale check"
phase: 5
agent: planner
status: done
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
- Round 1: PASS, 2026-12-29 (a fresh `reviewer-plan`, Opus 5.5 at `high`, who graded neither round of `p5-04-plan-f05-book-types`)

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | projects/ebook-generator/plans/feature-05-book-types.md:27-29 ("`reviewer-code` at Opus 5.5 `high` (no payment, refund or deletion code here); authors Sonnet 5.5 `medium`, `high` for page fit (08, 09)") vs :36 (row 11 "implementer (high) \| xhigh (payment code …)") | The fix regraded row 11 but left the Phase-table preamble unchanged. That preamble still says the plan has no payment code and that authors run at Sonnet `medium`. The plan now contradicts itself on the exact point the High was about. | A coordinator or next planner reads the preamble as the plan's grading rule ("no payment … code here") and takes row 11's `xhigh` for a typo, or copies the preamble into a later plan. Card 11's own §Review (line 106) is correct and is what governs the claim, so the fix still holds. This will confuse the next session but breaks nothing. |
| 2 | Low | projects/ebook-generator/board/todo/p6-f05-11-case-and-picture-off-sale.md:58-59 ("… refund-owed (`p6-f09-11` AC5) …"), :85 (Files to load `board/todo/p6-f09-11-pay-and-refund-e2e.md`) | `p6-f09-11` is not in card 11's transitive depends_on (closure walked: 70 cards, f09-11 absent; it hangs off f09-10). It runs in parallel with card 11. AC3 cites it only as the source of the rule, and the test itself is defined without it. But the Files-to-load path pins `board/todo/`, while every other upstream card is cited at `board/done/`. This is the same class as known-issues-f05 §5 finding 4(a). | When card 11 is claimed, f09-11 may already be in `in-progress/`, `review/` or `done/`, and the path fails to resolve. An `xhigh` reviewer could also read "always ends delivered, refunded or refund-owed (f09-11 AC5)" as asking for f09-11's end-of-run count, which card 11 cannot run. That costs one round of dispute. It is not a money-loss path. |

Notes: High fixed: card 11 §Review reviewer-code Opus 5.5 xhigh (payment code), author Sonnet 5.5 high, matching f02-07/-11, f09-08/-10 and HANDOFF §Decisions 2026-12-28; plan row 11 matches. AC3's rule exact and testable (type off between billing.pay start and fake capture; acceptance happens once; also catches an indirect for-sale check e.g. in catalog.quote). 5 ACs, 112 lines. Forward walk: new test needs f02-11 and f02-07, both in closure. Backward walk: only tests/f05-on-sale changes; f05-10 turns types on via setTypeForSale; f05-04 depends on 11. Exclusivity over 110 open cards (parent/child shared): 0 app pairs, card 11 in none, no cycle, no missing dep; 14 factory/planning pairs (the only one with this card is p0f-55-lean-review.m1-gathered on the whole specs dir vs feature-05, pre-existing; fix commit cb7b6aa4 edited no spec). known-issues-rule.sh and any-tool.sh exit 0. known-issues-f05 §5 carried by card 11; the plan's Entry table has no §5 row (out of the fix card's scope, not graded). HEAD ca64ef8.
````

Closure: Passed. Findings 1-2 to `specs/features/known-issues-f05.md`.

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-b497c1a2: created by split.sh from p5-04-plan-f05-book-types round 2 (depth 1).
- 2026-12-29 s-Prashants-MacBook-Pro-b497c1a2: claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-b497c1a2: claimed and fixed: card 11 regraded to payment code, AC3's confirmed-path rule and its test, plan row 11. Edited `p6-f05-11` (declared in `modules`). Not reviewed by its author. Next: `reviewer-plan`, Opus 5.5 `high`, a reviewer who graded neither round of the parent.
- 2026-12-29 s-Prashants-MacBook-Pro-b497c1a2: released to review/ (round 1). High fixed: card 11 regraded to payment code, confirmed-path rule and test
- 2026-12-29 s-Prashants-MacBook-Pro-b497c1a2: released to done/. Passed: round 1 VERDICT: PASS
