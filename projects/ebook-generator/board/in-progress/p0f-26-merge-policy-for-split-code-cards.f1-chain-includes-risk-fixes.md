---
id: p0f-26-merge-policy-for-split-code-cards.f1-chain-includes-risk-fixes
title: List every chain card by parent:, including a risk- card's own fix cards
phase: 0
agent: spec-writer
status: in-progress
modules: [factory/standards/split-code-cards.md, factory/standards/review-loop.md, factory/agents/implementer.md]
depends_on: [p0f-61-claim-respects-open-chains]
repo: knowledge-repo
severity: High
parent: p0f-26-merge-policy-for-split-code-cards
depth: 1
source: review of p0f-26-merge-policy-for-split-code-cards round 2, 2026-12-29
created: 2026-12-29
claimed_by: s-Prashants-MacBook-Pro-94498ec3
claimed_at: 2026-12-29T11:40:37+0530
branch: 
---

# p0f-26-merge-policy-for-split-code-cards.f1-chain-includes-risk-fixes — fix surviving finding: chain-includes-risk-fixes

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

Paste the reviewer's row and its concrete failure from `p0f-26-merge-policy-for-split-code-cards`'s round-2 verdict,
**unedited**. Rewriting it is how a finding becomes a different, easier problem.

Round 2 verdict, row 1:

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | factory/standards/split-code-cards.md:30-40; factory/scripts/split.sh:36-38, :187-205 | The listing snippet does not match the chain's own definition ("every card whose `parent:` leads back to it", :29-30). It finds fix cards only by the `<root>.` prefix, and `risk-` cards only when `parent:` names a `<root>…` id. A `risk-` card has no `depth:` field, so when it FAILs round 2, `split.sh` takes it to depth 0 and the split path, and files `risk-001-z.f1-a` with `parent: risk-001-z`. Neither branch of the snippet finds that card, so the statement at :31 that every fix card "starts with `<root>.`" is false for these. H2's fix stops one level short. | `risk-001-z` (parent `c1.f1-x.f1-y`) FAILs round 2 with Criticals a and b, and `split.sh` files `risk-001-z.f1-a` and `risk-001-z.f2-b`. `f1-a` passes while `f2-b` is in todo/, so it is pushed and not merged. `f2-b`'s author lists the closed cards (`c1`, `c1.f1-x`, `c1.f1-x.f1-y`, `risk-001-z`), and `f1-a` is not among them. The tip loop prints `risk-001-z`, so `f2-b` branches without a's fix, and the base check prints nothing. `f2-b` passes last and rule 3 merges it alone. Main now holds `risk-001-z`'s change with Critical a, the exact outcome of round-1 H1/H2. The `risk-` card is the card most likely to fail, since three loops already failed on that problem. |

## Reproduction

On `factory/standards/split-code-cards.md` as of HEAD a17fab69, §The chain and its tip:
1. Board `done/`: `c1`, `c1.f1-x`, `c1.f1-x.f1-y`, `risk-001-z` (`parent: c1.f1-x.f1-y`),
   `risk-001-z.f1-a` (`parent: risk-001-z`); `todo/`: `risk-001-z.f2-b`.
2. Run the listing snippet with `<root>` = `c1`.
3. It prints `c1 c1.f1-x c1.f1-x.f1-y risk-001-z`: `risk-001-z.f1-a` is missing, so the tip loop
   prints `risk-001-z` and the base check passes a branch without a's fix.

Observed 2026-12-29 by the round 2 reviewer (hand trace), the steps above.

## Acceptance criteria

- [ ] AC1 — `split-code-cards.md` §The chain and its tip lists chain cards with `factory/scripts/chain.sh <card-id>`
      (from `p0f-61`), not a prose snippet; the reproduction's board run through it lists
      `risk-001-z.f1-a` as closed and `risk-001-z.f2-b` as open.
- [ ] AC2 — The definition of a chain says membership is by `parent:` alone (no id-prefix claim), and
      `.m<n>` follow-up cards are not members.
- [ ] AC3 — §Starting and §The base check use `chain.sh --tip` and `chain.sh --check-base`; no hand
      loop is left in the standard. Every other file that cites them agrees (search named).
- [ ] AC4 — The class: every other place in the factory that finds chain cards by id prefix is named
      and changed, or shown to be none.
- [ ] AC5 — The regression check: the reproduction, re-run on the changed text and `chain.sh`, no longer shows the defect, and is recorded in the Pre-flight.

If the finding is disputed, AC1 becomes "determine whether the finding is real,
with evidence"; closing with "it was not, and here is why" is a valid outcome.

## Files to load

| Path | Why |
|---|---|
| `factory/standards/split-code-cards.md` §The chain and its tip, §Starting a chain card, §The base check | the defect |
| `factory/scripts/chain.sh` (from `p0f-61`) | the script to call |
| `projects/ebook-generator/board/done/p0f-26-merge-policy-for-split-code-cards.md` | the parent's round-2 verdict |

## Out of scope

- The parent card's other scope — it passed and is closed.
- Writing `chain.sh` → `p0f-61-claim-respects-open-chains` (this card depends on it). Until it lands,
  the standard's interim text stands.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-spec.md`'s checklist (two kinds: name both) on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-spec`
- Round 1: pending — **not** a reviewer who graded either round of `p0f-26-merge-policy-for-split-code-cards`
- Round 2: pending — fresh

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: created by split.sh from p0f-26-merge-policy-for-split-code-cards round 2 (depth 1).
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: coordinator edit 2026-12-29 (p5-11 round 1, High 4): modules were `[]`; now `factory/standards/split-code-cards.md`, `factory/standards/review-loop.md`, `factory/agents/implementer.md`, because AC1-AC4 rewrite split-code-cards.md and every file citing its chain sections (grep for "base check", "chain and its tip", "Starting a chain card": review-loop.md, implementer.md; factory/INDEX.md only names the file). No criterion changed.
- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: claimed.
