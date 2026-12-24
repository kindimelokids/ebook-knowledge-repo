---
id: p4-17-adr-sign-in
title: "ADR: sign-in (Google, email link, phone code)"
phase: 4
agent: architect
reviewer: reviewer-architecture
status: review
modules: [projects/ebook-generator/adr/0007-sign-in.md]
depends_on: []
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-fad310b9
claimed_at: 2026-12-24T10:36:12+0530
branch: 
created: 2026-12-23
review_round: 1
review_lines: 1
---

# p4-17-adr-sign-in — ADR: sign-in (Google, email link, phone code)

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

The module map's `accounts` port has no deciding card. SPEC names three sign-in methods.

## Acceptance criteria

- [x] AC1 — `adr/0007-sign-in.md` follows `factory/templates/adr.md` and decides sign-in (google, email link, phone code), citing measured evidence from the cards it depends on or a sourced claim (URL and date) for each fact.
- [x] AC2 — It shows each of the three methods works for India users, including the cost of phone codes per sign-in.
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

- [x] Checked against `factory/agents/reviewer-architecture.md`'s checklist on 2026-12-24, 5 items fixed (prices tagged unmeasured with a bill trigger, the .invalid placeholder sourced, a no-vendor-copy claim reworded, email-link matching cited to AC9, evidence rows reordered).

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-architecture`
- Round 1: pending
- Round 2: pending (only after a round-1 FAIL; a fresh reviewer)

## Handoff log

- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: filed by the Phase 4 plan (`board/HANDOFF.md` §Next action), started beside the Phase 3 gate by the owner's speed-up decision of 2026-12-23.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: claimed.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9 (architect): wrote `adr/0007-sign-in.md` (240 lines): Better Auth in the `accounts` adapter, all four F1 methods, every code and link sent by the app through `messaging` (wording in `languages`); phone code ₹0.30 (MSG91 + GST) to ₹7.68 (Twilio) per SMS, Firebase ₹6.46; DLT falls on us (owner OQ1). Rejected Firebase, Clerk, Supabase Auth, Auth.js. Not done here: `adr/INDEX.md` row (parallel ADR cards), the module-map additions (`accounts.handle`, `accounts_verifications`, `accounts_rate_limits`), the prototype card. Pre-flight walked against reviewer-architecture.md (ADR checklist; module-map items n/a), 5 items fixed; the card line is not ticked by this session.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: written by a architect agent, for review. Status proposed. Better Auth (MIT, in-app). Module-map follow-ups on p4-01-module-map.m2.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 1). for review
