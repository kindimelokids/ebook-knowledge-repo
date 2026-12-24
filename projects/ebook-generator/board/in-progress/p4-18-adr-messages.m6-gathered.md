---
id: p4-18-adr-messages.m6-gathered
title: "Messages ADR: other-contact fallback vs AC14, threshold derivations"
phase: 4
agent: architect
reviewer: reviewer-architecture
status: in-progress
modules: [projects/ebook-generator/adr/0008-email-and-sms.md, projects/ebook-generator/adr/INDEX.md]
depends_on: [p4-18-adr-messages.m5-gathered]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-fad310b9
claimed_at: 2026-12-25T01:52:16+0530
branch: 
created: 2026-12-24
review_round: 1
review_lines: 1
---

# p4-18-adr-messages.m6-gathered — Messages ADR: other-contact fallback vs AC14, threshold derivations

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Gathered per speed-up (b). Source: `p4-18-adr-messages.m5-gathered` round 1 (quoted on its done card).

## Acceptance criteria

- [x] AC1 — Findings 1-2 of `p4-18-adr-messages.m5-gathered`'s round 1 are closed: the other-contact fallback is set against f09 AC14 ('by email and in the app') and OQ7 asks the owner whether a text alone may gate a debit; the threshold derivations (₹2,100 = 3 × ₹700, (d)'s rule, +91 to India as the author's choice) are restored.
- [x] AC2 — OQ2 still equals ADR 0007's OQ1 word for word; ≤300 lines; INDEX exact.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/architect.md` | role |
| `factory/standards/definition-of-done.md` | §the four Architecture gates |
| `factory/agents/reviewer-architecture.md` | the checklist this card is graded against |
| `projects/ebook-generator/board/HANDOFF.md` | §Decisions made since KICKOFF |
| `projects/ebook-generator/research/INDEX.md` | which claims may be cited |
| `projects/ebook-generator/board/done/p4-18-adr-messages.m5-gathered.md` | the findings |
| `projects/ebook-generator/adr/0008-email-and-sms.md` | the ADR |
| `projects/ebook-generator/adr/0007-sign-in.md` | §Limits |
| `projects/ebook-generator/specs/features/feature-09-payments.md` | AC14 |

## Out of scope

- Owner answers.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-architecture.md`'s checklist on 2026-12-25, 1 item fixed.

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-architecture`
- Round 1: FAIL (0 Critical, 1 High), reviewer-architecture, 2026-12-25, pinned 2fc62cf
  ```
  VERDICT: FAIL
  | # | Severity | Where | Finding |
  |---|---|---|---|
  | 1 | High | 0008:85-87 (with F4 (b) :114, pending period :81-83) | the interim "a text-only Sent may not gate a debit" has no exit: a delivered text produces Sent, not Dropped, so neither F4 (a) nor (b) acts; email suppressed + phone: renewal pending on D forever (and AC24 retries), breaking the 10-day bound; unclear whether a phone-only user's first notice (text-only by design, :169, :222) is barred too |
  OQ7 sub-question matches HANDOFF; thresholds recomputed ((a) 3,330/6,000; (b) 832.5/1,500; (b2) 832.5/2,490; (c) 2,100/3,000 + pools; (d) formula); "(author's choice)" on +91; trims lose no fact; OQ2 = 0007 OQ1; 300 lines, INDEX exact.
  ```
- Round 2: pending (only after a round-1 FAIL; a fresh reviewer)

## Handoff log

- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: filed from `p4-18-adr-messages.m5-gathered`'s round-1 PASS.
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: claimed.
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9 (architect): `adr/0008-email-and-sms.md` 300 lines, INDEX row exact, OQ2 = 0007 OQ1. AC1: Decision 7 says a text-only re-send (email suppressed) departs from f09 AC14's "by email and in the app" and gates no debit until OQ7 answers; OQ7 asks it, worded as in HANDOFF; thresholds show their arithmetic again ((a) 3 x ₹1,110 / 3 x ₹2,000; (b2) 3 x ₹830; (c) ₹2,100 = 3 x ₹700, L4's cheap part, ₹3,000 = 3 x ₹1,000; (d) 3 x the owner's daily caps on the parts each balance reaches), +91 to India's balance marked the author's choice. Pre-flight: trimmed 305 -> 300.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: written by a architect agent, for review. text-only re-send departs from f09 AC14; it does not allow a debit until the owner answers OQ7 (new sub-question matches HANDOFF); threshold derivations restored, (d) as a formula, +91 to India the author's choice.
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 1). for review
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: round 1 FAIL (1 High) -> in-progress.
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: released to in-progress/. round 1 FAIL: 1 High
