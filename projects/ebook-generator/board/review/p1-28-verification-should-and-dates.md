---
id: p1-28-verification-should-and-dates
title: One more "must" for "should", and what the Date column means
phase: 1
agent: researcher
status: review
modules: []
depends_on: [p1-26-verification-notes]
repo: knowledge-repo
severity: Medium
source: review of p1-26-verification-notes round 1, 2026-12-21
claimed_by: s-Prashants-MacBook-Pro-2bf63931
claimed_at: 2026-12-21T05:22:25+0530
branch: 
created: 2026-12-21
review_round: 1
review_lines: 1
---

# p1-28-verification-should-and-dates — One more "must" for "should", and what the Date column means

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

The rule in `verification-log.md` §How far a verdict reaches gives one verdict for one kind of gap, and every row
follows it. Do this **before `p1-08`**, which copies verdicts.

Source: review of p1-26-verification-notes round 1.

## Acceptance criteria

- [x] AC1 (Medium) — `book-design` C6.3 says "the whole KDP file must be set up with bleed"; the page
      (KDP GVBQ3CMEQW3W2VL6) says "your entire file should be set up with bleed." The row is `PARTIAL` with that part,
      or its note says why "must" holds. The log no longer says that the search for such wording found only two rows.
- [x] AC2 (Low) — The note on `book-design` C6.5 no longer says that the claim's "recommended" is not on the page:
      the page says "recommended to be a minimum of 0.5 inches".
- [x] AC3 (Low) — In the 11 rows the session lowered, the Date column means the same thing on every row (the
      verifier's date, or the session's), and the row file or the log says which. Now C9.5 shows the session's.
- [x] AC4 — The counts in the log and in each changed row file match the rows.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/researcher.md` | role |
| `factory/skills/research-with-verification/SKILL.md` §Pass 2 | what each verdict means, and what becomes a finding |
| `research/verification-log.md` | §Counts, §How far a verdict reaches |
| `research/verification-book-design.md` | C6.3, the note on C6.5 |
| `research/verification-pdf-rendering.md` | C9.5 |

## Leftovers

None yet.

## Out of scope

- The claims themselves, which belong to the session that wrote the research.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-research.md`'s checklist (verification card) on 2026-12-21, 0 items fixed.

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-research`

| Criterion | Evidence |
|---|---|
| AC1 | `book-design` C6.3 is `PARTIAL`, no finding, quoting "should". Every `CONFIRMED` claim that says "must", "only", "always", "never" or the like was set beside its quote and its verifier's answer: no other says more than its page. The log says so, instead of "found only two rows" |
| AC2 | The C6.5 note quotes "recommended to be a minimum of 0.5 inches" and says only that the claim leaves out "minimum" |
| AC3 | The Date column keeps the verifier's date on all 12 lowered rows (C9.5 back to 2026-12-20); the Verifier column carries "lowered by the session, 2026-12-21"; the log's "Who set the verdicts" says which is which |
| AC4 | Counted by script: 228, 60, 0, 20; 308 rows; each head equals the log |

- Round 1: pending
- Round 2: pending

## Handoff log

- 2026-12-21 s-Prashants-MacBook-Pro-2bf63931: filed from round 1 of `p1-26`.
- 2026-12-21 s-Prashants-MacBook-Pro-2bf63931: claimed.
- 2026-12-21 s-Prashants-MacBook-Pro-2bf63931: claimed; all four criteria done. Next: independent review.
- 2026-12-21 s-Prashants-MacBook-Pro-2bf63931: released to review/ (round 1). C6.3 PARTIAL; dates; 228/60/0/20
