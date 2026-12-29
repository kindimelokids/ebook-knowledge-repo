---
id: p0f-26-merge-policy-for-split-code-cards.f3-claim-path-reads-skip-rule
title: Put the open-chain skip rule on the claim path
phase: 0
agent: spec-writer
status: review
modules: []
depends_on: []
repo: knowledge-repo
severity: High
parent: p0f-26-merge-policy-for-split-code-cards
depth: 1
source: review of p0f-26-merge-policy-for-split-code-cards round 2, 2026-12-29
created: 2026-12-29
claimed_by: s-Prashants-MacBook-Pro-94498ec3
claimed_at: 2026-12-29T10:29:22+0530
branch: 
review_round: 1
review_lines: 1
---

# p0f-26-merge-policy-for-split-code-cards.f3-claim-path-reads-skip-rule — fix surviving finding: claim-path-reads-skip-rule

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

Round 2 verdict, row 3:

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 3 | High | factory/standards/split-code-cards.md:116-117, :110; factory/standards/claim-protocol.md (no mention); factory/standards/INDEX.md:15; AGENTS.md "Taking work" row | Round-1 H3 is only half fixed. The interim rule's guard for every other session ("before claiming … if the card holds a module of an open chain, or depends on a closed chain card, it picks another card") lives only in `split-code-cards.md`. INDEX row 8 says to read that file only when you close, start, review or merge a chain card. The claim path (AGENTS.md → `claim-protocol.md` → `claim.sh`) never reaches it, and the HANDOFF line (:110) says "Off main until it merges", not "do not claim". The standard calls this section "the only guard, and it is required" (:122), and about 100 `p6-*` code cards are already in todo/. | `c1` (module A) splits, and its closer writes the HANDOFF line, then stops before claiming `c1.f1-x`. Session S2 reads HANDOFF, lists todo/, loads `claim-protocol.md` and claims `p6-…` on module A. `module_holder` sees nothing in flight (lib.sh:236), so `worktree.sh` builds it from main. When the chain later merges, its module-A changes conflict with S2's, and the conflict is resolved on main without review. That is round-1 H3(b), unchanged. |

## Reproduction

On HEAD a17fab69, follow the claim path as a session that is not in the chain:
1. `AGENTS.md` "Taking work" row → `factory/standards/claim-protocol.md` → `claim.sh`.
2. `grep -n "chain" AGENTS.md factory/standards/claim-protocol.md` finds no skip rule;
   `factory/standards/INDEX.md` row 8 sends only chain sessions to `split-code-cards.md`.
3. The HANDOFF line format (`split-code-cards.md` §The held scope step 1) says "Off main until it
   merges", not "do not claim". A session claims a card on the chain's module from main.

Observed 2026-12-29 by the round 2 reviewer (hand trace), the steps above.

## Acceptance criteria

- [x] AC1 — `claim-protocol.md` states the skip rule in one line on the claiming path (before
      `claim.sh` is run), linking `split-code-cards.md` §The held scope: skip a card that holds a
      module of an open split-code chain, or depends on a closed card of one, as listed in HANDOFF
      Known gaps.
- [x] AC2 — `AGENTS.md`'s "Taking work" row carries the same rule in one line, and
      `factory/scripts/tests/any-tool.sh` still passes.
- [x] AC3 — The HANDOFF line format says "do not claim": it names the chain's modules and its open
      cards and tells other sessions to skip them.
- [x] AC4 — The class: `factory/standards/INDEX.md` row 8's "read it when" includes claiming, and
      the term used ("open split-code chain") is not the Phase 5 plans' "open chain on `<module>`"
      (round 2 Medium 6 itself stays with the `.m1-gathered` card).
- [x] AC5 — The text says the rule is by hand until `p0f-61-claim-respects-open-chains` makes
      `claim.sh` refuse such claims, and what happens then.
- [x] AC6 — The regression check: the reproduction, re-run on the changed text, no longer shows the defect, and is recorded in the Pre-flight.

If the finding is disputed, AC1 becomes "determine whether the finding is real,
with evidence"; closing with "it was not, and here is why" is a valid outcome.

## Files to load

| Path | Why |
|---|---|
| `factory/standards/claim-protocol.md` §Claiming a card | the claim path |
| `AGENTS.md` INDEX "Taking work" row | the router |
| `factory/standards/split-code-cards.md` §The held scope | the rule |
| `factory/standards/INDEX.md` | row 8 |
| `projects/ebook-generator/board/done/p0f-26-merge-policy-for-split-code-cards.md` | the parent's round-2 verdict |

## Out of scope

- The parent card's other scope — it passed and is closed.
- The `claim.sh` refusal itself → `p0f-61-claim-respects-open-chains`.
- The glossary split of "open chain" (round 2 Medium 6) → `p0f-26-merge-policy-for-split-code-cards.m1-gathered`.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-spec.md`'s checklist (Factory document card, and the
      definition-of-done "Factory — a document card" gate) on 2026-12-29, 1 item fixed (the stale
      `claim-protocol.md` line count in `standards/INDEX.md`, ~205 → ~220).

| Finding | Reproduced? | Change | Verified by |
|---|---|---|---|
| Round 2 High 3: the skip rule is off the claim path | Yes: `grep -n chain AGENTS.md factory/standards/claim-protocol.md` found nothing on HEAD 65fe5942; INDEX row 8 named only chain sessions; the HANDOFF line said "Off main", not "do not claim" | `claim-protocol.md` §Claiming a card opens with the skip rule (one line, before `claim.sh`); AGENTS.md "Taking work" row carries it (one sentence); HANDOFF line format says "do not claim …" and lists open cards and modules; INDEX row 8 includes claiming; the term is "open split-code chain", told apart from the plans' "open chain on `<module>`"; the "Later" paragraph names `p0f-61-claim-respects-open-chains` and says the hand rule retires when it lands | the same grep now finds the line in both files; `any-tool.sh` exit 0; `known-issues-rule.sh` exit 0; `grep -rn "open chain" factory AGENTS.md` finds only "split-code chain", the plans' sense explained, and `split-code-cards.md`:124 (the script's description) |

| AC | Met? | Evidence |
|---|---|---|
| AC1 | Yes | `claim-protocol.md` §Claiming a card, first paragraph |
| AC2 | Yes | `AGENTS.md` INDEX "Taking work" row; `any-tool.sh` exit 0 (routers agree in both repos) |
| AC3 | Yes | `split-code-cards.md` §The held scope step 1, the line format. It now lists "open cards <ids>"; whether every open card is listed, and checked, stays with `.f2-merge-only-when-none-open` |
| AC4 | Yes | `standards/INDEX.md` row 8; `split-code-cards.md` §The held scope, the paragraph after step 3 (the term); Medium 6 itself stays with `.m1-gathered` |
| AC5 | Yes | `split-code-cards.md` §The held scope, "Later"; the claim-protocol line says "by hand until `p0f-61-…`" |
| AC6 | Yes | the regression check is the reproduction: step 2's grep now finds the rule on the claim path |

Line counts: `claim-protocol.md` 222, `split-code-cards.md` 128, AGENTS.md 59; INDEX counts updated
(~220, ~130).

## Review

- Reviewer agent: `reviewer-spec`
- Round 1: pending — **not** a reviewer who graded either round of `p0f-26-merge-policy-for-split-code-cards`
- Round 2: pending — fresh

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: created by split.sh from p0f-26-merge-policy-for-split-code-cards round 2 (depth 1).
- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: claimed and fixed; released to review for a fresh `reviewer-spec` (not either p0f-26 reviewer).
- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: released to review/ (round 1). 
