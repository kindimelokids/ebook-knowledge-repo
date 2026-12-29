---
id: p0f-26-merge-policy-for-split-code-cards.f2-merge-only-when-none-open
title: Merge a chain only when chain.sh says no chain card is open
phase: 0
agent: spec-writer
status: review
modules: [factory/standards/split-code-cards.md, factory/standards/review-loop.md, factory/agents/reviewer-code.md]
depends_on: [p0f-61-claim-respects-open-chains, p0f-26-merge-policy-for-split-code-cards.f1-chain-includes-risk-fixes]
repo: knowledge-repo
severity: High
parent: p0f-26-merge-policy-for-split-code-cards
depth: 1
source: review of p0f-26-merge-policy-for-split-code-cards round 2, 2026-12-29
created: 2026-12-29
claimed_by: s-Prashants-MacBook-Pro-94498ec3
claimed_at: 2026-12-29T11:47:46+0530
branch: 
review_round: 1
review_lines: 1
---

# p0f-26-merge-policy-for-split-code-cards.f2-merge-only-when-none-open — fix surviving finding: merge-only-when-none-open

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

Round 2 verdict, row 2:

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 2 | High | factory/standards/split-code-cards.md:58-66, :88-97, :109-110 | Rule 3 merges when a card "passes last", and nothing checks that it really is last. The base check looks only at closed chain cards. There is no command to list the open ones, and no named checker. The one place the standard records the chain's state, the HANDOFF line, has room for a single id (`open card <id>`) and is "updated at each close". | `c1` splits into `c1.f1-a` and `c1.f2-b`, and HANDOFF gets `open card c1.f1-a`, as the format allows. `f1-a` splits again into `c1.f1-a.f1-y`, and its closer updates the line to `open card c1.f1-a.f1-y`. `f1-a.f1-y` passes, and the line names no other open card, so its author merges. The code reviewer's base check (closed `c1`, `c1.f1-a`, both ancestors) prints nothing. `c1.f2-b` is still in todo/, so main holds c1's code with Critical b. |

## Reproduction

On `split-code-cards.md` as of HEAD a17fab69, §Closing rule 3 and §The held scope step 1:
1. `c1` splits into `c1.f1-a`, `c1.f2-b`; HANDOFF gets `open card c1.f1-a`.
2. `c1.f1-a` splits into `c1.f1-a.f1-y`; the line becomes `open card c1.f1-a.f1-y`.
3. `c1.f1-a.f1-y` passes. Nothing in the standard lists open chain cards, the HANDOFF line names
   none other, and the base check (closed `c1`, `c1.f1-a`) prints nothing: rule 3 merges while
   `c1.f2-b` is in `todo/`.

Observed 2026-12-29 by the round 2 reviewer (hand trace), the steps above.

## Acceptance criteria

- [x] AC1 — §Closing rule 3 merges only after `factory/scripts/chain.sh --may-merge <id>` exits 0
      (from `p0f-61`); the reproduction's board makes it exit non-zero naming `c1.f2-b`.
- [x] AC2 — Who checks is named: the author before step 2 of Closing order, and the code reviewer of
      the closing card, each running `--may-merge`; `reviewer-code.md` or `review-loop.md` §The split
      says so in one line.
- [x] AC3 — The HANDOFF chain line lists **every** open chain card (or names `chain.sh <root>` as the
      source), so no format holds a single id.
- [x] AC4 — The class: every other "last card" or "nothing open" judgment in the standard uses the
      script, or is shown to be none.
- [x] AC5 — The regression check: the reproduction, re-run on the changed text and `chain.sh`, no longer shows the defect, and is recorded in the Pre-flight.

If the finding is disputed, AC1 becomes "determine whether the finding is real,
with evidence"; closing with "it was not, and here is why" is a valid outcome.

## Files to load

| Path | Why |
|---|---|
| `factory/standards/split-code-cards.md` §Closing a chain card, §The held scope | the defect |
| `factory/scripts/chain.sh` (from `p0f-61`) | the script to call |
| `factory/agents/reviewer-code.md` §Checklist | the named checker |
| `projects/ebook-generator/board/done/p0f-26-merge-policy-for-split-code-cards.md` | the parent's round-2 verdict |

## Out of scope

