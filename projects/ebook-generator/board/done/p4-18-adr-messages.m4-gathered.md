---
id: p4-18-adr-messages.m4-gathered
title: "Messages ADR: gathered findings (renewal timing, balances)"
phase: 4
agent: architect
reviewer: reviewer-architecture
status: done
modules: [projects/ebook-generator/adr/0008-email-and-sms.md, projects/ebook-generator/adr/INDEX.md]
depends_on: [p4-18-adr-messages.m3-gathered]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-fad310b9
claimed_at: 2026-12-25T01:24:46+0530
branch: 
created: 2026-12-24
review_round: 1
review_lines: 1
---

# p4-18-adr-messages.m4-gathered — Messages ADR: gathered findings (renewal timing, balances)

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Gathered per speed-up (b). Source: `p4-18-adr-messages.m3-gathered` round 1 (quoted on its done card). The 0007 side of findings 3 and 5 rides on `p4-17-adr-sign-in.m1-round-1-mediums`.

## Acceptance criteria

- [x] AC1 — Findings 1-2 of `p4-18-adr-messages.m3-gathered`'s round 1 are closed: the plan's state between the renewal date and a late Sent or a Dropped is defined (or put to the owner beside OQ7), the moved debit date is named and marked as a choice against 0001 F7, and F4's options are stated against the 3-day Dropped timeout.
- [x] AC2 — Findings 3-5 are closed: which pool rows count against which MSG91 balance and which threshold each balance uses; poolOf read before eraseUser for the AC28 final text; one 3-day clock shared with ADR 0007, and timed-out tries' spend stated.
- [x] AC3 — OQ2 still equals ADR 0007's OQ1 word for word; ≤300 lines; INDEX exact.
- [x] AC4 — From p4-17.m1 (2026-12-25): Decision 7 counts Dropped's 3 days from the send call (as ADR 0007 now does), not the first try; the f01 AC28 Spec fit row says a paying account's final text can drop too.
- [x] AC5 — From `p4-17-adr-sign-in.m1-round-1-mediums` round-1 finding 2: 0008's Follow-ups say billing calls markPaid on any payment, a pack included (ADR 0007 L7).

## Files to load

| Path | Why |
|---|---|
| `factory/agents/architect.md` | role |
| `factory/standards/definition-of-done.md` | §the four Architecture gates |
| `factory/agents/reviewer-architecture.md` | the checklist this card is graded against |
| `projects/ebook-generator/board/HANDOFF.md` | §Decisions made since KICKOFF |
| `projects/ebook-generator/research/INDEX.md` | which claims may be cited |
| `projects/ebook-generator/board/done/p4-18-adr-messages.m3-gathered.md` | the findings |
| `projects/ebook-generator/adr/0008-email-and-sms.md` | the ADR |
| `projects/ebook-generator/adr/0007-sign-in.md` | §Limits, OQ1, OQ3 |
| `projects/ebook-generator/adr/0001-payment-provider.md` | F5-F7 |
| `projects/ebook-generator/specs/features/feature-09-payments.md` | AC11-AC14, AC23 |

## Out of scope

- Owner answers (OQ7 stays a question).

## Pre-flight

- [x] Checked against `factory/agents/reviewer-architecture.md`'s checklist on 2026-12-25, 3 items fixed.

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-architecture`
- Round 1: PASS (0 Critical, 0 High, 1 Medium, 3 Low), reviewer-architecture, 2026-12-25, pinned 7a29164
  ```
  VERDICT: PASS
  | # | Severity | Where | Finding |
  |---|---|---|---|
  | 1 | Medium | 0008:109 (F4 (a), (b)); :73-74 | F4's options ignore an immediate Dropped (suppressed address, DLT scrub): (b) re-sends back to back and drains the notice part; (a) can pause before D |
  | 2 | Low | 0008:82-83, :109 | mapping onto 0001 F2 lengthens the pending period to about 10 days, unstated |
  | 3 | Low | 0008:134-135 (OQ7) | OQ7's D′ part does not give the lower limit (3-day clock + 24 h) |
  | 4 | Low | 0008:75, :80-81, :96-97 | trim dropped "sign-in reads send's result", "worded as replacing the last", "(c) is ₹3,000 plus that" |
  AC1-AC5 closed; D′ never debits without a notice delivered 24 h ahead and gives at most one replacement; thresholds recomputed (₹1,110 ×3 = ₹3,330; ₹6,000; ₹832.5; ₹1,500) and match 0007; OQ2 = 0007 OQ1; 300 lines, INDEX exact. Noted: threshold list omits 0007 OQ3 (b2) (3 × ₹830 = ₹2,490) and (d).
  ```
- Round 2: pending (only after a round-1 FAIL; a fresh reviewer)

## Handoff log

- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: filed from `p4-18-adr-messages.m3-gathered`'s round-1 PASS.
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: claimed.
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9 (architect): `adr/0008-email-and-sms.md` 300 lines, INDEX row exact, OQ2 = 0007 OQ1 (899 bytes). AC1: from D to the debit's result the plan is a renewal pending on D, as 0001 F2's answer says (author's mapping); a late `Sent` moves the debit to D' = replacement notice's `send` call + 4 days (author's choice against 0001 F7; OQ7 now asks it too); F4 (a) pauses when `Dropped` comes, (b) re-notifies every 3 days, not daily. AC2: +91 rows draw on India's balance, others on the international one (or India's per MQ6); thresholds under OQ3 (a) India ₹3,330, abroad/shared ₹6,000, (b) a quarter; `account-closure` reads `poolOf` in deletion step 4, before `eraseUser`; a timed-out try and its retry both count. AC4: `Dropped` 3 days from the `send` call, one clock with 0007; AC28 row says a paying account's final text can drop. AC5: Follow-ups, `billing` calls `markPaid` on any payment, a pack included. Card's `feature-09-payments.md` is `feature-09-payments.md`.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: written by a architect agent, for review. Plan pending on D per 0001 F2 (author's mapping); D' = replacement send + 4 days (author, OQ7 asks); F4 options against the 3-day Dropped; +91 rows draw on the India DLT balance, others international, thresholds ₹3,330/₹6,000 under (a); poolOf before eraseUser; timed-out tries count; Dropped from the send call; AC28 row; markPaid on any payment.
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 1). for review
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: PASS; findings filed as `p4-18-adr-messages.m5-gathered`.
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: released to done/. PASS (round 1)
