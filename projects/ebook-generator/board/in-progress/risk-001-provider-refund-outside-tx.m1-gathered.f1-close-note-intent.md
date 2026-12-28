---
id: risk-001-provider-refund-outside-tx.m1-gathered.f1-close-note-intent
title: Fix surviving finding — close-note-intent
phase: 4
agent: architect
status: in-progress
modules: [projects/ebook-generator/architecture/provider-calls.md, projects/ebook-generator/architecture/deletion-payments.md, projects/ebook-generator/architecture/module-map.md, projects/ebook-generator/architecture/INDEX.md]
depends_on: []
repo: knowledge-repo
severity: High
parent: risk-001-provider-refund-outside-tx.m1-gathered
depth: 1
source: review of risk-001-provider-refund-outside-tx.m1-gathered round 2, 2026-12-29
created: 2026-12-29
claimed_by: s-Prashants-MacBook-Pro-2f0ca3a9
claimed_at: 2026-12-29T00:03:07+0530
branch: 
---

# risk-001-provider-refund-outside-tx.m1-gathered.f1-close-note-intent — fix surviving finding: close-note-intent

## INDEX
1. [The finding, verbatim](#the-finding-verbatim) — the contract
2. [Reproduction](#reproduction)
3. [Acceptance criteria](#acceptance-criteria)
4. [Files to load](#files-to-load)
5. [Out of scope](#out-of-scope)
6. [Pre-flight](#pre-flight)
7. [Review](#review)
8. [Handoff log](#handoff-log)

## The finding, verbatim

Paste the reviewer's row and its concrete failure from `risk-001-provider-refund-outside-tx.m1-gathered`'s round-2 verdict,
**unedited**. Rewriting it is how a finding becomes a different, easier problem.

> | # | Severity | File:line | Finding | Concrete failure |
> |---|----------|-----------|---------|------------------|
> | 1 | High | provider-calls.md:187-196, :55-58, :183-186, :243; against :19-23 and deletion-payments.md:167 | New in the fix. The close's first `db.tx` writes only `stopped`, and `stopped` does not record that a close note is being written. That breaks the rule at :19-23 ("an intent row whose state says what is still to do"). If the PATCH lands but the close never commits, the row looks like any other stopped row: :195-196 and :243 treat every failure as "nothing more commits". Yet Issuing step 2 treats any note it finds as a completed close. So a later "Issue it again" on that row gets turned into a close silently. Every later refund step reads the same note, so no path in the design can ever refund that payment through Razorpay again. | Row R is `owner-fix` ("Refunds cannot be created on your account for upi payments."); payment P is `refund-owed`. During a Razorpay slowdown the owner clicks Close. R goes to `stopped`. The PATCH lands at Razorpay, but its response times out and the read-back gets a 5xx (or the request dies before the last `db.tx`). Nothing more commits and the screen says the close failed, so, as the screen asks, the owner has not paid outside. Next day support enables UPI refunds and the owner clicks "Issue it again". R goes to `owed`. Step 1 reads `rf_closed_by_owner`, and step 2 writes R `closed-by-owner`, P `refunded-by-owner`, sends nothing and alerts nobody. The user is never refunded. P is recorded in a final state that never happened (against the doc's purpose at :3-4, "recorded and never moved"). The note blocks any later refund. |

## Reproduction

```sh
# Walk the design text (provider-calls.md §Closing a row :187-196, Issuing step 1-2 :54-58) with this sequence:
# 1. R owner-fix, P refund-owed. Owner clicks Close: db.tx R -> stopped.
# 2. PATCH /v1/payments/:id notes {rf_closed_by_owner} lands at Razorpay; response times out, read-back 5xx.
# 3. Nothing more commits (:195-196); the screen says the close failed; the owner pays nothing outside.
# 4. Next day the owner clicks "Issue it again": R -> owed.
# 5. Issuing step 1 reads the note; step 2 writes R closed-by-owner, P refunded-by-owner, sends nothing, alerts nobody.
# Check: the card's check suite (copy in the parent card's fences) gets a block asserting this walk ends with a refund issued or the owner alerted.
```

Observed 2026-12-29 (round 2, reading the text at 6b3af8f): step 5 happens: the user is never refunded, P is recorded in a final state that never happened, and the note blocks every later refund.

## Acceptance criteria

- [ ] AC1 — Given the input in the reproduction, when it is run, then the defect
      is gone — shown by that same reproduction now ending with the refund issued (or the owner alerted that a half-done close exists), never a silent close.
- [ ] AC2 — The **class** is addressed, not only this instance: state where else
      this shape occurs and what was found.
- [ ] AC3 — A regression check fails without the fix.

If the finding is disputed, AC1 becomes "determine whether the finding is real,
with evidence"; closing with "it was not, and here is why" is a valid outcome.

## Files to load

| Path | Why |
|---|---|
| `projects/ebook-generator/architecture/provider-calls.md` | §Closing a row, Issuing steps 1-2, the intent-row rule :19-23 |
| `projects/ebook-generator/architecture/deletion-payments.md` | :139, :167 (restore replay) |
| `projects/ebook-generator/board/done/risk-001-provider-refund-outside-tx.m1-gathered.md` | the parent's round-2 verdict |

## Out of scope

- The parent card's other scope — it passed and is closed.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-architecture.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-architecture`
- Round 1: pending — **not** a reviewer who graded either round of `risk-001-provider-refund-outside-tx.m1-gathered`
- Round 2: pending — fresh

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-312bee73: created by split.sh from risk-001-provider-refund-outside-tx.m1-gathered round 2 (depth 1).
- 2026-12-29 s-Prashants-MacBook-Pro-2f0ca3a9: claimed.
