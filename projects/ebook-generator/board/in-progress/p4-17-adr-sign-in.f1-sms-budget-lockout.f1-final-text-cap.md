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
review_round: 1
review_lines: 1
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

- [x] AC1 — Given the input in the reproduction, when it is run, then the defect
      is gone — shown by that same reproduction now showing every text the user can trigger (codes and the AC17/AC28 notices) inside a stated cap, so OQ3's ceiling, the sweep line and the low-balance alert hold for any loop.
- [x] AC2 — The **class** is addressed, not only this instance: state where else
      this shape occurs and what was found.
- [x] AC3 — A regression check fails without the fix.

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

## Regression check

Fails on the file at `4a07ec8`, passes after the fix. Run from the repo root with `f=projects/ebook-generator/adr/0007-sign-in.md`:

```sh
ok=1
for pat in '^| L6 | .*Every text to them, codes, notices and the AC28 final text' \
  '^| L7 | .*Every text to them, as L6' \
  'When a pool is spent\*\*, `messaging` refuses a code' \
  '(L4 + L6 + L7) for every text, whatever the loop' \
  'below three days of the pools, ₹6,000 under (a)' \
  'AC28 text sat outside a cap (now every text in L4, L6, L7)' \
  '(a) ₹2,000 a day for every text'; do grep -q -- "$pat" "$f" || { echo "FAIL: missing /$pat/"; ok=0; }; done
for bad in 'three days of the caps' 'bounded by L4 + L6 + L7, alerted'; do grep -q -- "$bad" "$f" && { echo "FAIL: old /$bad/"; ok=0; }; done
[ $ok = 1 ] && echo PASS
```

## Pre-flight

- [x] Checked against `factory/agents/reviewer-architecture.md`'s checklist (two kinds: the ADR card checklist, and the cost model card checklist for the spend arithmetic; module map, schema and prototype items n/a) on 2026-12-24, 2 items fixed (a dangling "OQ3 (iv)" reference; the uncapped figure now says final texts add to it).

## Review

- Reviewer agent: `reviewer-architecture`
- Round 1: FAIL (0 Critical, 1 High, 3 Medium, 1 Low), reviewer-architecture, 2026-12-24, pinned 5fd58ab
  ```
  VERDICT: FAIL
  | # | Severity | Where | Finding |
  |---|---|---|---|
  | 1 | High | 0007:110, :113-114, :130, :238-240 | queued notices draw on the next day's pool at midnight, so a one-day attack's backlog (564 sign-up-deletes, ₹2,000-3,000 of final texts) spends L6 at 00:00 for 3 days: unpaid users' codes refused 3+ days after the attack stops; real AC17 notices wait behind and are dropped; owner told "nothing, the cap lifts at midnight" |
  | 2 | Medium | 0007:114-115, :240-241 | a paying account's final text (L7) can be lost too, not only never-paid |
  | 3 | Medium | 0007:136 | a dropped C7 renewal notice means the debit is never raised (0001 Decision 2); f09 behaviour unstated |
  | 4 | Medium | 0007:111, :242 | "about 1,690 texts" assumes one Latin credit; notices priced at 2+ credits give ~845 (a), ~210 (b) |
  | 5 | Low | 0007:161 | Spec fit AC8 still says L1-L5 |
  The finding itself is fixed (loop costs one L4 code + one L6 text); other loops tried stay within ₹2,000 per IST day; arithmetic recomputed; AC3 check fails on 4a07ec8 and passes here; 300 lines, INDEX exact.
  ```
- Round 2: pending — fresh

## Handoff log

- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: created by split.sh from p4-17-adr-sign-in.f1-sms-budget-lockout round 2 (depth 2).
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: claimed.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9 (architect): fixed in `adr/0007-sign-in.md` §Limits (300 lines; INDEX row exact). Before: sign-up (one L4 code), delete at once, the AC28 final text outside every cap, AC29 makes the number new; a day ₹4,000-5,000 against ₹2,000. After: `messaging` owns the money pools; every text to a phone user draws on L4 (codes to new numbers), L6 (not yet paid: codes, AC17 notices, the AC28 final text) or L7 (paid); a spent pool refuses codes and queues notices to midnight IST, dropped after 3 days (the AC28 loss for a never-paid account is in OQ3); the loop costs one L4 code plus one L6 final text, the day at most ₹2,000 for every text; the alert is 3 days of the pools (₹6,000 under (a)). AC2: every text swept (codes, AC17 notices incl. receipts and the C7 renewal notice, AC28, owner alerts by email); a non-text loop found: sign-up credits farming via AC29, for p4-11 and F9. AC3: the check under Regression check fails on the 4a07ec8 text, passes now. For 0008: `messaging.send(…, pool) → sent | refused | queued` and `messaging_pools`.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: written by a architect agent, for review. messaging owns money pools L4/L6/L7; every text (codes, AC17, AC28) draws on one; spent pool refuses codes, queues notices to midnight IST (drop after 3 days); ceiling at most ₹2,000/day for every text; alert ₹6,000; check inline (FAIL at 4a07ec8 copy, PASS now).
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 1). for review
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: released to in-progress/. round 1 FAIL: fix the High
