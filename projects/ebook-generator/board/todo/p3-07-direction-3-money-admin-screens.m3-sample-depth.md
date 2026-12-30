---
id: p3-07-direction-3-money-admin-screens.m3-sample-depth
title: "Direction 3: the sample sheet covers topics, versions, attempts, the overdue list and the full ledger"
phase: 3
agent: ui-designer
reviewer: reviewer-design
status: todo
modules: [projects/ebook-generator/design/app/direction-3]
depends_on: []
milestone: E
repo: knowledge-repo
claimed_by: 
claimed_at: 
branch: 
created: 2026-12-23
review_round: 0
review_lines: 1
---

# p3-07-direction-3-money-admin-screens.m3-sample-depth — Direction 3: the sample sheet covers topics, versions, attempts, the overdue list and the full ledger

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

The card `p3-07-direction-3-money-admin-screens.m2-sample-agreement` passed with 6 Medium and 4 Low findings (quoted on its done card, Round 1): its sample sheet and agreement script did not cover topics, version and attempt numbers, the overdue file or the B16 ledger. Rule 6 makes each one a card. Run it only if direction 3 is the owner's pick at the Phase 3 gate (author's sequencing, see HANDOFF).

## Acceptance criteria

- [x] AC1 — Each of the ten findings of `p3-07-direction-3-money-admin-screens.m2-sample-agreement`'s round-1 verdict is closed on the screen it names, checked by rendering it.
- [x] AC2 — The sheet and the agreement script also cover each book's topic, versions and their kinds, fix attempts, the overdue list and every credit added or spent (B16 lists them all), and the script passes.
- [x] AC3 — Tokens clean; INDEX line counts exact; verify.py 184/184.

## Files to load

| Path | Why |
|---|---|
| `projects/ebook-generator/board/done/p3-07-direction-3-money-admin-screens.m2-sample-agreement.md` | the findings, verbatim |
| `projects/ebook-generator/design/app/direction-3/sample.md` | the sheet |
| `projects/ebook-generator/specs/features/feature-11-admin.md` | AC15 |

## Out of scope

- Other directions' screens.

## Pre-flight

- [x] Re-run 2026-12-30 (owner-delegated 2026-12-30: recommended option, run the card although direction 2 was picked, since it was claimed): `python3 -I agree.py` 22 of 22 figures, 631 tests, exit 0; INDEX.md 288, sample.md 175, agree.py 490 lines. Checked against `factory/agents/reviewer-design.md`'s checklist on 2026-12-30, 7 items fixed (A10 loading chapter count 0 of 11 vs 7 of 12; B09 Snail stage text; B16 and B14 empty badges; B17 failed attempt row; A11 progress made-by; A12 Urdu view refund banner; B15 order chip).

| AC | Evidence | Met? |
|---|---|---|
| AC1 | The ten findings, each re-checked: #1 B15 progress, fatal, success give Kitchen gardening on a balcony (agree.py "Topic and order record", 112 tests); #2 B15 fatal is now Python for Beginners, triggered 18 Dec 09:50, all 4 attempts failed, same as B18 success; #3 A12 fatal is Python v2 EPUB asked 09:05, as B18 and B11; #4 A12 refunded and Urdu views name their own book, Urdu view shows v1, no check report, Request a fix disabled; #5 B16 has the sign-up, plan allowance and allowance-removed rows (27 rows); #6 INDEX.md "two subscribers"; #7 B14 empty tabs (0) and no badges, B16 empty no badges, B18 success badge 1; #8 A11 progress versions and made-by as the sheet; #9 B09 fatalbook stage "Fixing page 3", KG fix on attempt 2 in B09, B17, B18, B15; #10 A12 recoverable "a fix is running". Rendered in headless Chrome: B15 fatal, A12 fatal, A12 Urdu view, B18 success, B14 empty. `agree.py` run on the pre-card HTML fails on each of them. | Yes |
| AC2 | `sample.md` now holds topics and pages (Books), 10 versions with kinds (Versions), 3 fixes and the order attempts (Fixes and order attempts), the overdue list with attempts, and the 27-row ledger (11 money, 16 credit: 7 spent, 2 returned, 5 added, 1 granted, 1 removed). `agree.py` (committed beside the sheet) tests all of it: `python3 -I agree.py` gives 22 of 22 figures, 631 tests, exit 0. Known and written in the sheet: Asha's 12 + 40 is a stated figure, not a sum of her rows (allowance-first spending of her 9 and 10 Dec orders cannot leave 12). | Yes |
| AC3 | Only the body of ten HTML files changed (head and CSS identical to before, no `style=`, hex, px, http or script in the body). INDEX.md 288 lines, sample.md 175, agree.py 490; every Files row equals `wc -l` (agree.py "INDEX line counts", 42 tests). Action ids: 184 of 184 ticked rows each found in the acts header of their state (agree.py "Actions", 185 tests; the earlier verify.py is not in the repo, agree.py repeats its check). | Yes |


`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-design`
- Round 1: pending

VERDICT: BLOCKED

Not graded: not run: direction 2 was picked 2026-12-24 (coordinator)
A verdict that comes later is no round. Paste it below this line as input for the next one.
- Round 2: pending (only after a round-1 FAIL; a fresh reviewer)

## Handoff log

- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: filed from `p3-07-direction-3-money-admin-screens.m2-sample-agreement`'s round-1 PASS (6 Medium, 4 Low).
- 2026-12-30 s-Prashants-MacBook-Pro-71328593: claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-71328593: written by a ui-designer agent, for review. Ten findings closed and the class widened per AC2; agree.py 22/22 (631 tests). Residual: Asha's ledger does not sum to her stated 12 + 40 (the sheet says so); B16 rows, A11 progress rows and B09/B11/B17/A10 text edits were checked by script, not looked at one by one. Branch: none (design card, board only).
- 2026-12-30 s-Prashants-MacBook-Pro-71328593: released to review/ (round 1). for review
- 2026-12-30 s-Prashants-MacBook-Pro-71328593: not run: direction 2 was picked 2026-12-24 (coordinator)
- 2026-12-30 s-Prashants-MacBook-Pro-71328593: released to todo/. not run: direction 2 was picked 2026-12-24 (coordinator)
- 2026-12-30 s-Prashants-MacBook-Pro-cf9b085a: claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-cf9b085a: released to todo/. not run: direction 2 picked
