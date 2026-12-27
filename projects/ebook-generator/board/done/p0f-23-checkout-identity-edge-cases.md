---
id: p0f-23-checkout-identity-edge-cases
title: Make the copied-checkout check match what it claims to detect
phase: 0
agent: implementer
status: done
modules: []
depends_on: []
repo: knowledge-repo
severity: Medium
source: review of p0h-01-stable-session-identity round 1, 2026-12-19 (findings 1, 2 and 6)
created: 2026-12-19
claimed_by: s-Prashants-MacBook-Pro-312bee73
claimed_at: 2026-12-20T09:40:53+0530
branch: card/p0f-23-checkout-identity-edge-cases
review_round: 1
---

# p0f-23-checkout-identity-edge-cases — Make the copied-checkout check match what it claims to detect

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

The check compares path strings, so it errs both ways. The same directory reached
with different letter case (`.../review1/mv1` and `.../REVIEW1/mv1` on a
case-insensitive macOS volume) is refused as "copied or moved", and following the
advice to delete the file strands cards under the old name. A copy that sits at the
same absolute path, such as a checkout synced to a second Mac with the same username,
keeps the identity unnoticed, while `claim-protocol.md` says a copy is refused.
Separately, if `ln` fails because the filesystem has no hard links, the message says
the identity file is damaged and to delete it, when no file exists.

## Acceptance criteria

- [x] AC1 — Given one checkout reached through two letter-case spellings, when the
      identity is resolved through each, then both succeed and match.
- [x] AC2 — Given a copy at the same absolute path on another machine, then it is
      refused, or `claim-protocol.md#session-identity` states plainly that it is not.
- [x] AC3 — Given `ln` fails and no identity file exists, then the message says the
      identity could not be stored and does not call the file damaged.
- [x] AC4 — Each behaviour has a check that fails without the fix.

## Files to load

| Path | Why |
|---|---|
| `factory/scripts/lib.sh` | `checkout_session_id()` |
| `factory/scripts/tests/session-identity.sh` | the suite to extend |
| `factory/standards/claim-protocol.md` | §Session identity |

## Out of scope

- The recovery command printed by `release.sh` → `p0f-25`.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist on 2026-12-20, 0 items fixed.

## Review

**What changed, per criterion**

| AC | Change | Checked by |
|---|---|---|
| 1 | Compares the directories themselves (`-ef`), not their spelling | `tests/session-identity.sh` "23 AC1", and through a symlink |
| 2 | Stated in `claim-protocol.md#session-identity`, with what to delete | "23 AC2" |
| 3 | Says it could not store the identity, and leaves no file behind | "23 AC3", with a stand-in `ln` that always fails |
| 4 | 3 checks fail on the old scripts | Finished suite run on both versions |

- Reviewer agent: `reviewer-code`
- Round 1: 2026-12-20, independent `reviewer-code` agent

```
VERDICT: PASS

No findings.

Notes: tried letter case, symlinks, a symlinked parent, copies, case-only renames, new and moved git worktrees.
```

- Round 2: pending (must be a **fresh** reviewer)

## Handoff log

- 2026-12-19 sess-p0h01: filed from the round-1 review of p0h-01.
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: claimed.
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: closed all 4 criteria. A moved checkout is still refused. Next: independent review by `reviewer-code`.
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: released to review/ (round 1). all criteria closed
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: released to done/. round 1 PASS
