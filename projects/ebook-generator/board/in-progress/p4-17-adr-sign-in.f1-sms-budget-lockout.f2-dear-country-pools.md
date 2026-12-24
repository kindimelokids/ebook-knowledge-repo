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
review_round: 1
review_lines: 1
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

- [x] AC1 — Given the input in the reproduction, when it is run, then the defect
      is gone — shown by that same reproduction now showing no shared pool that normal dear-country traffic can exhaust for cheap-country users (or, where one remains, OQ3 showing the owner the no-attacker refusal with numbers).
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

Tests behaviour: the dear/cheap rule, the parts table recomputed (parts add to each share, shares to ₹2,000, every
count is the part divided by the text's price, rounded down, under (a) and (b)), the owner's no-attack numbers in
OQ3, and the absence of the three statements that said refusals happen only under attack. Fails at `b0c2bff`
(10 failures), passes after the fix. Run from the repo root with `f=projects/ebook-generator/adr/0007-sign-in.md`:

```sh
ok=1; t=$(tr '\n' ' ' < "$f" | tr -s ' ')
yes() { printf '%s' "$t" | grep -qE -- "$1" || { echo "FAIL: missing: $2"; ok=0; }; }
no()  { printf '%s' "$t" | grep -qE -- "$1" && { echo "FAIL: still says: $2"; ok=0; }; }
# Behaviour 1: dear traffic draws only on dear parts, so it cannot refuse a cheap-country user
yes 'texts priced above ₹5 draw only on its dear part, the rest only on its cheap part' 'dear/cheap parts rule'
yes 'dear-country traffic never refuses a user in India or another cheap country' 'cheap users protected'
# Behaviour 2: the parts table exists for all five shares; parts add to the shares, shares to ₹2,000,
# and every count is floor(part / price) at PK 72.87, SA 31.86, AE 17.11, UK 7.97, India 0.295
awk -F'|' '
  function cnt(r,p){return int(r/p+1e-9)}
  /^\| (L4 codes|L6 codes|L6 notices|L7 codes|L7 notices) \|/ {
    gsub(/,/,""); n++; d=$3+0; split($5,c," · "); ch=c[1]+0; ind=c[2]+0; split($4,a," · ")
    want["L4 codes"]=1000; want["L6 codes"]=400; want["L6 notices"]=100; want["L7 codes"]=300; want["L7 notices"]=200
    k=$2; gsub(/^ +| +$/,"",k); if (d+ch!=want[k]) {print "FAIL: " k " parts " d "+" ch " != " want[k]; bad=1}
    tot+=d+ch
    if (a[1]+0!=cnt(d,72.87)||a[2]+0!=cnt(d,31.86)||a[3]+0!=cnt(d,17.11)||a[4]+0!=cnt(d,7.97)) {print "FAIL: " k " dear counts"; bad=1}
    if (ind!=cnt(ch,0.295)) {print "FAIL: " k " India count"; bad=1}
    split($6,b," · "); q=d/4
    if (b[1]+0!=cnt(q,72.87)||b[2]+0!=cnt(q,31.86)||b[3]+0!=cnt(q,17.11)||b[4]+0!=cnt(q,7.97)) {print "FAIL: " k " (b) dear counts"; bad=1}
  }
  END { if (n!=5) {print "FAIL: parts table has " n " of 5 shares"; bad=1}
        if (tot!=2000) {print "FAIL: parts total " tot " != 2000"; bad=1}
        exit bad }' "$f" || ok=0
# Behaviour 3: the reviewer's two cases, as the owner is told them
yes 'With no attack, \(a\) allows a day 4 Pakistani or 9 Saudi phone sign-ups and 1 Pakistani or 2–3 Saudi codes' 'OQ3 (a) no-attack counts'
yes '\(b\) 1 Pakistani sign-up and no code or notice at all to an existing Pakistani or Saudi number' 'OQ3 (b) no-attack counts'
yes 'Caps keep the bill under a set amount a day, but refuse people, attack or not' 'OQ3: refusals without attack'
yes 'at most ₹2,000 a day\*\* \(L4 \+ L6 \+ L7\) for every text' 'ceiling unchanged'
yes 'below three days of the pools, ₹6,000 under \(a\)' 'alert unchanged'
no 'only if abusers paid for orders too' 'L7 refuses only under attack'
no '₹300 of it for texts priced above ₹5' 'L4 dear cap without a cheap part'
no 'under attack they stop phone sign-in' 'refusals only under attack'
[ $ok = 1 ] && echo PASS
```

## Pre-flight

- [x] Checked against `factory/agents/reviewer-architecture.md`'s checklist (two kinds: the ADR card checklist, and the cost model card checklist for the parts arithmetic, recomputed by the regression check; module map, schema and prototype items n/a) on 2026-12-24, 2 items fixed (the notice shares' dear parts raised to hold at least one Pakistani text under (a); the sign-up-credit follow-up pointer restored after trimming).

