---
id: p1-22-correct-ai-cost
title: Correct the 2 claims on AI cost that the verification did not bear out
phase: 1
agent: researcher
status: done
modules: []
depends_on: [p1-07-verification-pass]
repo: knowledge-repo
severity: Critical
source: p1-07-verification-pass, findings against p1-05-research-ai-cost, 2026-12-21
claimed_by: s-Prashants-MacBook-Pro-312bee73
claimed_at: 2026-12-21T00:18:37+0530
branch: 
created: 2026-12-21
review_round: 1
review_lines: 1
---

# p1-22-correct-ai-cost — Correct the 2 claims on AI cost that the verification did not bear out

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

`research/ai-cost.md` says what its sources say in C1.6, C4.4. Until then a spec has to cite
`research/verification-ai-cost.md`, which lists the part that holds, and not the claim itself.

## Findings

Filed against `p1-05-research-ai-cost`. The evidence is in the row of each claim in `research/verification-ai-cost.md`.

| Claim | Severity | Verdict | What does not hold | Concrete failure |
|---|---|---|---|---|
| C1.6 | High | PARTIAL | Paid data is used in the invite-only Contributor tier, which gives 50% off for it | A privacy promise to users would rest on it, and the cheaper tier would break that promise |
| C4.4 | Critical | UNSOURCED | That a failed chapter costs exactly one more writing pass and one more judge pass is our own assumption. C5 sets "One attempt at everything" | A retry budget under the ₹20 target would take it for a fact; unlike its neighbours, the claim has no tag |

C4.4 is Critical because it is the one estimate of ours in C4 and C5 without a tag: whoever plans retries
under the ₹20 target would take it for a fact.

## Acceptance criteria

- [x] AC1 — Each claim in the table says only what its source says, with the missing condition added, or carries
      an `UNVERIFIED` tag, or is marked as our own reading.
- [x] AC2 — No claim id changes. Every other place in the file that repeats a corrected part agrees with it.
- [x] AC3 — A fresh `research-verifier` checked each changed claim by the skill's method. It is not run by the
      session that made the change. The row in `research/verification-ai-cost.md` shows the new verdict.
- [x] AC4 — The counts and findings in `research/verification-log.md` and in the row file match the new rows.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/researcher.md` | role |
| `factory/skills/research-with-verification/SKILL.md` | how claims are written and verified |
| `research/ai-cost.md` (C1, C4) | the claims to correct |
| `research/verification-ai-cost.md` | what holds, what does not, and the quotes |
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
| 1 | C1.6 the Contributor tier is named as the exception. C4.4 is tagged `UNVERIFIED` as our own assumption, with Low confidence | The Contributor tables on Google's price page |
| 2 | The open question on failed chapters points to the assumption. No claim id changed | Searched the file for each corrected fact |
| 3 | Fresh `research-verifier` agents, run by the session `s-Prashants-MacBook-Pro-2bf63931`, which wrote none of the claims. C1.6 is `CONFIRMED`. C4.4 stays `UNSOURCED`; it carries the tag now, so it is no finding | `research/verification-ai-cost.md`, and the second check in `verification-log.md` |
| 4 | The same session updated the rows, the counts and the findings | Counted the rows of the file and compared them with both |

- Reviewer agent: `reviewer-research`
- Round 1: 2026-12-21, independent `reviewer-research` agent

```
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|---|---|---|---|
| – | – | – | none | – |

Notes: all four criteria hold. On Google's price page, read to its end, paid data is used only in the Contributor tables. C4.4 opens with the tag and its sum is conditional and right. The ₹20 paragraph and the C5 setup both leave retries out. 36 ids, 36 rows; counted 19 / 9 / 0 / 8, as the row file and the log say.
Not checked: who made each commit (no git access).
```
- Round 2: pending

## Handoff log

- 2026-12-21 s-Prashants-MacBook-Pro-2bf63931: filed from the verification pass, `p1-07`.
- 2026-12-21 s-Prashants-MacBook-Pro-312bee73: claimed.
- 2026-12-21 s-Prashants-MacBook-Pro-312bee73: corrected the claims; the second check was run by the session `s-Prashants-MacBook-Pro-2bf63931`. Next: independent review by `reviewer-research`.
- 2026-12-21 s-Prashants-MacBook-Pro-312bee73: released to review/ (round 1). all criteria closed
- 2026-12-21 s-Prashants-MacBook-Pro-312bee73: released to done/. round 1 PASS
