---
id: p4-17-adr-sign-in.f1-sms-budget-lockout.f2-dear-country-pools
title: Fix surviving finding — dear-country-pools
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
claimed_at: 2026-12-24T20:14:57+0530
branch: 
review_round: 2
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

Tests behaviour: the dear/cheap rule; the parts table recomputed (parts add to each share, shares to ₹2,000, every
count is the part divided by the text's price, rounded down, codes at one credit and notices at three, 0008
Decision 7, under (a) and (b)); every (a) dear notice part holding one 3-credit Pakistani notice (₹218.6), and where
a (b) part cannot, the outright AC17/AC28 failure and the trade-off stated in §Limits and OQ3; OQ3's no-attack code
and notice numbers matching the table; and the absence of the statements that refusals or lost final texts happen
only under attack, or that notices cost one credit. Round 1's check failed at `b0c2bff` (10 failures); this one
fails at `d9960f0` (23 failures) and passes after the fix. Run from the repo root with
`f=projects/ebook-generator/adr/0007-sign-in.md`:

```sh
ok=1; t=$(tr '\n' ' ' < "$f" | tr -s ' ')
yes() { printf '%s' "$t" | grep -qE -- "$1" || { echo "FAIL: missing: $2"; ok=0; }; }
no()  { printf '%s' "$t" | grep -qE -- "$1" && { echo "FAIL: still says: $2"; ok=0; }; }
# Behaviour 1: dear traffic draws only on dear parts, so it cannot refuse a cheap-country user
yes 'texts priced above ₹5 draw only on its dear part, the rest only on its cheap part' 'dear/cheap parts rule'
yes 'dear-country traffic never refuses a user in India or another cheap country' 'cheap users protected'
# Behaviour 2: parts add to the shares, shares to ₹2,000; every count is floor(part / price), codes at 1 credit,
# notices at 3 (0008 Decision 7), a credit ₹0.295, PK 247, SA 108, AE 58, UK 27 credits, India 1.
# Behaviour 4: every (a) dear notice part holds one 3-credit Pakistani notice (₹218.6); a (b) part that cannot
# is reported (NOPK) and must be stated as an outright failure below.
out=$(awk -F'|' '
  function cnt(r,p){return int(r/p+1e-9)}
  /^\| (L4 codes|L6 codes|L6 notices|L7 codes|L7 notices) \|/ {
    gsub(/,/,""); n++; d=$3+0; split($5,c," · "); ch=c[1]+0; ind=c[2]+0; split($4,a," · ")
    want["L4 codes"]=1000; want["L6 codes"]=175; want["L6 notices"]=325; want["L7 codes"]=175; want["L7 notices"]=325
    k=$2; gsub(/^ +| +$/,"",k); cr=(k ~ /notices/) ? 3 : 1; u=0.295*cr
    if (d+ch!=want[k]) {print "FAIL: " k " parts " d "+" ch " != " want[k]; bad=1}
    tot+=d+ch
    if (a[1]+0!=cnt(d,247*u)||a[2]+0!=cnt(d,108*u)||a[3]+0!=cnt(d,58*u)||a[4]+0!=cnt(d,27*u)) {print "FAIL: " k " dear counts at " cr " credit(s)"; bad=1}
    if (ind!=cnt(ch,u)) {print "FAIL: " k " India count at " cr " credit(s)"; bad=1}
    split($6,b," · "); split($7,e," · "); q=d/4
    if (b[1]+0!=cnt(q,247*u)||b[2]+0!=cnt(q,108*u)||b[3]+0!=cnt(q,58*u)||b[4]+0!=cnt(q,27*u)) {print "FAIL: " k " (b) dear counts"; bad=1}
    if (e[2]+0!=cnt(ch/4,u)) {print "FAIL: " k " (b) India count"; bad=1}
    if (cr==3 && d<247*u) {print "FAIL: " k " (a) dear part " d " < one Pakistani notice " 247*u; bad=1}
    if (cr==3 && q<247*u) nopk=1
    if (k=="L6 codes") {ac=ind; bc=e[2]+0}; if (k=="L6 notices") {an=ind; bn=e[2]+0}
  }
  END { if (n!=5) {print "FAIL: parts table has " n " of 5 shares"; bad=1}
        if (tot!=2000) {print "FAIL: parts total " tot " != 2000"; bad=1}
        print "NUM " ac " " an " " bc " " bn " " nopk+0; exit bad }' "$f") || ok=0
printf '%s\n' "$out" | grep '^FAIL'
set -- $(printf '%s\n' "$out" | grep '^NUM'); ac=$2; an=$3; bc=$4; bn=$5; nopk=$6
# Behaviour 3: OQ3 gives the owner the no-attack numbers, codes and notices, from the table
yes 'With no attack, \(a\) allows a day 4 Pakistani or 9 Saudi phone sign-ups and, for unpaid and for paid users each, 1 Pakistani or 2 Saudi codes and 1 Pakistani or 2 Saudi notices' 'OQ3 (a) dear codes and notices'
yes "each $ac codes and $an notices, ready and final texts together" 'OQ3 (a) India codes and notices = table'
yes "each $bc codes and $bn notices" 'OQ3 (b) India codes and notices = table'
yes '\(b\) allows 1 Pakistani sign-up and no code or notice at all to an existing Pakistani or Saudi number' 'OQ3 (b) dear counts'
yes 'Caps keep the bill under a set amount a day, but refuse people, attack or not' 'OQ3: refusals without attack'
# Behaviour 4, the failure stated: where a (b) notice part holds no Pakistani notice, the ADR and OQ3 say so
if [ "$nopk" = 1 ]; then
  yes '\*\*with no attack\*\*, notices over a part.s daily count \(table\) can drop, and \*\*under \(b\), AC17 and AC28 fail outright' 'AC17/AC28 outright failure under (b)'
  yes 'they never get a book-ready text or the last text before deletion' 'OQ3: (b) outright failure'
  yes '\(b2\) as \(b\) with ₹220 dear notice parts, one Pakistani notice each, ₹830 a day' 'OQ3: the trade-off'
fi
yes 'at most ₹2,000 a day\*\* \(L4 \+ L6 \+ L7\) for every text' 'ceiling unchanged'
yes 'below three days of the pools, ₹6,000 under \(a\)' 'alert unchanged'
no 'only if abusers paid for orders too' 'L7 refuses only under attack'
no '₹300 of it for texts priced above ₹5' 'L4 dear cap without a cheap part'
no 'under attack they stop phone sign-in' 'refusals only under attack'
no 'under attack a final text can be lost' 'final texts lost only under attack'
no 'two credits halve them' 'notices priced at one credit'
[ $ok = 1 ] && echo PASS
```

