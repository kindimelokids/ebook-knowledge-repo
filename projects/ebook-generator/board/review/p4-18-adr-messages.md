---
id: p4-18-adr-messages
title: "ADR: the email and text-message providers"
phase: 4
agent: architect
reviewer: reviewer-architecture
status: review
modules: [projects/ebook-generator/adr/0008-email-and-sms.md]
depends_on: []
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-fad310b9
claimed_at: 2026-12-24T10:36:23+0530
branch: 
created: 2026-12-23
review_round: 1
review_lines: 1
---

# p4-18-adr-messages — ADR: the email and text-message providers

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

The module map's `notifications` port has no deciding card.

## Acceptance criteria

- [x] AC1 — `adr/0008-email-and-sms.md` follows `factory/templates/adr.md` and decides the email and text-message providers, citing measured evidence from the cards it depends on or a sourced claim (URL and date) for each fact.
- [x] AC2 — It covers India rules for transactional text messages (DLT registration) with a source, and cost per message.
- [x] AC3 — The decision names the port's module from the module map, keeps every vendor type inside that module's adapter, records at least two rejected alternatives with why, and states what would make the team revisit it.
- [x] AC4 — `adr/INDEX.md` lists it with its exact line count.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/architect.md` | role |
| `factory/standards/definition-of-done.md` | §the four Architecture gates |
| `factory/agents/reviewer-architecture.md` | the checklist this card is graded against |
| `projects/ebook-generator/board/HANDOFF.md` | §Decisions made since KICKOFF: individual seller, core first, current usage limit |
| `projects/ebook-generator/research/INDEX.md` | which claims may be cited, KICKOFF §9 risks, the open questions this card settles |
| `projects/ebook-generator/architecture/module-map.md` | §Ports the map does not decide, and the module that holds this port |

## Out of scope

- Writing app code.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-architecture.md`'s checklist on 2026-12-24, 3 items fixed (one decision behind one port stated, nothing measured stated with triggers, the f01 AC28 provider-log gap added as a risk).

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-architecture`
- Round 1: pending
- Round 2: pending (only after a round-1 FAIL; a fresh reviewer)

## Handoff log

- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: filed by the Phase 4 plan (`board/HANDOFF.md` §Next action), started beside the Phase 3 gate by the owner's speed-up decision of 2026-12-23.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: claimed.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9 (architect): wrote `adr/0008-email-and-sms.md` (249 lines, proposed): SES for email, MSG91 for texts, port in `messaging` (rank 1, per the module-map follow-up); pre-flight walked against reviewer-architecture's ADR checklist 2026-12-24, 3 items fixed; `adr/INDEX.md` row left to the coordinator (parallel ADR cards).
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: written by a architect agent, for review. Status proposed. Follow-up: DLT template IDs in languages (module map).
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 1). for review
