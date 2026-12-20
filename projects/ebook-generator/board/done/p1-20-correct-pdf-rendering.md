---
id: p1-20-correct-pdf-rendering
title: Correct the 2 claims on PDF rendering that the verification did not bear out
phase: 1
agent: researcher
status: done
modules: []
depends_on: [p1-07-verification-pass]
repo: knowledge-repo
severity: High
source: p1-07-verification-pass, findings against p1-03-research-pdf-rendering, 2026-12-21
claimed_by: s-Prashants-MacBook-Pro-312bee73
claimed_at: 2026-12-21T00:18:57+0530
branch: 
created: 2026-12-21
review_round: 1
review_lines: 1
---

# p1-20-correct-pdf-rendering — Correct the 2 claims on PDF rendering that the verification did not bear out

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

`research/pdf-rendering.md` says what its sources say in C4.3, C9.2. Until then a spec has to cite
`research/verification-pdf-rendering.md`, which lists the part that holds, and not the claim itself.

## Findings

Filed against `p1-03-research-pdf-rendering`. The evidence is in the row of each claim in `research/verification-pdf-rendering.md`.

| Claim | Severity | Verdict | What does not hold | Concrete failure |
|---|---|---|---|---|
| C4.3 | High | PARTIAL | Not only large tables are slow: "Tables are known to be slow", most of all across pages | The choice of engine for workbooks, which are full of tables, would underrate the risk |
| C9.2 | High | PARTIAL | No event limit only with `workflow` 5.2.3 or later. The 2 GB and 50 MB leave out stream data | A design for long jobs on an older version would hit a limit it was told is not there |

## Acceptance criteria

- [x] AC1 — Each claim in the table says only what its source says, with the missing condition added, or carries
      an `UNVERIFIED` tag, or is marked as our own reading.
- [x] AC2 — No claim id changes. Every other place in the file that repeats a corrected part agrees with it.
- [x] AC3 — A fresh `research-verifier` checked each changed claim by the skill's method. It is not run by the
      session that made the change. The row in `research/verification-pdf-rendering.md` shows the new verdict.
- [x] AC4 — The counts and findings in `research/verification-log.md` and in the row file match the new rows.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/researcher.md` | role |
| `factory/skills/research-with-verification/SKILL.md` | how claims are written and verified |
| `research/pdf-rendering.md` (C4, C9) | the claims to correct |
| `research/verification-pdf-rendering.md` | what holds, what does not, and the quotes |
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
| 1 | C4.3 all tables are slow, most of all over several pages. C9.2 no event limit only with `workflow` 5.2.3 or later and snapshotting; the two limits leave out stream data | WeasyPrint's page of common use cases and Vercel's page of workflow limits |
| 2 | Nothing else in the file repeats them. No claim id changed | Searched the file for each corrected fact |
| 3 | Fresh `research-verifier` agents, run by the session `s-Prashants-MacBook-Pro-2bf63931`, which wrote none of the claims. Both are `CONFIRMED` | `research/verification-pdf-rendering.md`, and the second check in `verification-log.md` |
| 4 | The same session updated the rows, the counts and the findings | Counted the rows of the file and compared them with both |

- Reviewer agent: `reviewer-research`
- Round 1: 2026-12-21, independent `reviewer-research` agent

```
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|---|---|---|---|
| – | – | – | none | – |

Notes: all four criteria hold. C4.3 and C9.2 checked on all four cited pages; the correction added nothing that they do not say. 58 ids, 58 rows; counted 43 / 7 / 0 / 8, as the row file and the log say.
Not checked: who made each commit (no git access); the WeasyPrint and GitHub pages came as extracts.
```
- Round 2: pending

## Handoff log

- 2026-12-21 s-Prashants-MacBook-Pro-2bf63931: filed from the verification pass, `p1-07`.
- 2026-12-21 s-Prashants-MacBook-Pro-312bee73: claimed.
- 2026-12-21 s-Prashants-MacBook-Pro-312bee73: corrected the claims; the second check was run by the session `s-Prashants-MacBook-Pro-2bf63931`. Next: independent review by `reviewer-research`.
- 2026-12-21 s-Prashants-MacBook-Pro-312bee73: released to review/ (round 1). all criteria closed
- 2026-12-21 s-Prashants-MacBook-Pro-312bee73: released to done/. round 1 PASS
