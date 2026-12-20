---
id: p1-25-verification-wording
title: Say exactly what is open and how far a verdict reaches
phase: 1
agent: researcher
status: in-progress
modules: []
depends_on: [p1-24-verification-leftovers]
repo: knowledge-repo
severity: Medium
source: review of p1-24-verification-leftovers round 1, 2026-12-21
claimed_by: s-Prashants-MacBook-Pro-2bf63931
claimed_at: 2026-12-21T00:31:30+0530
branch: 
created: 2026-12-21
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

- [ ] AC1 (Medium) — `competitors` C5.2 no longer names a failure that cannot happen.
      https://makepdfbook.com/english lists the same six prices for the same A5 page counts, and says that
      the price is the same per page in seven languages, English among them. So the row carries no High,
      and the note on C5.3 no longer doubts the language. If C5.2 was corrected meanwhile to cite that
      page, a fresh `research-verifier` has judged the new text.
- [ ] AC2 (Medium) — `verification-log.md` §Findings calls the open points of `competitors` C5.2 and
      `payments-india` C7.4 what they are: new points from the second check, not remains of the old ones.
      It says where each is filed, or that it is closed.
- [ ] AC3 (Medium) — The log states when a part that no page says in so many words makes a row `PARTIAL`,
      and all rows follow it. Now `pdf-rendering` C9.5 and `image-consistency` C6.3 are `CONFIRMED`, while
      `competitors` C2.5, `ai-cost` C4.1 and `ai-cost` C7.1 are `PARTIAL` for the same kind of gap.
      For C9.5, the pages say "runs without stopping" and also "An instance can stop at any time".
- [ ] AC4 — The counts in the log and in each changed row file match the rows.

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

- [ ] Checked against `factory/agents/reviewer-research.md`'s checklist on <date>, <n> items fixed.

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-research`
- Round 1: pending
- Round 2: pending

## Handoff log

- 2026-12-21 s-Prashants-MacBook-Pro-2bf63931: filed from round 1 of `p1-24`.
- 2026-12-21 s-Prashants-MacBook-Pro-2bf63931: claimed.
