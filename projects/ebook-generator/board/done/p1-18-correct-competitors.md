---
id: p1-18-correct-competitors
title: Correct the 5 claims on competitors that the verification did not bear out
phase: 1
agent: researcher
status: done
modules: []
depends_on: [p1-07-verification-pass]
repo: knowledge-repo
severity: High
source: p1-07-verification-pass, findings against p1-01-research-competitors, 2026-12-21
claimed_by: s-Prashants-MacBook-Pro-312bee73
claimed_at: 2026-12-21T00:18:44+0530
branch: 
created: 2026-12-21
review_round: 1
review_lines: 1
---

# p1-18-correct-competitors — Correct the 5 claims on competitors that the verification did not bear out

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

`research/competitors.md` says what its sources say in C3.1, C3.2, C5.2, C11.4, C8.1. Until then a spec has to cite
`research/verification-competitors.md`, which lists the part that holds, and not the claim itself.

## Findings

Filed against `p1-01-research-competitors`. The evidence is in the row of each claim in `research/verification-competitors.md`.

| Claim | Severity | Verdict | What does not hold | Concrete failure |
|---|---|---|---|---|
| C3.1 | High | PARTIAL | The price does not follow from the page count alone. It follows the words written, which depend on pages, text size and paper size | A spec for price tiers by page count would copy the wrong model |
| C3.2 | High | PARTIAL | Left out: the buyer must write within 7 days of the order, and a refund comes only if the book cannot be corrected | A page-count promise and refund policy would copy a more generous rule than the source's |
| C5.2 | High | PARTIAL | ₹139 is not the lowest price listed: Scan to Book is "25 pages ₹124". The page counts are for 9.5 pt text, which the claim does not say | Price tiers for India would be set against a wrong floor, and against pages of unusually small text |
| C11.4 | High | PARTIAL | No limit of 10 is given for AI images; 10 is the limit for the buyer's own photos | A limit on images per book would cite a limit that the source does not give |
| C8.1 | High | PARTIAL | It does not only charge per book: it also offers monthly plans | The choice between paying per book and a plan would cite it as a pure pay-per-book rival |

## Acceptance criteria

- [x] AC1 — Each claim in the table says only what its source says, with the missing condition added, or carries
      an `UNVERIFIED` tag, or is marked as our own reading.
- [x] AC2 — No claim id changes. Every other place in the file that repeats a corrected part agrees with it.
- [x] AC3 — A fresh `research-verifier` checked each changed claim by the skill's method. It is not run by the
      session that made the change. The row in `research/verification-competitors.md` shows the new verdict.
- [x] AC4 — The counts and findings in `research/verification-log.md` and in the row file match the new rows.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/researcher.md` | role |
| `factory/skills/research-with-verification/SKILL.md` | how claims are written and verified |
| `research/competitors.md` (C3, C5, C8, C11) | the claims to correct |
| `research/verification-competitors.md` | what holds, what does not, and the quotes |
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
| 1 | C3.1 the price follows the words written. C3.2 the 7 days, and a refund only if the book cannot be corrected. C5.2 AI-written books only, 9.5 pt, the same price in seven languages, Scan to Book at ₹124. C8.1 monthly plans. C11.4 no limit stated for AI images | MakePDFBook's English, home, refund and order pages and InkStantAI's page, read in full |
| 2 | The answers to questions 2 and 4 under "Answers in brief". No claim id changed | Searched the file for each corrected fact |
| 3 | Fresh `research-verifier` agents, run by the session `s-Prashants-MacBook-Pro-2bf63931`, which wrote none of the claims. C5.2 was reworded once more after its second check and then checked again | `research/verification-competitors.md`, and the second check in `verification-log.md` |
| 4 | The same session updated the rows, the counts and the findings | Counted the rows of the file and compared them with both |

- Reviewer agent: `reviewer-research`
- Round 1: 2026-12-21, independent `reviewer-research` agent

```
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|---|---|---|---|
| – | – | – | none | – |

Notes: all four criteria hold. Every cited page fetched; none of the corrections adds anything the source does not say. 69 ids, unchanged; counted 61 / 6 / 0 / 2, as the row file and the log say.
Not checked: who authored the commit with the last rewording (no git access); which pages the verifiers opened.
```
- Round 2: pending

## Handoff log

- 2026-12-21 s-Prashants-MacBook-Pro-2bf63931: filed from the verification pass, `p1-07`.
- 2026-12-21 s-Prashants-MacBook-Pro-312bee73: claimed.
- 2026-12-21 s-Prashants-MacBook-Pro-312bee73: corrected the claims; the second check was run by the session `s-Prashants-MacBook-Pro-2bf63931`. Next: independent review by `reviewer-research`.
- 2026-12-21 s-Prashants-MacBook-Pro-312bee73: released to review/ (round 1). all criteria closed
- 2026-12-21 s-Prashants-MacBook-Pro-312bee73: released to done/. round 1 PASS
