---
id: p4-05-payment-provider.m4-gathered
title: "Payment ADR: margin on the 14 h email slack"
phase: 4
agent: architect
reviewer: reviewer-architecture
status: done
modules: [projects/ebook-generator/adr/0001-payment-provider.md, projects/ebook-generator/adr/INDEX.md]
depends_on: [p4-05-payment-provider.m3-gathered]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-fad310b9
claimed_at: 2026-12-25T12:59:41+0530
branch: 
created: 2026-12-24
review_round: 1
review_lines: 1
---

# p4-05-payment-provider.m4-gathered — Payment ADR: margin on the 14 h email slack

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Gathered per speed-up (b). Source: `p4-05-payment-provider.m3-gathered` round 1 (quoted on its done card).

## Acceptance criteria

- [x] AC1 — Finding 1 of `p4-05-payment-provider.m3-gathered`'s round 1 is closed: F6 states the email bound as 'within 14 h of SES accepting the message' (or UNVERIFIED), names the lags before acceptance (0008 Decision 6 retries, the call after a result) and either adds a stated margin to the slack (author's choice, F6 recomputed) or counts the late path for them; E35 cites the API page's 50400 s cap too.
- [x] AC2 — The card's F6 check still passes and still fails when (a)'s on-time worst case is deleted; ≤300 lines; INDEX exact; no TBD.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/architect.md` | role |
| `factory/standards/definition-of-done.md` | §the four Architecture gates |
| `factory/agents/reviewer-architecture.md` | the checklist this card is graded against |
| `projects/ebook-generator/board/HANDOFF.md` | §Decisions made since KICKOFF |
| `projects/ebook-generator/research/INDEX.md` | which claims may be cited |
| `projects/ebook-generator/board/done/p4-05-payment-provider.m3-gathered.md` | the finding |
| `projects/ebook-generator/adr/0001-payment-provider.md` | the ADR |
| `projects/ebook-generator/adr/0008-email-and-sms.md` | Decisions 6 and 7 |

## Out of scope

- Owner answers.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-architecture.md`'s checklist (ADR card; module-map, schema, cost-model and prototype items n/a: none produced, no prototype) on 2026-12-25, 1 item fixed (the lag between a result and the send call was not yet named; it only moves D, since D counts from the call).

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-architecture`
- Round 1: PASS (0 Critical, 0 High, 0 Medium, 1 Low), reviewer-architecture, 2026-12-25, pinned 045c23c
  ```
  VERDICT: PASS
  | # | Severity | Where | Finding |
  |---|---|---|---|
  | 1 | Low | 0001:82 (F6) | the result-to-send lag "only moves D later", but F6's totals count from the pause with no allowance for it; a 6 h lag puts each on-time worst case 6/12/18 h past the stated figures |
  14 h from SES acceptance UNVERIFIED; 2 h margin the author's; pre-acceptance lags named; "never late" gone; late cases listed UNVERIFIED; SES pages re-fetched and quoted exactly; F6 recomputed (3.2/6.3/9.5; 5.7/11.3/17; 11/22/33; (b) one retry at 40 h); 0008's 10 days holds; F6 check PASS, FAIL on deletion; 300 lines, INDEX exact, no TBD.
  ```
- Round 2: pending (only after a round-1 FAIL; a fresh reviewer)

## Handoff log

- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: filed from `p4-05-payment-provider.m3-gathered`'s round-1 PASS.
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: claimed.
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9 (architect): `adr/0001-payment-provider.md` stays 300 lines, INDEX exact, no TBD. F6: SES's 14 h counted from its accepting the message on our reading (`UNVERIFIED`; the API page does not say); a 2 h margin (author's choice) for the lags before acceptance (`notifications` to `messaging.send`, a refused or timed-out submission sent again, 0008 Decision 6); D = send call + 40 h; late path also for a `Transient` bounce sent again and for texts, how often `UNVERIFIED`. Recomputed: (a) about 3.2/6.3/9.5 d best, 5.7/11.3/17 d worst on time, 11/22/33 d if all late; (b) one retry at 40 h. 0008's about 10 days holds (T = D + 32 h, D′ ≤ D + 5.3 d). E35 adds `MaxDeliverySeconds` ≤ 50400 s and the soft-bounce stop notice, read 2026-12-25. m3 card's F6 check passes and fails when (a)'s on-time worst case is deleted.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: written by a architect agent, for review. email bound counted from SES acceptance (UNVERIFIED); pre-acceptance lags named; 2 h margin (author's), debit at send + 40 h; late cases listed, UNVERIFIED; F6 recomputed; E35 adds the 50400 s cap and Transient bounce; 0008 F4's 10 days still holds.
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 1). for review
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: PASS; the Low filed as `p4-05-payment-provider.m5-gathered`.
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: released to done/. PASS (round 1)
