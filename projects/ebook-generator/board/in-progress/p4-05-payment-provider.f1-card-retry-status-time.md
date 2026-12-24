---
id: p4-05-payment-provider.f1-card-retry-status-time
title: Fix surviving finding — card-retry-status-time
phase: 4
agent: architect
status: in-progress
modules: [projects/ebook-generator/adr/0001-payment-provider.md, projects/ebook-generator/adr/INDEX.md]
depends_on: []
repo: knowledge-repo
severity: High
parent: p4-05-payment-provider
depth: 1
source: review of p4-05-payment-provider round 2, 2026-12-24
created: 2026-12-24
claimed_by: s-Prashants-MacBook-Pro-fad310b9
claimed_at: 2026-12-24T10:27:11+0530
branch: 
---

# p4-05-payment-provider.f1-card-retry-status-time — fix surviving finding: card-retry-status-time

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

Paste the reviewer's row and its concrete failure from `p4-05-payment-provider`'s round-2 verdict,
**unedited**. Rewriting it is how a finding becomes a different, easier problem.

> adr/0001-payment-provider.md:67 (F6), 64 (F2), 93-97 (RQ7), 244 (E22) | F6 works out its retry timings from "a renewal that fails 36 hours after it was raised", and gives "up to about 1.5, 3 and 4.5 days" and options (a) "about 4.5 days" and (b) "keep 3 days: two retries". E22's own page (cards FAQ) also says: "In the case of cards, the status update takes 36 to 72 hours." Round 1's F2 quoted that; the fix removed it. F6 also leaves out the extra working day that F2 itself cites (E24). The ADR's own rule says no new debit on a token before a terminal status (E32), so retries can be up to about 72 h apart, not 36. RQ7 (d) asks only "24 or 36", so Razorpay is never asked about this.

## Reproduction

```sh
Read https://razorpay.com/docs/payments/recurring-payments/cards/faqs.md (the created-to-authorized question), then adr/0001 F6, E22, E24, E32 and RQ7(d)
```

Observed 2026-12-24: F6's options assume a failed card renewal is known 36 h after it is raised; the page gives 36 to 72 h, and no retry may start before a terminal status

## Acceptance criteria

- [ ] AC1 — Given the input in the reproduction, when it is run, then the defect
      is gone — shown by that same reproduction now producing F6's timings and options computed with 36-72 h to a terminal status plus E24's working day, the 72 h quote back in E22, and RQ7 asking Razorpay when a failed card debit reaches a terminal status.
- [ ] AC2 — The **class** is addressed, not only this instance: state where else
      this shape occurs and what was found.
- [ ] AC3 — A regression check fails without the fix.

If the finding is disputed, AC1 becomes "determine whether the finding is real,
with evidence"; closing with "it was not, and here is why" is a valid outcome.

## Files to load

| Path | Why |
|---|---|
| projects/ebook-generator/adr/0001-payment-provider.md | the defect |
| `projects/ebook-generator/board/done/p4-05-payment-provider.md` | the parent's round-2 verdict |

## Out of scope

- The parent card's other scope — it passed and is closed.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-architecture.md`'s checklist (two kinds: name both) on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-architecture`
- Round 1: pending — **not** a reviewer who graded either round of `p4-05-payment-provider`
- Round 2: pending — fresh

## Handoff log

- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: created by split.sh from p4-05-payment-provider round 2 (depth 1).
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: claimed.