## Review

- Reviewer agent: `reviewer-architecture`
- Round 1: FAIL (0 Critical, 1 High, 1 Medium, 1 Low), reviewer-architecture, 2026-12-24, pinned d9960f0
  ```
  VERDICT: FAIL
  | # | Severity | Where | Finding |
  |---|---|---|---|
  | 1 | High | 0007:123, :241-244, :115, :117 | OQ3 gives no-attack numbers for codes only; notices priced at 2-3 credits (0008 Decision 7) exceed L6/L7's dear notice parts, so under (a) every Pakistani (and at 3 credits Saudi) AC17 notice and AC28 final text is never sent; L6's cheap notice part (₹25/₹6.25) fills with ~11 Indian ready notices a day under (b); line 123 says final texts are lost only under attack |
  | 2 | Medium | 0007:106-108, :243 | the cheap part is shared by every text up to ₹5 (US, Canada); OQ3 labels its counts "India"; 13 Canadian codes exhaust L7's cheap part under (b) |
  | 3 | Low | 0007:128 | "564 US numbers at ₹1.77" is stale (now 395 a day) |
  Parts table recomputed at exact prices, all match; sums and ₹6,000 hold; (b) Pakistani/Saudi statement correct; dear/cheap isolation holds by construction; AC3 check PASS at d9960f0, 10 failures at b0c2bff; 300 lines, INDEX exact.
  ```
- Round 2: pending — fresh

## Handoff log

- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: created by split.sh from p4-17-adr-sign-in.f1-sms-budget-lockout round 2 (depth 2).
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: claimed.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9 (architect): fixed in `adr/0007-sign-in.md` §Limits (300 lines; INDEX row exact). Every share (L4 codes, L6 codes and notices, L7 codes and notices) now has a dear part (texts above ₹5) and a cheap part, each drawn only by its own texts: (a) dear 300/120/75/90/80, cheap 700/280/25/210/120, total ₹2,000, alert ₹6,000 unchanged; (b) a quarter. Walk, case 1 (b), two paying Saudi users with resends: before, L7's code share went after two codes and every paying user, India included, was refused; after, L7's dear part (₹22.5) sends no Saudi code at all, India's cheap part (₹52.5, 177 codes) is untouched, and OQ3 tells the owner (b) sends no code or notice to an existing Pakistani or Saudi number. Case 2 (a), five Pakistani sign-ups: the 5th is still refused by L4's dear part (4 a day), now shown in OQ3; Indian sign-ups (₹700, 2,372) unaffected. AC2: all five shares swept, each split; normal traffic can still spend any part (table and OQ3). AC3: the regression check above fails at b0c2bff, passes now.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: written by a architect agent, for review. Every share split into dear (>₹5) and cheap parts; totals ₹2,000, alert ₹6,000; per-part daily counts table for PK/SA/AE/UK/IN under (a)/(b); OQ3 shows no-attack refusals with numbers; behaviour check inline (10 failures at b0c2bff copy, passes now).
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 1). for review
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: released to in-progress/. round 1 FAIL: fix the High
