---
id: p0f-54-cost-levers.m1-gathered.l1-release-checks-evidence-table
title: "release.sh refuses a card whose Pre-flight has no AC-to-evidence table"
phase: 0
agent: implementer
reviewer: reviewer-code
status: done
modules: [factory/scripts/release.sh, factory/scripts/tests/board-scripts.sh, factory/standards/review-loop.md]
depends_on: [p0f-54-cost-levers.m1-gathered]
milestone: side
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-865e0122
claimed_at: 2026-12-31T11:11:31+0530
branch: 
created: 2026-12-31
review_round: 2
review_lines: 1
---

# p0f-54-cost-levers.m1-gathered.l1-release-checks-evidence-table — release.sh refuses a card whose Pre-flight has no AC-to-evidence table

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Follow-up of `p0f-54-cost-levers.m1-gathered` round 1, Low 1, verbatim:

> The evidence-table check is only a checklist item in reviewers' files. Nothing in a script fails a card with no
> table or a row missing. The text does say who checks it, so this meets the document-card gate. — An author ticks the
> Pre-flight line and omits the table. The reviewer must catch it as a finding, and a lazy reviewer misses it. It costs
> a round at worst.

## Acceptance criteria

- [ ] AC1 — `release.sh <id> review` refuses (non-zero exit, a message naming the missing rows) a card whose Pre-flight
  lacks the AC-to-evidence table or lacks a row for one of its `ACn` criteria.
- [ ] AC2 — Existing fixtures and the board's current cards in review/ still release; test fixtures gain a table where
  needed. A self-test covers: no table, one row missing, complete table.
- [ ] AC3 — `review-loop.md` §Pre-flight says the script now checks it; still ≤300 lines with an exact INDEX.
- [ ] AC4 — `board-scripts.sh` and `any-tool.sh` pass under /bin/bash 3.2.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `factory/scripts/release.sh` | the Pre-flight check near line 340 |
| `factory/standards/review-loop.md` | §Pre-flight |

## Out of scope

- Judging whether each row's evidence is right: that stays the reviewer's.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist on 2026-12-31, 1 item fixed (the first fixtures piped into `make_card` with `</dev/null` and so had no body; a prose mention of AC1/AC2 and an AC10 row were added as tests after two mutants survived).

| AC | Evidence (file:line or command) | Met? |
|---|---|---|
| AC1 | `factory/scripts/release.sh:354-365` (the check, naming the missing rows); `board-scripts.sh` 54.l1 AC1: no table, prose-only mention, one row missing, AC10 is no row for AC1, each refused with the rows named and the card left in in-progress/ | yes |
| AC2 | `board-scripts.sh` 54.l1 AC2: a complete table releases into review/; the fixtures with no `ACn` line are unchanged (full run 1035 ok, 0 FAIL); the two cards now in review/ have every row (checked with the same awk/grep) | yes |
| AC3 | `factory/standards/review-loop.md:75` says `release.sh` refuses a missing table or `ACn` row; `wc -l` = 300, INDEX unchanged (no heading changed) | yes |
| AC4 | `/bin/bash factory/scripts/tests/board-scripts.sh`: 1035 ok, 0 FAIL (rc=0); `any-tool.sh`: 158 ok, 0 FAIL; all 12 `tests/*.sh` run, rc=0 each | yes |

Failed first: commit `0023bf57` alone gave 7 failures in `board-scripts.sh`, all `54.l1`.

Self-review mutants, each on `release.sh`, run with the 54.l1 section alone:

| Mutant | Killed by |
|---|---|
| the refusal never fires (`[ -z "x" ]` for `[ -z "$missing" ]`) | 54.l1 AC2 a complete table releases (and the naming checks) |
| `missing` never collects a row | every 54.l1 AC1 refusal check |
| loop over `AC1` only, not the card's ids | 54.l1 AC1 one row missing; naming only AC2 |
| a row is any line containing `ACn` (anchor dropped) | 54.l1 AC1 the ACs named in prose are no rows (added for it) |
| drop the `([^0-9]\|$)` boundary, so AC10 counts for AC1 | 54.l1 AC1 a row AC10 is no row for AC1; naming AC1 only (fixture changed for it) |

