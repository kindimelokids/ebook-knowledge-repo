---
id: p0f-67-faster-card-cycle.f1-money-words
title: "A money word (price, quote, paying, unpaid, buy, credits...) or the orders and new-order modules always give a full review"
phase: 0
agent: implementer
status: review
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
review_round: 1
review_lines: 1
---

# p0f-67-faster-card-cycle.f1-money-words — fix surviving finding: money-words

## INDEX
1. [The finding, verbatim](#the-finding-verbatim) — the contract
2. [Reproduction](#reproduction)
3. [Acceptance criteria](#acceptance-criteria)
4. [The class search](#the-class-search) — AC4: which modules hold money or deletion, and how they were found
5. [Files to load](#files-to-load)
6. [Out of scope](#out-of-scope)
7. [Pre-flight](#pre-flight)
8. [Review](#review)
9. [Handoff log](#handoff-log)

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

- [x] AC1 — The reviewer's `p6-f02-09` case (its title, its three modules, a small change to `orders.ts` and
      `new/actions.ts`) prints `REVIEW full (effort xhigh)`; so does a `p6-f02-10`-shaped title ("before paying").
- [x] AC2 — The money words also match price, quote, paying, unpaid, buy, credit/credits, charge, amount, rupee and `₹`,
      with their stems (prices, priced, pricing, quoted, quoting, buying, bought, charged, charges, amounts, rupees), in
      a changed path, a module or the title; a self-test names each.
- [x] AC3 — The always-full module list adds `src/modules/orders` and `src/app/new`: a one-line change there, with a
      title of no listed word, prints `REVIEW full`.
- [x] AC4 — The class: the card states how it searched the module map and the app (`src/modules`, `src/app`) for other
      modules that hold money or deletion, and what it found; any it finds join the list, or the card says why not.
      At least two titles near the words that are not about money stay light, as self-tests.
- [x] AC5 — `review-loop.md` §Review depth and `reviewer-code.md` §Review depth name the list as it now is; both stay at
      most 300 lines with an exact INDEX; every file in `factory/scripts/tests/` exits 0 under /bin/bash 3.2.

If the finding is disputed, AC1 becomes "determine whether the finding is real,
with evidence"; closing with "it was not, and here is why" is a valid outcome.

## The class search

AC4, 2026-12-31, on ebook-app `master` (`ed5970b`) read-only and `architecture/module-map.md`:

1. The module map's module table and §Core-first slice, read row by row for money (price, quote, pay, refund,
   credits, paid) and deletion (delete, erase, refund of a removed book).
2. In the app, `grep -rnoiE '\b(price|quote|pay|paid|unpaid|refund|charge|credit|rupee|delete|erase|purge)[a-z]*\b'`
   over every directory of `src/modules` and `src/app`, counted per file and word, then each hit read in place.

Found, and now in `XHIGH_MODULES_RE` (full at `xhigh`, whatever the words):

| Module | Why |
|---|---|
| `src/modules/orders` | the finding: quote, pay, deadlines, refund (map); the local-mode guard against an unpaid book (`orders.ts:256-262`) |
| `src/app/new` | the order form's server actions: "Make my book" in local mode, the path that makes a book with no price and no payment (`actions.ts:34`) |
| `src/app/orders` | the order's page: no money word today, but `p6-f02-15-failed-order-refund` (todo) shows the refund there |
| `src/modules/catalog` | per-book prices in ₹ and $, `quote`/`quoteById` (the price charged), and `eraseUser` |
| `src/modules/ledger`, `edits`, `fixes` | not built yet; the map: credits and spends; paid rewrite and check; the refund of a failed fix |
| `src/modules/account-closure` | not built yet; deletes an account (map) |
| `src/modules/library`, `blob-store` | book deletion (`library.ts:157-165`), file deletion: were full at `high`, now `xhigh` as deletion |

Found, and not added, with why:

- `src/modules/billing`, `metering` and any `payments` path were already `xhigh` by their words; `admin`,
  `accounts`, `auth` and `src/app/api` stay full at `high` (access, not money or deletion of their own).
- `src/modules/generation` has one deletion, `eraseUser` (`index.ts:81-89`), whose only caller is
  `account-closure` (module map, rule above the core-first slice); a change to it comes with a deletion card,
  whose title or `account-closure` module is already `xhigh`. The rest of the module is order jobs.
  Making the busiest module always full would make most build cards full for one function.
- `src/modules/jobs` deletes only finished queue rows (pg-boss retention), no user data; `ai-text`, `images`
  and `src/app/local-ai.ts` hold the provider's price per token, a cost, not what a user pays; `metering`
  holds that cost and is already `xhigh`. `src/app/composition.ts` seeds planning prices in local mode only.
- `src/modules/languages/catalogue/*` holds the words "price" and "charged" as screen text; a change there
  is light unless its path, module or title holds a money word (a self-test: the catalogue is not `catalog`).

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

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist (two kinds: factory script, and the implementation
      items that apply: tests before the change, only declared modules) on 2026-12-31, 1 item fixed (the card's class
      table named an `actions.ts` payment start that is not there; reworded to the local-mode no-payment path).
- Tests first: `a07a0c43` (self-tests only) before `eaae8e27` (the script and the two documents).
  Red, at `a07a0c43` with the old script: `/bin/bash factory/scripts/tests/pre-review.sh` → 234 ok, **86 failure(s)**, every
  one a new `f1` check (AC1 2, AC2 72: 24 words in a title, a module and a path; AC3/AC4 12). The AC5 document checks, run by hand on the documents at `a07a0c43`, print `missing: orders` and exit 1.
  Green, at `eaae8e27`: 320 ok, **0 failure(s)**, exit 0.
- AC1 on the real cards, a scratch clone of ebook-app `master` with a 6-line change to `src/modules/orders/orders.ts` and
  `src/app/new/actions.ts`: `pre-review.sh p6-f02-09-price-shown-and-held` → `REVIEW full (effort xhigh): money or
  deletion: test/orders-price.test.ts`; `p6-f02-10-sensitive-tick-or-confirm` → `REVIEW full (effort xhigh): money or deletion:
  the title`. The old script on the same clone: `REVIEW light (effort medium)` for both.
- A fix found while testing: git printed a path holding `₹` quoted (`"src/mod/\342\202\271-x.ts"`), so no word in it
  could match; `g()` now runs git with `core.quotepath=off` (the `'₹' in a changed path` check).
- AC5: `review-loop.md` 300 lines, `reviewer-code.md` 175, headings unchanged so both INDEXes stay exact.
  Every file in `factory/scripts/tests/` under `/bin/bash` 3.2 at `eaae8e27`, exit 0 each: any-tool, board-scripts (0 failures),
  chain (0), dry-run (0 unexpected), fold-scope (0), gate-records, known-issues-rule, merge-card (0), pending-rule,
  pre-review (320 ok, 0 failures), session-identity (0), worktree-base (0).

## Review

- Reviewer agent: `reviewer-code`
- Round 1: pending — **not** a reviewer who graded either round of `p0f-67-faster-card-cycle`
- Round 2: pending — fresh

## Handoff log

- 2026-12-30 s-Prashants-MacBook-Pro-b97dc851: created by split.sh from p0f-67-faster-card-cycle round 2 (depth 1).
- 2026-12-31 s-Prashants-MacBook-Pro-b97dc851: claimed.
- 2026-12-31 s-Prashants-MacBook-Pro-b97dc851: self-tests first (`a07a0c43`, 86 red), then the money words, `XHIGH_MODULES_RE` and the two documents (`eaae8e27`, 320 green); class search recorded; to review.
- 2026-12-31 s-Prashants-MacBook-Pro-b97dc851: released to review/ (round 1). money words and money/deletion modules give full xhigh; 320 self-tests green
