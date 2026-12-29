---
id: p0f-26-merge-policy-for-split-code-cards.f2-merge-only-when-none-open
title: Merge a chain only when chain.sh says no chain card is open
phase: 0
agent: spec-writer
status: done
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
review_round: 2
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

- `definition-of-done.md` §Closing order (not among this card's modules): it still runs the merge
  before the release; `split-code-cards.md` §Closing a chain card says rules 4-5 run it after, and
  governs chain cards. A one-line pointer there is for the coordinator or `.m1-gathered`.

- The parent card's other scope — it passed and is closed.
- Writing `chain.sh` → `p0f-61-claim-respects-open-chains` (this card depends on it). Until it lands,
  the standard's interim text stands.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-spec.md`'s checklist (Factory document card, and the
      definition-of-done "Factory — a document card" gate) on 2026-12-29, 1 item fixed: the
      `chain.sh` table in §The chain and its tip lacked `--may-merge`, so a reader of that section
      would not find the "is anything open?" question there.

Round 1 fix (Highs 1-2 only):

| Finding | Reproduced? | Change | Verified by |
|---|---|---|---|
| R1 High 1: nobody may merge when two chain cards close at once, each seeing the other open | Yes, by reading `chain.sh`: `--may-merge` reads the local board and fetches nothing; two closers on separate checkouts can each see the other in `review/` | `split-code-cards.md` §Closing a chain card, owner-delegated 2026-12-29: recommended option (the coordinator's design): (a) `git pull --rebase` right before `--may-merge`; (b) rule 4: a closer that closed unmerged pulls again after pushing its release and re-runs `--may-merge`; on exit 0 with the root not in main it merges the tip (`chain.sh --tip`) then, and records it; (c) a racing second merge is a no-op, said so; (d) rule 5: any session finding the chain all closed and unmerged (`claim.sh`'s "which has not merged") merges it first; the HANDOFF line format says so. The after-merge cleanup now applies to rules 3-5 | By paper: A and B both close; whichever release lands second sees the other in `done/` after its own pull, so rule 4 makes it merge; if both re-checks miss, rule 5 catches it at the next claim. `definition-of-done.md` is not among this card's modules, so §Closing a chain card says it governs chain cards and that rules 4-5 run the merge after the release (Out of scope) |
| R1 High 2: review-loop §Depth guard merges unconditionally | Yes: `review-loop.md`:214-216 on HEAD 236e7cd3 | §Depth guard: "When it passes it merges the chain only if `chain.sh --may-merge` exits 0, else it closes unmerged (split-code-cards.md §Closing a chain card, rules 1, 3-5)" | Broader sweep, `grep -rniE "merg(e\|es\|ed\|ing)" factory AGENTS.md --include=*.md` filtered to chain/split/risk/last/passes, plus `factory/templates`, cleanup SKILL, implementer, DoD, claim-protocol, HANDOFF: review-loop:186-187 conditional (this card); :214-216 fixed; split-code-cards:18-19 is the owner's quoted 2026-12-23 words ("once the fix passes"), read through rules 3-5; implementer:47 already conditional ("while its chain is open"); DoD:74-75 ("until the last passes") and DoD:37 point to the standard (not this card's module); cleanup SKILL:22, :51 say nothing on when; HANDOFF rows 238-239 are decision records. No other unconditional merge left |

Mediums 3-4 and Low 5 → `.m1-gathered` AC22-AC24. Line counts after the fix: `split-code-cards.md`
153 (`standards/INDEX.md` count updated ~130 → ~155), `review-loop.md` 297, `reviewer-code.md` 118.
`any-tool.sh` 0, `known-issues-rule.sh` 0.

First pass:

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
- Round 1: FAIL — fresh `reviewer-spec`, Opus 5.5 high, 2026-12-29. Verdict word for word:

