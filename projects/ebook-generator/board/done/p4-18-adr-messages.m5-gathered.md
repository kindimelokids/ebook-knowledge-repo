---
id: p4-18-adr-messages.m5-gathered
title: "Messages ADR: gathered findings (immediate Dropped, OQ7 limits)"
phase: 4
agent: architect
reviewer: reviewer-architecture
status: done
modules: [projects/ebook-generator/adr/0008-email-and-sms.md, projects/ebook-generator/adr/INDEX.md]
depends_on: [p4-18-adr-messages.m4-gathered]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-fad310b9
claimed_at: 2026-12-25T01:41:57+0530
branch: 
created: 2026-12-24
review_round: 1
review_lines: 1
---

# p4-18-adr-messages.m5-gathered — Messages ADR: gathered findings (immediate Dropped, OQ7 limits)

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Gathered per speed-up (b). Source: `p4-18-adr-messages.m4-gathered` round 1 (quoted on its done card).

## Acceptance criteria

- [x] AC1 — Findings 1-4 of `p4-18-adr-messages.m4-gathered`'s round 1 are closed: F4's options cover an immediate Dropped (suppressed address, DLT scrub) without back-to-back re-sends or a pause before D; the longer pending period under 0001 F2 is stated; OQ7's D′ part gives its lower limit (3-day clock + 24 h); the three dropped statements are restored or deliberately removed.
- [x] AC2 — The alert thresholds cover every 0007 OQ3 option, (b2) and (d) included.
- [x] AC3 — OQ2 still equals ADR 0007's OQ1 word for word; ≤300 lines; INDEX exact.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/architect.md` | role |
| `factory/standards/definition-of-done.md` | §the four Architecture gates |
| `factory/agents/reviewer-architecture.md` | the checklist this card is graded against |
| `projects/ebook-generator/board/HANDOFF.md` | §Decisions made since KICKOFF |
| `projects/ebook-generator/research/INDEX.md` | which claims may be cited |
| `projects/ebook-generator/board/done/p4-18-adr-messages.m4-gathered.md` | the findings |
| `projects/ebook-generator/adr/0008-email-and-sms.md` | the ADR |
| `projects/ebook-generator/adr/0007-sign-in.md` | §Limits, OQ3 |
| `projects/ebook-generator/adr/0001-payment-provider.md` | F2, F7 |

## Out of scope

- Owner answers (OQ7 stays a question).

## Pre-flight

- [x] Checked against `factory/agents/reviewer-architecture.md`'s checklist on 2026-12-25, 2 items fixed.

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-architecture`
- Round 1: PASS (0 Critical, 0 High, 1 Medium, 1 Low), reviewer-architecture, 2026-12-25, pinned 80eb5eb
  ```
  VERDICT: PASS
  | # | Severity | Where | Finding |
  |---|---|---|---|
  | 1 | Medium | 0008:90-91, :112; f09 AC14 | re-sending "to the user's other contact" is not set against AC14 ("by email and in the app"); a text-only notice can gate a debit; OQ7 does not ask |
  | 2 | Low | 0008:96-99 | threshold derivations trimmed: ₹2,100 = 3 × ₹700 unexplained, (d) has no figure, "(author's choice)" on +91 to India dropped |
  F4 walks hold ((a) never pauses before D; (b) at most every 3 days; no debit without a notice delivered 24 h ahead); 10 days stated; OQ7 lower limit right; restored statements present; thresholds recomputed; OQ2 = 0007 OQ1; 300 lines, INDEX exact.
  ```
- Round 2: pending (only after a round-1 FAIL; a fresh reviewer)

## Handoff log

- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: filed from `p4-18-adr-messages.m4-gathered`'s round-1 PASS.
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: claimed.
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9 (architect): `adr/0008-email-and-sms.md` 300 lines, INDEX row exact, OQ2 = 0007 OQ1. AC1: a `Dropped` takes effect for F4 no earlier than D and its notice's 3 days, even when immediate (suppressed address, DLT scrub), so (a) never pauses before D and (b) re-sends at most every 3 days, to the other contact if any (author's choice); pending period up to about 10 days against F2's 4, stated in Decision 7 and F4; OQ7 gives D′'s lower limit (3-day clock + 24 h); restored "worded as replacing the last", "sign-in reads `send`'s result", "(c) ... ₹3,000 (L4) plus". AC2: thresholds per balance for (a), (b), (b2) ₹832.5/₹2,490, (c) ₹2,100/₹3,000 plus uncapped pools, (d) same rule. Pre-flight: trimmed 306 -> 300, fixed two over-wide lines.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: written by a architect agent, for review. Dropped takes effect for F4 only after D and its 3-day clock (author); (a) never pauses before D, (b) at most once every 3 days and tries the other contact; pending up to about 10 days stated against 0001 F2; OQ7 lower limit; three trimmed statements restored; thresholds for (a), (b), (b2), (c), (d).
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 1). for review
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: PASS; findings filed as `p4-18-adr-messages.m6-gathered`.
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: released to done/. PASS (round 1)
