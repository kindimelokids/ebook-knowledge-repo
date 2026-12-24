---
id: p4-17-adr-sign-in.f1-sms-budget-lockout.f2-dear-country-pools
title: Fix surviving finding — dear-country-pools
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
claimed_at: 2026-12-24T20:14:57+0530
branch: 
---

# p4-17-adr-sign-in.f1-sms-budget-lockout.f2-dear-country-pools — fix surviving finding: dear-country-pools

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

> | 2 | High | adr/0007-sign-in.md:111, :113-114, :239-243 | OQ3 says the caps stop users only "under attack", and paying users "only if the attacker paid for orders too" (the L7 row says the same). That is not true. L6 and L7 have no share kept for dear countries, and L4's ₹300 dear share is not in OQ3 at all. So normal traffic to dear countries uses up these pools with no attacker. That is the parent finding's own no-attacker case ("two users in the Gulf who each ask for a resend"), and it is still there. | At ₹0.295 a credit, L7 is ₹500 under (a), which is 6.9 codes to Pakistan or 8.3 to Bangladesh. Under (b) it is ₹125, which is 1.7 codes to Pakistan; 4 Saudi codes cost ₹127.4. Under (b), two paying Saudi users who each ask for a resend use it up. Then every paying phone user, India included, is refused until midnight IST, or until a deploy (:132): f01 AC8 and AC11 break with no attacker. Under (a), the 5th Pakistani phone sign-up of a day is refused by the ₹300 share (₹72.9 × 4 = ₹291.5). OQ3 never shows the owner either case, so the owner does not knowingly decide these AC8 refusals, which AC1 requires. |

## Reproduction

```sh
Walk on paper against 0007 §Limits and OQ3 at prices E13/Decision 7:
1. Under (b), two paying Saudi users each ask for a code and a resend.
2. Under (a), five Pakistani phone sign-ups in one day.
3. Read whether an Indian paying user is then refused, and whether OQ3 tells the owner.
```

Observed 2026-12-24 at 4a07ec8: dear-country normal traffic exhausts L7 (b) and L4's dear share (a), refusing users with no attacker; OQ3 says refusals happen only under attack.

## Acceptance criteria

- [ ] AC1 — Given the input in the reproduction, when it is run, then the defect
      is gone — shown by that same reproduction now showing no shared pool that normal dear-country traffic can exhaust for cheap-country users (or, where one remains, OQ3 showing the owner the no-attacker refusal with numbers).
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
