---
id: p4-18-adr-messages.m3-gathered
title: "ADR 0008: gathered findings"
phase: 4
agent: architect
reviewer: reviewer-architecture
status: review
modules: [projects/ebook-generator/adr/0008-email-and-sms.md]
depends_on: [p4-18-adr-messages.m2-gathered]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-fad310b9
claimed_at: 2026-12-24T20:39:39+0530
branch: 
created: 2026-12-24
review_round: 1
review_lines: 1
---

# p4-18-adr-messages.m3-gathered — ADR 0008: gathered findings

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Gathered per speed-up (b): run near the Phase 4 gate. Source: `p4-18-adr-messages.m2-gathered` round 1 (quoted on its card).

## Acceptance criteria

- [x] AC1 — Findings 3-6 of `p4-18-adr-messages.m2-gathered`'s round 1 are closed: what a dropped renewal notice does to the plan is stated or filed as an owner question with 0001/f09; the estimated balance states its unit per route, counts delivered-after-timeout texts, and defines the alert under 0007 OQ3 (c); messaging.events is marked the author's choice; the balance-API claim names the WhatsApp/RCS APIs and MQ6 asks about SMS.
- [x] AC2 — ≤300 lines; adr/INDEX.md exact.
- [x] AC3 — Round-2 findings of `p4-18-adr-messages.m2-gathered` (quoted on its done card): the renewal text's pool is supplied on the debit path (billing or notifications from accounts); what Sent means against delivery (suppression list, DLT scrub) and whether the debit should wait for it; a held notice's stated debit date follows the moved debit (f09 AC14).
- [x] AC4 — Decision 7 states that the code kind stays within one credit (70 Unicode characters with values filled in) and notices are priced at their longest wording (3 credits), as ADR 0007 counts them (from p4-17…f1.f2).

## Files to load

| Path | Why |
|---|---|
| `factory/agents/architect.md` | role |
| `factory/standards/definition-of-done.md` | §the four Architecture gates |
| `factory/agents/reviewer-architecture.md` | the checklist this card is graded against |
| `projects/ebook-generator/board/HANDOFF.md` | §Decisions made since KICKOFF |
| `projects/ebook-generator/research/INDEX.md` | which claims may be cited |
| `projects/ebook-generator/board/done/p4-18-adr-messages.m2-gathered.md` | the findings |
| `projects/ebook-generator/adr/0008-email-and-sms.md` | the ADR |
| `projects/ebook-generator/adr/0001-payment-provider.md` | renewal |

## Out of scope

- Accepting the ADR (the Phase 4 gate does).

## Pre-flight

- [x] Checked against `factory/agents/reviewer-architecture.md`'s checklist on 2026-12-24, 3 items fixed.

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-architecture`
- Round 1: pending
- Round 2: pending (only after a round-1 FAIL; a fresh reviewer)

## Handoff log

- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: filed from `p4-18-adr-messages.m2-gathered`'s round-1 FAIL (its Highs are fixed on that card).
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: claimed.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9 (architect): `adr/0008-email-and-sms.md` still 300 lines, INDEX row exact; OQ2 = 0007 OQ1 (899 bytes). AC1: F4 + OQ7 (a dropped renewal notice, owner's, a gap in f09 too); estimate per balance in its credits, timed-out tries counted, uncapped pools under OQ3 (c) at 3x the dearest of 7 days; `messaging.events` author's choice; E30 now names MSG91's WhatsApp/RCS balance APIs, MQ6 asks for SMS. AC3: `notifications` names the pool from `accounts.poolOf`; `Sent(key, at)` on the provider's delivery report, not acceptance (E31 SES suppression, E32 MSG91 DLR/DLT scrub); a notice delivered late voids its date and a new notice states the new one. AC4: Price bullet, code 1 credit (70 filled), notice 3 (201), as 0007. Pre-flight: trimmed 323 -> 300, merged E33 into E30, added a Revisit trigger for missing delivery reports.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: written by a architect agent, for review. F4/OQ7 dropped renewal notice (four options, owner); balance per MSG91 balance in credits; handed-off texts count as spent; (c) alert rule; messaging.events author's choice; E30 balance APIs, MQ6; poolOf on every non-code text; Sent on delivery report only (author), Dropped after failures or 3 days; held notice debits only if delivered >=24 h before its date; code/notice length limits.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 1). for review
