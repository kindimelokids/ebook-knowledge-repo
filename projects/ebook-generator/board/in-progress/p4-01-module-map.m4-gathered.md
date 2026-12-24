---
id: p4-01-module-map.m4-gathered
title: "Module map and account deletion: gathered Mediums and Lows"
phase: 4
agent: architect
reviewer: reviewer-architecture
status: in-progress
modules: [projects/ebook-generator/architecture/module-map.md, projects/ebook-generator/architecture/account-deletion.md]
depends_on: [p4-01-module-map.m3-deletion-hardening]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-fad310b9
claimed_at: 2026-12-24T20:39:17+0530
branch: 
created: 2026-12-24
---

# p4-01-module-map.m4-gathered — Module map and account deletion: gathered Mediums and Lows

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Gathered per speed-up (b): run near the Phase 4 gate. Sources: `p4-01-module-map.m3-deletion-hardening` round 1 (findings 2-12, quoted on its card) and later ADR follow-ons.

## Acceptance criteria

- [ ] AC1 — Findings 2-7 and 9-12 of `p4-01-module-map.m3-deletion-hardening`'s round 1 are closed (finding 11's book-schema.md note goes to `p4-02-book-schema.m2-owner-answer-ripple`).
- [ ] AC2 — Finding 8 (a pack payment pending at confirmation) follows the owner's Phase 4 gate answer, recorded in HANDOFF §Decisions.
- [ ] AC3 — From ADR 0006 (round-1 fixes): `blob-store.put` takes a cache-max-age option; `library/` files are uploaded at the 60 s minimum.
- [ ] AC4 — From ADR 0008 (m1): the `messaging.signin` queue with its deletion row; `messaging.priceOf` matches Decision 7's return type.
- [ ] AC5 — The check script still passes; every document ≤300 lines; INDEX exact.
- [ ] AC6 — Finding 3 of `p4-17-adr-sign-in.f1-sms-budget-lockout`'s round 1: account-deletion.md's `accounts_rate_limits` row erases every row keyed by the user's number (L2, L3 new-number, L5) and keeps only user-free totals.
- [ ] AC7 — Round-2 findings 3-4 of `p4-01-module-map.m3-deletion-hardening` (quoted on its done card): no remake or metering write lands after its module's eraseUser; the refusal list cites Q4 as well as AC25.
- [ ] AC8 — From ADR 0007's fix (p4-17…f1): `accounts.markPaid(userId)`, called by `orders`, with the L6/L7 counts in `accounts_rate_limits`.
- [ ] AC9 — Findings 1-4 of `p4-01-module-map.m3-deletion-hardening.f1-read-only-edits`'s round 1 (quoted on its done card): a paid image swap running at confirmation is either counted by step 3 or flagged as a spec gap (f07:31/:224 vs f01 AC24) for the owner; admin actions cannot write after their module's eraseUser; A9 counts five copies; the read-only check tests billing's refusals.
- [ ] AC10 — From ADR 0007's final-text fix (p4-17…f1.f1): the pool argument from accounts to messaging, `messaging_pools` owned by messaging with an Account deletion row; priceOf no longer called by accounts.
- [ ] AC11 — `book-model.sameShape` compares only the fixed counts of book-schema.md (owner D-Q2, D-Q4, author C19); paragraphs, bullet points and a case part's paragraph and list blocks are free (from p4-02…m2).
- [ ] AC12 — Round-1 findings 3-4 of `p4-01-module-map.m3-deletion-hardening.f2-remake-wait-bound` (quoted on its done card): the deletion screen and final text tell the user in advance what happens to a pending per-book payment (AC22a / X10 pattern); the safety table says one render per remake step.
- [ ] AC13 — Round-2 finding 2 of `p4-01-module-map.m3-deletion-hardening.f2-remake-wait-bound` (quoted on its done card): the plan and mandate are cancelled at confirmation itself (inside close's db.tx), so a cancel that wins before step 1 cannot leave them live (f01 AC21, AC27).
- [ ] AC14 — messaging_pools keeps a dear (>₹5) and a cheap part per share (from p4-17…f1.f2); ADR 0008 follow-up carried on the next 0008 card.
- [ ] AC15 — account-deletion.md matches ADR 0006's erasure records as they stand after `p4-16-adr-data-storage.m1-round-1-mediums.f1-restore-cancel` (write-once records per closure id: confirmed, cancelled, done, each with the closure row's `stateAt`, written after its commit, 8-day expiry; reconcile after a restore: the latest committed state wins over the restored row); the superseded `<closureId>.pending.json` design is not used.
- [ ] AC16 — Round-1 findings 2-5 of `p4-01-module-map.m3-deletion-hardening.f2-remake-wait-bound.f1-payment-confirm-race` (quoted on its done card): a sign-up credit skipped while closing is added on cancel; no receipt or notice for a payment refunded after erasure; the unclaimed wait is bounded during refund failures (or stated); close reads finalNoticeFacts under the row lock.
- [ ] AC17 — From ADR 0008 (p4-18…m2): notifications.notify(…, {key?}); messaging.send(…, {key?, pool?}) → sent|refused|queued; messaging.events Sent(key)/Dropped(key) with billing subscribing and raising a renewal debit only after Sent; messaging_pools per day, pool, share, part, country.
- [ ] AC18 — account-deletion.md carries ADR 0006s erasure records: per-user folder, confirmed/cancelled/done, write order, precedence on replay, cancel refused once erasure begins (from p4-16…m1).
- [ ] AC19 — Round-2 findings 2-3 of `p4-01-module-map.m3-deletion-hardening.f2-remake-wait-bound.f1-payment-confirm-race` (quoted on its done card): a second payment for an already-accepted order is refunded (f09 Q12, AC22); billing dedups provider events by event id or state transition, not payment id.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/architect.md` | role |
| `factory/standards/definition-of-done.md` | §the four Architecture gates |
| `factory/agents/reviewer-architecture.md` | the checklist this card is graded against |
| `projects/ebook-generator/board/HANDOFF.md` | §Decisions made since KICKOFF |
| `projects/ebook-generator/research/INDEX.md` | which claims may be cited |
| `projects/ebook-generator/board/done/p4-01-module-map.m3-deletion-hardening.md` | the findings |
| `projects/ebook-generator/architecture/account-deletion.md` | the deletion doc |
| `projects/ebook-generator/adr/0006-data-and-storage.md` | blob-store |
| `projects/ebook-generator/adr/0008-email-and-sms.md` | messaging |

## Out of scope

- Accepting any ADR (the Phase 4 gate does).

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-architecture.md`'s checklist on <date>, <n> items fixed.

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-architecture`
- Round 1: pending
- Round 2: pending (only after a round-1 FAIL; a fresh reviewer)

## Handoff log

- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: filed from `p4-01-module-map.m3-deletion-hardening`'s round-1 FAIL (its Mediums and Lows) and the ADR follow-ons.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: claimed.