## Pre-flight

- [x] Checked against `factory/agents/reviewer-architecture.md`'s checklist (two kinds: the ADR card checklist, and the cost model card checklist for the parts arithmetic, recomputed by the regression check; module map, schema and prototype items n/a) on 2026-12-24, 2 items fixed (the notice shares' dear parts raised to hold at least one Pakistani text under (a); the sign-up-credit follow-up pointer restored after trimming). Round 2 fix re-walked against both kinds on 2026-12-24, 1 item fixed (the cost-model rule that every count shows its price: notice rows now at three credits, codes at one, stated above the table).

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
Fixes before round 2:

| # | Finding | Fix | Reproduced? | Verified by |
|---|---|---|---|---|
| 1 | High: notices at 2-3 credits exceed the dear notice parts; Pakistani/Saudi AC17/AC28 never sent with no attack; India's cheap notice part too small; OQ3 silent | notices priced at 3 credits (0008 Decision 7, E15), codes at 1 (author's choice: a code fits 70 Unicode chars with values); L6/L7 rebalanced to codes ₹175 (75+100) and notices ₹325 (220+105) each, total ₹2,000, alert ₹6,000; each (a) dear notice part holds one Pakistani notice; under (b) the outright AC17/AC28 failure for PK/SA is stated, with new option (b2) keeping ₹220 dear notice parts at ₹830/day; OQ3 gives no-attack code and notice numbers per group and country; line 123 corrected | yes: walked PK/SA and India at d9960f0 | inline check recomputes every count at its price, checks each (a) dear notice part ≥ ₹218.6 and the (b) failure statement; 23 failures at d9960f0, passes now |

