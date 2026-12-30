---
id: p0f-26-merge-policy-for-split-code-cards.m2-gathered
title: "Split code cards, text gaps after the m1 review: stale split.sh text, merge-first fallback, one card at a time on the claim path, snippet, exit 1, citing search"
phase: 0
agent: spec-writer
status: in-progress
modules: [factory/standards/review-loop.md, factory/standards/split-code-cards.md, factory/standards/claim-protocol.md, factory/agents/reviewer-code.md, factory/standards/INDEX.md]
depends_on: [p0f-62-chain-guard-script-gaps, p0f-46-quoted-markers-and-kept-copies]
milestone: side
repo: knowledge-repo
severity: Medium
source: review of p0f-26-merge-policy-for-split-code-cards.m1-gathered round 1, 2026-12-29 (findings 1-7 and that card's AC20)
claimed_by: s-Prashants-MacBook-Pro-0425fc14
claimed_at: 2026-12-30T15:17:29+0530
branch: 
created: 2026-12-29
---

# p0f-26-merge-policy-for-split-code-cards.m2-gathered — Split code cards: text gaps after the m1 review

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Gathered: the text findings of `p0f-26-merge-policy-for-split-code-cards.m1-gathered` round 1, and its AC20, which was outside its modules. It
depends on `p0f-62-chain-guard-script-gaps` so the text describes the scripts as built, and on
`p0f-46` because both hold `claim-protocol.md`. A factory document card, like `.m1`.

## Acceptance criteria

- [ ] AC1 — `.m1` AC20: `review-loop.md` §Depth guard no longer says `split.sh` writes "It gates
      nothing" (it does not since `p0f-61`).
- [ ] AC2 — Finding 1 (text part): `claim-protocol.md`'s first step and `split-code-cards.md` rule 5
      say what a session does when it cannot finish the merge, matching `claim.sh`'s refusal as built
      by `p0f-62` AC1.
- [ ] AC3 — Finding 2 (text part): the "one chain card at a time" rule is reached before a claim (a
      line on the claim path in `claim-protocol.md`), says what to do when it is found already broken,
      no longer claims module exclusivity covers narrowed modules, and describes `claim.sh` as built
      by `p0f-62` AC2 (the hand check retires if the script covers it).
- [ ] AC4 — Finding 3: checked when this card is claimed: `p0f-62` and this card exist, so the
      findings have owners. Record it in the Pre-flight; nothing else to do.
- [ ] AC5 — Finding 4: checked: HANDOFF §Decisions has the 2026-12-29 row for "one chain card at a
      time" and the superseded hand skip rule (added when this card was seeded). Record it.
- [ ] AC6 — Finding 5: the `--tip` snippet in `split-code-cards.md` §Starting stops on a fetch warning
      too, not only on a non-zero exit (or `chain.sh` exits non-zero on one, if `p0f-62` made it so).
- [ ] AC7 — Finding 6: `reviewer-code.md`'s chain-card item and `split-code-cards.md` rule 1 agree on
      what a card does when `--may-merge` exits 1 (a stated closing procedure).
- [ ] AC8 — Finding 7: this card's Pre-flight names the search for files that cite the changed text,
      and edits outside its modules are none (`standards/INDEX.md` counts are in its modules).
- [ ] AC9 — Rule 4/5 text must not rely on `chain.sh --merged` alone (p0f-62 round 1 finding 4): check `chain.sh <root>` shows no open card first.
- [ ] AC10 — Last chain card and `--tip` (coordinator, 2026-12-29): `chain.sh --tip` run by the last chain card before its own release (DoD §Closing order merges before release) prints the previous closed card's branch, not the last card's own. Seen on the first real chain merge (p6-f02-01, 2026-12-29): `--tip` gave `origin/card/p6-f02-01-order-form`, and merging it would have left the fix off main. The closer merged its own branch instead (a superset). The standard must say the last card merges its own branch, after checking it contains `--tip`; or `--tip` must count the asking card. Coordinate with `p0f-61…m1-gathered` if a script change is chosen. `factory/scripts/chain.sh` is held by the open card `p0f-61-claim-respects-open-chains.m1-gathered`, so it is not added to this card's modules: if a script change is chosen, it belongs to that card (AC12 there carries the same text).

Findings 1-7, verbatim (review of p0f-26-merge-policy-for-split-code-cards.m1-gathered round 1):

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | factory/standards/claim-protocol.md:26; factory/standards/split-code-cards.md:88-92, :157-159 | The old skip rule used to cover one case: every chain card closed, chain not merged. In that case `claim.sh` frees the chain's modules (lib.sh:794-795 needs an open card). The new first step, "merge it before claiming", now covers it. It says nothing about a session that cannot finish the merge: no push rights to main, or a merge into a main that has moved and that it should not resolve without review. The old text would have had that session skip. Script change 1 closes this, and it has no card yet. With the step followed, the coverage matches the old rule, because both depend on the HANDOFF line, so I did not grade it High. | Chain `c1` on `languages` is all closed and unmerged after a closer died during rule 4. Session S reads the first step and tries rule 5, but the merge into main conflicts or is refused. The text does not say what to do next, so S goes on and claims a `languages` card. `claim.sh` allows it, and the card builds from main without c1's scope. |
| 2 | Medium | factory/standards/split-code-cards.md:124-128; factory/standards/claim-protocol.md:24-43; card :170-171 | AC2's "one chain card at a time" rule has two problems. (a) Nothing reaches it before a claim. It sits in §Starting a chain card, which implementer.md step 1 opens only after `claim.sh` has run. claim-protocol and AGENTS never mention it. The text also does not say what a session should do when it finds the rule already broken. (b) It says module exclusivity "already stops this when the cards hold modules". That is false for narrowed, disjoint modules (f2 round 2 finding 1 says "empty or narrowed"). Script change 2 covers only `modules: []`. | `c1` has modules [a,b]. `c1.f1-a` is narrowed to [a] and `c1.f2-b` to [b]. Two sessions claim one each: `module_holder` finds no overlap, and the chain exempts its own cards. Both branch from `origin/card/c1` and diverge. The second closer's `--tip` exits 1, and rule 6 costs a reconcile card and its loop. Script change 2, built as listed, would not prevent this. |
| 3 | Medium | card :109, :166-175; factory/standards/review-loop.md:257-260 | AC20 and script changes 1-3 are written up only as Out of scope prose. No card exists in `todo/` (I searched todo/ for "gates nothing", "keep holding", "--merged": none). Their findings are on factory standards and scripts, so review-loop §Follow-up cards needs one card per finding. Today nothing in the card makes the closer file them before `done/`. | The card closes as it stands. Line 216 of review-loop.md keeps the stale "It gates nothing" text. The hand checks for findings 1 and 2 stay in force for good, because no card owns the scripts that would retire them. |
| 4 | Medium | split-code-cards.md:124 (owner-delegated 2026-12-29); board/HANDOFF.md:213-215 | The new owner-delegated choice ("one chain card at a time") is recorded only in the standard and on the card. Its three sibling chain decisions of the same date sit in HANDOFF §Decisions, with the options weighed. So does row 215's "every session skips a card touching an open chain". The card's retirement of that skip, and the merge-first step that replaces it, are not recorded there. The DoD document gate says a superseded decision is named, with its date and source. | The owner's bulk review at the next gate reads HANDOFF §Decisions and phase-5-gate items 29-31. It never sees the new rule or the change to row 215, so a delegated choice goes unreviewed. |
| 5 | Low | split-code-cards.md:115-122 | The `&&` chain stops on a non-zero `--tip`. A fetch warning, though, comes with exit 0, and the snippet carries on. "A fetch warning is a failure too" is prose after the block, which is the pattern f1 finding 2 objected to. | This is f1 finding 3's stale-ref case. The snippet creates the worktree from an old tip. The base check catches it only if the reviewer's fetch works. |
| 6 | Low | factory/agents/reviewer-code.md:94-96 vs split-code-cards.md:68-73 | reviewer-code says any non-zero `--may-merge` sends the card to rule 1. Rule 1 is defined only for exit 2, and so are its steps: the HANDOFF line and re-pointing dependents. Exit 1, for example a broken `parent:` link, has no stated closing procedure. | An author gets exit 1, reads rule 1, finds that it applies to exit 2 only, and has no instruction to follow. |
| 7 | Low | card :179-183, :224-226 | The pre-flight names no search for the files that cite the changed text (DoD document gate, item 2). It also edited `factory/standards/INDEX.md`, which is outside the card's modules, while it left AC20 undone for that same reason. My own search found every citing file in agreement: review-loop:216, cleanup SKILL:23, severity-rubric:22, factory/INDEX:81,84, phase-5-gate:118-119, p0f-61…m1:94. All anchors resolve. | No failure scenario identified. The gate record is incomplete, and module discipline was applied two different ways. |

## Files to load

| Path | Why |
|---|---|
| `factory/agents/spec-writer.md` | role |
| `projects/ebook-generator/board/done/p0f-26-merge-policy-for-split-code-cards.m1-gathered.md` §Review | the findings |
| `factory/standards/split-code-cards.md` | the rule |
| `factory/standards/claim-protocol.md` §Claiming a card, §Exit codes | the claim path |
| `factory/standards/review-loop.md` §Depth guard | AC1 |
| `factory/agents/reviewer-code.md` §Checklist, Chain card | AC7 |
| `factory/scripts/claim.sh`, `factory/scripts/chain.sh` headers | the scripts as built |

## Out of scope

- The script changes themselves → `p0f-62-chain-guard-script-gaps`.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-spec.md`'s checklist on <date>, <n> items fixed.

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-spec`
- Round 1: pending

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: seeded from p0f-26-merge-policy-for-split-code-cards.m1-gathered round 1 (coordinator's instruction).
  Modules overlap `p0f-50`, `p0f-54…m1`, `p0f-55…m1` (`review-loop.md`) and `p0f-56…m1`,
  `p0f-61…m1` (`claim-protocol.md`); `claim.sh` serializes them at claim time.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: AC10 appended (coordinator's instruction; first real chain merge, p6-f02-01). `chain.sh` stays out of the modules: `p0f-61…m1-gathered` holds it.
- 2026-12-30 s-Prashants-MacBook-Pro-0425fc14: claimed.
