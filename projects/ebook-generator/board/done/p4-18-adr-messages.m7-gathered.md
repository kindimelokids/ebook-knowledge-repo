---
id: p4-18-adr-messages.m7-gathered
title: "Messages ADR: notice keys under F4 (b), (b)'s cost to a user, trims"
phase: 4
agent: architect
reviewer: reviewer-architecture
status: done
modules: [projects/ebook-generator/adr/0008-email-and-sms.md, projects/ebook-generator/adr/INDEX.md]
depends_on: [p4-18-adr-messages.m6-gathered]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-fad310b9
claimed_at: 2026-12-25T02:04:01+0530
branch: 
created: 2026-12-24
review_round: 1
review_lines: 1
---

# p4-18-adr-messages.m7-gathered — Messages ADR: notice keys under F4 (b), (b)'s cost to a user, trims

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Gathered per speed-up (b). Source: `p4-18-adr-messages.m6-gathered` round 2 (quoted on its done card).

## Acceptance criteria

- [x] AC1 — Findings 1-5 of `p4-18-adr-messages.m6-gathered`'s round 2 are closed: one renewal notice has one outcome (say which send billing keys and reads when F4 (b) adds a text; case 3 covers every non-gating channel); F4 (b) tells the owner what it means for a user whose email never gates (no allowance, no pay-now, the way out named, e.g. changing the email); re-sends are stated as every 4 days; the test card's 'one text per language through MSG91 on the DLT route' and 'variable parts only after the ?' are restored.
- [x] AC2 — OQ2 still equals ADR 0007's OQ1; ≤300 lines; INDEX exact; the m6 inline check still passes.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/architect.md` | role |
| `factory/standards/definition-of-done.md` | §the four Architecture gates |
| `factory/agents/reviewer-architecture.md` | the checklist this card is graded against |
| `projects/ebook-generator/board/HANDOFF.md` | §Decisions made since KICKOFF |
| `projects/ebook-generator/research/INDEX.md` | which claims may be cited |
| `projects/ebook-generator/board/done/p4-18-adr-messages.m6-gathered.md` | the findings |
| `projects/ebook-generator/adr/0008-email-and-sms.md` | the ADR |
| `projects/ebook-generator/specs/features/feature-09-payments.md` | AC14, AC25 |

## Out of scope

- Owner answers.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-architecture.md`'s checklist on 2026-12-25, 2 items fixed.

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-architecture`
- Round 1: PASS (0 Critical, 0 High, 1 Medium, 3 Low), reviewer-architecture, 2026-12-25, pinned dd9cd47
  ```
  VERDICT: PASS
  | # | Severity | Where | Finding |
  |---|---|---|---|
  | 1 | Medium | 0008:55 (Decision 6) | trim cut "(author's choice; Revisit when)" to "(author's)"; the single-provider lock-in no longer shows under the "(author's choice)" marker the header promises |
  | 2 | Low | 0008:117 | under (b) a phone-only account can get two texts every 4 days, one keyed and one unkeyed |
  | 3 | Low | 0008:43-47, :204 | trims lost "no source read limits the count", "a text about a book links to it", "for the owner to register", "the feature cards fix the kinds" |
  | 4 | Low | 0008:117 | "f01 lets no user change their address" reads as a ban; f01 is silent |
  One outcome per notice holds; case 3 covers any non-gating channel; (b)'s cost and ways out stated; SES quotes re-fetched and correct; every 4 days in both places; phrases restored; m6 check PASS; OQ2 = 0007 OQ1; 300 lines, INDEX exact.
  ```
- Round 2: pending (only after a round-1 FAIL; a fresh reviewer)

## Handoff log

- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: filed from `p4-18-adr-messages.m6-gathered`'s round-2 PASS.
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: claimed.
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9 (architect): `adr/0008-email-and-sms.md` 300 lines, INDEX exact, OQ2 = 0007 OQ1, m6 inline check PASS. AC1: a notice has one key and one keyed send, whose event `billing` reads; F4 (b)'s extra text goes unkeyed, so one outcome per notice; case 3 covers any keyed send by a channel that cannot stand for AC14's email; F4 (b) re-sends every 4 days and tells the owner a never-delivering email leaves the plan pending with no allowance and no "pay now" (AC25 is for paused plans), ended only by the user cancelling or the owner removing the address from SES's suppression list (E31 quote added), changing the address being a spec change; test card's "one text per language through MSG91 on the DLT route" and "variable parts only after the ?" restored. Pre-flight: trimmed 304 -> 300 (Decisions 3, 5, 6, template count), fixed three over-wide lines.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: written by a architect agent, for review. one key and one keyed send per notice (extra F4 (b) text unkeyed); case 3 any non-gating channel; (b)'s cost to a user stated, ways out (cancel, owner removes SES suppression, E31); re-sends every 4 days; two trimmed phrases restored.
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 1). for review
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: PASS; findings filed as `p4-18-adr-messages.m8-gathered` (with a split of 0008 so trims stop losing facts).
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: released to done/. PASS (round 1)
