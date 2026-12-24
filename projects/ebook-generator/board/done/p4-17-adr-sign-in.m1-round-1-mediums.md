---
id: p4-17-adr-sign-in.m1-round-1-mediums
title: "ADR 0007: round 1's Mediums and Lows"
phase: 4
agent: architect
reviewer: reviewer-architecture
status: done
modules: [projects/ebook-generator/adr/0007-sign-in.md]
depends_on: [p4-17-adr-sign-in]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-fad310b9
claimed_at: 2026-12-24T20:39:28+0530
branch: 
created: 2026-12-24
review_round: 2
review_lines: 1
---

# p4-17-adr-sign-in.m1-round-1-mediums — ADR 0007: round 1's Mediums and Lows

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

`p4-17-adr-sign-in` round 1 had 4 Medium and 4 Low (quoted on its card). ADR 0007 is proposed, so it can still be edited until the Phase 4 gate.

## Acceptance criteria

- [x] AC1 — Findings 5-12 of `p4-17-adr-sign-in`'s round 1 are closed in adr/0007-sign-in.md, each checked against its cited page or source.
- [x] AC2 — The DLT fee and its period agree with ADR 0008's evidence.
- [x] AC3 — ≤300 lines; adr/INDEX.md exact.
- [x] AC4 — Round-2 findings 2, 4 and 5 of `p4-17-adr-sign-in` (quoted on its done card) are closed: the limit check and count are one atomic step, with a concurrent-request test on the prototype list; A1's 'copy the first three' is corrected; the adapter's cost names every operator it needs and the consumeOne fallback, and L1 is on the prototype list. Finding 3 (OQ6) closed when 0008's round-2 fix landed on master; confirm the pointers resolve.
- [x] AC5 — Findings 4-6 of `p4-17-adr-sign-in.f1-sms-budget-lockout`'s round 1 (quoted on that card): the spend alert has a threshold that normal traffic does not trip and fires each time, matching A1 and Revisit; OQ3 describes 0008's OQ3 correctly and sizes prices by the longest wording; the adr/INDEX.md row names the SMS-cap question.
- [x] AC6 — Round-2 findings 3-4 of `p4-17-adr-sign-in.f1-sms-budget-lockout` (quoted on its done card): a cap on texts to one non-account number across requesters, and the AC8 Spec fit row naming every limit.
- [x] AC7 — Round-1 findings 2-5 of `p4-17-adr-sign-in.f1-sms-budget-lockout.f1-final-text-cap` (quoted on its done card): OQ3 says a paying account's final text can be lost too; what happens to a renewal whose C7 notice is dropped (0001 Decision 2, f09); the per-pool text counts use notice prices (~845 / ~210); Spec fit AC8 names L6/L7.
- [x] AC8 — Round-2 findings of `p4-17-adr-sign-in.f1-sms-budget-lockout.f1-final-text-cap` (quoted on its done card): notice shares sized so normal AC17 traffic is not queued or dropped (or OQ3 tells the owner, with numbers); codes are never held across an empty balance and the 3-day drop rule during an empty balance is stated.
- [x] AC9 — Round-1 findings 2-3 of `p4-17-adr-sign-in.f1-sms-budget-lockout.f2-dear-country-pools` (quoted on its done card): OQ3 labels the cheap part as every text up to ₹5 (US, Canada included) with an example; the attack example uses the current split (395 US a day).
- [x] AC10 — Round-2 findings of `p4-17-adr-sign-in.f1-sms-budget-lockout.f2-dear-country-pools` (quoted on its done card): the code (70 chars) and notice (201 chars) wording limits sit in Constraints, a languages/p4-18 follow-up, UNVERIFIED and a Revisit trigger, with what breaks if the AC28 text needs 4 credits; OQ3 names US/Canada on the cheap code parts and US notices on the dear part, with counts.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/architect.md` | role |
| `factory/standards/definition-of-done.md` | §the four Architecture gates |
| `factory/agents/reviewer-architecture.md` | the checklist this card is graded against |
| `projects/ebook-generator/board/HANDOFF.md` | §Decisions made since KICKOFF |
| `projects/ebook-generator/research/INDEX.md` | which claims may be cited |
| `projects/ebook-generator/board/done/p4-17-adr-sign-in.md` | the findings |
| `projects/ebook-generator/adr/0007-sign-in.md` | the ADR |
| `projects/ebook-generator/adr/0008-email-and-sms.md` | consistency |

## Out of scope

- Accepting the ADR (the Phase 4 gate does).

## Pre-flight

- [x] Checked against `factory/agents/reviewer-architecture.md`'s checklist (ADR card, and cost model for the parts and US/Canada counts, recomputed; module map, schema and prototype items n/a) on 2026-12-25, 3 items fixed (the new US/Canada columns moved to the table's end so `.f2`'s regression check still reads the (b) columns; OQ3 phrasing kept so that check passes; L7's 'paid order' sentence aligned with the pack rule).

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-architecture`
- Round 1: FAIL (0 Critical, 1 High, 1 Medium, 2 Low), reviewer-architecture, 2026-12-25, pinned 50457a7
  ```
  VERDICT: FAIL
  | # | Severity | Where | Finding |
  |---|---|---|---|
  | 1 | High | adr/INDEX.md:11 (card AC5; log line 81) | AC5 ticked but the 0007 INDEX row still names only "the DLT or Google brand questions"; a session sending the SMS-cap choice is not routed to 0007 |
  | 2 | Medium | 0007:103, :125 vs module-map.md:39, :267; 0008:190 | billing calls markPaid on a pack per 0007, but the map and 0008 Follow-ups say only a plan's first payment, and 0007's Follow-ups do not hand it back |
  | 3 | Low | 0007:122 | "at most 3 tries in its 3 days" vs midnight-IST part reset: 4 tries possible |
  | 4 | Low | 0007:151 (E7, :261) | "makes no account (E7)" is the author's inference; E7 says only the same 200 |
  Every other AC1-AC10 finding and the four coordinator items closed; all figures recomputed and match; OQ1 = 0008 OQ2; no fact lost; vendor spot-checks match; 300 lines, INDEX count exact.
  ```
