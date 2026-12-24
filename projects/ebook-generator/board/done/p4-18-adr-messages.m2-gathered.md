---
id: p4-18-adr-messages.m2-gathered
title: "ADR 0008: gathered Lows"
phase: 4
agent: architect
reviewer: reviewer-architecture
status: done
modules: [projects/ebook-generator/adr/0008-email-and-sms.md]
depends_on: [p4-18-adr-messages.m1-round-1-mediums]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-fad310b9
claimed_at: 2026-12-24T15:49:39+0530
branch: 
created: 2026-12-24
review_round: 2
review_lines: 1
---

# p4-18-adr-messages.m2-gathered — ADR 0008: gathered Lows

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Gathered per speed-up (b): run near the Phase 4 gate. Source: `p4-18-adr-messages.m1-round-1-mediums` round 1 (quoted on its done card).

## Acceptance criteria

- [x] AC1 — Findings 3-5 of `p4-18-adr-messages.m1-round-1-mediums`'s round 1 are closed: Decision 6 excepts sign-in kinds; priceOf's 'unknown' gives callers a defined fallback (e.g. a dearest-price value from messaging); the abroad credit rule is tagged with MQ2 and 'longest wording' includes the longest variable values.
- [x] AC2 — ≤300 lines; adr/INDEX.md exact.
- [x] AC3 — From ADR 0007's fix (p4-17…f1): `messaging` emails the owner when the MSG91 balance falls below three days of caps plus notices; the ADR says how it reads the balance (or tags it UNVERIFIED with a question to MSG91); 0007 OQ3 and 0008 OQ3 are asked together; SES's daily quota size is stated.
- [x] AC4 — From ADR 0007's final-text fix (p4-17…f1.f1): `messaging.send(…, pool)` returns sent | refused | queued; a `messaging_pools` table (daily spend per pool, no contacts); `priceOf` internal to messaging; queued notices drop after 3 days; the C7 renewal notice may be queued and the debit waits for it (ADR 0001).

## Files to load

| Path | Why |
|---|---|
| `factory/agents/architect.md` | role |
| `factory/standards/definition-of-done.md` | §the four Architecture gates |
| `factory/agents/reviewer-architecture.md` | the checklist this card is graded against |
| `projects/ebook-generator/board/HANDOFF.md` | §Decisions made since KICKOFF |
| `projects/ebook-generator/research/INDEX.md` | which claims may be cited |
| `projects/ebook-generator/board/done/p4-18-adr-messages.m1-round-1-mediums.md` | the findings |
| `projects/ebook-generator/adr/0008-email-and-sms.md` | the ADR |

## Out of scope

- Accepting the ADR (the Phase 4 gate does).

## Pre-flight

