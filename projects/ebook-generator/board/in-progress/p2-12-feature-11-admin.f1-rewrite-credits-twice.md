---
id: p2-12-feature-11-admin.f1-rewrite-credits-twice
title: "Fix surviving finding — a rewrite's credits returned twice (feature 11)"
phase: 2
agent: spec-writer
status: in-progress
modules: []
depends_on: []
repo: knowledge-repo
severity: High
parent: p2-12-feature-11-admin
depth: 1
source: review of p2-12-feature-11-admin round 2, 2026-12-22
created: 2026-12-22
claimed_by: s-Prashants-MacBook-Pro-6c0b6972
claimed_at: 2026-12-22T11:09:42+0530
branch: 
---

# p2-12-feature-11-admin.f1-rewrite-credits-twice — fix surviving finding: rewrite-credits-twice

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

Paste the reviewer's row and its concrete failure from `p2-12-feature-11-admin`'s round-2 verdict,
**unedited**. Rewriting it is how a finding becomes a different, easier problem.

> | 1 | High | projects/ebook-generator/specs/features/feature-11-admin.md:106-108, 117-126 (AC22, AC25, AC26) | The round-1 finding 1 fix blocks double payment for a **book**, but not for a **rewrite's credits**. AC25 blocks it in one direction only: an admin return (AC22) of credits that were already returned is refused. The other direction is not blocked: after an admin return, a failed fix through the rewrite's own 7-day window still returns that rewrite's credits under F10/R41/R50. AC25's "returns nothing" clause applies only to a refunded *book*, and AC26's "unless" applies only to a refunded book. So the Q13 claim that "nothing is paid twice" is not true | Day 0: book delivered. Day 10: the user spends 5 credits rewriting chapter 3. Day 11: the user complains and the admin returns the 5 credits (AC22). Day 12: after the book's 7 days, the user asks for a fix of chapter 3 within the rewrite's window, or the admin triggers one under AC26. The fix fails. F10/R50 returns the credits of every covered rewrite whose window is open, so the 5 credits come back a second time. The user gets 10 credits for a 5-credit rewrite, and no criterion in this file lets a test-writer catch it |

## Reproduction

```sh
grep -n 'AC22\|AC25\|AC26' projects/ebook-generator/specs/features/feature-11-admin.md
grep -n 'R41\|R50' projects/ebook-generator/specs/TRACEABILITY.md
```

Then walk the day 0 / 10 / 11 / 12 scenario above through AC22, AC25, AC26 and SPEC F10.

Observed 2026-12-22: AC25's "returns nothing" and AC26's "unless" name only a refunded book; nothing in the
file stops F10/R50 returning a rewrite's credits that AC22 already returned, so the scenario ends with 10
credits back for a 5-credit rewrite.

## Acceptance criteria

- [ ] AC1 — Given the input in the reproduction, when it is run, then the defect
      is gone — shown by that same reproduction now producing exactly 5 credits back in all, with the criterion
      that says so cited by AC number in `feature-11-admin.md`.
- [ ] AC2 — The **class** is addressed, not only this instance: state where else
      this shape occurs and what was found. Walk every path that gives credits or money back for one thing — F3's
      failed order, F7's failed rewrite or check (R38, R42), F10's failed fix (R12, R41, R50), and the admin's AC22,
      AC23 and AC24 — in every order, and show each pays at most once. Any choice with more than one real answer is
      asked of the owner (`spec-interview`), or taken as the recommended option under the owner's delegation of
      2026-12-22 and recorded as "owner-delegated 2026-12-22", and listed for `p2-15`.
- [ ] AC3 — A regression check fails without the fix: a Given/when/then criterion in `feature-11-admin.md`
      that states the reproduction's scenario and its outcome, and that the file as it stood at the parent's
      round 2 does not satisfy.

If the finding is disputed, AC1 becomes "determine whether the finding is real,
with evidence"; closing with "it was not, and here is why" is a valid outcome.

## Files to load

| Path | Why |
|---|---|
| `projects/ebook-generator/specs/features/feature-11-admin.md` | the defect |
| `projects/ebook-generator/specs/SPEC.md` (F3, F7, F10, F11), `specs/TRACEABILITY.md` (R12, R38, R41, R42, R50) | the other return paths |
| `projects/ebook-generator/board/done/p2-12-feature-11-admin.md` | the parent's round-2 verdict |

## Out of scope

- The parent card's other scope — it passed and is closed.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-spec.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-spec`
- Round 1: pending — **not** a reviewer who graded either round of `p2-12-feature-11-admin`
- Round 2: pending — fresh

## Handoff log

- 2026-12-22 s-Prashants-MacBook-Pro-6c0b6972: created by split.sh from p2-12-feature-11-admin round 2 (depth 1).
- 2026-12-22 s-Prashants-MacBook-Pro-6c0b6972: claimed.
