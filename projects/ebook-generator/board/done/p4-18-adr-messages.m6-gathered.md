---
id: p4-18-adr-messages.m6-gathered
title: "Messages ADR: other-contact fallback vs AC14, threshold derivations"
phase: 4
agent: architect
reviewer: reviewer-architecture
status: done
modules: [projects/ebook-generator/adr/0008-email-and-sms.md, projects/ebook-generator/adr/INDEX.md]
depends_on: [p4-18-adr-messages.m5-gathered]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-fad310b9
claimed_at: 2026-12-25T01:52:16+0530
branch: 
created: 2026-12-24
review_round: 2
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
Fixes before round 2:

| # | Finding | Fix | Reproduced? | Verified by |
|---|---|---|---|---|
| 1 | High: a non-gating text `Sent` has no exit | Decision 7 lists every outcome of a renewal or retry notice, each acted on by T = max(D, `send` call + 3 days) ≤ D + 2: (1) gating `Sent` in time, debit on D; (2) gating `Sent` late, one replacement with D′ = call + 4 days, which ends as 1, 3 or 4; (3) non-gating `Sent` (a text to an account with an email, the email suppressed) enters F4 at T as a `Dropped` does, until OQ7 says it may gate; (4) `Dropped`, or no event by the 3-day clock's end, F4 at T. A phone-only account's text gates (f01 AC17 sends texts "instead" of email), so it is outside OQ7's question. F4 (b) re-sends only by a channel that can gate. Before: email suppressed, re-send by text, `Sent` arrives, so neither F4 (a) nor (b) acts and the renewal (and AC24's retries) stays pending forever. After: that `Sent` is case 3, so F4 acts by T: (a) pause, (b) a gating re-send at most every 3 days, (c) debit, (d) end. Bound: F4 by D + 2 (D′ ≤ D + 6 for a replacement), F2's result within 4 days, so about 10 days, except (b) by design. Lines trimmed elsewhere (findings intro, TRAI context, test-card follow-up, ADRs context) | yes: 2fc62cf 0008:85-87 (only `Dropped` entered F4) | the walk in Fix, for each outcome; check below |

Regression check (FAIL on 2fc62cf's text, PASS now; run from the repo root):
`f=projects/ebook-generator/adr/0008-email-and-sms.md; grep -q 'until then it enters F4 at T, as a `Dropped` does' $f && grep -q 'f01 AC17 gives texts in place of email' $f && grep -q 'no event by the 3-day clock' $f && echo PASS || echo FAIL`

- Round 2: PASS (0 Critical, 0 High, 2 Medium, 3 Low), reviewer-architecture, 2026-12-25, pinned 4872d4e
  ```
  VERDICT: PASS
  | # | Severity | Where | Finding |
  |---|---|---|---|
  | 1 | Medium | 0008:75 vs :85-86, :117 | "only notices that gate a debit wait on an event", yet case 3 acts on a non-gating text's Sent; under F4 (b) a keyed extra text could give one notice two conflicting outcomes; case 3 covers only "email suppressed" |
  | 2 | Medium | 0008:117, :91-92 | (b)'s open-ended wait is admitted but not spelled out for the owner: a suppressed email never gates, the plan stays pending with no allowance, no pay-now (AC25 is for paused plans), changing the email not named as a way out |
  | 3 | Low | 0008:92 (and HANDOFF OQ7) | re-sends come every 4 days (T = call + 4), not every 3 |
  | 4 | Low | 0008:204-205 | trim lost "one text per language through MSG91 on the DLT route" |
  | 5 | Low | 0008:238-239 | trim weakened "variable parts only after the ?" |
  High closed: every outcome bounded (T in [D, D+2], D′ ≤ D+6, about 10 days with F2); phone-only carve-out follows f01 AC17 and the owner's Q12; inline check FAIL on 2fc62cf, PASS here; OQ2 = 0007 OQ1; 300 lines, INDEX exact.
  ```

## Handoff log

- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: filed from `p4-18-adr-messages.m5-gathered`'s round-1 PASS.
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: claimed.
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9 (architect): `adr/0008-email-and-sms.md` 300 lines, INDEX row exact, OQ2 = 0007 OQ1. AC1: Decision 7 says a text-only re-send (email suppressed) departs from f09 AC14's "by email and in the app" and gates no debit until OQ7 answers; OQ7 asks it, worded as in HANDOFF; thresholds show their arithmetic again ((a) 3 x ₹1,110 / 3 x ₹2,000; (b2) 3 x ₹830; (c) ₹2,100 = 3 x ₹700, L4's cheap part, ₹3,000 = 3 x ₹1,000; (d) 3 x the owner's daily caps on the parts each balance reaches), +91 to India's balance marked the author's choice. Pre-flight: trimmed 305 -> 300.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: written by a architect agent, for review. text-only re-send departs from f09 AC14; it does not allow a debit until the owner answers OQ7 (new sub-question matches HANDOFF); threshold derivations restored, (d) as a formula, +91 to India the author's choice.
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 1). for review
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: round 1 FAIL (1 High) -> in-progress.
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: released to in-progress/. round 1 FAIL: 1 High
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9 (architect): round-1 High fixed in `adr/0008-email-and-sms.md` (300 lines, INDEX exact, OQ2 = 0007 OQ1): Decision 7 lists the four notice outcomes (gating `Sent` in time or late, non-gating `Sent`, `Dropped` or no event), each acted on by T = max(D, call + 3 days); a non-gating text enters F4 as a `Dropped` does; a phone-only account's text gates (f01 AC17); F4 (b) re-sends by a gating channel. Regression check above: FAIL on a copy of 2fc62cf's file, PASS now.
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 2). round-1 fixes made; round 2 next
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: round 2 PASS; findings filed as `p4-18-adr-messages.m7-gathered`; HANDOFF OQ7 now says every 4 days and names (b)'s open end.
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: released to done/. PASS (round 2)
