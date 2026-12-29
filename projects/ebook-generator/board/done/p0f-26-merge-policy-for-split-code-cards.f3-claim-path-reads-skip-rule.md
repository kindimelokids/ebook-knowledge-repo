---
id: p0f-26-merge-policy-for-split-code-cards.f3-claim-path-reads-skip-rule
title: Put the open-chain skip rule on the claim path
phase: 0
agent: spec-writer
status: done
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
review_round: 2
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

Round 1 fix (High 1 only):

| Finding | Reproduced? | Change | Verified by |
|---|---|---|---|
| R1 High 1: the skip rule has no exception for the chain's own open cards | Yes: `split.sh` lines 43-44 copy the parent's modules to every fix and `risk-` card, so on HEAD 6b666348 the rule told sessions to skip `c1.f1-x` too | One wording, matching `p0f-61` AC6, in all three places: "unless the card is one of the chain's own open cards named on that line; claim those first" — `claim-protocol.md` §Claiming a card first line; AGENTS.md "Taking work" row; `split-code-cards.md` §The held scope, the HANDOFF line format (step 1) and the every-session paragraph | `grep -c "claim those first"` finds it in claim-protocol (1), AGENTS.md (1), split-code-cards (2); `any-tool.sh` exit 0; `known-issues-rule.sh` exit 0 |

Mediums 2-3 and Lows 4-5 → `p0f-26-merge-policy-for-split-code-cards.m1-gathered` AC8-AC11 (Medium 3 named for the coordinator there).

First pass:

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

Line counts: `claim-protocol.md` 222, `split-code-cards.md` 130, AGENTS.md 59; INDEX counts updated
(~220, ~130).

## Review

- Reviewer agent: `reviewer-spec`
- Round 1: FAIL — fresh `reviewer-spec`, Opus 5.5 high, 2026-12-29. Verdict word for word:

````
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | factory/standards/claim-protocol.md:26; factory/standards/split-code-cards.md:110-111, :117-119; AGENTS.md:12 | The skip rule has no exception for the chain's own open cards. It says to skip any card "that holds a module of" an open split-code chain, and the new HANDOFF line says "do not claim a card on these modules". `split.sh` gives every fix card and `risk-` card its parent's modules (split.sh:43-44, :99, :200), so each open chain card is itself "a card on these modules". `p0f-61` AC6 states the exception ("A chain's own open card is not refused for holding the chain's modules"), but the hand rule leaves it out. This card's text puts the defect into effect: before the fix the HANDOFF line said only "Off main", and only chain sessions read the rule. | This is the parent finding's own scenario. `c1` (module A) splits. Its closer writes the HANDOFF line ("open cards c1.f1-x, modules A … do not claim a card on these modules") and stops before claiming `c1.f1-x` (step 3 applies only "if it goes on working"). S2 reads HANDOFF and correctly skips `p6-…` on module A. It also skips `c1.f1-x`, which is on module A. So does every later session that follows the rule, which the standard calls "the only guard, and it is required". Nobody claims the fix card. The chain never merges, its scope stays off main, and every todo card on module A is skipped indefinitely. |
| 2 | Medium | factory/standards/claim-protocol.md:26; factory/standards/split-code-cards.md:110-111 | You cannot follow the dependency half of the rule from HANDOFF alone. claim-protocol says to skip a card that "depends on a closed card of it, as listed in `board/HANDOFF.md` Known gaps". The HANDOFF line lists the root, the open cards and the modules, but no closed cards. A reader can guess `<root>` and `<root>.*` from the id convention, which only split-code-cards states. A closed `risk-` card has no id prefix, so a reader cannot recognise it as part of the chain. The modules half is followable. | Chain `c1`: `risk-001-z` splits again, so `risk-001-z` is closed and `risk-001-z.f1-a` is open. After the step-2 re-point, a bug card goes straight to todo with `depends_on: [risk-001-z]`. HANDOFF names `c1`, `risk-001-z.f1-a` and the modules, and nothing tells S2 that `risk-001-z` is a closed card of `c1`. `claim.sh` accepts it because the dependency is in done/, and the card builds from main without the chain's scope. Step 2 limits this to cards created between closes. |
| 3 | Medium | factory/standards/split-code-cards.md:127-128; board/todo/p0f-61-claim-respects-open-chains.md:67-68, :87-89 | The plan to retire the rule has no owner. "Later" says that when `p0f-61` lands, "claim-protocol and AGENTS.md lose their line". But `p0f-61` has no AC for that, and its Out of scope forbids editing `claim-protocol.md`, which goes to the f1/f2/f3 cards. f3 will be closed by then. | `p0f-61` passes and closes, and `claim.sh` now refuses chain claims and allows the chain's open card. claim-protocol.md:26 and AGENTS.md:12 still say "By hand until p0f-61 …" and tell sessions to skip. If row 1 is unfixed, they keep telling sessions to skip the open card that the script now allows. Nothing on the board removes the lines. |
| 4 | Low | factory/scripts/claim.sh:2-5; factory/INDEX.md:10, :81 | The usage text of `claim.sh` and the `factory/INDEX.md` entries for claiming (row 3's entry point and the Scripts row) do not mention the skip. `claim.sh` is outside this card's modules and belongs to `p0f-61`. Every session gets AGENTS.md in context (Claude Code through the import, Codex by itself), so the router row reaches each of them. | A session that goes straight from a HANDOFF line like "next: claim <id>", or from factory/INDEX.md row 3, to `claim.sh <id>` never sees the rule. That only happens if it ignores the router it already has loaded. |
| 5 | Low | AGENTS.md:12 | The column header is "Load, in this order", and the skip sentence comes after the `claim.sh` step. claim-protocol's "First, skip" fixes the order once the file is read. | A reader skimming the row could run `claim.sh` and only then read "Skip a card that …". |

Notes: HEAD 6b66634. Read the card, claim-protocol.md, split-code-cards.md, standards/INDEX.md, AGENTS.md, CLAUDE.md, factory/INDEX.md, any-tool.sh, claim.sh, split.sh (modules lines), p0f-61; grepped "open chain". Passing: claim-protocol 222 and split-code-cards 128 lines, both with INDEX, counts ~220/~130 within 10%; INDEX row 8 includes claiming; term told apart at split-code-cards:120-121. No edits to fixes 1-2 or p0f-61's script work. No shell: any-tool.sh not run (by inspection should pass); diff of dbb46a66 not read, scope judged from current text.
````

- Round 2: PASS — fresh `reviewer-spec`, Opus 5.5 high, 2026-12-29. Verdict word for word:

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | factory/standards/claim-protocol.md:26; AGENTS.md:12; factory/standards/split-code-cards.md:110-112, :118-120 | The exception covers a chain card only if it is "named on that line", so the HANDOFF line now has to be complete. `p0f-61` AC6 exempts chain cards by membership (`parent:`), which does not depend on the line. Nothing checks that the line lists every open card: this card's AC3 leaves that to `.f2-merge-only-when-none-open` AC3. The standard's own statement at :30-31 ("every fix card of the chain starts with `<root>.`", false and owned by `.f1`) leads a closer to leave out a `risk-` card's fix cards. Before the fix every chain card was skipped; now only a card missing from the line is, so the fix is a strict improvement. What is left is how this wording interacts with the gaps owned by `.f1` and `.f2`. | Chain `c1` on module A. `risk-001-z` splits into `risk-001-z.f1-a` and `risk-001-z.f2-b`. `c1.f2-q` then passes while both are open. Its closer rewrites the line, listing open cards with the `c1.` prefix as :31 says, and writes `open cards (none besides …)`, leaving out `risk-001-z.f2-b`. That card holds module A and is not named, so every session following the rule skips it. The chain never merges, and every todo card on A is skipped until someone notices. |
| 2 | Low | factory/standards/split-code-cards.md:112, :118-120 | The wording differs slightly between places. Inside the line format the line calls itself "that line" rather than "this line". The every-session paragraph shifts from third person ("it picks another card") to an imperative ("claim those first"). The wording in claim-protocol and AGENTS.md is the same as each other and reads correctly there. | A reader of :118-120 has to work out which line "that line" means; the nearest one is in step 1. |
| 3 | Low | factory/standards/claim-protocol.md:26; projects/ebook-generator/board/in-progress/p0f-61-claim-respects-open-chains.md:59-62 | The hand rule exempts chain cards from both halves (modules and `depends_on`). AC6 exempts them only from the modules half. This has no effect today: `split.sh` writes `depends_on: []` into every fix and `risk-` card (split.sh:100, :201), and step 2 re-points only dependents. | A hand-added `depends_on` on a closed chain card would be allowed by the hand rule and refused by `claim.sh` once `p0f-61` lands. That cannot happen through the scripts today, so I found no failure scenario on the current board. |

Notes: HEAD 4eb01e9d. Read the card, the three changed files, CLAUDE.md, standards/INDEX.md row 8, split.sh, any-tool.sh, p0f-61, .f1, .f2, .m1 AC8-11; grepped every citation of the rule. High fixed: the same clause in all four places, usable only if the card is both a chain open card and named on the line, so naming an unrelated card does not exempt it (membership check by parent: not stated: a note). AGENTS.md still a router with ## INDEX (59 lines); CLAUDE.md only @AGENTS.md; no Claude-only tool name, so any-tool.sh should pass. claim-protocol 222, split-code-cards 130 lines, both with INDEX. Diff of bbd7646b not read; scope judged from current text; nothing outside High 1.
````

Closure: Passed. Findings 1-3 to `.m1-gathered`.

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: created by split.sh from p0f-26-merge-policy-for-split-code-cards round 2 (depth 1).
- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: claimed and fixed; released to review for a fresh `reviewer-spec` (not either p0f-26 reviewer).
- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: released to review/ (round 1). 
- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: released to in-progress/. round 1 FAIL: fix High 1
- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: round 1 FAIL, High 1 fixed (open chain cards exempt, same words as p0f-61 AC6); other findings gathered. Released for round 2 (fresh reviewer).
- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: released to review/ (round 2). 
- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: round 2 PASS recorded; findings 1-3 to `.m1-gathered` (AC12-AC14). Closing.
- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: released to done/. Passed: round 2 VERDICT: PASS
