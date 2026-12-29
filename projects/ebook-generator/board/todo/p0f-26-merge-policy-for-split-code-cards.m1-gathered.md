---
id: p0f-26-merge-policy-for-split-code-cards.m1-gathered
title: "Split code cards: ticking rule for a held merge, empty-modules chains, reviewer-code check item, upstream wording"
phase: 0
agent: spec-writer
status: todo
modules: []
depends_on: [p0f-26-merge-policy-for-split-code-cards]
repo: knowledge-repo
severity: Medium
source: review of p0f-26-merge-policy-for-split-code-cards round 1, 2026-12-29
created: 2026-12-29
claimed_by:
claimed_at:
branch:
---

# p0f-26-merge-policy-for-split-code-cards.m1-gathered — Split code cards: ticking rule, empty modules, reviewer-code item, upstream wording

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Gathered: the Mediums and Lows of `p0f-26` round 1 that the card did not fix in its loop.
Source: review of `p0f-26-merge-policy-for-split-code-cards` round 1, findings 5, 6, 7 and 9,
verbatim on that card's §Review. Line numbers there refer to HEAD 9b543ee1; the rule has since
moved to `factory/standards/split-code-cards.md`, so re-find each one there first.

## Acceptance criteria

- [ ] AC1 — Finding 5 (Medium): the gate item "merged … (or only pushed)" and
      `split-code-cards.md` §Closing rule 1 ("leave it unticked") agree on whether it is ticked, and
      a chain card that closes with PASS while its chain is open is allowed its unticked item in
      definition-of-done.md (today only split and accepted closures are).
- [ ] AC2 — Finding 6 (Medium): a chain whose cards have `modules: []` still runs one card at a
      time (stated rule, or a refusal), so no two chain cards start from the same tip.
- [ ] AC3 — Finding 7 (Medium): `factory/agents/reviewer-code.md`'s checklist has an item for
      `split-code-cards.md` §The base check.
- [ ] AC4 — Finding 9 (Low): no text says `cleanup.sh` keeps an unmerged chain branch without
      saying it holds only when the local branch has no upstream (`git branch -d` deletes a branch
      merged into its upstream); or the text no longer claims it.

## Files to load

| Path | Why |
|---|---|
| `board/done/p0f-26-merge-policy-for-split-code-cards.md` | §Review: the findings verbatim |
| `factory/standards/split-code-cards.md` | the rule |
| `factory/standards/definition-of-done.md` | §Universal gate, §The three closures |
| `factory/agents/reviewer-code.md` | §Checklist |
| `factory/scripts/lib.sh` `module_holder`, `factory/scripts/worktree.sh` remove | what AC2 and AC4 must fit |

## Out of scope

- The `claim.sh` guard for open chains: the factory code card named in `p0f-26` §Out of scope.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-spec.md`'s checklist on <date>, <n> items fixed.

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-spec`
- Round 1: pending

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: filed from `p0f-26` round 1.
