---
id: p4-01-module-map.m10-gathered
title: "Module map: check changelog, finality scoping"
phase: 4
agent: architect
reviewer: reviewer-architecture
status: done
modules: [projects/ebook-generator/architecture/deletion-payments.md, projects/ebook-generator/architecture/INDEX.md]
depends_on: [p4-01-module-map.m9-gathered]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-fad310b9
claimed_at: 2026-12-25T13:30:18+0530
branch: 
created: 2026-12-24
review_round: 2
review_lines: 1
---

# p4-01-module-map.m10-gathered — Module map: check changelog, finality scoping

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [How check_map_all.py differs from the cards' copies](#how-check_map_allpy-differs-from-the-cards-copies) — AC1
7. [Regression check](#regression-check) — AC3
8. [Review](#review)
9. [Handoff log](#handoff-log)

## Goal

Gathered per speed-up (b). Source: `p4-01-module-map.m9-gathered` round 1 (quoted on its done card). Keep this card short: reference check_map_all.py on `p4-01-module-map.m9-gathered` rather than re-embedding it, adding only new assertions.

## Acceptance criteria

- [ ] AC1 (broken by round-2 finding 1, fixed on `p4-01-module-map.m10-gathered.f1-puts-after-commit-check`) — Finding 1 of `p4-01-module-map.m9-gathered`'s round 1 is closed: this card lists every assertion in check_map_all.py that differs from the inline copy on the done card it came from (m4, m5, m6, f1, m7), each with the later wording or design it follows.
- [x] AC2 — Findings 2-3 are closed: the still-created reason is scoped like the finality split, and the split says on which side a payment that registers a mandate (f09 AC10, AC25) falls, tagged UNVERIFIED if the late-authorization page does not cover it.
- [x] AC3 — check_map_all.py (from `p4-01-module-map.m9-gathered`, plus any new assertion) passes; check_map2 clean; every file ≤300 lines; INDEX exact.
- [ ] (moved to `p4-01-module-map.m11-gathered`, waits on the owner) AC4 — Moved from `p4-01-module-map.m9-gathered` AC4 (owner): a pack payment pending at confirmation follows the owner's Phase 4 gate answer in HANDOFF §Decisions; until then OQ-D1's provisional refund stays labelled the author's choice.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/architect.md` | role |
| `factory/standards/definition-of-done.md` | §the four Architecture gates |
| `factory/agents/reviewer-architecture.md` | the checklist this card is graded against |
| `projects/ebook-generator/board/HANDOFF.md` | §Decisions made since KICKOFF |
| `projects/ebook-generator/research/INDEX.md` | which claims may be cited |
| `projects/ebook-generator/board/done/p4-01-module-map.m9-gathered.md` | the findings and check_map_all.py |
| `projects/ebook-generator/architecture/deletion-payments.md` | finality |

## Out of scope

- Owner answers.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-architecture.md`'s checklist (module map) on 2026-12-25, 0 items fixed: both new choices are tagged `UNVERIFIED`, labelled the author's and carry a beat.

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## How check_map_all.py differs from the cards' copies

`check_map_all.py` is on `done/p4-01-module-map.m9-gathered.md`. Each row is an assertion that differs from the copy
inline on its own done card, with the doc change it follows. Lines are the cards' copies; doc lines are today's.
Each change follows new wording. **Two dropped a condition the doc still states, by mistake** (m4 :47's second row,
m5 :42): both are restored in check_m10 below, and in the scratchpad's check_map_all.py. check_m8 has no difference.

| Copy, line | Card's copy expects | check_map_all.py expects | Follows |
|---|---|---|---|
| m4 :16 | `{key?, pool?}` | `{key?, pool?` | m6 round-1 H2 added `ref?` to `messaging.send` (module-map.md:38) |
| m4 :21 | `L2, L3 and L5` | `L2 per number`, `L3 per requester`, `L5 per number` | m5 named each limit as ADR 0007 does (module-map.md:39) |
| m4 :47 | ``then `beginErasure` `` (closed) | ``then `beginErasure`` (open) | m5 gave `beginErasure` its arguments (account-deletion.md:225) |
| m4 :47 | `job runner only after the replay` | `job runner is paused` (narrowed by mistake: dropped "restored queue entries run only after the replay", still at account-deletion.md:238-239; **restored in check_m10**) | m5: writes stopped through the reconcile (account-deletion.md:206) |
| m5 :34 | `holdUnclaimed(userId)` | `restoreOutcomes(userId, outcomes)` | m6 round-1 H1 replaced the hold by outcomes; f1 kept the name (module-map.md:46, account-deletion.md:226) |
| m5 :42 | `` `billing.holdUnclaimed(userId)`, all in the one `db.tx` ``; `After that commit the replay puts` | ``all in the one `db.tx` `` (narrowed by mistake: dropped that the call is inside the replay's one `db.tx`, still at account-deletion.md:226; **restored in check_m10** as ``` `billing.restoreOutcomes(userId, the record's outcomes)`, all in the one `db.tx` ```); `After that commit the replay` | m6 round-1 H1 replaced the hold by outcomes; m6 put `dropQueued` before the record put (account-deletion.md:228) |
| m4, m5 (inputs) | read account-deletion.md alone | read account-deletion.md and deletion-payments.md joined (`rd(JOINED)`) | m6 split deletion-payments.md out of account-deletion.md; account-deletion.md alone fails 2 m4 assertions ("no receipt or notice", "already accepted by another payment"), both now in deletion-payments.md |
| m5 :48 | `one sweep (10 minutes)` | `at most 10 minutes after the store answers again` | m6 restated the bound from when the store answers (account-deletion.md:255) |
| m6 :13 | `...unrefunded**` (bold closed) | `...unrefunded` | f1 extended it to "or refunded for nothing" (deletion-payments.md:144) |
| m6 :20 | `` `delivered` **only if the record lists it so** ``; `issues one only if none is shown` | `refunds only a captured payment nobody was given anything for`; `never refunded again` | f1's state-by-state restore (deletion-payments.md:83, :139) |
| m6 :21 | ``each payment id with `delivered` or `refunded` ``; `payment outcomes` | `each payment id with its state at step 4`; `payment states` | f1: all eight states (account-deletion.md:162, :129) |
| f1 :26, :28 | `retried every 6 hours for 7 days` | that, or ``is `risk-001`'s``; `owner alerted` or `alerts the owner` | m7 AC5 moved the retry to risk-001 (deletion-payments.md:142, module-map.md:46) |
| f1 :34 | `open until it is 6 days old` | that, or `open until **14 days after its creation**` | m7 AC6 (deletion-payments.md:104) |
| f1 :36 | `While **open**` | the same, any case | m7 rewrote the row as "daily while **open**" (deletion-payments.md:129) |
| m7 :33 | `A late capture of a plan's first payment` | that, or `...of a payment whose mandate f09 AC28 cancelled` | m8 AC1 widened it to AC25's payment (deletion-payments.md:41) |

## Regression check

**The suite is `check_map_all.py` (m9 done card) and `check_m10` below, together.** Run both from
`projects/ebook-generator/architecture/` with the same four arguments. Results, 2026-12-25: check_map_all ALL PASS 0,
check_m10 PASS 0; on the m9 result check_m10 fails (7) and check_map_all passes. **Mutations, each on a copy:** (1)
`restoreOutcomes` moved out to "a later transaction", "all in the one `db.tx`" kept for the rest; (2) restored queue
entries run "at once". The m9 check_map_all passes both (the reviewer's finding, reproduced); check_m10 fails each with
1 (H1 lines), and so does the scratchpad check_map_all.py with the two restored assertions. check_map2 (28 modules, 126 edges, 0 bad, no cycle, 54/54 fates, 14 eraseUser) and readonly
pass; files 279, 280, 203 lines, INDEX exact (book-schema rows 228, 1404, 83).

```python
# m10: run after check_map_all.py (m9 done card), same args
import re,sys
def check_m10(argv):
    n=lambda t: re.sub(r'\s+',' ',t); dpn=n(open(argv[2]).read()); f=[]
    dn=n(open(argv[1]).read())
    # round-1 High: two conditions check_map_all narrowed by mistake (m4 :47, m5 :42), restored
    if "`billing.restoreOutcomes(userId, the record's outcomes)`, all in the one `db.tx`" not in dn: f.append('m10 H1: restoreOutcomes not in the replay\'s one db.tx (m5 :42)')
    if 'Restored queue entries run only after the replay' not in dn: f.append('m10 H1: restored queue entries may run before the replay ends (m4 :47)')
    k="### A payment still open at the window's end"
    sec=dpn.split(k)[1].split('## ')[0] if k in dpn else ''
    for w in ['A **payment that registers a mandate**, a plan\'s first payment (f09 AC10) or a paused plan\'s own payment (AC25)',
              'counts here as one-time','neither names nor excludes a mandate\'s registration','its 3 days are `UNVERIFIED`',
              'beat: counting it with recurring debits','read again 2026-12-25']:
        if w not in sec: f.append('m10 AC2: mandate payment not placed in the split: '+w[:40])
    if "For a one-time payment that is 11 days past Razorpay's polling" not in sec or 'for a renewal or retry debit no source bounds it' not in sec:
        f.append('m10 AC2: still-created reason unscoped')
    if "`amount_refunded` 0), 11 days past" in sec: f.append('m10 AC2: unscoped 11 days remains')
    return f
r=check_m10(sys.argv); print('m10','FAIL' if r else 'PASS',len(r),r); sys.exit(1 if r else 0)
```

## Review

- Reviewer agent: `reviewer-architecture`
- Round 1: FAIL (0 Critical, 1 High, 1 Medium, 0 Low), reviewer-architecture, 2026-12-25, pinned 6cb2afc
  ```
  VERDICT: FAIL
  | # | Severity | Where | Finding |
  |---|---|---|---|
  | 1 | High | card :70, :77, :79 | two changelog rows drop a condition the doc still states: m5's restoreOutcomes call inside the replay's one db.tx (account-deletion.md:226) and m4's "restored queue entries run only after the replay" (:238-239); mutating either passes check_map_all, so earlier fixes can regress unseen while the card says nothing was weakened |
  | 2 | Medium | m9 done card check_map_all.py :84-85, :403; card :68-70 | check_m4/m5 now read account-deletion.md and deletion-payments.md joined; not in the changelog (account-deletion.md alone fails 2 m4 assertions) |
  AC2 and AC3 pass; 14 rows otherwise complete; cited lines carry the wording; late-authorization page re-fetched.
  ```
Fixes before round 2:

| # | Finding | Fix | Reproduced? | Verified by |
|---|---|---|---|---|
| 1 | High: two changelog rows dropped a condition the doc still states (restoreOutcomes inside the replay's one `db.tx`; restored queue entries run only after the replay), so either could regress unseen | both conditions are assertions in check_m10 and in the scratchpad check_map_all.py; the two rows and the "not a removed condition" sentence corrected; the suite is check_map_all plus check_m10 | yes: both mutations pass the m9 check_map_all | check_m10 fails each mutation (1 each), passes the doc |
| 2 | Medium: m4 and m5 read the joined files, not in the changelog | row added: follows m6's split; account-deletion.md alone fails 2 m4 assertions | yes: check_m4 on account-deletion.md alone, FAIL 2 | the changelog row |

- Round 2: FAIL (0 Critical, 1 High, 1 Medium, 0 Low), reviewer-architecture, 2026-12-25, pinned edf1baf
  ```
  VERDICT: FAIL
  | # | Severity | Where | Finding |
  |---|---|---|---|
  | 1 | High | card :70-71, :80 (row m5 :42); account-deletion.md:232 | row m5 :42 also narrowed "After that commit the replay puts" to "After that commit the replay"; the doc still says the puts come after the commit (:232); moving the puts inside the replay's db.tx passes check_map_all, check_m10 and the scratchpad suite; the card says two conditions were dropped, there are three |
  | 2 | Medium | card :108-109 (check_m10) | the two restored assertions are substring matches with no right boundary ("only after the replay begins, alongside it" passes); as strong as the originals, not a regression |
  Both round-1 mutations reproduced and now caught; "before the replay" caught; other 14 rows match; joined-inputs row correct; all checks pass; docs byte-identical to round 1.
  ```

## Handoff log

- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: filed from `p4-01-module-map.m9-gathered`'s round-1 PASS.
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: claimed.
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: AC1-AC3 done (14 differing assertions listed; a mandate's registration payment counts as one-time, `UNVERIFIED`; the still-created reason scoped); AC4 waits on the owner.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: written by a architect agent, for review. AC4 waits on the owner. 14-row changelog of check_map_all vs the done-card copies; mandate-registering payments on the one-time side (author, UNVERIFIED); still-created reason scoped. check_m10 7 on m9 pin, 0 now.
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 1). for review
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: round 1 FAIL (1 High, 1 Medium); back to in-progress for the fix round.
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: released to in-progress/. round 1 FAIL: fix round
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: round-1 fixes: the two narrowed conditions restored in check_m10 (both mutations now fail), joined-input row added; Fixes before round 2 table.
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 2). round-1 fixes made; round 2 next

## Review — round 2 outcome: SPLIT

VERDICT: FAIL (round 2). The surviving finding(s) were moved to their own
cards with fresh review loops. This card's remaining scope passed and is
closed — it is **not** parked.

| Surviving finding | Fix card |
|---|---|
| puts-after-commit-check | `p4-01-module-map.m10-gathered.f1-puts-after-commit-check` |

See standards/review-loop.md#the-split.
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: round 2 FAIL; split into 1 fix card(s). Remaining scope closed, not parked.
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: round 2 FAIL; finding 1 split to `p4-01-module-map.m10-gathered.f1-puts-after-commit-check`; finding 2 and AC4 (owner) to `p4-01-module-map.m11-gathered`.
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: released to done/. round 2 split into 1 fix card(s)
