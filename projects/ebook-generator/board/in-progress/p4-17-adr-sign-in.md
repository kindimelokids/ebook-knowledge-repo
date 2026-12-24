---
id: p4-17-adr-sign-in
title: "ADR: sign-in (Google, email link, phone code)"
phase: 4
agent: architect
reviewer: reviewer-architecture
status: in-progress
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
- Round 1: FAIL (0 Critical, 4 High, 4 Medium, 4 Low), reviewer-architecture, 2026-12-24, pinned 4b49f90
  ```
  VERDICT: FAIL
  | # | Severity | Where | Finding |
  |---|---|---|---|
  | 1 | High | 0007:44 (also :120, :129) | verification/reset links called "used once" citing the magic-link page; Better Auth's verify link is an unstored JWT and returns success when already verified (f01 AC7, AC31); not on the prototype list |
  | 2 | High | 0007:186-189 (also :104, :230) | OQ1's "no → Firebase, one answer serves both" disagrees with 0008's F1/OQ2; Firebase covers codes only, AC17/AC28 texts still need DLT; A1's UNVERIFIED DLT point left out of the question |
  | 3 | High | 0007:32-35, :180-181 | Better Auth needs its own DB handle; ADR 0006 says only db/adapters/postgres imports a driver and db exposes tx/query/migrate; neither ADR resolves it |
  | 4 | High | 0007:47-48, :80-98, :104 | no per-number, per-country or per-account limit on sending codes (only per-IP); SMS pumping to costly foreign numbers drains the balance; A1 rejected without weighing Firebase's region policy, per-number limit, reCAPTCHA |
  | 5 | Medium | 0007:115-129 | Spec fit skips AC10; requireEmailVerification gives the same 200 for an existing address |
  | 6 | Medium | 0007:89 | "₹5,900 per operator" not in E14; 0008 says first platform only, yearly |
  | 7 | Medium | 0007:54 vs :50, :152 | client imported in screens, outside the adapter (AC3) |
  | 8 | Medium | 0007:142-144 | Google revoke with an hour-long access token fails later; refresh token not discussed |
  | 9 | Low | 0007:126, :166 | AC18 freshness already answered (createdAt) |
  | 10 | Low | 0007:129 | email-link half of AC31 is library behaviour |
  | 11 | Low | 0007:95-96 | "once a week per device" misreads renew-on-use |
  | 12 | Low | 0007:121 | single-use code under parallel verify not stated; AC8 not on prototype list |
  17 evidence rows and Better Auth source re-read; prices and arithmetic match; INDEX exact.
  ```
- Round 2: pending (only after a round-1 FAIL; a fresh reviewer)

## Handoff log

- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: filed by the Phase 4 plan (`board/HANDOFF.md` §Next action), started beside the Phase 3 gate by the owner's speed-up decision of 2026-12-23.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: claimed.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9 (architect): wrote `adr/0007-sign-in.md` (240 lines): Better Auth in the `accounts` adapter, all four F1 methods, every code and link sent by the app through `messaging` (wording in `languages`); phone code ₹0.30 (MSG91 + GST) to ₹7.68 (Twilio) per SMS, Firebase ₹6.46; DLT falls on us (owner OQ1). Rejected Firebase, Clerk, Supabase Auth, Auth.js. Not done here: `adr/INDEX.md` row (parallel ADR cards), the module-map additions (`accounts.handle`, `accounts_verifications`, `accounts_rate_limits`), the prototype card. Pre-flight walked against reviewer-architecture.md (ADR checklist; module-map items n/a), 5 items fixed; the card line is not ticked by this session.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: written by a architect agent, for review. Status proposed. Better Auth (MIT, in-app). Module-map follow-ups on p4-01-module-map.m2.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 1). for review
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: released to in-progress/. round 1 FAIL: fix the 4 Highs