- The parent card's other scope — it passed and is closed.
- Writing `chain.sh` → `p0f-61-claim-respects-open-chains` (this card depends on it). Until it lands,
  the standard's interim text stands.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-spec.md`'s checklist (Factory document card, and the
      definition-of-done "Factory — a document card" gate) on 2026-12-29, 1 item fixed: the
      `chain.sh` table in §The chain and its tip lacked `--may-merge`, so a reader of that section
      would not find the "is anything open?" question there.

| Finding | Reproduced? | Change | Verified by |
|---|---|---|---|
| p0f-26 round 2 High 2: rule 3 merges when a card "passes last", and nothing checks it is last; the HANDOFF line holds one id | Yes, in a scratch knowledge-repo copy, 2026-12-29: board `done/` c1, c1.f1-a; `todo/` c1.f2-b; `review/` c1.f1-a.f1-y. On HEAD before this card the standard had no command for open cards and the line format said `open cards <ids>` with no source | §Closing a chain card opens with "never judged by hand, nor from the HANDOFF line: ask `chain.sh --may-merge <id>`" and its exit codes; rule 1 keys on exit 2 and puts the printed open cards beside the gate item; rule 3: last only when `--may-merge` exits 0, checked by the code reviewer before PASS and the author right before Closing order step 2. `reviewer-code.md` implementation checklist gains that line; `review-loop.md` §The split names `--may-merge`. HANDOFF line: "open cards <every open card that chain.sh <root> lists>"; held-scope steps 2-3 take open cards from `chain.sh <root>`; the chain table gains a `--may-merge` row | `chain.sh --may-merge c1.f1-a.f1-y` printed `open c1.f2-b todo`, exit 2; with c1.f2-b moved to `done/`, `ok: no other card of chain 'c1' is open`, exit 0. `any-tool.sh` 0, `known-issues-rule.sh` 0 |

| AC | Met? | Evidence |
|---|---|---|
| AC1 | Yes | `split-code-cards.md` §Closing a chain card, intro and rule 3; the reproduction gives exit 2 naming `c1.f2-b` |
| AC2 | Yes | rule 3 names the code reviewer (before PASS) and the author (before Closing order step 2); `reviewer-code.md` §Checklist, Implementation card, the `--may-merge` line |
| AC3 | Yes | §The held scope step 1: the line lists every open card, sourced from `chain.sh <root>` |
| AC4 | Yes | `grep -rn "passes last\|last card\|nothing open\|until the last\|its last" factory AGENTS.md --include=*.md`: §Closing rules 1 and 3 and §The held scope steps 2-3 now use the script; `review-loop.md`:186 names `--may-merge`; `definition-of-done.md`:75 only points at this standard (not this card's module); `split-code-cards.md` INDEX line 6 and :23 describe, they do not judge. None left |
| AC5 | Yes | Pre-flight table above: the reproduction re-run through `chain.sh --may-merge` |

Line counts: `split-code-cards.md` 135 (INDEX ~130, within 10%), `review-loop.md` 296,
`reviewer-code.md` 118; each opens with its INDEX. Not touched: f1 round 1 Mediums 2-4 and the
stale "claim.sh cannot see a chain yet" / "Later" text, all on `.m1-gathered`.

## Review

- Reviewer agent: `reviewer-spec`
- Round 1: pending — **not** a reviewer who graded either round of `p0f-26-merge-policy-for-split-code-cards`
- Round 2: pending — fresh

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: created by split.sh from p0f-26-merge-policy-for-split-code-cards round 2 (depth 1).
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: coordinator edit 2026-12-29 (p5-11 round 1, High 4): modules were `[]`; now `factory/standards/split-code-cards.md`, `factory/standards/review-loop.md`, `factory/agents/reviewer-code.md`, because AC1-AC4 edit split-code-cards.md §Closing a chain card and §The held scope, and AC2 names the checker in reviewer-code.md or review-loop.md; `depends_on` gains `p0f-26-merge-policy-for-split-code-cards.f1-chain-includes-risk-fixes` (they share a module). No criterion changed.
- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: done; whether a chain may merge now comes from `chain.sh --may-merge`. Released to review (fresh `reviewer-spec`).
- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: released to review/ (round 1). 
