---
id: p0f-67-faster-card-cycle.f1-money-words
title: "A money word (price, quote, paying, unpaid, buy, credits...) or the orders and new-order modules always give a full review"
phase: 0
agent: implementer
status: in-progress
modules: [factory/scripts/pre-review.sh, factory/scripts/tests/pre-review.sh, factory/standards/review-loop.md, factory/agents/reviewer-code.md]
depends_on: []
repo: knowledge-repo
severity: High
parent: p0f-67-faster-card-cycle
depth: 1
source: review of p0f-67-faster-card-cycle round 2, 2026-12-30
created: 2026-12-30
claimed_by: s-Prashants-MacBook-Pro-b97dc851
claimed_at: 2026-12-31T00:01:38+0530
branch: 
---

# p0f-67-faster-card-cycle.f1-money-words — fix surviving finding: money-words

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

Paste the reviewer's row and its concrete failure from `p0f-67-faster-card-cycle`'s round-2 verdict,
**unedited**. Rewriting it is how a finding becomes a different, easier problem.

Finding 1 of round 2 (High), source: review of `p0f-67-faster-card-cycle` round 2:

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | factory/scripts/pre-review.sh:241 (`XHIGH_RE`) | Round 1 High 1 is not fully fixed: a risky card can still come out light. The money words match `pay`, `pays` and `paid`, but not `paying`. They also miss this project's own money words `price`, `quote`, `unpaid`, `buy` and `credits`. Meanwhile `src/modules/orders` holds "quote, pay, refund" (module-map.md:173), plus the local-mode guard that stops a book being made unpaid (`orders.ts:256-257`), and orders is not an always-full module. | The real todo card `p6-f02-09-price-shown-and-held` sets the price the user is charged. Its title is "See the order's per-book price before paying, held while the order is unchanged", with modules `src/app/new`, `languages/catalogue/f02` and `src/modules/orders`. I ran the real `pre-review.sh` on a scratch app clone with a 5-line change to `orders.ts` and `new/actions.ts`. It printed `REVIEW light (effort medium): ... no payment, deletion, auth, admin, secret or migration word or module`. AC4 says a payment path is reviewed full at `xhigh`. A medium-effort light review of the held price is exactly the case AC4 rules out. `p6-f02-10` ("before paying") is light too. |

Direction: owner-delegated 2026-12-30: recommended option (the coordinator's split instruction).

## Reproduction

```sh
# a card shaped like p6-f02-09-price-shown-and-held, on a scratch app clone:
#   title: See the order's per-book price before paying, held while the order is unchanged
#   modules: [src/app/new, languages/catalogue/f02, src/modules/orders]
# a 5-line change to src/modules/orders/orders.ts and src/app/new/actions.ts, then:
factory/scripts/pre-review.sh <that card> <scratch clone>
```

Observed 2026-12-30: `REVIEW light (effort medium): ... no payment, deletion, auth, admin, secret or migration word or module`; `p6-f02-10` ("before paying") is light too.

## Acceptance criteria

- [ ] AC1 — The reviewer's `p6-f02-09` case (its title, its three modules, a small change to `orders.ts` and
      `new/actions.ts`) prints `REVIEW full (effort xhigh)`; so does a `p6-f02-10`-shaped title ("before paying").
- [ ] AC2 — The money words also match price, quote, paying, unpaid, buy, credit/credits, charge, amount, rupee and `₹`,
      with their stems (prices, priced, pricing, quoted, quoting, buying, bought, charged, charges, amounts, rupees), in
      a changed path, a module or the title; a self-test names each.
- [ ] AC3 — The always-full module list adds `src/modules/orders` and `src/app/new`: a one-line change there, with a
      title of no listed word, prints `REVIEW full`.
- [ ] AC4 — The class: the card states how it searched the module map and the app (`src/modules`, `src/app`) for other
      modules that hold money or deletion, and what it found; any it finds join the list, or the card says why not.
      At least two titles near the words that are not about money stay light, as self-tests.
- [ ] AC5 — `review-loop.md` §Review depth and `reviewer-code.md` §Review depth name the list as it now is; both stay at
      most 300 lines with an exact INDEX; every file in `factory/scripts/tests/` exits 0 under /bin/bash 3.2.

If the finding is disputed, AC1 becomes "determine whether the finding is real,
with evidence"; closing with "it was not, and here is why" is a valid outcome.

## Files to load

| Path | Why |
|---|---|
| `factory/scripts/pre-review.sh` §The review tier (XHIGH_RE, FULL_MODULES_RE) | the defect |
| `factory/scripts/tests/pre-review.sh` §p0f-67 AC4 | the tier tests |
| `projects/ebook-generator/board/todo/p6-f02-09-price-shown-and-held.md` (header only) | the reviewer's case |
| `projects/ebook-generator/architecture/module-map.md` (the orders row) | what orders holds |
| `projects/ebook-generator/board/done/p0f-67-faster-card-cycle.md` | the parent's round-2 verdict |

## Out of scope

- The parent card's other scope — it passed and is closed.
- Medium 3 and Medium 4 of the same round: `p0f-67-faster-card-cycle.m5-merge-card-suite-ci`, `p0f-67-faster-card-cycle.m6-reach-through-source`.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist (two kinds: name both) on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`
- Round 1: pending — **not** a reviewer who graded either round of `p0f-67-faster-card-cycle`
- Round 2: pending — fresh

## Handoff log

- 2026-12-30 s-Prashants-MacBook-Pro-b97dc851: created by split.sh from p0f-67-faster-card-cycle round 2 (depth 1).
- 2026-12-31 s-Prashants-MacBook-Pro-b97dc851: claimed.
