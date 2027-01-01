---
id: p0f-54-cost-levers.m1-gathered.l1-release-checks-evidence-table.m1-template-and-row-forms
title: "The card template carries the AC table skeleton, and release.sh accepts `| AC1, AC2 |` and backticked ids"
phase: 0
agent: implementer
reviewer: reviewer-code
status: done
modules: [factory/templates/task-card.md, factory/scripts/release.sh, factory/scripts/tests/board-scripts.sh]
depends_on: [p0f-54-cost-levers.m1-gathered.l1-release-checks-evidence-table]
milestone: side
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-865e0122
claimed_at: 2027-01-02T01:32:58+0530
branch: 
created: 2027-01-02
review_round: 1
review_lines: 1
---

# p0f-54-cost-levers.m1-gathered.l1-release-checks-evidence-table.m1-template-and-row-forms — the card template carries the AC table skeleton, and release.sh accepts more row forms

## INDEX
1. [Goal](#goal)
2. [Finding](#finding)
3. [Acceptance criteria](#acceptance-criteria)
4. [Files to load](#files-to-load)
5. [Out of scope](#out-of-scope)
6. [Pre-flight](#pre-flight)
7. [Review](#review)
8. [Handoff log](#handoff-log)

## Goal

The card template's Pre-flight carries an `| AC | Evidence | Met |` skeleton, and `release.sh` accepts `| AC1, AC2 |` and
backticked ids (`` | `AC1` | ``) as rows for those criteria.

## Finding

Round 1 of `p0f-54-cost-levers.m1-gathered.l1-release-checks-evidence-table` (FAIL), Medium 3 and Low 4, verbatim:

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 3 | Medium | factory/templates/task-card.md:74 (outside the card's modules) | Stale text: "`release.sh <id> review` refuses without the ticked line; the reviewer checks the table". The script now also refuses a missing table or `ACn` row. The 112 cards in todo/ carry an older skeleton with no table at all ("`release.sh <id> review` refuses without this"). | An author of any todo/ card who follows the card's own skeleton ticks the line, sees no table, and is refused at release once. The refusal message names the rows and the way out, so this costs one extra step, not a blocked card. |
| 4 | Low | factory/scripts/release.sh:357-361 | A table keyed by bare numbers is refused. One done/ card (`p0f-26-merge-policy-for-split-code-cards.m1-gathered`) has a `| AC |` header with rows `| 1 |`, `| 2 |`. A row like `| AC1, AC2 |` or `` | `AC1` | `` also fails for the second id or for the backtick. Criteria without an `ACn` id (for example "- [x] The root cause is named...") get no check at all. `AC1b` is read as `AC1`, and a row `AC1b` satisfies it, so that is fine. | Rare. It needs the author to write a non-standard row label; the refusal names the missing ids. |

Round 2 of `p0f-54-cost-levers.m1-gathered.l1-release-checks-evidence-table` (PASS), its two Lows, verbatim:

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Low | factory/scripts/release.sh:355 (test gap, board-scripts.sh 54.l1) | The bold allowance `\**` in the criteria regex, which reads ids like `- [ ] **AC1** — ...`, has no test. Every 54.l1 fixture writes its criteria with plain ids (`evbody` and `evac`). Only the table rows have a bold fixture (`ev-bold`). I dropped `\**` from the criteria grep, and 54.l1 stayed at 0 FAIL. | A card with bold criteria ids and no table releases to review/ unchecked. The criteria grep finds no ids, so the check is skipped (fail-open). This is rare: 2 of 830 cards use bold ids, both in done/, none in todo/. Fold it into the existing follow-up `...m1-template-and-row-forms`, or drop it. |
| 2 | Low | factory/scripts/release.sh:359 | The end-of-line branch `\|\$` of the id boundary is untested. Dropping it survives with 0 FAIL. | A row with nothing after the id (`\| AC1` with no closing pipe) stops counting as a row. The mutant fails only on a malformed row, so it costs nothing on a realistic input. |

## Acceptance criteria

- [ ] AC1 — `factory/templates/task-card.md` Pre-flight carries the `| AC | Evidence (file:line or command) | Met? |` skeleton with an
  `AC1` row, and its text says `release.sh <id> review` also refuses a missing table or `ACn` row.
- [ ] AC2 — `release.sh` counts a row `| AC1, AC2 |` for both ids, and `` | `AC1` | `` for AC1; a self-test in `board-scripts.sh` covers each,
  and the existing 54.l1 tests still pass.
- [ ] AC3 — Every `factory/scripts/tests/*.sh` passes under /bin/bash 3.2, run one at a time.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `factory/templates/task-card.md` | the Pre-flight text (line 66-80) |
| `factory/scripts/release.sh` | the check (lines 354-365) |
| `factory/scripts/tests/board-scripts.sh` | the 54.l1 section |

## Out of scope

- The 112 cards already in todo/ (they meet the check when their author adds the rows; the refusal says how).
- `fix-card.md` and `bug-card.md` (a later card, if wanted).

## Pre-flight

- [x] Checked against the reviewer-code checklist on 2027-01-02, 0 items fixed.

| AC | Evidence (file:line or command) | Met? |
|---|---|---|
| AC1 | `factory/templates/task-card.md:66-76`: skeleton table with an `AC1` row kept, text now says release.sh also refuses a missing table or `ACn` row | yes |
| AC2 | `factory/scripts/release.sh:352-361` reads ids in each row's first cell; tests `board-scripts.sh` "54.l1.m1 AC2" (comma, backticks, no closing pipe) and all 54.l1 tests pass; full board-scripts.sh: 0 failure(s), 1070 ok | yes |
| AC3 | each of factory/scripts/tests/*.sh run one at a time under /bin/bash 3.2, all exit 0: any-tool 158, board-scripts 1070, chain 230, fold-scope 69, gate-records 1, known-issues-rule 24, merge-card 447, pending-rule 35, pre-review 619, session-identity 67, worktree-base 26 ok, 0 FAIL; dry-run.sh exits 0 (prints no ok lines) | yes |

- Mutant: drop `\**` from the criteria grep in release.sh -> killed by "54.l1.m1 AC1 bold criteria ids with no table: refused".
- Mutant: drop the `|$` end-of-line branch of the id boundary -> killed by "54.l1.m1 AC2 a row with no closing pipe counts".
- Mutant: read the third cell instead of the first (`print $3`) -> killed by 15 tests, e.g. "54.l1 AC2 a complete table releases".
- Mutant: drop the `[^0-9]` digit boundary -> killed by "54.l1 AC1 a row AC10 is no row for AC1".
- Mutant: count any line, not only lines starting with `|` -> killed by "54.l1 AC1 'x | AC2' in a sentence is no row".
- Mutant (round 1 M1, folded in tests only, coordinator exception to rule 6, 2027-01-02): `print $0` instead of `print $2` -> killed by "54.l1.m1 AC1 an id only in the evidence column is no row".
- Mutant: `print $2 $3` -> killed by the same test.
- Mutant: no left id boundary -> killed by "54.l1.m1 AC1 a row XAC1 is no row for AC1" and "... 7AC1 ...".
- Mutant: left boundary `(^|[^A-Za-z])` (letters only) -> killed by "54.l1.m1 AC1 a row 7AC1 is no row for AC1".
- Accepted trade-off (round 1 Low 2): a first cell that mentions an id after a non-alphanumeric (`| not done: AC1 |`, `| AC1-AC2 |`) counts; this is the price of accepting `AC1, AC2`, and the reviewer still reads the table.
- Tests written first: failed 5 (comma and backtick cases) before release.sh changed (commit b14dfd47).

## Review

- Round 1: PASS, 2027-01-02

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | factory/scripts/tests/board-scripts.sh (54.l1.m1 section); factory/scripts/release.sh:361-362 | Two mutants of the new check survive the 54.l1 and 54.l1.m1 sections with 0 FAIL. (a) Widening the id source from the first cell (`print $2`) to the whole row (`print $0`), and to cells 2 and 3 (`print $2 $3`). (b) Dropping the left id boundary `(^|[^A-Za-z0-9])`, or narrowing it to letters only. The card's own mutant list only covers `print $3`. | The real code is correct. If a later edit made either change, a card whose only AC1 mention is in the evidence column (`\| 1 \| AC1 \| yes \|`) or in `XAC1` would release to review/ without a real AC1 row. No test would fail. |
| 2 | Low | factory/scripts/release.sh:362 | The first cell counts if it contains the id anywhere after a non-alphanumeric. So `\| not done: AC1 \| x \|` and `\| AC1-AC2 \|` count for both ids. This is the price of accepting `AC1, AC2`. | An author can satisfy AC1 with a row that only mentions it. The reviewer still reads the table, and the row is still a row. |

Notes:
- `XAC1`, an id only in the evidence column, and a table outside the Pre-flight are all refused. A table in a code fence in the Pre-flight is counted, as before.
- Dry run on review/ and done/: no card newly refused; two done/ cards are looser under the new check (p0f-46 m1 AC3; p5-02 f2 now refuses only AC2).
- 54.l1 and 54.l1.m1 sections give 0 FAIL under /bin/bash 3.2. Four own mutants survived (finding 1).
- The template text matches the script.
````


## Handoff log

- 2027-01-02 s-Prashants-MacBook-Pro-865e0122: filed from round 1 of `p0f-54-cost-levers.m1-gathered.l1-release-checks-evidence-table` (Medium 3 and Low 4), on the coordinator's instruction.
- 2027-01-02 s-Prashants-MacBook-Pro-865e0122: claimed.
- 2027-01-02 s-Prashants-MacBook-Pro-865e0122: released to review/ (round 1). 
- 2027-01-02 s-Prashants-MacBook-Pro-865e0122: released to done/. round 1 PASS; M1 folded