````
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | factory/standards/split-code-cards.md:53-67 (with definition-of-done.md:37-39) | Rule 3 says the card that passes last merges the chain, but the new text never makes sure some card actually does. Each closer runs `--may-merge` at Closing order step 2, and its own card only leaves `review/` at step 4. `--may-merge` reads the local board and pulls nothing (chain.sh:3, :52-57, :131-138; only `--tip` and `--check-base` fetch, and only the app repo). Rule 1 then closes the card unmerged. No text says to pull before the check, or to come back to the chain once the cards printed beside the unticked merge item have closed. Merging while a card is open is safe: the set of other open cards only grows when an open chain card splits. The opposite failure, where nobody merges, is not covered. | `c1.f1-a` and `c1.f2-b` are both in `review/`. That is allowed: chain cards are never held by their own chain (lib.sh:776), and split.sh fills `modules: []`, as this card's own log shows. Both pass. Author A runs `--may-merge`, sees `open c1.f2-b review`, exit 2, pushes unmerged and releases to done. Author B checks before A's release has reached B's checkout, which is likely because each session has its own checkout and nothing pulls. B sees `open c1.f1-a review`, exit 2, and also closes unmerged. Now every chain card is in `done/` and none merged. c1's scope never reaches main. `claim.sh` refuses every dependent for good (`chain_unmerged`: the root's branch is not in main). B's held-scope step 1 wrote a HANDOFF line saying "claim c1.f1-a first", but that card is already in `done/`. |
| 2 | High | factory/standards/review-loop.md:214-216 | §Depth guard still says the `risk-` card "merges the chain when it passes", with no condition. Line 187, edited by this card, now requires `--may-merge` to exit 0, and so does split-code-cards.md rule 3. review-loop.md is one of this card's modules, it cites the standard, and it disagrees with it. AC4's sweep for the same class of judgment missed it, because its grep patterns do not match "merges the chain when it passes". | `c1` splits into `c1.f1-a` and `c1.f2-b`. `c1.f1-a` splits again and reaches the depth guard, so `risk-001` is filed while `c1.f2-b` is still in `todo/`. The session that ran `split.sh --accept` loads review-loop §Depth guard (the AGENTS "Round 2 failed" row) and claims `risk-001` next (held scope step 3). The card passes, and §Depth guard tells that session to merge. Main then holds c1 with Critical b. Only the other two guards stop it: rule 3, and a reviewer who is following the reviewer-code line. |
| 3 | Medium | factory/agents/reviewer-code.md:86 | The named checker's line covers exit 2 only. It does not say exit 1 (unreadable board, broken `parent:` link, wrong id) also forbids a merge, as rule 3 does ("only when exits 0"). It does not say what the reviewer does with the result: "its PASS must not merge it" means nothing to a reviewer, who never merges, and nothing says to record the output in the verdict. | A reviewer mistypes the id and gets exit 1. By the line's wording that is not exit 2, so it records no warning. Only the author's own re-check is left. |
| 4 | Medium | factory/agents/reviewer-code.md:75-86 | The `--may-merge` line sits under "Implementation card" only. A test-first code card also has a `card/<id>` branch, and its chain's fix cards are test-first too. Their reviewers walk the test-first section, so rule 3's "its code reviewer, before the PASS" is never prompted for them. | A test-first chain card passes while a sibling is open. Its reviewer's checklist never runs `--may-merge`, which leaves one of AC2's two named checkers silent. |
| 5 | Low | factory/standards/split-code-cards.md:47-49 | The exit-code summary's causes for exit 1 (no branch on origin, branches that diverge) never arise for `--may-merge`. The causes that do arise for it (unreadable board, broken `parent:` links) are left out, as is exit 3's "root is a document card". | Someone who gets exit 1 from `--may-merge` finds no cause listed that matches. |

Notes: Read the card, split-code-cards.md (135), review-loop.md (296), reviewer-code.md (118), definition-of-done.md §Closing order, claim-protocol.md:26, implementer.md:36-47, AGENTS.md, chain.sh, lib.sh chain helpers, tests/chain.sh AC5. Every file ≤300 lines with INDEX. AC1, AC3, AC5 met; reproduction gives exit 2 naming c1.f2-b (matches tests/chain.sh:198-205). AC2 met only on paper (3, 4). AC4 not met (2). Text agrees with chain.sh's exit codes, open = any column but done/ excluding the asking card, fail-closed (only exit 0). AGENTS skip rule and claim-protocol agree with the new HANDOFF line format. No shell: could not diff 60a23daa to confirm no script or .f1 Mediums 2-4 touched; nothing suggests either.
````

- Round 2: PASS — fresh `reviewer-spec`, Opus 5.5 high, 2026-12-29. Verdict word for word:

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | factory/standards/split-code-cards.md:67-74 | Rule 4 says "Some closer always merges" and "Two closers racing here is harmless". Two chain cards can only close at the same time if both were open together. Then neither started from a tip that held the other's commits, so their branches diverge, and `chain.sh --tip` (chain.sh:95-98) exits 1, "the closed cards ... diverge". The race rule 4 exists for therefore ends in no merge. It fails closed and loudly, but the text promises the opposite and gives no way to reconcile the branches. This is rare because split.sh copies the parent's modules (split.sh:43-44), so `module_holder` keeps sibling fix cards from running at the same time unless modules are empty or narrowed. | `c1` (modules narrowed or `[]`) splits into `c1.f1-a` and `c1.f2-b`. Both start from `origin/card/c1` and are in `review/` together. Both base checks pass, since only `c1` is closed. Both pass and both close under rule 1. B's rule-4 re-check exits 0, and `chain.sh --tip` exits 1 "diverge, file a card". The chain stays off main and the standard says nothing about the reconciling card. |
| 2 | Medium | factory/standards/split-code-cards.md:75-78 (with factory/scripts/lib.sh:813, factory/standards/claim-protocol.md:56) | Rule 5 can only be reached through the HANDOFF line's own clause. Every other path points away from it. claim.sh's refusal for a dependent says "Wait for the chain to merge, or pick a different card". claim-protocol's HELD row says "Wait ... or pick a different one". AGENTS' "claim those first" sends the session to the card the line names, which is already in `done/`, so claim.sh exits 2 and the session picks another card. Also, once every chain card is closed, claim.sh no longer holds the chain's modules at all (lib.sh:794-795). | Closer B releases second, then its session dies before rule 4. A's earlier re-check saw B open. The board shows every card in `done/`, unmerged. The HANDOFF line still says "open cards c1.f2-b". The next sessions get HELD "wait" on dependents and LOST on `c1.f2-b`, and pick other cards. The chain merges only when some session reads the rule-5 clause and runs `chain.sh <root>`. |
| 3 | Medium | projects/ebook-generator/board/review/p0f-26-merge-policy-for-split-code-cards.f2-merge-only-when-none-open.md:83-85 (with board/HANDOFF.md:50, board/todo/p0f-26-merge-policy-for-split-code-cards.m1-gathered.md:122-124) | The declared gap, "definition-of-done.md §Closing order still merges before release", is handed off to "the coordinator or `.m1-gathered`". HANDOFF says `.m1-gathered` includes "a DoD §Closing order pointer to split-code-cards rules 4-5". `.m1-gathered` has no such criterion: its f2 items are AC22-AC24 only. definition-of-done.md:34 still says it is "the only place that states the order". implementer.md:46-47 still says such a card "never merges it". | `.m1-gathered` closes with every AC met, and DoD still disagrees with rules 4-5. A rule-1 closer who works from DoD §Closing order releases, runs cleanup (step 5) and stops without the rule-4 re-check. The race then falls to rule 5 (finding 2). |
| 4 | Low | factory/standards/split-code-cards.md:69-72 | The "root not yet in main" test (`merge-base --is-ancestor origin/card/<root> origin/<main>`) comes before any app-repo fetch. The `git pull` in rule 4 is the knowledge repo's. If fetch.prune is set and the first merger has deleted the chain branches, the test "fails" on a missing ref. | A stale `origin/<main>` reads as unmerged, so the second racer attempts a merge that is redundant. With pruned refs, `--tip` exits 1 "never deleted before the chain merges", a false alarm. |
| 5 | Low | factory/standards/split-code-cards.md:80-81 | "run `cleanup.sh --card <id> --apply` for every earlier chain card" does not say whether a rule-4 or rule-5 merger includes its own card. Its step-5 cleanup ran before the merge and kept the local branch, which was still unmerged. | The merger's own merged local branch is left behind until a cleanup sweep reports it. |

Notes: Scoped follow-up review. Read the card, split-code-cards.md (153), review-loop.md (297), standards/INDEX.md row, DoD, claim-protocol, AGENTS, chain.sh, claim.sh, lib.sh:728-822, split.sh, implementer.md:36-47, HANDOFF:50. Each file ≤300 lines with INDEX. R1 High 1 fixed: release pushes are serialized and release.sh rebases first, so the closer whose release lands last always sees every other card in done/; finding 1 only covers the diverged case. A second merge of a tip already in main is "Already up to date" however far main has moved. R1 High 2 fixed (review-loop.md:214-217). HANDOFF line agrees with AGENTS and claim-protocol skip rules. Merging after release breaks no DoD gate item; only §Closing order's "only place" sentence is contradicted (3). standards/INDEX.md count edit is a needed consequence, fine. No shell: could not diff 69ddba5f.
````

Closure: Passed. Findings 1-5 to `.m1-gathered`.

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: created by split.sh from p0f-26-merge-policy-for-split-code-cards round 2 (depth 1).
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: coordinator edit 2026-12-29 (p5-11 round 1, High 4): modules were `[]`; now `factory/standards/split-code-cards.md`, `factory/standards/review-loop.md`, `factory/agents/reviewer-code.md`, because AC1-AC4 edit split-code-cards.md §Closing a chain card and §The held scope, and AC2 names the checker in reviewer-code.md or review-loop.md; `depends_on` gains `p0f-26-merge-policy-for-split-code-cards.f1-chain-includes-risk-fixes` (they share a module). No criterion changed.
- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: done; whether a chain may merge now comes from `chain.sh --may-merge`. Released to review (fresh `reviewer-spec`).
- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: released to review/ (round 1). 
- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: released to in-progress/. round 1 FAIL: fix Highs 1-2
- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: round 1 FAIL, Highs 1-2 fixed (rules 4-5, pull first; depth guard conditional). **For the coordinator:** DoD §Closing order may want a pointer to rules 4-5 (not in this card's modules). Released for round 2.
- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: released to review/ (round 2). 
- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: round 2 PASS recorded; findings 1-5 to `.m1-gathered` (AC25-AC29), plus the coordinator's AC30 (DoD §Closing order pointer). Closing.
- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: released to done/. Passed: round 2 VERDICT: PASS
