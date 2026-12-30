---
id: p3-06-direction-2-money-admin-screens.m5-gathered
title: "Direction 2: gathered dated-frame findings"
phase: 3
agent: ui-designer
reviewer: reviewer-design
status: done
modules: [projects/ebook-generator/design/app/direction-2/]
depends_on: [p3-06-direction-2-money-admin-screens.m4-allowance-split]
milestone: E
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-ab3cb2d4
claimed_at: 2026-12-30T15:23:44+0530
branch: 
created: 2026-12-24
review_round: 1
review_lines: 1
---

# p3-06-direction-2-money-admin-screens.m5-gathered — Direction 2: gathered dated-frame findings

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Gathered per speed-up (b), picked direction only: run near the Phase 4 gate. Source: `p3-06-direction-2-money-admin-screens.m4-allowance-split` round 1 (quoted on its done card).

## Acceptance criteria

- [x] AC1 — Findings 1-4 of `p3-06-direction-2-money-admin-screens.m4-allowance-split`'s round 1 are closed: every A10/A16 frame is dated to a moment the sheet has (or labelled an alternative), phone-only frames are tagged and replayed as their own account, A11's language views list the same items at one moment, and B04's paused frames carry a date when a failed renewal can exist.
- [x] AC2 — check_sample.py replays every user frame against its own account and compares listed items (not only books) across states at one moment; mutate.py gains one mutation per finding and catches all.
- [x] AC3 — INDEX exact; tokens only; no spec ids in UI text.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/ui-designer.md` | role |
| `projects/ebook-generator/board/done/p3-06-direction-2-money-admin-screens.m4-allowance-split.md` | the findings |
| `projects/ebook-generator/design/app/direction-2/sample-sheet.md` | the ledger |
| `projects/ebook-generator/design/app/direction-2/INDEX.md` | files |
| `projects/ebook-generator/design/app/direction-2/checks/` | the checks |

## Out of scope

- New screens or states.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-design.md`'s checklist (app screen card) on 2026-12-30, 3 items fixed (phone-only frames on A18 and B06 also needed the phone account; the B04 and B08 dated frames lacked a dated caption; the sheet section 7 table broke the 300-line limit and is now grouped).

