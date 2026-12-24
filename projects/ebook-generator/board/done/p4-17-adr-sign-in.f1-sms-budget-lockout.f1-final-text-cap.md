---
id: p4-17-adr-sign-in.f1-sms-budget-lockout.f1-final-text-cap
title: Fix surviving finding — final-text-cap
phase: 4
agent: architect
status: done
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
review_round: 2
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

Tests behaviour statements and the shares' sum, not only phrases. Fails on the file at `4a07ec8` and at `5fd58ab`
(10 failures at `5fd58ab`: notices drained into the next day's code pool), passes after round-1's fix. Run from
the repo root with `f=projects/ebook-generator/adr/0007-sign-in.md`:

```sh
ok=1; t=$(tr '\n' ' ' < "$f" | tr -s ' ')
yes() { printf '%s' "$t" | grep -qE -- "$1" || { echo "FAIL: missing: $2"; ok=0; }; }
no()  { printf '%s' "$t" | grep -qE -- "$1" && { echo "FAIL: still says: $2"; ok=0; }; }
# Behaviour 1: every user-triggered text is pooled, AC28 final text included (f1.f1 loop)
yes '\| L6 \| [^|]*not yet paid[^|]*\| Every text to them[^|]*AC28 final text' 'L6 covers every text, AC28 included'
yes 'When a share is spent\*\*, `messaging` refuses a code' 'spent share refuses codes'
# Behaviour 2: a notice backlog never spends a code share; code shares refill at midnight
yes 'Notices draw only on their own notice share, so a backlog never touches codes' 'notices only on notice shares'
yes 'every code share is full again at midnight IST' 'code shares refill at midnight'
yes 'AC17 notices of live accounts first, oldest first, then AC28 final texts \*\*newest first' 'queue order'
yes 'dropped and deleted' 'backlog bounded (dropped after 3 days)'
# Behaviour 3: the reviewer's case ends with no code refused after the attack day
yes 'no unpaid user.s code is refused that day or after' 'sign-up-delete case: no code lockout'
# Behaviour 4: shares add up to the stated ceiling (L4 1,000 + L6 400+100 + L7 300+200 = 2,000)
l4=$(printf '%s' "$t" | grep -oE '\| L4 \|[^|]*\|[^|]*₹1,000 a day' | wc -l | tr -d " ")
l6=$(printf '%s' "$t" | grep -oE '\| L6 \|[^|]*\|[^|]*codes ₹400 a day; notices[^|]*₹100 a day' | wc -l | tr -d " ")
l7=$(printf '%s' "$t" | grep -oE '\| L7 \|[^|]*\|[^|]*codes ₹300 a day[^|]*notices ₹200 a day' | wc -l | tr -d " ")
[ "$l4$l6$l7" = 111 ] || { echo "FAIL: L4/L6/L7 shares do not add to ₹2,000"; ok=0; }
yes 'at most ₹2,000 a day\*\* \(L4 \+ L6 \+ L7\) for every text, whatever the loop' 'ceiling for every text'
yes 'below three days of the pools, ₹6,000 under \(a\)' 'alert sized on the pools'
# Behaviour 5: the owner is told the truth about midnight and the backlog
yes 'code shares refill at midnight IST; a final-text backlog ages out within 3 days' 'owner action'
yes 'Notices never hold up codes; final texts after a deletion wait newest first and are dropped after 3 days' 'OQ3 backlog'
yes '\(a\) ₹2,000 a day for every text' 'OQ3 (a)'
no 'queues a notice until the pool resets' 'backlog drains into the next day'
no 'abuse, nothing \(the cap lifts at midnight IST\)' 'cap lifts at midnight'
no 'three days of the caps' 'old alert sizing'
no 'bounded by L4 \+ L6 \+ L7, alerted' 'old sweep line'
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
Fixes before round 2:

| # | Finding | Fix | Reproduced? | Verified by |
|---|---|---|---|---|
| 1 | High: the notice backlog spends the next days' pool at midnight, locking unpaid users' codes 3+ days after an attack | L6 and L7 split into a code share and a notice share (L6 ₹400 + ₹100; L7 ₹300 + ₹200; total still ₹2,000, alert ₹6,000); notices draw only on notice shares, so code shares refill at midnight IST; daily queue order: live accounts' AC17 notices oldest first, then AC28 final texts newest first; unsent after 3 days dropped and deleted; :110, :130 and OQ3 corrected, OQ3 states final texts may not arrive during and up to 3 days after an attack | yes: walked 564 sign-up-deletes on day 1 at 5fd58ab (L6 spent at 00:00 on days 2-4) | inline check tests behaviour (shares, queue order, drop, reviewer's case, rows summing to ₹2,000, absent old statements); 10 failures at 5fd58ab copy, passes now |

- Round 2: PASS (0 Critical, 0 High, 2 Medium, 1 Low), reviewer-architecture, 2026-12-24, pinned b0c2bff
  ```
  VERDICT: PASS
  | # | Severity | Where | Finding |
  |---|---|---|---|
  | 1 | Medium | 0007:108, :113-115, :242-243 | L6's ₹100 notice share fills with ~170 two-credit Hindi notices a day with no attack; AC17 notices of live accounts can be dropped after 3 days; OQ3 mentions only final texts |
  | 2 | Medium | 0007:139 | "texts held while the balance is empty resend within the shares" does not say whether codes are held or whether the 3-day drop counts during an empty balance |
  | 3 | Low | 0007:50-55, :68-70, :295, :299-300 | round-1 fix shortened sections the finding did not name (wording only, nothing lost) |
  Round-1 High closed: 564 sign-up-deletes only fill L6's notice share; code share untouched; AC17 first, next day's finals before the backlog; multi-day, L7 and empty-balance paths stay inside notice shares; arithmetic recomputed; AC3 check 10 FAIL on 5fd58ab, PASS here; 300 lines, INDEX exact.
  ```

## Handoff log

- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: created by split.sh from p4-17-adr-sign-in.f1-sms-budget-lockout round 2 (depth 2).
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: claimed.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9 (architect): fixed in `adr/0007-sign-in.md` §Limits (300 lines; INDEX row exact). Before: sign-up (one L4 code), delete at once, the AC28 final text outside every cap, AC29 makes the number new; a day ₹4,000-5,000 against ₹2,000. After: `messaging` owns the money pools; every text to a phone user draws on L4 (codes to new numbers), L6 (not yet paid: codes, AC17 notices, the AC28 final text) or L7 (paid); a spent pool refuses codes and queues notices to midnight IST, dropped after 3 days (the AC28 loss for a never-paid account is in OQ3); the loop costs one L4 code plus one L6 final text, the day at most ₹2,000 for every text; the alert is 3 days of the pools (₹6,000 under (a)). AC2: every text swept (codes, AC17 notices incl. receipts and the C7 renewal notice, AC28, owner alerts by email); a non-text loop found: sign-up credits farming via AC29, for p4-11 and F9. AC3: the check under Regression check fails on the 4a07ec8 text, passes now. For 0008: `messaging.send(…, pool) → sent | refused | queued` and `messaging_pools`.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: written by a architect agent, for review. messaging owns money pools L4/L6/L7; every text (codes, AC17, AC28) draws on one; spent pool refuses codes, queues notices to midnight IST (drop after 3 days); ceiling at most ₹2,000/day for every text; alert ₹6,000; check inline (FAIL at 4a07ec8 copy, PASS now).
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 1). for review
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: released to in-progress/. round 1 FAIL: fix the High
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9 (architect): round-1 High fixed in `adr/0007-sign-in.md` (300 lines; INDEX row exact). L6 and L7 each split into a code share and a notice share (L6 ₹400 + ₹100, L7 ₹300 + ₹200; total still ₹2,000); notices draw only on notice shares, so a backlog never touches codes and code shares refill at midnight IST; each day AC17 notices of live accounts go first, oldest first, then AC28 final texts newest first; unsent after 3 days, dropped. Walk, 564 US sign-up-deletes on day 1: before, the final-text backlog spent L6 at 00:00 on days 2-4 and unpaid users' codes were refused; after, the finals fill L6's ₹100 notice share and queue the rest (aged out by day 4), L6's ₹400 code share is untouched on every day, and real day-2 finals and AC17 notices go before the backlog. :110 (L6 row), :130 (owner action) and OQ3 corrected; sweep now covers carry-over (queue, balance-empty resend). Regression check rewritten to test behaviour and the shares' sum: fails at 5fd58ab (10 failures), passes now. Findings 2-5 left on m1.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 2). round-1 fixes made; round 2 next
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: round 2 PASS; findings 1-2 on `p4-17-adr-sign-in.m1-round-1-mediums`.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: released to done/. PASS (round 2)
