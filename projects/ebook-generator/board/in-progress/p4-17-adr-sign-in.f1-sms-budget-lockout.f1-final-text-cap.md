---
id: p4-17-adr-sign-in.f1-sms-budget-lockout.f1-final-text-cap
title: Fix surviving finding — final-text-cap
phase: 4
agent: architect
status: in-progress
modules: [projects/ebook-generator/adr/0007-sign-in.md]
depends_on: []
repo: knowledge-repo
severity: High
parent: p4-17-adr-sign-in.f1-sms-budget-lockout
depth: 2
source: review of p4-17-adr-sign-in.f1-sms-budget-lockout round 2, 2026-12-24
created: 2026-12-24
claimed_by: s-Prashants-MacBook-Pro-fad310b9
claimed_at: 2026-12-24T15:36:38+0530
branch: 
---

# p4-17-adr-sign-in.f1-sms-budget-lockout.f1-final-text-cap — fix surviving finding: final-text-cap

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

Paste the reviewer's row and its concrete failure from `p4-17-adr-sign-in.f1-sms-budget-lockout`'s round-2 verdict,
**unedited**. Rewriting it is how a finding becomes a different, easier problem.

> | 1 | High | adr/0007-sign-in.md:103, :116, :125-126, :136, :237-242 | The "hard ceiling" of ₹2,000 a day can be beaten. Line 201 caps only codes, and lines 125-126 leave the f01 AC28 final text outside L4/L6/L7. An attacker can trigger that text, and the number then counts as new again. The sweep (:136) says the balance is "bounded by L4 + L6 + L7", which is wrong. OQ3 (a) tells the owner "₹2,000 a day in all (₹60,000 in a month)". | One loop, repeated: sign up a new number (one L4 code), then delete at once. AC18 needs no new sign-in within 10 minutes, and AC23 deletes at once. AC28 then sends an uncapped final SMS, multi-credit in Hindi or Urdu, at the same country price. AC28 keeps no number, so AC29 makes it new again and L4 counts it afresh. Each L4 rupee therefore buys k more rupees outside every cap. With k = 2-3 credits, a day costs ₹4,000-5,000, which is ₹1.2-1.5 lakh in 30 days. Under (b) it is ₹1,000-1,250 a day, not ₹500. The total stays bounded, but the owner picks a cap from a worst case that is 2-2.5 times too low. The "three days of caps" low-balance alert then covers about 1.2 days. |

## Reproduction

```sh
Walk on paper against 0007 §Limits and f01 AC18/AC23/AC28/AC29:
1. Sign up a new number (one L4 code).
2. Delete the account at once.
3. Count the AC28 final text against L4/L6/L7, then sign the same number up again.
4. Repeat; total a day's spend against OQ3's stated ceiling.
```

Observed 2026-12-24 at 4a07ec8: the AC28 text is outside every cap; a day reaches ₹4,000-5,000 against a stated ₹2,000.

## Acceptance criteria

- [ ] AC1 — Given the input in the reproduction, when it is run, then the defect
      is gone — shown by that same reproduction now showing every text the user can trigger (codes and the AC17/AC28 notices) inside a stated cap, so OQ3's ceiling, the sweep line and the low-balance alert hold for any loop.
- [ ] AC2 — The **class** is addressed, not only this instance: state where else
      this shape occurs and what was found.
- [ ] AC3 — A regression check fails without the fix.

If the finding is disputed, AC1 becomes "determine whether the finding is real,
with evidence"; closing with "it was not, and here is why" is a valid outcome.

## Files to load

| Path | Why |
|---|---|
| `projects/ebook-generator/adr/0007-sign-in.md` | the defect: §Limits, the balance paragraph, OQ3 |
| `factory/agents/architect.md` | role |
| `factory/agents/reviewer-architecture.md` | ADR and cost-model checklists |
| `projects/ebook-generator/specs/features/feature-01-accounts.md` | AC8, AC11, AC18, AC23, AC28, AC29 |
| `projects/ebook-generator/adr/0008-email-and-sms.md` | prices, Decision 7, OQ3 |
| `projects/ebook-generator/board/done/p4-17-adr-sign-in.f1-sms-budget-lockout.md` | the parent's round-2 verdict |

## Out of scope

- The parent card's other scope — it passed and is closed.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-architecture.md`'s checklist (two kinds: name both) on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-architecture`
- Round 1: pending — **not** a reviewer who graded either round of `p4-17-adr-sign-in.f1-sms-budget-lockout`
- Round 2: pending — fresh

## Handoff log

- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: created by split.sh from p4-17-adr-sign-in.f1-sms-budget-lockout round 2 (depth 2).
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: claimed.
