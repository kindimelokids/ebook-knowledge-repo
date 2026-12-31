---
id: p0f-67-faster-card-cycle.m4-merge-refusal-tests
title: "tests/merge-card.sh: the chain refusal fails on its own, and the root-of-chain and split/accepted --merge refusals have tests"
phase: 0
agent: implementer
reviewer: reviewer-code
status: in-progress
modules: [factory/scripts/tests/merge-card.sh]
depends_on: [p0f-67-faster-card-cycle]
milestone: side
repo: knowledge-repo
severity: Low
source: review of p0f-67-faster-card-cycle round 1, finding 6, 2026-12-30
created: 2026-12-30
claimed_by: s-Prashants-MacBook-Pro-7bb55926
claimed_at: 2026-12-31T07:10:39+0530
branch: 
---

# p0f-67-faster-card-cycle.m4-merge-refusal-tests — tests/merge-card.sh: the chain refusal fails on its own, and the root-of-chain and split/accepted --merge refusals have tests

## INDEX
1. [Finding](#finding)
2. [Goal](#goal)
3. [Acceptance criteria](#acceptance-criteria)
4. [Files to load](#files-to-load)
5. [Out of scope](#out-of-scope)
6. [Pre-flight](#pre-flight)
7. [Review](#review)
8. [Handoff log](#handoff-log)

## Finding

Source: review of `p0f-67-faster-card-cycle` round 1, finding 6 (Low), word for word:

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 6 | Low | factory/scripts/tests/merge-card.sh:401 | The chain-card refusal check passes on its exit code even with the refusal removed: `rc-chain` has no card branch, so `merge-card.sh` exits 1 anyway. Only the message check catches the mutation. The root-of-chain branch (`CHAIN_IDX $2 == id`) and `--merge` on a SPLIT or ACCEPTED closure have no self-test. | I mutated `release.sh` so the parent check was disabled. `tests/merge-card.sh` then failed only on "it points to the chain's own rules". |

## Goal

Three refusals of `release.sh --merge` are not pinned by a test that fails without them. Factory script card; reviewer `reviewer-code`.

## Acceptance criteria

- [ ] AC1 — The chain-card refusal check fails when the refusal is removed from `release.sh`: its card has a branch
  `card/<id>`, so `merge-card.sh` would otherwise merge it, and the check asserts the suite never ran and nothing was pushed.
- [ ] AC2 — A root of a split-code chain (`CHAIN_IDX` field 2 equals the id) is refused by `release.sh --merge`, with
  the same assertions; the check fails when that branch of the refusal is removed.
- [ ] AC3 — `--merge` on a card closing by `round 2 outcome: SPLIT` and on one closing by `ACCEPTED LIMITATION` is refused,
  each with the same assertions, and each check fails when the refusal is removed.
- [ ] AC4 — Every file in `factory/scripts/tests/` exits 0 under /bin/bash 3.2.

## Files to load

| Path | Why |
|---|---|
| `factory/scripts/tests/merge-card.sh` §p0f-67 AC3 | the checks to tighten |
| `factory/scripts/release.sh` §--merge refusals | what they pin |

## Out of scope

- Any change to `release.sh` itself.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2026-12-30 s-Prashants-MacBook-Pro-b97dc851 (implementer of `p0f-67-faster-card-cycle`, round 1 fix; owner-delegated 2026-12-30:
  recommended option): filed from the round 1 review. Not claimed.
- 2026-12-31 s-Prashants-MacBook-Pro-7bb55926: claimed.
