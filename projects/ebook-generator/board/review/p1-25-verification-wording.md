---
id: p1-25-verification-wording
title: Say exactly what is open and how far a verdict reaches
phase: 1
agent: researcher
status: review
modules: []
depends_on: [p1-24-verification-leftovers]
repo: knowledge-repo
severity: Medium
source: review of p1-24-verification-leftovers round 1, 2026-12-21
claimed_by: s-Prashants-MacBook-Pro-2bf63931
claimed_at: 2026-12-21T00:31:30+0530
branch: 
created: 2026-12-21
review_round: 1
review_lines: 1
---

# p1-25-verification-wording — Say exactly what is open and how far a verdict reaches

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

The verification files describe the open findings as they are, and one rule decides when a part that no
page states lowers a verdict. Do this **before `p1-08`**, which copies verdicts from them.

Source: review of p1-24-verification-leftovers round 1.

## Acceptance criteria

- [x] AC1 (Medium) — `competitors` C5.2 no longer names a failure that cannot happen.
      https://makepdfbook.com/english lists the same six prices for the same A5 page counts, and says that
      the price is the same per page in seven languages, English among them. So the row carries no High,
      and the note on C5.3 no longer doubts the language. If C5.2 was corrected meanwhile to cite that
      page, a fresh `research-verifier` has judged the new text.
- [x] AC2 (Medium) — `verification-log.md` §Findings calls the open points of `competitors` C5.2 and
      `payments-india` C7.4 what they are: new points from the second check, not remains of the old ones.
      It says where each is filed, or that it is closed.
- [x] AC3 (Medium) — The log states when a part that no page says in so many words makes a row `PARTIAL`,
      and all rows follow it. Now `pdf-rendering` C9.5 and `image-consistency` C6.3 are `CONFIRMED`, while
      `competitors` C2.5, `ai-cost` C4.1 and `ai-cost` C7.1 are `PARTIAL` for the same kind of gap.
      For C9.5, the pages say "runs without stopping" and also "An instance can stop at any time".
- [x] AC4 — The counts in the log and in each changed row file match the rows.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/researcher.md` | role |
| `factory/skills/research-with-verification/SKILL.md` §Pass 2 | what each verdict means, and what becomes a finding |
| `research/verification-log.md` | §Findings, §The second check |
| `research/verification-competitors.md` | C2.5, C5.2, the note on C5.3 |
| `research/verification-pdf-rendering.md` | C9.5 and its note |
| `research/verification-image-consistency.md` | C6.3 and its note |
| `research/verification-ai-cost.md` | C4.1, C7.1 |
| `research/verification-payments-india.md` | C7.4 |

## Out of scope

- The claims themselves: `p1-18` and `p1-23` correct C5.2 and C7.4.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-research.md`'s checklist (verification card) on 2026-12-21, 1 item fixed
      (the log did not say that the search for inferred parts was by keyword).

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-research`

| Criterion | Evidence |
|---|---|
| AC1 | `4320cea` made C5.2 cite the English page. `competitors-C5-r3`, a fresh agent, opened both pages: `CONFIRMED`. The entry in "What does not hold" is gone, and the note on C5.3 is rewritten |
| AC2 | Log §Findings: "No finding is open", with what each of the two points was and how it closed. `payments-india-C7-r3` gave C7.4 `PARTIAL`; the row says what fails and why that is no finding |
| AC3 | Log §How far a verdict reaches. C9.5 is now `PARTIAL`; C6.3 stays `CONFIRMED`, and its note says from what it follows |
| AC4 | Verdicts counted by script in all six row files: 236, 52, 0, 20, the same as each head and the log. 308 rows, ids as in the research files, no quote over 25 words |

- Round 1: pending
- Round 2: pending

## Handoff log

- 2026-12-21 s-Prashants-MacBook-Pro-2bf63931: filed from round 1 of `p1-24`.
- 2026-12-21 s-Prashants-MacBook-Pro-2bf63931: claimed.
- 2026-12-21 s-Prashants-MacBook-Pro-2bf63931: three reworded claims checked by fresh verifiers, all four criteria done. Next: independent review.
- 2026-12-21 s-Prashants-MacBook-Pro-2bf63931: released to review/ (round 1). three reworded claims checked; rule for unstated parts; counts 236/52/0/20
