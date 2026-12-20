---
id: p0f-25-recovery-command-always-runnable
title: Make the recovery command release.sh prints always runnable
phase: 0
agent: implementer
status: in-progress
modules: []
depends_on: []
repo: knowledge-repo
severity: Medium
source: review of p0h-01-stable-session-identity round 1, 2026-12-19 (findings 4 and 5)
created: 2026-12-19
claimed_by: s-Prashants-MacBook-Pro-312bee73
claimed_at: 2026-12-20T09:41:02+0530
branch: card/p0f-25-recovery-command-always-runnable
---

# p0f-25-recovery-command-always-runnable — Make the recovery command release.sh prints always runnable

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

On an ownership refusal `release.sh` prints `FACTORY_SESSION='<owner>' ...`. If the
owner contains a space (`amit laptop`, valid before p0h-01), name validation rejects
that command and the card waits out the 24h stale limit. An empty `claimed_by` prints
`FACTORY_SESSION=''`, which does nothing. The command also drops the caller's `-m` and
`--external`, so a refused release to `blocked/` prints one that is refused again.

## Acceptance criteria

- [ ] AC1 — Given a card whose `claimed_by` fails name validation, when its owner
      follows the printed advice, then the card is released without waiting 24h.
- [ ] AC2 — Given an empty `claimed_by`, then the message does not suggest an empty name.
- [ ] AC3 — Given a refused call with `-m` or `--external`, then the printed command
      keeps them, or says to repeat them.
- [ ] AC4 — Each behaviour has a check that fails without the fix.

## Files to load

| Path | Why |
|---|---|
| `factory/scripts/release.sh` | the ownership refusal |
| `factory/scripts/lib.sh` | `valid_session_id()` |
| `factory/scripts/tests/session-identity.sh` | the suite to extend |

## Out of scope

- The stale-claim threshold and the `--force-stale` policy.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`
- Round 1: pending
- Round 2: pending (must be a **fresh** reviewer)

## Handoff log

- 2026-12-19 sess-p0h01: filed from the round-1 review of p0h-01.
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: claimed.