| AC | Evidence | Met? |
|---|---|---|
| AC1 | Finding 1: `a10-order-progress.html` frames now dated to the sheet's 1 Dec moments (14:05, 14:15, 14:30) or marked "An alternative" (attempt, preview, delayed, two failures); `a16-rewrite-with-ai.html` progress is chapter 4, started 23 Dec 10:58, with balances 50 / 42 from the replay; sheet section 6 lists each. Finding 2: `b07#phoneonly`, `a10#sms`, `a16#sms` (also `a18#sms`, `b06#sms`, found by the new check) are tagged `+91 98765 43210`, balance 20 (replay). Finding 3: `a11#progress` and `a11#urdu` list the same six items as `#success`, sheet table "What My Library lists for Maya". Finding 4: `b04#paused`, `#recov` drawn on 12 Jan 20:15 as an alternative future | Met |
| AC2 | `python3 checks/check_sample.py`: 218 checks, 0 failed. It replays each frame against `data-user`, reads `data-alt`, checks captions and section 6, A10 order status against the sheet's paid / delivered times, A11 listed items (books, ended order, preview) against the sheet. `python3 checks/mutate.py`: unmutated copy passes, 25 mutations (9 new: one per finding plus labels), 0 not caught | Met |
| AC3 | `python3 checks/check2.py`: 184 actions, six states per screen, bad 0 (tokens only, nothing external, ASCII digits); `INDEX.md` line counts re-derived with `wc -l` for every file; check_sample `No spec ids inside the frames` rows agree for all 38 pages | Met |

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-design`
- Round 1: PASS (0 Critical, 0 High, 0 Medium, 2 Low), reviewer-design, 2026-12-30, pinned 6681cc18
````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Low | design/app/direction-2/a10-order-progress.html #s-sms (frame data-at 2026-12-23T11:00, no data-alt); sample-sheet.md:130 | The A10 phone-only frame is listed in section 6 as "now" and is not flagged as an alternative. It shows a "ready" SMS and a "delayed" SMS together for the +91 account's one order, which the sheet has as Delivered (book 5). | A reader who builds the SMS from this frame sees a delay notice for an order the ledger says is delivered. A18 and B06 phone-only frames carry the same kind of content and are labelled "alternative" (sheet:135), so the labelling is uneven. The check passes because the frame's account and balance (20) are correct. |
| 2 | Low | design/app/direction-2/b04-monthly-plan.html #s-paused caption | The caption text includes spec ids ("Actions shown here: F9.14, F9.22"). These sit in the caption outside the frame, so the card's "no spec ids in UI text" rule and check_sample's frame-only check are both satisfied. | None in the UI. This is only an inconsistency with other captions that cite "(f09 AC12 ...)". |

Notes:
- Scope: AC1-AC3 of m5-gathered at 6681cc18, checked against the m4 round-1 findings 1-4 on the card at board/done/p3-06-direction-2-money-admin-screens.m4-allowance-split.md. Ran in the p4-34 checkout after `git pull --ff-only`; I edited nothing.
- Checks from design/app/direction-2/checks/:
  - check_sample.py: 218 checks, 0 failed.
  - check2.py: 184 actions, missing/wrong/extra empty, bad 0.
  - mutate.py: 0 not caught. The M list has 25 mutations (16 older, 9 new), and every CAUGHT line I could see was a hit. The tail I saw does not show the "unmutated copy: passes" line, but the script exits 1 on a failed unmutated copy and it exited 0.
- My own mutations, on scratch copies, both caught:
  - B04 #s-recov re-dated to 23 Dec 11:00. check_sample FAILED twice: "a failed renewal is drawn on 23 Dec 11:00, before the first renewal on 12 Jan", and the section-6 listing check.
  - A11 #s-urdu with the Growing herbs preview card removed. FAILED with "got 5: ..." against the expected 6 items.
  - Both copies are removed. The repo is untouched (git status clean).
- Frames opened by reading the HTML, with no browser render (machine load):
  - A10 #s-sms (phone-only): data-user +91 98765 43210, balance 20, Hindi, matches sheet accounts and ledger. This is the source of finding 1.
  - A11 #s-urdu: lists the same 6 items as #s-success at 23 Dec 11:00. These are the ended Chess order, the Growing herbs preview, and 4 books, with the same versions and rows.
  - B04 #s-paused and #s-recov: dated 12 Jan 2027 20:15, marked as an alternative, 38 credits (the allowance of 4 is removed). The sheet gives the same reasoning at line 129.
  - I also read A10 #s-fatalz (Chess order, 19 Dec end, 6 credits back, 42 balance now), and it matches sheet:70.
- INDEX.md: all 38 file rows re-derived with `wc -l` and match (INDEX 278, sample-sheet 263, tokens 126, check2 46, check_sample 341, mutate 71). Section counts match for every HTML page. Drawn 161 + N/A 67 = 228 = 38 x 6. The 184-action count is confirmed by check2. No document is over 300 lines (the .md files are 278, 263, 126). check_sample.py at 341 lines is a script and not bound by the rule. The m5 card file is 79 lines.
- Not verified: Hindi and Urdu strings are not native-reviewed (the card says so). The A05 phone-only frame still shows English as the app language for a Hindi account. The card does not list that among its findings, and I did not grade it.
````
- Closure: Passed (round 1 `VERDICT: PASS`), 2026-12-30. Both Lows recorded verbatim in `design/app/direction-2/known-issues-direction-2.md`; no cards filed (product document card).
- Round 2: pending (only after a round-1 FAIL; a fresh reviewer)

## Handoff log

- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: filed from `p3-06-direction-2-money-admin-screens.m4-allowance-split`'s round-1 PASS.
- 2026-12-30 s-Prashants-MacBook-Pro-ab3cb2d4: claimed (lost the push race 3 times, then won on the 4th attempt of an 8-attempt run).
- 2026-12-30 s-Prashants-MacBook-Pro-ab3cb2d4: all four findings closed on 12 design files, checks and sheet; rendered A10 phone-only, A10 fatal, A11 Urdu, B07 phone-only and B04 paused in headless Chrome at 1300 px and read the output. Known limit: the new Hindi and Urdu strings were written by the agent and are not native-reviewed; the A05 phone-only frame still shows English as the selected app language for a Hindi account (not in this card's findings).
- 2026-12-30 s-Prashants-MacBook-Pro-ab3cb2d4: released to review/ (round 1). findings 1-4 closed; checks 218/0, check2 bad 0, mutate 25/25
- 2026-12-30 s-Prashants-MacBook-Pro-ab3cb2d4: round 1 PASS; the 2 Lows went to `design/app/direction-2/known-issues-direction-2.md`.
- 2026-12-30 s-Prashants-MacBook-Pro-ab3cb2d4: released to done/. round 1 PASS; Lows to known-issues