- Round 2: PASS (0 Critical, 0 High, 2 Medium), reviewer-architecture, 2026-12-24, pinned 84bdd17
  ```
  VERDICT: PASS
  | # | Severity | Where | Finding |
  |---|---|---|---|
  | 1 | Medium | 0007:107-108 (missing from :193-201, :206, :289-300) | the 70-character code and 201-character notice limits are only in §Limits, not in Constraints, Follow-ups for languages/p4-18, UNVERIFIED or Revisit; drafts of the AC28 final text run 208-224 characters (4 credits, ₹291.5 to Pakistan, above ₹220) and a Tamil code 89 |
  | 2 | Medium | 0007:113, :115, :240-242 | the cheap code parts fell to ₹100 (₹25 under (b)); US and Canada codes share them, US notices share the dear part with Pakistan; 6 Canadian codes exhaust L7's cheap code part under (b); OQ3 names neither country |
  Round-1 High closed: (a) holds 1 PK or 2 SA notices, (b) failure stated with (b2); India 118/29 notices; all 50 cells recomputed; sums ₹2,000, alert ₹6,000, (b2) ₹830/₹24,900; dear and cheap isolated; AC3 check passes here, 23 failures at d9960f0; 300 lines, INDEX exact.
  ```

## Handoff log

- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: created by split.sh from p4-17-adr-sign-in.f1-sms-budget-lockout round 2 (depth 2).
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: claimed.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9 (architect): fixed in `adr/0007-sign-in.md` §Limits (300 lines; INDEX row exact). Every share (L4 codes, L6 codes and notices, L7 codes and notices) now has a dear part (texts above ₹5) and a cheap part, each drawn only by its own texts: (a) dear 300/120/75/90/80, cheap 700/280/25/210/120, total ₹2,000, alert ₹6,000 unchanged; (b) a quarter. Walk, case 1 (b), two paying Saudi users with resends: before, L7's code share went after two codes and every paying user, India included, was refused; after, L7's dear part (₹22.5) sends no Saudi code at all, India's cheap part (₹52.5, 177 codes) is untouched, and OQ3 tells the owner (b) sends no code or notice to an existing Pakistani or Saudi number. Case 2 (a), five Pakistani sign-ups: the 5th is still refused by L4's dear part (4 a day), now shown in OQ3; Indian sign-ups (₹700, 2,372) unaffected. AC2: all five shares swept, each split; normal traffic can still spend any part (table and OQ3). AC3: the regression check above fails at b0c2bff, passes now.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: written by a architect agent, for review. Every share split into dear (>₹5) and cheap parts; totals ₹2,000, alert ₹6,000; per-part daily counts table for PK/SA/AE/UK/IN under (a)/(b); OQ3 shows no-attack refusals with numbers; behaviour check inline (10 failures at b0c2bff copy, passes now).
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 1). for review
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: released to in-progress/. round 1 FAIL: fix the High
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9 (architect): round-1 High fixed in `adr/0007-sign-in.md` §Limits and OQ3 (300 lines; INDEX row exact). Notices priced at 3 credits (0008 Decision 7): PK ₹218.6, SA ₹95.6, AE ₹51.3, UK ₹23.9, India ₹0.885; codes at 1 (`languages` keeps a code within 70 Unicode characters, author). Parts rebalanced inside L6 and L7 (each still ₹500; total ₹2,000, alert ₹6,000): codes ₹175 (dear 75, cheap 100), notices ₹325 (dear 220, cheap 105). Walk, PK/SA: before, (a) dear notice parts ₹75/₹80 held no PK (₹218.6) or 3-credit SA (₹95.6) notice, so AC17/AC28 never reached them with no attack; after, (a) each holds 1 PK or 2 SA notices a day; (b) ₹55 holds none, now stated as an outright AC17/AC28 failure for PK, SA and any number above ₹55 a notice, with option (b2), ₹830 a day, keeping ₹220 dear notice parts. India: before, L6 cheap ₹25/₹6.25 held 28/7 three-credit notices; after ₹105/₹26.25 hold 118/29 per share (ready and final together); trade-off, India codes per share 949/711 -> 338 under (a). Line 123 corrected (no-attack drops and the (b) failure). AC2: all five parts re-swept at notice prices; US (₹5.31) and Canada notices are now dear. AC3: check above, 23 failures at d9960f0, PASS now.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 2). round-1 fixes made; round 2 next
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: round 2 PASS; findings on `p4-17-adr-sign-in.m1-round-1-mediums`.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: released to done/. PASS (round 2)
