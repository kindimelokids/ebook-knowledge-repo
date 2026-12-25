---
id: p4-01-module-map.m11-gathered
title: "Module map: anchored restore assertions, owner AC"
phase: 4
agent: architect
reviewer: reviewer-architecture
status: done
modules: [projects/ebook-generator/architecture/account-deletion.md]
depends_on: [p4-01-module-map.m10-gathered.f1-puts-after-commit-check]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-fad310b9
claimed_at: 2026-12-25T13:51:01+0530
branch: 
created: 2026-12-24
review_round: 2
review_lines: 1
---

# p4-01-module-map.m11-gathered — Module map: anchored restore assertions, owner AC

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [The check, its mutations and its limits](#the-check-its-mutations-and-its-limits) — AC1, AC2, AC4, AC5
7. [Review](#review)
8. [Handoff log](#handoff-log)

## Goal

Gathered per speed-up (b). Source: `p4-01-module-map.m10-gathered` round 2 finding 2 (quoted on its done card). Run after `p4-01-module-map.m10-gathered.f1-puts-after-commit-check`, which owns the same check.

## Acceptance criteria

- [x] AC1 — Finding 2 of `p4-01-module-map.m10-gathered`'s round 2 is closed: the restored assertions (restoreOutcomes in the replay's one db.tx; restored queue entries run only after the replay; puts after the commit) match with a right boundary, so 'only after the replay begins, alongside it' and a db.tx 'of billing's own, committed after' fail; each has a mutation on the card that it catches.
- [x] AC2 — The whole suite passes on the result.
- [ ] (moved to `p4-12-architecture-gate`, waits on the owner) AC3 — Moved from `p4-01-module-map.m10-gathered` AC4 (owner): a pack payment pending at confirmation follows the owner's Phase 4 gate answer in HANDOFF §Decisions; until then OQ-D1's provisional refund stays labelled the author's choice.
- [x] AC4 — Findings 1-3 of `p4-01-module-map.m10-gathered.f1-puts-after-commit-check`'s round 1 (quoted on its done card) are closed: check_puts's inside-the-transaction test catches any write of an owed record (written, stored, saved, put), not only the word put; its after-commit test fails when a sentence contradicting the required one is added in the same span **and uses a word of W** (one without, such as the round-1 reviewer's C2, passes: a known gap, under AC5); the class section's counts and the m6 :21 pairing are corrected.
- [x] AC5 — The card states, in one paragraph, what these text checks can and cannot catch (a regression aid over the docs' wording, not proof of the design): they catch the deletion or rewording of an anchored literal and any word of W in their spans, and not a contradicting clause added beside an anchor with no word of W (the round-1 reviewer's O1, O2, C2), which is a reviewer's job; that gap, and any like it, is recorded there, not carded.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/architect.md` | role |
| `factory/standards/definition-of-done.md` | §the four Architecture gates |
| `factory/agents/reviewer-architecture.md` | the checklist this card is graded against |
| `projects/ebook-generator/board/HANDOFF.md` | §Decisions made since KICKOFF |
| `projects/ebook-generator/research/INDEX.md` | which claims may be cited |
| `projects/ebook-generator/board/done/p4-01-module-map.m10-gathered.md` | the finding |
| `projects/ebook-generator/architecture/account-deletion.md` | the done replay |

## Out of scope

- Owner answers.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-architecture.md`'s checklist (module map) on 2026-12-25, 0 items fixed: no doc changed; the check reads account-deletion.md's own wording at :224-240.

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## The check, its mutations and its limits

**AC1, AC4.** `check_m11` below bounds the three restored conditions on the right. It reads the `done` path as two
spans: the transaction, from "- `done`:" to "After that commit the replay", and the after-commit part, up to "**Step 7
never runs**".
- **`restoreOutcomes`:** must end "all in the one `db.tx`: each payment takes", inside the transaction span.
- **Restored queue entries:** must read "only after the replay, and every step first checks its own row".
- **Record puts:** the after-commit span must hold the required sentence exactly once.
- **No other write:** neither the transaction span nor the rest of the after-commit span may hold a word of W (put,
  written, stored, saved, writes, owes, owed and their forms). A contradicting sentence with no word of W passes
  (C2 below).

**Mutations**, each made on a copy of account-deletion.md (2026-12-25; `m11_mutate.py` in the session scratchpad):

| # | Mutation | check_m11 | check_m10 / check_puts |
|---|---|---|---|
| M1 | "all in the one `db.tx` of billing's own, committed after the replay's: each payment" | FAIL 1 | PASS / PASS |
| M2 | "only after the replay begins, alongside it," | FAIL 1 | PASS / PASS |
| M3 | "runs steps 6 and 8 itself, alongside the replay's `db.tx`, before it commits;" | FAIL 2 | PASS / FAIL 1 |
| M4 | "every owed record written to `blob-store`" inside the transaction (also "every record written": FAIL 1) | FAIL 1 | PASS / PASS |
| M5 | "any owed record is also saved before that commit;" beside the required sentence | FAIL 1 | PASS / PASS |
| M6 | the reviewer's mutation from the f1 card | FAIL 2 | PASS / FAIL 2 |

**AC2.** On the current text these all pass: check_map_all ALL PASS 0, check_m10 PASS 0, check_puts PASS 0 and check_m11 PASS 0. check_map2 is clean (126 edges, 0 bad, no cycle, 54/54 fates, 14 eraseUser calls) and readonly passes. No doc changed: 279, 280 and 203 lines, INDEX exact. The suite is now check_map_all (m9 done card), check_m10 (m10), check_puts (m10.f1) and check_m11 (here).

**AC4, corrections to the f1 card's class section** (done cards are not edited):
- **Counts.** 14 lines differ, not "sixteen", holding 15 changed strings and 5 widened conditions on 4 lines (an added "or": f1 :26 has two, f1 :28, :34 and m7 :33 one each). Three conditions on 2 lines (m4 :47, m5 :42) were narrowed, all restored. The other changes, on 13 lines, follow new wording; that is 13 lines, not "thirteen" conditions.
- **m6 :21 pairing.** "each payment id with `delivered` or `refunded`" became "each payment id with its state at step 4", and "payment outcomes" became "payment states". The card had these two crossed.

**AC5, what these checks are.** These are text checks: a regression aid over the docs' wording, not proof of the design.
- **What they catch:**
  - the deletion or rewording of an anchored literal: the three bounded sentences and the required after-commit sentence;
  - any word of W in the transaction span or in the rest of the after-commit span.
- **What they cannot catch:**
  - **a contradicting clause added beside an anchor that uses no word of W.** The round-1 reviewer's examples (table below) pass all four checks:
    - "`restoreOutcomes` itself commits later, in a `db.tx` of billing's own" (O1);
    - "entries already due at the restore run alongside the replay" (O2);
    - "none of this waits for that commit, it all happens inside the replay's `db.tx`" (C2).
  - a contradiction outside their spans;
  - a synonym outside W;
  - whether the design itself is right.

  A rule reworded into equivalent words fails them although nothing is wrong. **Reading a changed sentence for
  meaning is the reviewer's job, not a text check's.** Hardening the checks against each such clause would only chase
  wording.

These gaps are recorded here and not carded. A later card should update a check only when it changes the wording the check reads.

```python
# m11: the three restored conditions, bounded on the right; any write of an owed record caught; contradictions caught
import re,sys
W=r"\b(put|puts|putting|written|writes?|writing|stored?|stores|storing|saved?|saves|saving|owes|owed)\b"
REQ="then it puts any record a restored row owes and runs steps 6 and 8 itself;"
def check_m11(argv):
    dn=re.sub(r'\s+',' ',open(argv[1]).read()); f=[]
    m=re.search(r"- `done`: (.*?) After that commit the replay (.*?) \*\*Step 7 never runs\*\*",dn)
    tx,after=(m.group(1),m.group(2)) if m else ('','')
    if not m: f.append('m11: done path not found')
    # AC1: right boundaries (m5 :42 tx, m4 :47 runner, m5 :42 puts)
    if not re.search(r"with `billing\.restoreOutcomes\(userId, the record's outcomes\)`, all in the one `db\.tx`: each payment takes",tx):
        f.append("m11 AC1: restoreOutcomes not bounded inside the replay's one db.tx")
    if not re.search(r"Restored queue entries run only after the replay, and every step first checks its own row",dn):
        f.append('m11 AC1: restored entries not bounded to after the replay')
    if after.count(REQ)!=1: f.append('m11 AC1: puts-after-commit sentence missing or altered')
    # AC4: nothing owed is written inside the tx; no other write sentence in the after-commit span
    if re.search(W,tx): f.append('m11 AC4: an owed record written inside the replay\'s db.tx: '+re.search(W,tx).group(0))
    rest=after.replace(REQ,' ',1)
    if re.search(W,rest): f.append('m11 AC4: another write sentence beside the required one: '+re.search(W,rest).group(0))
    return f
if __name__=='__main__':
    r=check_m11(sys.argv); print('m11','FAIL' if r else 'PASS',len(r),r); sys.exit(1 if r else 0)
```

## Review

- Reviewer agent: `reviewer-architecture`
- Round 1: FAIL (0 Critical, 1 High, 1 Medium, 1 Low), reviewer-architecture, 2026-12-25, pinned 71961ad
  ```
  VERDICT: FAIL
  | # | Severity | Where | Finding |
  |---|---|---|---|
  | 1 | High | card :95-100 (AC5), check_m11 :115-123 | the limits paragraph says a nearby weakening phrase inside the spans is caught; a clause added after the anchor without a W word passes all four checks (O1: restoreOutcomes "commits later, in a db.tx of billing's own"; O2: entries "run alongside the replay"); the gap is neither recorded nor carded |
  | 2 | Medium | card :40 (AC4), :122-123 | the after-commit test fails on a contradicting sentence only if it uses a W word (C2 passes all four) |
  | 3 | Low | card :91 | "4 widenings" counts lines; f1 :26 has two, so 5 widened conditions on 4 lines |
  M1-M6 and the earlier reviewers' mutations caught; AC4 counts and the m6 :21 pairing confirmed; all checks pass; architecture/ unchanged; INDEX exact.
  ```
Fixes before round 2:

| # | Finding | Fix | Reproduced? | Verified by |
|---|---|---|---|---|
| 1 | High: the limits paragraph claimed a nearby weakening phrase inside the spans is caught; O1 and O2 pass all four checks | AC5 and the paragraph now say only what is caught (anchored literals, W words) and name the gap: a contradicting clause beside an anchor with no word of W, guarded by the reviewer; recorded, not carded; check_m11 unchanged | yes, on copies, 2026-12-25: O1 (after "…is refunded ([after a restore](…))", the reviewer's placement and mine) and O2 (the reviewer's, after "no `metering` row (AC30)"; mine, after "`dropQueued` marked),") each PASS 0 on check_m11, check_m10, check_puts and check_map_all (ALL PASS 0) | the reproduction, which now matches the paragraph's claim |
| 2 | Medium: AC4 claimed the after-commit test fails on any contradicting sentence | AC4 and the check's description narrowed to sentences with a word of W; C2 named as a known pass | yes: C2 (after the required sentence) PASS 0 on all four | the same run |
| 3 | Low: "4 widenings" counted lines | "5 widened conditions on 4 lines" (f1 :26 has two) | yes: f1 :26 holds two "or" alternatives | m6.f1 done-card copy :26 against check_map_all |

- Round 2: PASS (0 Critical, 0 High, 1 Medium, 1 Low), reviewer-architecture, 2026-12-25, pinned 8c3af13
  ```
  VERDICT: PASS
  | # | Severity | Where | Finding |
  |---|---|---|---|
  | 1 | Medium | card :115 (check_m11 header comment) | the comment still says "any write of an owed record caught; contradictions caught", round 1's overclaim, contradicting AC5 :99-105; it would travel with the check if merged |
  | 2 | Low | card :40 (AC4), :37 (AC1) | AC4's "catches any write" and AC1's "of billing's own, committed after fails" read broader than the checks (a synonym outside W; the phrase after the anchor); AC5 records both |
  Round-1 fixes hold: AC5 claims only what is caught; O1, O2 and C2 pass all four checks as stated; AC4 limited; "5 widened conditions on 4 lines". check_m11 byte-identical; suite passes; check_map2 clean; architecture/ unchanged.
  ```

## Handoff log

- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: filed from `p4-01-module-map.m10-gathered`'s round-2 split.
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: claimed.
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: AC1, AC2, AC4, AC5 done: check_m11 (right boundaries, any owed-record write, contradictions) inline; M1-M6 each fail it; suite passes; f1 counts and m6 :21 corrected; limits paragraph; AC3 waits on the owner.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: written by a architect agent, for review. AC3 waits on the owner. check_m11: anchored restoreOutcomes/queue/puts assertions, write-verb list, single required sentence; 6 mutations all caught; f1 counts and m6 :21 pairing corrected; limits paragraph.
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 1). for review
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: round 1 FAIL (1 High, 1 Medium, 1 Low); back to in-progress for the fix round.
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: released to in-progress/. round 1 FAIL: fix round
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: round-1 fixes: AC4, AC5 and the limits paragraph now claim only what is caught; O1, O2, C2 reproduced (PASS on all four) and recorded as a reviewer's gap; 5 widened conditions on 4 lines; check_m11 unchanged.
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 2). round-1 fixes made; round 2 next
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: round 2 PASS; findings to `p4-01-module-map.m12-gathered`; AC3 (owner) to the gate card.
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: released to done/. PASS (round 2); AC3 moved to p4-12 (owner)
