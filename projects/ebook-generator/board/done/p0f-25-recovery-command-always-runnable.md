---
id: p0f-25-recovery-command-always-runnable
title: Make the recovery command release.sh prints always runnable
phase: 0
agent: implementer
status: done
modules: []
depends_on: []
repo: knowledge-repo
severity: Medium
source: review of p0h-01-stable-session-identity round 1, 2026-12-19 (findings 4 and 5)
created: 2026-12-19
claimed_by: s-Prashants-MacBook-Pro-312bee73
claimed_at: 2026-12-20T09:41:02+0530
branch: card/p0f-25-recovery-command-always-runnable
review_round: 1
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

- [x] AC1 — Given a card whose `claimed_by` fails name validation, when its owner
      follows the printed advice, then the card is released without waiting 24h.
- [x] AC2 — Given an empty `claimed_by`, then the message does not suggest an empty name.
- [x] AC3 — Given a refused call with `-m` or `--external`, then the printed command
      keeps them, or says to repeat them.
- [x] AC4 — Each behaviour has a check that fails without the fix.

## Files to load

| Path | Why |
|---|---|
| `factory/scripts/release.sh` | the ownership refusal |
| `factory/scripts/lib.sh` | `valid_session_id()` |
| `factory/scripts/tests/session-identity.sh` | the suite to extend |

## Out of scope

- The stale-claim threshold and the `--force-stale` policy.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist on 2026-12-20, 0 items fixed.

## Review

**What changed, per criterion**

| AC | Change | Checked by |
|---|---|---|
| 1 | New `--claimed-as '<name>'` for a name that `FACTORY_SESSION` would refuse. The message prints the command that fits | `tests/session-identity.sh` "25 AC1" runs the printed command as printed, for a name with a space and one with a quote |
| 2 | Says that `claimed_by` is empty and what to do | "25 AC2" |
| 3 | `-m` and `--external` are in the printed command, quoted | "25 AC3" |
| 4 | 8 checks fail on the old scripts | Finished suite run on both versions |

- Reviewer agent: `reviewer-code`
- Round 1: 2026-12-20, independent `reviewer-code` agent

```
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|---|---|---|---|
| 1 | Low | release.sh:72,74 | The printed recovery command starts with a relative path | Run from the app repo, the pasted command gives "No such file or directory" |
| 2 | Low | release.sh:176 | `--claimed-as <owner>` with `--force-stale` skips the age check and the reason, and logs a broken stale claim | A claim made seconds earlier reads "STALE CLAIM BROKEN" with no reason |

Notes: the printed command worked for 13 of 14 odd names; `#1 mac` reads as empty and gets that message.
```

- Round 2: pending (must be a **fresh** reviewer)

Medium and Low findings are carried by `p0f-33-claim-release-split-leftovers`.

## Handoff log

- 2026-12-19 sess-p0h01: filed from the round-1 review of p0h-01.
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: claimed.
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: closed all 4 criteria. `--claimed-as` grants nothing new: an identity is a label, and `claim-protocol.md` says so. Next: independent review by `reviewer-code`.
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: released to review/ (round 1). all criteria closed
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: released to done/. round 1 PASS
