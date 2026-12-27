---
id: p0h-01-stable-session-identity
title: Give a session a stable identity so a claim holder can release its own card
phase: 0
agent: implementer
status: done
modules: []
depends_on: []
repo: knowledge-repo
severity: High
source: factory review round 2, 2026-12-19 (High finding 1)
unblocks: p0-00-factory-build
created: 2026-12-19
claimed_by: sess-p0h01
claimed_at: 2026-12-19T22:18:29+0530
branch: card/p0h-01-stable-session-identity
---

# p0h-01 — Give a session a stable identity so a claim holder can release its own card

## INDEX
1. [Goal](#goal) — what breaks today
2. [The finding, verbatim](#the-finding-verbatim)
3. [Reproduction](#reproduction)
4. [Acceptance criteria](#acceptance-criteria) — the contract
5. [Design constraints](#design-constraints) — properties, not a mechanism
6. [Files to load](#files-to-load)
7. [Out of scope](#out-of-scope)
8. [Evidence](#evidence) — which check proves which criterion
9. [Pre-flight](#pre-flight)
10. [Review](#review)
11. [Handoff log](#handoff-log)

## Goal

A session must be able to release the card it claimed. Today it cannot, unless it
happens to have exported `FACTORY_SESSION` — and nothing requires that. The
default identity is `hostname-$$`, and `$$` is the PID of each script run, so
every invocation is a different "session". The card then cannot leave
`in-progress/` by any route: `release.sh` refuses on ownership, `--force-stale`
refuses because the claim is not 24h old, and hand-moving is forbidden.

This is the first thing a new user hits, on their first claim, following the
documented commands exactly.

## The finding, verbatim

> **High — `factory/scripts/lib.sh:18-21` (with `release.sh:49-51`): Default
> session identity is `hostname-$$`, which changes on every script invocation, so
> the claim holder can never release its own card; no document requires exporting
> `FACTORY_SESSION` and README calls it "a label, not a lock".**
>
> Following CLAUDE.md "Taking work" and README §The loop with no env set:
> `factory/scripts/claim.sh p1-01` stamps `claimed_by: Ashishs-MacBook-Air-81332`;
> the next command `factory/scripts/release.sh p1-01 review` runs as a new PID and
> dies `card 'p1-01' is claimed by '…81332', not you (…81341)`. `--force-stale`
> also refuses (`not stale (>24h)`) and hand-moving is forbidden, so the card
> cannot leave `in-progress/` at all.

## Reproduction

```sh
cd ~/projects/ebook/knowledge-repo
unset FACTORY_SESSION
for i in 1 2 3; do bash -c 'source factory/scripts/lib.sh; session_id; echo'; done
# observed 2026-12-19: Ashishs-MacBook-Air-82137 / -82146 / -82155
```

Each line is a different identity for what is one session.

## Acceptance criteria

- [x] **AC1** — Given `FACTORY_SESSION` is unset, when `claim.sh <id>` then
      `release.sh <id> review` are run as two separate commands in one session,
      then the release succeeds.
- [x] **AC2** — Given two concurrent sessions in two checkouts, when both claim
      cards, then their identities differ, and neither can release the other's
      card.
- [x] **AC3** — Given a session identity is resolved, when any script in
      `factory/scripts/` resolves it again in the same session, then it is
      byte-identical. Proven by a test that calls it across at least three
      separate process invocations.
- [x] **AC4** — Given a card was already claimed under a PID-shaped identity
      (there may be none, but the recovery path must exist), when its owner tries
      to release it, then there is a documented, non-destructive route out of
      `in-progress/` that does not require waiting 24h. Name it in the card.
- [x] **AC5** — Given the identity cannot be resolved for any reason, when a
      script runs, then it **fails loudly** with a message naming the fix. A
      silent fallback is what caused this finding and is not acceptable.
- [x] **AC6** — `README.md`, `CLAUDE.md`, `claim-protocol.md` and
      `board/HANDOFF.md` describe the resulting behaviour accurately, including
      whether `FACTORY_SESSION` is still needed. The current "REQUIRED until B1
      is fixed" note in `HANDOFF.md` is removed or corrected.

## Design constraints

State the properties, not the mechanism — the implementer chooses, and records
the choice in the handoff log:

- **Stable** across invocations within one session.
- **Distinct** between concurrent sessions, including two on one machine.
- **Visible** in `claimed_by`, so a human reading the board knows who holds a card.
- **Not committed** as a per-machine artifact that would conflict between sessions.

If the chosen answer is "require `FACTORY_SESSION` and refuse to run without it",
that is acceptable **only** with AC5's loud failure — the trap here was a default
that silently looked fine.

## Files to load

| Path | Why |
|---|---|
| `factory/scripts/lib.sh` | `session_id()`, lines 18-21 |
| `factory/scripts/claim.sh` | where the identity is stamped |
| `factory/scripts/release.sh` | the ownership check and `--force-stale` |
| `factory/standards/claim-protocol.md` | §Stale claims, §One checkout per session |
| `README.md` | §Running two sessions at once, §Commands |

## Out of scope

- The stale-claim threshold or the `--force-stale` policy itself.
- Module exclusivity at claim time → `p0f-06`.
- Anything in `p0f-01`…`p0f-17`.

## Evidence

Run `factory/scripts/tests/session-identity.sh`. It uses throwaway clones and a
throwaway remote. Before the fix: 19 failures. After: 44 checks, 0 failures.

| AC | Shown by |
|---|---|
| AC1 | `AC1` checks: claim, then release, as two commands with nothing exported |
| AC2 | `AC2` checks: two clones differ; neither can release the other's card |
| AC3 | `AC3` checks: three separate processes, plus eight simultaneous first runs |
| AC4 | `AC4` checks. **The route:** `FACTORY_SESSION='<claimed_by value>' factory/scripts/release.sh <card-id> <column>`. The refusal prints it; documented in `claim-protocol.md#session-identity` |
| AC5 | `AC5` checks: unusable name, unwritable git dir, damaged identity file, copied checkout |
| AC6 | `README.md`, `CLAUDE.md`, `claim-protocol.md#session-identity`, `HANDOFF.md` (B1, Next action, How to start) |

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist on 2026-12-19, 1 item fixed
      (the test's own cleanup could have targeted the caller's directory if `mktemp` failed).

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-code`
- Round 1: **PASS**, 2026-12-19, independent `reviewer-code` agent
- Round 2: not needed

```
VERDICT: PASS

| # | Severity | File:line | Finding | Filed as |
|---|----------|-----------|---------|----------|
| 1 | Medium | lib.sh:48,78 | Same checkout reached with different letter case is refused as copied or moved | p0f-23 |
| 2 | Medium | lib.sh:78; claim-protocol.md:136 | A copy at the same absolute path keeps the identity, though the doc says copies are refused | p0f-23 |
| 3 | Medium | README.md:93 | Session B's clone command only works inside an existing checkout | p0f-24 |
| 4 | Medium | release.sh:54-58 | The printed recovery command can be one that name validation rejects | p0f-25 |
| 5 | Low | release.sh:56 | The printed recovery command drops -m and --external | p0f-25 |
| 6 | Low | lib.sh:66-76 | A failed ln is reported as a damaged file | p0f-23 |
| 7 | Low | HANDOFF.md:56-58 | Board snapshot stale | fixed by the closing handoff update |
```

The reviewer ran the suite (44 checks, 0 failures; 19 failures at the tests-only
commit) and checked AC1-AC6 in isolated clones. Not verified: two real `claude`
processes, GNU/Linux, a network remote. Findings are summarised here; the concrete
failures are on the follow-up cards.

## Handoff log

- 2026-12-19 phase-0-setup: filed under option A, after round 2 of the factory
  review failed on this finding. Fixed and reviewed as its own card so the
  two-round limit stays intact (no round 3 on `p0-00-factory-build`).
- 2026-12-19 sess-p0h01: claimed.
- 2026-12-19 sess-p0h01: mechanism chosen: `FACTORY_SESSION` if set, otherwise an
  identity created once per checkout and stored in its git dir. Requiring
  `FACTORY_SESSION` was rejected because AC1 must work with it unset. Tests were
  committed before the fix. Next: independent review by `reviewer-code`.
- 2026-12-19 sess-p0h01: released to review/. fix and tests committed; ready for round 1
- 2026-12-19 sess-p0h01: released to done/. round 1 PASS; follow-ups p0f-23, p0f-24, p0f-25