Round 1 fix (2027-01-02): H1 and M2 of the round-1 verdict got tests; M3 and L4 are filed as
`p0f-54-cost-levers.m1-gathered.l1-release-checks-evidence-table.m1-template-and-row-forms`. Ticked (`[x]`, `[X]`) and multi-digit
(AC10, AC12) fixtures and the section and row-form fixtures are in `board-scripts.sh` (54.l1). Every mutant below ran against the
54.l1 section alone; each fails at least the test named, and `release.sh` was restored after each.

- Mutant: factory/scripts/release.sh:355 `\[[ xX]\]` changed to `\[ \]` (ticked criteria not read) (reviewer's M1), killed by `54.l1 AC1 ... all four ids named, ticked or not, in order` and `a row for AC10 only: refused`
- Mutant: factory/scripts/release.sh:355 `AC[0-9]+` changed to `AC[0-9]` in both greps (reviewer's M2), killed by `54.l1 AC1 ... all four ids named, ticked or not, in order` and `... AC1, AC2 and AC12 named, not AC10`
- Mutant: factory/scripts/release.sh:359 bold allowance `\**` dropped (M3), killed by `54.l1 AC2 bold ids in the rows count`
- Mutant: factory/scripts/release.sh:359 row anchor `^` dropped (M4), killed by `54.l1 AC1 'x | AC2' in a sentence is no row` and `... so only AC2 is named`
- Mutant: factory/scripts/release.sh:359 rows searched in the whole card, not `## Pre-flight` (M5), killed by `54.l1 AC1 a table under Handoff log is no evidence` and `... nor one under Review`
- Mutant: factory/scripts/release.sh:354 criteria read from the whole card, not `## Acceptance criteria` (M6), killed by `54.l1 AC2 an AC id outside Acceptance criteria is no criterion`
- Mutant: factory/scripts/release.sh:359 digit boundary `([^0-9]|$)` dropped, killed by `54.l1 AC1 a row AC10 is no row for AC1` and `... naming AC1 only`
- Mutant: factory/scripts/release.sh:360 refusal guard `[ -z "$missing" ]` replaced by `[ -z "x" ]`, killed by `54.l1 AC2 a complete table releases` and four other release tests
- Mutant: factory/scripts/release.sh:359 the loop never records a missing row, killed by every 54.l1 AC1 refusal check (round 1 of this card)

Round 2 tests, sequential at load under 30: `board-scripts.sh` 1046 ok 0 FAIL (54.l1: 21 checks), `any-tool.sh` 158, `chain.sh` 230,
`merge-card.sh` 444, `pre-review.sh` 619, `fold-scope.sh` 69, `session-identity.sh` 67, `pending-rule.sh` 35, `worktree-base.sh` 26,
`known-issues-rule.sh` 24, `gate-records.sh` 1, `dry-run.sh` 0 lines; every rc=0, 0 FAIL.

## Review

- Round 1:

````
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | factory/scripts/release.sh:357-358 (tests: factory/scripts/tests/board-scripts.sh, the 54.l1 section) | The ticked-criterion branch of the AC-id regex, `\[[ xX]\]`, has no test. Every 54.l1 fixture uses `evbody()`, whose criteria are all unticked `- [ ] AC1`/`- [ ] AC2`. Ticked criteria are a main path: 2 of the 4 cards now in review/ have all their ACs ticked (`p0f-69-review-lessons-loop`, `p6-f03-15-library-being-made.f1-iso-times-and-loose-asserts`), and done/ cards are mostly `- [x] ACn`. | Mutant M1: I changed `\[[ xX]\]` to `\[ \]` in the ac_ids grep in my scratch copy. The 54.l1 section still gave 0 failures. With that change the check does nothing for any card whose ACs are ticked, so a ticked card with no table releases to review/. The card's own Pre-flight lists five mutants and this is not among them. The same gap covers multi-digit ids. Changing `AC[0-9]+` to `AC[0-9]` in both greps also survived (0 failures). Real cards have `AC10` to `AC30`, for example `p0f-26...m1-gathered`. The fixtures only ever use AC1 and AC2. |
| 2 | Medium | factory/scripts/release.sh:361; factory/scripts/tests/board-scripts.sh, 54.l1 | Three more mutants survive. (a) M3: dropping the bold allowance `\**` from the row regex. (b) M4: dropping the `^` anchor from the row regex. A prose `... | AC2 ...` then counts as a row, because the `ev-prose` fixture still fails on the missing AC1. The Pre-flight's mutant row "anchor dropped" is killed only in its other variant. (c) M5/M6: scanning the whole card instead of only `## Pre-flight` or `## Acceptance criteria`. | A card whose Pre-flight has only `x | AC2 — done` in a sentence counts as having the AC2 row. A table placed under `## Handoff log` or `## Review` is accepted as the evidence table. Each is a missing test, not a wrong result on a realistic input today. File as a follow-up card. |
| 3 | Medium | factory/templates/task-card.md:74 (outside the card's modules) | Stale text: "`release.sh <id> review` refuses without the ticked line; the reviewer checks the table". The script now also refuses a missing table or `ACn` row. The 112 cards in todo/ carry an older skeleton with no table at all ("`release.sh <id> review` refuses without this"). | An author of any todo/ card who follows the card's own skeleton ticks the line, sees no table, and is refused at release once. The refusal message names the rows and the way out, so this costs one extra step, not a blocked card. |
| 4 | Low | factory/scripts/release.sh:357-361 | A table keyed by bare numbers is refused. One done/ card (`p0f-26-merge-policy-for-split-code-cards.m1-gathered`) has a `| AC |` header with rows `| 1 |`, `| 2 |`. A row like `| AC1, AC2 |` or `` | `AC1` | `` also fails for the second id or for the backtick. Criteria without an `ACn` id (for example "- [x] The root cause is named...") get no check at all. `AC1b` is read as `AC1`, and a row `AC1b` satisfies it, so that is fine. | Rare. It needs the author to write a non-standard row label; the refusal names the missing ids. |

Lessons: 1 → class 1

Notes:
- Tests first (7913e5e5 before 48895461); diff within declared modules.
- board-scripts.sh 1035 ok, 0 failures; review-loop.md 300 lines, INDEX unchanged.
- Dry run: review/ 4 cards pass; in-progress/ 2 cards refused until they add a table; todo/ 111 of 112 refused until the author adds rows (finding 3); done/ cards never come back through release <id> review.
- Interactions: the check runs only on in-progress → review; release <id> in-progress and release <id> done unaffected; the refusal comes before require_committed_output and --merge.
- Mutants survived: M1, M2, M3, M4, M5, M6.
````

- Round 2:

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Low | factory/scripts/release.sh:355 (test gap, board-scripts.sh 54.l1) | The bold allowance `\**` in the criteria regex, which reads ids like `- [ ] **AC1** — ...`, has no test. Every 54.l1 fixture writes its criteria with plain ids (`evbody` and `evac`). Only the table rows have a bold fixture (`ev-bold`). I dropped `\**` from the criteria grep, and 54.l1 stayed at 0 FAIL. | A card with bold criteria ids and no table releases to review/ unchecked. The criteria grep finds no ids, so the check is skipped (fail-open). This is rare: 2 of 830 cards use bold ids, both in done/, none in todo/. Fold it into the existing follow-up `...m1-template-and-row-forms`, or drop it. |
| 2 | Low | factory/scripts/release.sh:359 | The end-of-line branch `\|\$` of the id boundary is untested. Dropping it survives with 0 FAIL. | A row with nothing after the id (`\| AC1` with no closing pipe) stops counting as a row. The mutant fails only on a malformed row, so it costs nothing on a realistic input. |

Notes:
- Round 1 High fixed: M1-M6 each now fail the 54.l1 section (5, 2, 1, 2, 2, 1 FAIL).
- Extra mutants: refusal guard always-pass, loop over AC1 only, digit boundary dropped all killed; bold criteria allowance and end-of-line branch survive (findings 1, 2).
- Round 2 diff: +26 lines in board-scripts.sh only; release.sh unchanged.
- Nothing new at Critical or High in release.sh 354-365.
- Full board-scripts.sh not re-run under load; the author reports 1046 ok, 0 FAIL.
````

## Handoff log

- 2026-12-31 coordinator: filed from p0f-54-cost-levers.m1-gathered round 1, Low 1.
- 2026-12-31 s-Prashants-MacBook-Pro-865e0122: claimed.
- 2027-01-01 s-Prashants-MacBook-Pro-865e0122: released to review/ (round 1). 
- 2027-01-02 s-Prashants-MacBook-Pro-865e0122: released to in-progress/. 
- 2027-01-02 s-Prashants-MacBook-Pro-865e0122: released to review/ (round 2). 
- 2027-01-02 s-Prashants-MacBook-Pro-865e0122: released to done/. round 2 PASS; 2 Lows to follow-up
