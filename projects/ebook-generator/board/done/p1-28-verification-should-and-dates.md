---
id: p1-28-verification-should-and-dates
title: One more "must" for "should", and what the Date column means
phase: 1
agent: researcher
status: done
modules: []
depends_on: [p1-26-verification-notes]
repo: knowledge-repo
severity: Medium
source: review of p1-26-verification-notes round 1, 2026-12-21
claimed_by: s-Prashants-MacBook-Pro-2bf63931
claimed_at: 2026-12-21T05:22:25+0530
branch: 
created: 2026-12-21
review_round: 1
review_lines: 1
---

# p1-28-verification-should-and-dates — One more "must" for "should", and what the Date column means

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

The rule in `verification-log.md` §How far a verdict reaches gives one verdict for one kind of gap, and every row
follows it. Do this **before `p1-08`**, which copies verdicts.

Source: review of p1-26-verification-notes round 1.

## Acceptance criteria

- [x] AC1 (Medium) — `book-design` C6.3 says "the whole KDP file must be set up with bleed"; the page
      (KDP GVBQ3CMEQW3W2VL6) says "your entire file should be set up with bleed." The row is `PARTIAL` with that part,
      or its note says why "must" holds. The log no longer says that the search for such wording found only two rows.
- [x] AC2 (Low) — The note on `book-design` C6.5 no longer says that the claim's "recommended" is not on the page:
      the page says "recommended to be a minimum of 0.5 inches".
- [x] AC3 (Low) — In the 11 rows the session lowered, the Date column means the same thing on every row (the
      verifier's date, or the session's), and the row file or the log says which. Now C9.5 shows the session's.
- [x] AC4 — The counts in the log and in each changed row file match the rows.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/researcher.md` | role |
| `factory/skills/research-with-verification/SKILL.md` §Pass 2 | what each verdict means, and what becomes a finding |
| `research/verification-log.md` | §Counts, §How far a verdict reaches |
| `research/verification-book-design.md` | C6.3, the note on C6.5 |
| `research/verification-pdf-rendering.md` | C9.5 |

## Leftovers

None that changes a verdict. Round 1 left two Lows, added to `p1-08` as AC7: the log's opening lines do not name
`p1-28`, and the "What holds" of `book-design` C6.3 leaves out KDP's "should".

## Out of scope

- The claims themselves, which belong to the session that wrote the research.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-research.md`'s checklist (verification card) on 2026-12-21, 0 items fixed.

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-research`

| Criterion | Evidence |
|---|---|
| AC1 | `book-design` C6.3 is `PARTIAL`, no finding, quoting "should". Every `CONFIRMED` claim that says "must", "only", "always", "never" or the like was set beside its quote and its verifier's answer: no other says more than its page. The log says so, instead of "found only two rows" |
| AC2 | The C6.5 note quotes "recommended to be a minimum of 0.5 inches" and says only that the claim leaves out "minimum" |
| AC3 | The Date column keeps the verifier's date on all 12 lowered rows (C9.5 back to 2026-12-20); the Verifier column carries "lowered by the session, 2026-12-21"; the log's "Who set the verdicts" says which is which |
| AC4 | Counted by script: 228, 60, 0, 20; 308 rows; each head equals the log |

- Round 1:

```
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Low | projects/ebook-generator/research/verification-log.md:3-6 | The log's opening lines still list the work as "cards `p1-07` and `p1-24` to `p1-26`". They do not name `p1-28`, which changed a verdict (`book-design` C6.3 to `PARTIAL`). The change is recorded only further down, in §How far a verdict reaches. | Someone who reads only the opening lines to see which cards set the current verdicts will not see that `p1-28` lowered C6.3. Wording only: no verdict or count is wrong. |
| 2 | Low | projects/ebook-generator/research/verification-book-design.md:28 | For C6.3, "What holds" reads "Art to the edge on one page means bleed for the whole file". It leaves out KDP's "should", so it reads as a hard rule, the very part the row says does not hold. The log tells specs to cite only "What holds". | A spec that copies "What holds" would make whole-file bleed mandatory. No harm follows, because that is what KDP advises, as the Finding cell says. So this is wording only. |

Notes:
- Scope. The card's AC1 to AC4, graded by the verification-card checklist. I read verification-log.md (whole file), verification-book-design.md, verification-pdf-rendering.md, verification-image-consistency.md, part of verification-payments-india.md, the C3 rows of verification-ai-cost.md and verification-competitors.md, INDEX.md, and book-design.md C6.
- AC1 holds. C6.3 is `PARTIAL`, and its quote is the weaker wording ("should be set up with bleed"). The log no longer says "found only two rows". It now describes the `p1-28` sweep of "must/only/always/never" claims.
- AC2 holds. The C6.5 note quotes "recommended to be a minimum of 0.5 inches".
- AC3 holds. Grep finds exactly 12 rows marked "lowered by the session", which matches the log's "12". Each of the 12 keeps the date of its own verifier or cluster. C9.5 is back to 2026-12-20. The log's "Who set the verdicts" paragraph says which column holds which date. One thing I could not settle from the files: `image-consistency` C5.1 and C5.2 carry 2026-12-21, while that cluster's other rows have mixed dates (the break over midnight). I could not confirm that 12-21 is the verifier's date rather than the session's.
- AC4 holds. I counted the rows with grep: 228 `CONFIRMED`, 60 `PARTIAL`, 0 `CONTRADICTED`, 20 `UNSOURCED`. Every per-file count matches its file's Counts line and the log's table, and the 16 `PARTIAL` rows in book-design match its "What does not hold" table.
- Sources I opened myself. All supported their claims; none refused me. The KDP bleed page (GVBQ3CMEQW3W2VL6): it says "should be set up with bleed", 0.125 in, and margins as in C6.2. The IngramSpark file-requirements page: it says "recommended to be a minimum of 0.5 inches" and has every colour rule in C6.5. The react-pdf fonts and image pages (`pdf-rendering` C6.7), the Razorpay subscriptions FAQ (`payments-india` C4.6), Stripe's India recurring-payments page (`payments-india` C5.3), and Claude's prompt-caching page (`ai-cost` C6.5).
- The sweep. On the claims I checked, the log's statement "no other row says more than its page" holds.
- Not checked. INDEX.md's line counts for three row files are one less than the Read tool shows (book-design 110 vs 111, pdf-rendering 103 vs 104, image-consistency 86 vs 87). That may only be a missing final newline. I had no `wc` to tell, and all stay under 300 lines. I did not re-check from the cards' handoff logs that no verifier verified its own claims. I relied on the log for that.
```

The date question in the notes: `image-consistency-C5` gave 2026-12-21 itself, in its answer, for C5.1 and C5.2.
- Round 2: pending

## Handoff log

- 2026-12-21 s-Prashants-MacBook-Pro-2bf63931: filed from round 1 of `p1-26`.
- 2026-12-21 s-Prashants-MacBook-Pro-2bf63931: claimed.
- 2026-12-21 s-Prashants-MacBook-Pro-2bf63931: claimed; all four criteria done. Next: independent review.
- 2026-12-21 s-Prashants-MacBook-Pro-2bf63931: released to review/ (round 1). C6.3 PARTIAL; dates; 228/60/0/20
- 2026-12-21 s-Prashants-MacBook-Pro-2bf63931: round 1 PASS (0 Critical/High). Its two Lows are AC7 of `p1-08`. Closing.
- 2026-12-21 s-Prashants-MacBook-Pro-2bf63931: released to done/. round 1 PASS; leftovers are AC7 of p1-08
