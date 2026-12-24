---
id: p4-05-payment-provider.m1-round-1-mediums
title: "Payment ADR: the round-1 Mediums and Lows"
phase: 4
agent: architect
reviewer: reviewer-architecture
status: in-progress
modules: [projects/ebook-generator/adr/0001-payment-provider.md]
depends_on: [p4-05-payment-provider]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-fad310b9
claimed_at: 2026-12-25T01:22:23+0530
branch: 
created: 2026-12-23
---

# p4-05-payment-provider.m1-round-1-mediums — Payment ADR: the round-1 Mediums and Lows

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

`p4-05-payment-provider` round 1 had 3 Medium and 3 Low findings (quoted on its done card). Rule 6 makes each a card.

## Acceptance criteria

- [ ] AC1 — Findings 3-8 of `p4-05-payment-provider`'s round-1 verdict are closed in the ADR, each checked against the source page it cites: both timings quoted, the reserve balance stated as the owner's open choice with a fallback, the separable decisions split or justified, the questions the sources already answer removed, f10 AC21 and AC23 in the spec fit.
- [ ] AC2 — adr/INDEX.md count exact; no TBD.
- [ ] AC3 — Round-2 findings 2-4 of `p4-05-payment-provider` (quoted on its done card) are closed: debit timing is not benchmarked in test mode (E32), and Revisit-when cites E32; AC14's 24-hour minimum gap is checked for cards and eMandate as well as UPI, with F3(b) updated; AC19 cites the integrate page's amount rule (max_amount).
- [ ] AC4 — Findings 2-4 of `p4-05-payment-provider.f1-card-retry-status-time`'s round 1 (quoted on its done card) are closed: the 36-72 h figure is labelled as the success-path time and AC23, F2, F6 cite RQ7 (f) as open for failures; F7's earliest UPI result is about D+1; RQ7 (f) also asks whether a card failure can come sooner.
- [ ] AC5 — Round-2 Medium of `p4-05-payment-provider.f1-card-retry-status-time` (quoted on its done card): F6 carries a regression check that fails if the 36-72 h status sentence or the worst cases are removed, if the old gap text returns, or if any option again promises a fixed spacing it cannot keep; show each of those four edits failing it.
- [ ] AC6 — The ADR names the module as the module map does (`billing`, not `payments`), or the map's Gaps entry is resolved the other way with the map changed by its own card.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/architect.md` | role |
| `factory/standards/definition-of-done.md` | §the four Architecture gates |
| `factory/agents/reviewer-architecture.md` | the checklist this card is graded against |
| `projects/ebook-generator/board/HANDOFF.md` | §Decisions made since KICKOFF: individual seller, core first, current usage limit |
| `projects/ebook-generator/research/INDEX.md` | which claims may be cited, KICKOFF §9 risks, the open questions this card settles |
| `projects/ebook-generator/board/done/p4-05-payment-provider.md` | the findings |

## Out of scope

- Opening any account.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-architecture.md`'s checklist on <date>, <n> items fixed.

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-architecture`
- Round 1: pending
- Round 2: pending (only after a round-1 FAIL; a fresh reviewer)

## Handoff log

- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: filed from `p4-05-payment-provider`'s round-1 FAIL (its Mediums and Lows).
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: claimed.
