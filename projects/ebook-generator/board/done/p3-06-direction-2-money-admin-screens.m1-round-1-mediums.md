---
id: p3-06-direction-2-money-admin-screens.m1-round-1-mediums
title: "Direction 2 Part B: round-1 Medium and Low findings"
phase: 3
agent: ui-designer
reviewer: reviewer-design
status: done
modules: [projects/ebook-generator/design/app/direction-2]
depends_on: [p3-06-direction-2-money-admin-screens]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-fad310b9
claimed_at: 2026-12-23T22:02:39+0530
branch: 
created: 2026-12-23
review_round: 2
review_lines: 1
---

# p3-06-direction-2-money-admin-screens.m1-round-1-mediums — Direction 2 Part B: round-1 Medium and Low findings

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Round 1 of `p3-06-direction-2-money-admin-screens` raised Medium and Low findings that are not fixed inside the review loop: one book's incompatible histories (B05, B08, B15); receipt and allowance dates (B06, B07, B16); B04's subscription against the price change; B15's fix disabled during a rewrite; no chooser for B17's book or B20's wording; B07's Urdu balance card; B20's Urdu admin chrome; small sample contradictions; Latin-script titles on B14. They are quoted verbatim on `board/done/p3-06-direction-2-money-admin-screens.md`.

## Acceptance criteria

- [x] AC1 — Each Medium and Low finding of the card's round-1 verdict is closed on the screen or page it names, checked against the cited criterion and on the render.
- [x] AC3 — Round 2's findings 3-5 are closed too (quoted on the done card, Round 2): B15 returns and refund not blocked by an unrelated rewrite (f11 AC34); B12's phone view shows pack and dollar fields whole; B15's 7-day window dates agree with the 168-hour rule.
- [x] AC4 — The fix card `.f1-rewrite-window-failure`'s findings are closed (quoted on its done card): B09 alternative C uses a book whose own window had ended when the user asked (as B08 draws it); B's caption names three alternatives; no spec ids in user-facing text.
- [x] AC5 — The fix card `.f2-save-packs`'s round-1 Mediums are closed (quoted on its card): B12 #s-packsaved's table shows the saved pack; #s-newpack refuses only what f11 states (a price > 0, whole credits), not a fractional rupee amount.
- [x] AC6 — `.f2-save-packs`'s round-2 findings are closed (quoted on its card): B14 #s-recov's refused grant keeps the note field (f11 AC20); B13 and B14 #s-recov show one input per value (the second refusal as its own frame or text); B12 #s-recov marks both refused fields.
- [x] AC7 — `p3-03-direction-2-user-screens.m1-round-1-mediums`'s two Lows are closed (quoted on its done card): Part A pages carry only the CSS they use, and INDEX describes where the actions line appears; A18 #s-fatal shows one outcome per notice (two alternatives as separate notices).
- [x] AC2 — Tokens clean; INDEX line counts exact.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/ui-designer.md` | role |
| `board/done/p3-06-direction-2-money-admin-screens.md` | the findings, verbatim |
| `projects/ebook-generator/design/app/direction-2/` | the output |

## Out of scope

- Anything the findings do not name.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-design.md`'s checklist on 2026-12-23, 1 items fixed (A07 shape heading beside the step bar (found while checking)).

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-design`
- Round 1: FAIL (0 Critical, 1 High, 0 Medium, 4 Low), reviewer-design, 2026-12-23, pinned 665f961
  ```
  VERDICT: FAIL
  | # | Severity | Where | Finding |
  |---|---|---|---|
  | 1 | High | b17-admin-costs.html:147 #s-empty vs screens-part-b.md:182 | the chooser fix replaced B17's Empty state; "a book with no costs yet shows none and a total of 0" is no longer drawn |
  | 2 | Low | b13-admin-settings.html:149 #s-success | CSS pruning dropped `.chip`; "Retired: books keep it" renders as plain text |
  | 3 | Low | a01..a18 (e.g. a01:129-130); INDEX.md:268 | unused rules remain (.actline, .card.soft, textarea.in, .notice.err p, .chip.warn); INDEX claims only used CSS |
  | 4 | Low | b12 #s-progress, #s-phone vs #s-success | Standard 101-150 price in force since 20 Dec vs 23 Dec |
  | 5 | Low | b08 #s-progress form 2, #s-recov | Hindi book fix asked on v1 but made on v2; #s-recov window note names the wrong book's window |
  All in-scope findings closed on the render; Part A pixel-identical after pruning; 184/184; 161/67; tokens clean; drift none; check_sample 68/68.
  ```
Fixes before round 2:

| # | Finding | Fix |
|---|---|---|
| 1 | High: B17's listed Empty state no longer drawn | #s-empty draws a chosen book with no costs (Chess for beginners, accepted and refunded before any attempt): "No costs yet", total ₹ 0.00; the no-book view kept as an extra state #s-nobook; sample-sheet row added, check_sample.py 69/69 |

- Round 2: PASS (0 Critical, 0 High, 1 Medium, 0 Low), reviewer-design, 2026-12-24, pinned d1d8b35
  ```
  VERDICT: PASS
  | # | Severity | Where | Finding |
  |---|---|---|---|
  | 1 | Medium | b17 #s-empty, sample-sheet.md:54 vs a11 #s-success | Chess for beginners is "refunded before any attempt, never made" on B17 but "refunded, still downloadable" with a Download button on A11 |
  Round 1's High closed on the render; other B17 states byte-identical; check_sample 69/69; check2 184/184; INDEX exact; drift none.
  ```

## Handoff log

- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: filed from `p3-06-direction-2-money-admin-screens` round 1 (its Medium and Low findings).
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: round 2's findings 3-5 added as AC3.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: `.f1`'s findings added as AC4.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: `.f2`'s round-1 Mediums added as AC5.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: `.f2`'s round-2 findings added as AC6.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: the two Lows from `p3-03-direction-2-user-screens.m1-round-1-mediums` added as AC7.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: claimed.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: written by a ui-designer agent, for review. All seven ACs per the author: rounds 1-2, .f1, .f2 rounds, p3-03.m1 Lows. The class closed with sample-sheet.md (now 23 Dec 11:00; accounts, books with 168-hour windows, 14-entry ledger) and /private/tmp/claude-501/s/379745701382/scratchpad/p3tmp/check_sample.py over the built pages (68 figures agree; 37 fail on the old pages). Part A carries only the CSS it uses. check2.py 184/184; check_rw, check_savepacks, check_recov still pass.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 1). for review
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: released to in-progress/. round 1 FAIL: fix the High
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 2). round-1 fixes made; round 2 next
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: round 2 PASS; the Medium added to `p3-06-direction-2-money-admin-screens.m2-round-1-lows` as AC3.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: released to done/. PASS (round 2)
