---
id: p4-18-adr-messages
title: "ADR: the email and text-message providers"
phase: 4
agent: architect
reviewer: reviewer-architecture
status: done
modules: [projects/ebook-generator/adr/0008-email-and-sms.md]
depends_on: []
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-fad310b9
claimed_at: 2026-12-24T10:36:23+0530
branch: 
created: 2026-12-23
review_round: 2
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
- Round 1: FAIL (0 Critical, 2 High, 5 Medium, 2 Low), reviewer-architecture, 2026-12-24, pinned 32c6cbb
  ```
  VERDICT: FAIL
  | # | Severity | Where | Finding |
  |---|---|---|---|
  | 1 | High | 0008:47, 129-130 (also 64, 66) | "one link with no variable part" is presented as a DLT rule, but E5 allows dynamic parameters after "?"; not labelled author's choice; F3 omits that f03 AC8's link to the book in My Library is lost for phone-only users in India |
  | 2 | High | 0008:64, 191-193, 237 | contradicts ADR 0007 OQ1 on a "no" to DLT: 0007 sends codes via Firebase, 0008 offers Individual/Udyam/phone-outside-India and reopens A3/A4/A6; Firebase would cover codes only, notices (AC17, AC28) would still need DLT |
  | 3 | Medium | 0008:49-51, 142, 191-193 | S1 and the "p4-17: confirm S1" follow-up treat 0007 as pending; 0007 Decision 3 already confirms it |
  | 4 | Medium | 0008:55-56, 160 | 0007's "a sign-in message must not wait behind other mail" is not decided |
  | 5 | Medium | 0008:40 vs 240 | SES access "at least 4 days before launch" vs revisit "past a week before launch" |
  | 6 | Medium | 0008:215, 118 | E11 "INR 5000 + GST for all Operators" may mean per operator; letterhead and GST certificate left out |
  | 7 | Medium | 0008:64, 231 | E26 drops Udyam's "as per applicability" qualifier on GSTIN |
  | 8 | Low | 0008:64, 206 | E1's POI and LOA are listed under Government/SEBI entities on vilpower |
  | 9 | Low | 0008:152-166 | Spec fit omits f07 AC37, f10, f11 messages and SMS for phone-only accounts |
  20 evidence rows re-read; arithmetic recomputes; DLT eligibility stated as open; f01 AC28 provider-log gap stated as a risk; 0001 consistent.
  ```
Fixes before round 2:

| # | Finding | Fix | Reproduced? | Verified by |
|---|---|---|---|---|
| 1 | High: "one link with no variable part" presented as a DLT rule | Rule corrected to E5: one link as a `#url#` variable, fixed whitelisted domain and path, the changing part after "?"; per-book link taken (f03 AC8); app routes must give each book such an address; F3 (a) now "order number and the link to the book"; f01 AC17 row says link, no title | yes: E5 page | E5 text against Decision 3, Constraints, OQ1, F3 |
| 2 | High: contradicts ADR 0007 on a "no" to DLT | OQ2 quotes 0007's rewritten OQ1 word for word (normalised match True); F1 (c), OQ6, Decision 4, S1, spec-fit f01 AC8 and Revisit now follow 0007: Firebase for India codes only after a "no", Google's written word and an OQ6 answer; the other texts (book ready, delayed, refunded, final message) left to the owner in OQ6 | yes: 0007:186-189 vs 0008 F1 | normalised-text script; read side by side |

- Round 2: PASS (0 Critical, 0 High, 2 Medium, 2 Low), reviewer-architecture, 2026-12-24, pinned 1ce1311
  ```
  VERDICT: PASS
  | # | Severity | Where | Finding |
  |---|---|---|---|
  | 1 | Medium | 0008:32-36, 153-160 vs 0007:128-129, 199, 208 | messaging.priceOf for 0007's L4 budget is not taken on or listed; international price depends on MQ2 |
  | 2 | Medium | 0008:47, 146 | "at most one link" cited to E5, E7, E8, none of which limits the count; not marked author's choice |
  | 3 | Low | 0008:258-259 | Firebase revisit trigger's grouping unclear; adds a registrar-refuses case 0007 lacks |
  | 4 | Low | 0008:154-155, 176 | follow-up 1 (languages.sms) already in the map; f01 AC17 "no title" not marked India-only |
  Both round-1 Highs closed: link rule matches E5 (re-read); OQ2 and 0007 OQ1 identical (893 chars); F1(c), Decision 4, S1, spec fit and triggers repeat 0007's three Firebase conditions; AC1-AC4 hold; 273 lines, INDEX exact.
  ```

## Handoff log

- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: filed by the Phase 4 plan (`board/HANDOFF.md` §Next action), started beside the Phase 3 gate by the owner's speed-up decision of 2026-12-23.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: claimed.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9 (architect): wrote `adr/0008-email-and-sms.md` (249 lines, proposed): SES for email, MSG91 for texts, port in `messaging` (rank 1, per the module-map follow-up); pre-flight walked against reviewer-architecture's ADR checklist 2026-12-24, 3 items fixed; `adr/INDEX.md` row left to the coordinator (parallel ADR cards).
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: written by a architect agent, for review. Status proposed. Follow-up: DLT template IDs in languages (module map).
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 1). for review
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: released to in-progress/. round 1 FAIL: fix the 2 Highs
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9 (architect): round-1 Highs fixed in `adr/0008-email-and-sms.md` (now 265 lines, INDEX row updated): links in Indian texts follow E5 (fixed part whitelisted, parameters after `?`), so a text links to its book; on a DLT "no" sign-in codes go through Firebase as ADR 0007 decides, OQ2 quotes 0007 OQ1 word for word, and the other texts to India are owner question OQ6. Findings 3-9 left to `p4-18-adr-messages.m1-round-1-mediums`.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 2). round-1 fixes made; round 2 next
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: round 2 PASS; findings added to `p4-18-adr-messages.m1-round-1-mediums` (AC5).
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: released to done/. PASS (round 2)