Fixes before round 2:

| # | Finding | Fix | Reproduced? | Verified by |
|---|---|---|---|---|
| 1 | High: AC5 ticked but the 0007 INDEX row still named only the DLT or Google brand questions | the row now reads "…or you send the owner the DLT, SMS-cap or Google brand questions". Cause: the coordinator restored adr/INDEX.md before pulling, which discarded the agent's edit; the coordinator now checks every AC that touches an INDEX after that step | yes: row at 50457a7 lacks "SMS-cap" | `grep -c 'DLT, SMS-cap or Google brand' adr/INDEX.md` gives 0 at 50457a7, 1 now |

- Round 2: PASS (0 Critical, 0 High), reviewer-architecture, 2026-12-25, pinned aa9a7d7
  ```
  VERDICT: PASS
  No Critical or High findings.
  High closed: grep gives 0 at 50457a7, 1 at aa9a7d7; 0007 byte-identical between pins, INDEX differs only at line 11; AC1-AC10 verification holds; figures spot-checked (₹0.295, ₹7.68, ₹6.46, ₹5,900); OQ1 = 0008 OQ2 word for word; 300 lines, INDEX exact.
  ```

## Handoff log

- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: filed from `p4-17-adr-sign-in`'s round-1 FAIL (its Mediums and Lows).
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: claimed.
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9 (architect): AC1-AC10 closed in `adr/0007-sign-in.md` (300 lines; INDEX row names the SMS-cap question). Plus the coordinator's items: a pack makes a user paid (author; L7, OQ3); balance alert per MSG91 balance (0008 MQ6); a notice's 3 days run from its `send` call and timed-out tries count (0008 to match). §Limits prose after the parts table became a case table. `.f2`'s regression check PASS; `.f1-final-text-cap`'s check already failed before this card (it expects f1's ₹400/₹100 shares, changed by `.f2`).
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: written by a architect agent, for review. AC1-AC10 plus four added items: §Limits case table; DLT ₹5,900/yr; L5 caps every number at 9/day; US·CA columns; length limits in Constraints/Follow-ups/Revisit with what breaks; any payment counts as paid (author's choice, in OQ3); alert per MSG91 balance; one 3-day clock from send; timed-out tries count. f2 check passes; f1.f1 check already superseded by f2.
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 1). for review
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: round 1 FAIL. Finding 1 was the coordinator's error: an INDEX checkout before pulling discarded the agent's row edit; restored for round 2. Findings 2-4 filed as `p4-17-adr-sign-in.m2-gathered` (0008 side on p4-18.m4; map side already on p4-01.m5).
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: released to in-progress/. round 1 FAIL: fix the High
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 2). round-1 fixes made; round 2 next
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: round 2 PASS.
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: released to done/. PASS (round 2)
