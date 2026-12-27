---
id: p1-21-correct-image-consistency
title: Correct the claim on image consistency that the verification did not bear out
phase: 1
agent: researcher
status: done
modules: []
depends_on: [p1-07-verification-pass]
repo: knowledge-repo
severity: High
source: p1-07-verification-pass, findings against p1-04-research-image-consistency, 2026-12-21
claimed_by: s-Prashants-MacBook-Pro-312bee73
claimed_at: 2026-12-21T00:19:03+0530
branch: 
created: 2026-12-21
review_round: 1
review_lines: 1
---

# p1-21-correct-image-consistency — Correct the claim on image consistency that the verification did not bear out

## INDEX
1. [Goal](#goal)
2. [Findings](#findings) — what to correct
3. [Acceptance criteria](#acceptance-criteria)
4. [Files to load](#files-to-load)
5. [Out of scope](#out-of-scope)
6. [Pre-flight](#pre-flight)
7. [Review](#review)
8. [Handoff log](#handoff-log)

## Goal

`research/image-consistency.md` says what its sources say in C3.5. Until then a spec has to cite
`research/verification-image-consistency.md`, which lists the part that holds, and not the claim itself.

## Findings

Filed against `p1-04-research-image-consistency`. The evidence is in the row of each claim in `research/verification-image-consistency.md`.

| Claim | Severity | Verdict | What does not hold | Concrete failure |
|---|---|---|---|---|
| C3.5 | High | PARTIAL | "So they need access to it" is on none of the pages: it is our inference. "Without training" is explicit for ConsiStory only | These methods would be ruled out for hosted models on a ground that reads as sourced |

## Acceptance criteria

- [x] AC1 — Each claim in the table says only what its source says, with the missing condition added, or carries
      an `UNVERIFIED` tag, or is marked as our own reading.
- [x] AC2 — No claim id changes. Every other place in the file that repeats a corrected part agrees with it.
- [x] AC3 — A fresh `research-verifier` checked each changed claim by the skill's method. It is not run by the
      session that made the change. The row in `research/verification-image-consistency.md` shows the new verdict.
- [x] AC4 — The counts and findings in `research/verification-log.md` and in the row file match the new rows.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/researcher.md` | role |
| `factory/skills/research-with-verification/SKILL.md` | how claims are written and verified |
| `research/image-consistency.md` (C3) | the claims to correct |
| `research/verification-image-consistency.md` | what holds, what does not, and the quotes |
| `research/verification-log.md` | the prompt for a verifier, and the counts to update |

## Out of scope

- Claims that the row file lists as `PARTIAL` without a finding. They may be put right on the way, under AC3 and AC4.
- New research, and any decision or recommendation.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-research.md`'s checklist on 2026-12-21, 0 items fixed.

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

**What changed, per criterion**

| AC | Change | Checked by |
|---|---|---|
| 1 | C3.5 "without training" only for ConsiStory; the need for access to the model is marked as our own reading | The evidence in the row of the first check |
| 2 | Nothing else in the file repeats it. No claim id changed | Searched the file for each corrected fact |
| 3 | Fresh `research-verifier` agents, run by the session `s-Prashants-MacBook-Pro-2bf63931`, which wrote none of the claims. `PARTIAL` without a finding: the claim says itself which part is our reading | `research/verification-image-consistency.md`, and the second check in `verification-log.md` |
| 4 | The same session updated the rows, the counts and the findings | Counted the rows of the file and compared them with both |

- Reviewer agent: `reviewer-research`
- Round 1: 2026-12-21, independent `reviewer-research` agent

```
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|---|---|---|---|
| – | – | – | none | – |

Notes: all four criteria hold. All three abstract pages opened: "training-free" stands only on ConsiStory's, and access to the model on none, as the claim says. 41 ids, 41 rows; counted 32 / 8 / 0 / 1, as the row file and the log say. The row says openly why `CONFIRMED` was lowered to `PARTIAL`.
Not checked: the full papers; who made each commit (no git access).
```
- Round 2: pending

## Handoff log

- 2026-12-21 s-Prashants-MacBook-Pro-2bf63931: filed from the verification pass, `p1-07`.
- 2026-12-21 s-Prashants-MacBook-Pro-312bee73: claimed.
- 2026-12-21 s-Prashants-MacBook-Pro-312bee73: corrected the claims; the second check was run by the session `s-Prashants-MacBook-Pro-2bf63931`. Next: independent review by `reviewer-research`.
- 2026-12-21 s-Prashants-MacBook-Pro-312bee73: released to review/ (round 1). all criteria closed
- 2026-12-21 s-Prashants-MacBook-Pro-312bee73: released to done/. round 1 PASS
