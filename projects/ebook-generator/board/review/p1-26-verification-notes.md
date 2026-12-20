---
id: p1-26-verification-notes
title: Notes in the verification files that say less, or more, than the pages
phase: 1
agent: researcher
status: review
modules: []
depends_on: [p1-25-verification-wording]
repo: knowledge-repo
severity: Medium
source: review of p1-25-verification-wording round 1, 2026-12-21
claimed_by: s-Prashants-MacBook-Pro-2bf63931
claimed_at: 2026-12-21T05:14:39+0530
branch: 
created: 2026-12-21
review_round: 1
review_lines: 1
---

# p1-26-verification-notes — Notes in the verification files that say less, or more, than the pages

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Points from both review rounds of `p1-25`. AC1 and AC5 may change a verdict; the others are wording.

Source: review of p1-25-verification-wording rounds 1 and 2.

## Acceptance criteria

- [x] AC1 (Medium) — `book-design` C6.5 says "For interiors the page says only that spot colours must be converted to
      CMYK". The IngramSpark page has more colour rules for interiors: pictures in black and white books go to
      grayscale, no "registration" black, and "Text that is 24 pt. or below, please use 100% black only." The note
      names two of them. Either the verdict is `PARTIAL` with what fails, or the note says why "only" holds and
      names all three rules. If the claim is reworded instead, a fresh `research-verifier` judges the new text.
- [x] AC2 (Low) — The note on `competitors` C5.2 no longer says that 9.5 pt stands on the home page only: the
      English page shows "text size 11 pt / 9.5 pt" too.
- [x] AC3 (Low) — In `verification-log.md` §The second check, the bullet on the third check names the three claims
      that `4320cea` reworded (C5.2, C6.5, C7.4), not "those three".
- [x] AC4 (Low) — `pdf-rendering` C9.5: the log's list of pages seen in a real browser names the two Daemons
      pages, and the row quotes the part that fails ("An instance can stop at any time"). Every row whose verdict
      the session set against its verifier's (C9.5; `image-consistency` C5.1, C5.2, C3.5; `book-design` C2.1;
      `competitors` C3.6; `payments-india` C1.3, C8.1) says so, and the log's "Who set the verdicts" says so too.
- [x] AC5 (Medium) — `book-design` C7.2 says Kindle body text "must" have no imposed font colour; the page says
      "Body text should not have an imposed font color throughout the book." The row is `PARTIAL` with that part, or
      says why "must" holds. The log's rule says how a claim worded more strongly than its page is judged.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/researcher.md` | role |
| `factory/skills/research-with-verification/SKILL.md` §Pass 2 | what each verdict means, and what becomes a finding |
| `research/verification-log.md` | §How far a verdict reaches, §How the pass was run, §The second check |
| `research/verification-book-design.md` | C6.5, C7.2 and their notes |
| `research/verification-competitors.md` | the note on C5.2 |
| `research/verification-pdf-rendering.md` | C9.5 |

## Out of scope

- The claims themselves, which belong to the session that wrote the research.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-research.md`'s checklist (verification card) on 2026-12-21, 1 item fixed
      (a quote of 27 words in `payments-india` C2.2).

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-research`

| Criterion | Evidence |
|---|---|
| AC1 | `b7808c6` (for `p1-27`) reworded C6.5 to name the four interior colour rules. `book-design-C6-r4`, a fresh agent: `CONFIRMED`. Its note now says only that the page gives 0.5 in as a minimum |
| AC2 | The note on `competitors` C5.2: "9.5 pt is on both" |
| AC3 | Log, §The second check: the third check names C5.2, C6.5 and C7.4; a fourth-check bullet names C6.5 and C2.2, with `-r4` in the verifier list |
| AC4 | The C9.5 row quotes "An instance can stop at any time"; the log's list of browser pages names both Daemons pages. 11 rows say "lowered by the session, 2026-12-21" in their Verifier column, and "Who set the verdicts" says so |
| AC5 | `book-design` C7.2 is `PARTIAL`, no finding. The rule now has a bullet for a claim that says more than its page; a search of all answers for such wording lowered `payments-india` C3.6 and `ai-cost` C3.6 too |
| Also | `payments-india` C2.2, reworded in `b7808c6`, checked by `payments-india-C2-r4`: `CONFIRMED`. Counts by script: 229, 59, 0, 20; 308 rows; no quote over 25 words |

- Round 1: pending
- Round 2: pending

## Handoff log

- 2026-12-21 s-Prashants-MacBook-Pro-2bf63931: filed from round 1 of `p1-25`.
- 2026-12-21 s-Prashants-MacBook-Pro-2bf63931: claimed.
- 2026-12-21 s-Prashants-MacBook-Pro-2bf63931: claimed; C6.5 and C2.2 checked by fresh verifiers for `p1-27`; all five criteria done. Next: independent review.
- 2026-12-21 s-Prashants-MacBook-Pro-2bf63931: released to review/ (round 1). C6.5 and C2.2 checked; notes; 229/59/0/20
