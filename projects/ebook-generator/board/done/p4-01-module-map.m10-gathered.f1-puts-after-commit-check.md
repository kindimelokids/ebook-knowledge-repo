---
id: p4-01-module-map.m10-gathered.f1-puts-after-commit-check
title: Fix surviving finding — puts-after-commit-check
phase: 4
agent: architect
status: done
modules: [projects/ebook-generator/architecture/deletion-payments.md, projects/ebook-generator/architecture/INDEX.md]
depends_on: []
repo: knowledge-repo
severity: High
parent: p4-01-module-map.m10-gathered
depth: 1
source: review of p4-01-module-map.m10-gathered round 2, 2026-12-25
created: 2026-12-25
claimed_by: s-Prashants-MacBook-Pro-fad310b9
claimed_at: 2026-12-25T13:45:03+0530
branch: 
review_round: 1
review_lines: 1
---

# p4-01-module-map.m10-gathered.f1-puts-after-commit-check — fix surviving finding: puts-after-commit-check

## INDEX
1. [The finding, verbatim](#the-finding-verbatim) — the contract
2. [Reproduction](#reproduction)
3. [Acceptance criteria](#acceptance-criteria)
4. [Fix and class](#fix-and-class) — every narrowed condition, and the check
5. [Files to load](#files-to-load)
6. [Out of scope](#out-of-scope)
7. [Pre-flight](#pre-flight)
8. [Review](#review)
9. [Handoff log](#handoff-log)

## The finding, verbatim

Paste the reviewer's row and its concrete failure from `p4-01-module-map.m10-gathered`'s round-2 verdict,
**unedited**. Rewriting it is how a finding becomes a different, easier problem.

> | 1 | High | card :70-71, :80 (row m5 :42); account-deletion.md:232 | Round 1's High is only partly fixed. Row m5 :42 narrowed a second condition, and neither the card nor check_m10 lists it. m5's copy asserted `After that commit the replay puts`, which at m5 (d98a7e3) read "After that commit the replay puts any record a restored row owes". check_map_all keeps only `After that commit the replay`. The doc still states that the puts come after the commit, at :232 ("then it puts any record a restored row owes"). So the card's sentence "Two dropped a condition…" is wrong: there are three, and this one is not restored. | Mutation on a copy of account-deletion.md: add "any record a restored row owes put," inside the `done` path's one `db.tx` at :226, and delete "puts any record a restored row owes and" from :232. The m9 check_map_all gives ALL PASS 0, check_m10 PASS 0, and the scratchpad check_map_all.py ALL PASS 0. A later edit that writes records inside the replay's transaction, against m5's round-1 H1, would pass the whole suite unseen. |

## Reproduction

```sh
At edf1baf (pin-p4-01-module-map.m10-gathered-r2), on a copy of architecture/:
1. In account-deletion.md, add "any record a restored row owes put," inside the done path's one db.tx (around :226).
2. Delete "puts any record a restored row owes and" from :232.
3. Run check_map_all.py (m9 done card) and check_m10 (m10 card) from that copy.
```

Observed 2026-12-25 (round-2 reviewer): check_map_all ALL PASS 0 and check_m10 PASS 0; the record puts moved inside the replay's transaction go unseen.

## Acceptance criteria

- [x] AC1 — Given the input in the reproduction, when it is run, then the defect
      is gone — shown by that same reproduction now producing: a failing check (the puts-after-commit condition asserted, with a right boundary), and the card's changelog listing every condition narrowed between the done-card copies and check_map_all, with none left unrestored.
- [x] AC2 — The **class** is addressed, not only this instance: state where else
      this shape occurs and what was found.
- [x] AC3 — A regression check fails without the fix.

If the finding is disputed, AC1 becomes "determine whether the finding is real,
with evidence"; closing with "it was not, and here is why" is a valid outcome.

## Fix and class

**The finding is real**: reproduced on a copy of the current `architecture/` (2026-12-25). The m9 `check_map_all.py`,
the m10 one and `check_m10` all PASS 0 on the reviewer's mutation. No architecture doc changes: the doc is right,
and the check was too loose.

**Fix.** `check_puts` below asserts, with both boundaries, that the `done` path puts owed records only after its one
`db.tx` commits: the text between "After that commit the replay" and "**Step 7 never runs**" must hold "then it puts any
record a restored row owes and runs steps 6 and 8 itself;"; the text between "- `done`:" and "After that commit the
replay" (the transaction) must hold no "put", "puts" or "owes". The scratchpad `check_map_all.py` carries the same two
lines in its m5 part. **The suite is now `check_map_all.py` (m9 done card), `check_m10` (m10 done card) and
`check_puts` (this card).**

**The class: an assertion cut to a prefix that dropped a condition the doc still states.** I re-diffed every string
in the inline copies on the done cards m4, m5, m6, m6.f1-restore-outcome-states, m7 and m8 against
`check_map_all.py`. Sixteen differ. **Three narrowed a condition the doc still states, and all three are now
restored**:

| Copy, line | Condition the doc still states | Restored by |
|---|---|---|
| m4 :47 | restored queue entries run only after the replay (account-deletion.md:238-239) | `check_m10` (m10 round 1) |
| m5 :42 | `restoreOutcomes` inside the replay's one `db.tx` (:226) | `check_m10` (m10 round 1) |
| m5 :42 | records put after that commit (:232) | `check_puts` (this card) |

**The other thirteen follow wording the doc changed; none is left unrestored:**
- m4 :16 `{key?, pool?}`: `ref?` was added.
- m4 :21: the limits are now named one by one; still asserted, more strictly.
- m4 :47 `beginErasure`: it gained arguments.
- m5 :34 `holdUnclaimed` became `restoreOutcomes`; still asserted in the row and the replay.
- m5 :48: the bound now runs "at most 10 minutes after the store answers again"; still asserted.
- m6 :13: the bold sentence was extended; its opening is still asserted.
- m6 :20, both strings: f1's captured-only rule and "never refunded again" replace them.
- m6 :21 `payment outcomes`: now "its state at step 4".
- f1 :26, :28, :34 and m7 :33: each widened with an "or"; check_m7 and check_m8 assert the new rule (risk-001, 14 days, the wider heading).
- f1 :36: matched in any case.

The m4 and m5 parts read the two docs joined (m10 changelog). Tightening the boundaries of the m10 round-1
assertions is `m11`'s.

**Regression check**, run 2026-12-25:
- **Current text:** `check_puts` PASS 0, the scratchpad `check_map_all.py` ALL PASS 0, `check_m10` PASS 0.
- **The reviewer's mutation:** `check_puts` FAIL 2, `check_map_all.py` FAIL 2 (m5).
- **A variant that only adds a put inside the transaction:** FAIL 1.
- **The m9 pin:** passes `check_puts`.
- **Unchanged:** check_map2 and every file size, since no doc changed.

```python
# m10.f1: the done replay puts owed records only after its one db.tx commits (m5 :42, account-deletion.md:226-232)
import re,sys
def check_puts(argv):
    dn=re.sub(r'\s+',' ',open(argv[1]).read()); f=[]
    m=re.search(r"- `done`: (.*?) After that commit the replay (.*?) \*\*Step 7 never runs\*\*",dn)
    if not m: f.append('m10.f1: done path not found between "- `done`:" and "**Step 7 never runs**"'); return f
    if not re.search(r"\bthen it puts any record a restored row owes and runs steps 6 and 8 itself;",m.group(2)):
        f.append('m10.f1: record puts not stated after the commit')
    if re.search(r"\bputs?\b|\bowes\b",m.group(1)): f.append('m10.f1: a record put inside the replay\'s db.tx')
    return f
if __name__=='__main__':
    r=check_puts(sys.argv); print('m10.f1','FAIL' if r else 'PASS',len(r),r); sys.exit(1 if r else 0)
```

## Files to load

| Path | Why |
|---|---|
| `projects/ebook-generator/board/done/p4-01-module-map.m10-gathered.md` | the changelog and check_m10 |
| `projects/ebook-generator/board/done/p4-01-module-map.m9-gathered.md` | check_map_all.py |
| `projects/ebook-generator/architecture/account-deletion.md` | the done replay (:220-240) |
| `projects/ebook-generator/board/done/p4-01-module-map.m10-gathered.md` | the parent's round-2 verdict |

## Out of scope

- The parent card's other scope — it passed and is closed.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-architecture.md`'s checklist (module map) on 2026-12-25, 0 items fixed: no doc changed; the check reads the doc's own wording at :226-232.

## Review

- Reviewer agent: `reviewer-architecture`
- Round 1: PASS (0 Critical, 0 High, 1 Medium, 2 Low), reviewer-architecture, 2026-12-25, pinned ce9c2f5
  ```
  VERDICT: PASS
  | # | Severity | Where | Finding |
  |---|---|---|---|
  | 1 | Medium | card :72-73, :119 (check_puts group 1) | the nothing-written-inside-the-tx check looks only for put/puts/owes; "every owed record written to blob-store" inside the db.tx passes the whole suite; the card states the limit |
  | 2 | Low | card :119 (check_puts group 2) | the after-commit check only requires the sentence; a contradicting sentence added beside it passes |
  | 3 | Low | card :78-79, :88, :96 | "Sixteen differ" / "the other thirteen" miscount (14 bullets, some with two literals); the m6 :21 pair is mapped the wrong way round; coverage holds |
  Reviewer's mutation reproduced: check_puts FAIL 2 while m9 check_map_all and check_m10 PASS; own mutations (a), mB2, mD caught. Class diff independent: only m4 :47 and m5 :42 dropped conditions, all three now asserted. check_map2 clean; readonly passes; architecture/ unchanged.
  ```
- Round 2: pending — fresh

## Handoff log

- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: created by split.sh from p4-01-module-map.m10-gathered round 2 (depth 1).
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: claimed.
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: AC1-AC3 done: check_puts (both boundaries) inline, check_map_all.py updated; 16 differing strings re-diffed, 3 narrowed conditions, all restored; the reviewer's mutation fails (2).
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: written by a architect agent, for review. check_puts inline (puts after the commit, none inside the replay's db.tx); 16 differing literals classified, 3 narrowed conditions all restored; reviewer's mutation now fails.
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 1). for review
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: PASS; findings 1-3 to `p4-01-module-map.m11-gathered`.
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: released to done/. PASS (round 1)