- [x] Checked against `factory/agents/reviewer-architecture.md`'s checklist on 2026-12-24, 3 items fixed.

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-architecture`
- Round 1: FAIL (0 Critical, 2 High, 2 Medium, 2 Low), reviewer-architecture, 2026-12-24, pinned 0a85f73
  ```
  VERDICT: FAIL
  | # | Severity | Where | Finding |
  |---|---|---|---|
  | 1 | High | 0008:68-71, :183-184 vs 0007:106-113, :130-131 | Decision 7 applies the code-refused/notice-queued rule per pool, 0007 per share; messaging_pools (pool, day, spend) cannot hold code/notice shares, the dear sub-cap, or per-country spend for the alert; notices eat codes or codes stop early |
  | 2 | High | 0008:72-75, :7, :32 vs module-map.md:41, :46, :80, :109; 0001:38; f09 AC14 | the debit-waits-for-notice path does not work: billing sends via notifications, which returns nothing; send takes no reference; Sent/Dropped only for pool-held texts, not a throttled renewal email; the debit can land before the notice |
  | 3 | Medium | 0008:74-75 | a dropped renewal notice is handed to 0001/f09, which do not cover it; plan state undefined |
  | 4 | Medium | 0008:84-88 | estimated balance: unit unstated (dashboard is per SMS route), delivered-after-timeout not counted, undefined under 0007 OQ3 (c) |
  | 5 | Low | 0008:72-75 | messaging.events not marked author's choice |
  | 6 | Low | 0008:86 | "no balance API" generalises one page; MSG91 lists WhatsApp/RCS balance APIs |
  m1 findings 3-5 closed; E29, E30 quotes match; UNVERIFIED and MQ6 in place; OQ2 = 0007 OQ1 (900/900); OQ3 cross-referenced; unknown-country rule marked; 300 lines, INDEX exact.
  ```
Fixes before round 2:

| # | Finding | Fix | Reproduced? | Verified by |
|---|---|---|---|---|
| 1 | High: rule per pool, table per pool | Decision 7: share from the kind (code or notice), part from the price (dear above ₹5); a code refused and a notice queued per part (ADR 0007); `messaging_pools` a row per day, pool, share, part and country, no contact; sizes, order and 3-day life left to 0007. Before: 564 US final texts fill L6, then unpaid users' codes are refused. After: they fill L6's notice share only; L6 codes untouched; a Pakistan flood spends only dear parts | yes: 0007:103-123 vs old 0008:68-71 | read side by side with 0007 §Limits |
| 2 | High: debit may precede its notice | `billing` → `notifications.notify(…, {key})` → `messaging.send(…, {key})`; one `Sent(key)` or `Dropped(key)` per keyed send on `messaging.events`, every channel and retry, `Sent` only after the provider accepts; `billing` subscribes, debits only after `Sent(key)` + 24 h. Before: a renewal email throttled by SES sends nothing back, so the debit could go first. After: it retries in `messaging.send`; no `Sent(key)`, no debit; 3 days of failure gives `Dropped(key)`. AC2: retries (f09 AC24) same path; sign-in reads `send`'s result; AC28 waits on nothing. Map changes in Follow-ups | yes: map:41 `notify` has no key; old 0008:72-75 | ranks 4 → 3 → 1, event upward (map Allowed calls) |

Regression check (FAIL on 0a85f73's text, PASS now; run from the repo root):
`f=projects/ebook-generator/adr/0008-email-and-sms.md; grep -q 'row per day, pool, share, part and country code' $f && grep -q 'notifications.notify(userId, kind, params, {key})' $f && grep -q 'no `Sent(key)`, no debit' $f && echo PASS || echo FAIL`

- Round 2: PASS (0 Critical, 0 High, 3 Medium), reviewer-architecture, 2026-12-24, pinned e1164cd
  ```
  VERDICT: PASS
  | # | Severity | Where | Finding |
  |---|---|---|---|
  | 1 | Medium | 0008:65, :77-79, :185 | on the debit path no module supplies the pool: billing's notify carries only a key, so a phone-only renewal text has no pool |
  | 2 | Medium | 0008:73, :80-81 | Sent(key) means accepted, not delivered (SES suppression list, DLT scrub after acceptance); the debit follows anyway |
  | 3 | Medium | 0008:75-76, :80-81 | a held notice moves the debit to Sent+24 h, but the date stated in the notice does not follow |
  Round-1 Highs closed: per pool/share/part matches 0007:106-123; messaging_pools holds every figure; no debit without Sent(key) after provider acceptance through throttles, timeouts, crashes, duplicates, queued and dropped notices; ranks 4→3→1 with the event up; AC3 check FAIL on 0a85f73, PASS here; OQ2 = 0007 OQ1 (897 bytes); E-refs complete; 300 lines, INDEX exact.
  ```

## Handoff log

- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: filed from `p4-18-adr-messages.m1-round-1-mediums`'s round-1 PASS (finding 1 is on p4-01-module-map.m4-gathered AC4; finding 2 on the job-runner card).
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: claimed.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9 (architect): `adr/0008-email-and-sms.md` 296 -> 300 lines, INDEX row exact. AC1: Decision 6 excepts sign-in kinds; unknown country charged the dearest row; abroad credit rule tagged MQ2; longest wording includes longest variable values. AC3: balance alert below three days of pool caps, balance read UNVERIFIED (E30, MQ6; estimate from owner-entered top-up less pool spend); OQ3 asked with 0007 OQ3; SES quota requested 10,000/day (E29). AC4: Decision 7, `send(..., pool) -> sent | refused | queued`, `messaging_pools`, internal `priceOf`, queued notices dropped after 3 days, `Sent`/`Dropped` events so the C7 debit waits (ADR 0001); drain rule left to ADR 0007. Map follow-up updated. OQ2 still matches 0007 OQ1.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: written by a architect agent, for review. Decision 6 sign-in retry; priceOf internal, unknown country = dearest row (author's choice); MQ2 tags; low-balance alert with estimated balance (MQ6, E30); SES quota (E29); new Decision 7 send(…, pool) → sent|refused|queued, messaging_pools, messaging.events Sent/Dropped (author's addition for C7 renewal); OQ2 = 0007 OQ1 verbatim.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 1). for review
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: released to in-progress/. round 1 FAIL: fix the 2 Highs
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9 (architect): round-1 Highs fixed in `adr/0008-email-and-sms.md` (still 300 lines, INDEX exact): Decision 7 per share and part with `messaging_pools` per day, pool, share, part, country; keyed `Sent`/`Dropped` on `messaging.events` for every send, `notify(…, {key})`, debit only after `Sent(key)`. Regression check above fails on the pre-fix text (a copy of the file as reviewed), passes now. Findings 3-6 left to m3.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 2). round-1 fixes made; round 2 next
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: round 2 PASS; findings on `p4-18-adr-messages.m3-gathered`.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: released to done/. PASS (round 2)
