---
id: p4-18-adr-messages.m1-round-1-mediums
title: "ADR 0008: round 1's Mediums and Lows"
phase: 4
agent: architect
reviewer: reviewer-architecture
status: done
modules: [projects/ebook-generator/adr/0008-email-and-sms.md]
depends_on: [p4-18-adr-messages]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-fad310b9
claimed_at: 2026-12-24T15:12:57+0530
branch: 
created: 2026-12-24
review_round: 1
review_lines: 1
---

# p4-18-adr-messages.m1-round-1-mediums — ADR 0008: round 1's Mediums and Lows

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

`p4-18-adr-messages` round 1 had 5 Medium and 2 Low (quoted on its card). ADR 0008 is proposed, so it can still be edited until the Phase 4 gate.

## Acceptance criteria

- [x] AC1 — Findings 3-9 of `p4-18-adr-messages`'s round 1 are closed in adr/0008-email-and-sms.md, each checked against its cited page.
- [x] AC2 — A sign-in message's priority over other mail is decided (finding 4) and is consistent with ADR 0007.
- [x] AC3 — ≤300 lines; adr/INDEX.md exact.
- [x] AC4 — From ADR 0007's round 1: `messaging` prices a text before sending (`priceOf(contact, kind)`) for 0007's daily SMS budgets L4 and L5; the ADR says where prices come from and how they stay current.
- [x] AC5 — Round-2 findings 2-4 of `p4-18-adr-messages` (quoted on its done card) are closed: the one-link limit is labelled the author's choice or sourced; the Firebase revisit trigger's conditions are grouped unambiguously and match ADR 0007; follow-up 1 is dropped (already in the map) and f01 AC17's 'no title' is marked India-only. Round-2 finding 1 is covered by the priceOf AC above.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/architect.md` | role |
| `factory/standards/definition-of-done.md` | §the four Architecture gates |
| `factory/agents/reviewer-architecture.md` | the checklist this card is graded against |
| `projects/ebook-generator/board/HANDOFF.md` | §Decisions made since KICKOFF |
| `projects/ebook-generator/research/INDEX.md` | which claims may be cited |
| `projects/ebook-generator/board/done/p4-18-adr-messages.md` | the findings |
| `projects/ebook-generator/adr/0008-email-and-sms.md` | the ADR |
| `projects/ebook-generator/adr/0007-sign-in.md` | consistency |

## Out of scope

- Accepting the ADR (the Phase 4 gate does).

## Pre-flight

- [x] Checked against `factory/agents/reviewer-architecture.md`'s checklist on 2026-12-24, 2 items fixed.

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-architecture`
- Round 1: PASS (0 Critical, 0 High, 2 Medium, 3 Low), reviewer-architecture, 2026-12-24, pinned ca0e000
  ```
  VERDICT: PASS
  | # | Severity | Where | Finding |
  |---|---|---|---|
  | 1 | Medium | 0008:67, 173-174 vs module-map.md:38 | the map's priceOf returns Money; Decision 7 adds 'unknown'; the follow-up does not name the change |
  | 2 | Medium | 0008:54-60 | a sign-in retry never waits only if the job runner gives messaging.signin its own capacity and retries within the code's life; not required of p4-06 |
  | 3 | Low | 0008:65-66 | Decision 6 says every retry goes to messaging.send, with no sign-in exception |
  | 4 | Low | 0008:74-75 | callers told to use "their dearest price" have no way to learn it |
  | 5 | Low | 0008:69-74 | Unicode credits per length abroad is MSG91's India rule (MQ2); "longest wording" does not say it includes the longest #url# and #numeric# values |
  All 5 ACs hold; E1, E9, E11, E12, E13, E18, E26 match; arithmetic recomputes; OQ2 = 0007 OQ1 (893/893); SES timing consistent; 296 lines, INDEX exact.
  ```
- Round 2: pending (only after a round-1 FAIL; a fresh reviewer)

## Handoff log

- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: filed from `p4-18-adr-messages`'s round-1 FAIL (its Mediums and Lows).
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: claimed.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9 (architect): `adr/0008-email-and-sms.md` 273 -> 296 lines, INDEX row exact: round-1 findings 3-9 closed (each re-read on its page: vilpower FAQ, MSG91 DLT FAQ, Udyam, SES access doc, f07/f10/f11); sign-in kinds sent at once, fallback queue `messaging.signin` (Decision 4); `priceOf` added (Decision 7); round-2 findings 2-4 closed; OQ2 still matches 0007 OQ1. Map follow-up: `messaging.signin` and `priceOf`.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: written by a architect agent, for review. 0008 now 296 lines. Sign-in kinds sent inline with their own retry queue messaging.signin; priceOf in Decision 7; OQ2 still matches 0007 OQ1.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 1). for review
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: PASS; findings 3-5 filed as `p4-18-adr-messages.m2-gathered`, 1 on p4-01…m4, 2 on p4-06.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: released to done/. PASS (round 1)
