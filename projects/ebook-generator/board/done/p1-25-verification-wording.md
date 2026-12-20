---
id: p1-25-verification-wording
title: Say exactly what is open and how far a verdict reaches
phase: 1
agent: researcher
status: done
modules: []
depends_on: [p1-24-verification-leftovers]
repo: knowledge-repo
severity: Medium
source: review of p1-24-verification-leftovers round 1, 2026-12-21
claimed_by: s-Prashants-MacBook-Pro-2bf63931
claimed_at: 2026-12-21T00:31:30+0530
branch: 
created: 2026-12-21
review_round: 2
review_lines: 1
---

# p1-25-verification-wording — Say exactly what is open and how far a verdict reaches

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

The verification files describe the open findings as they are, and one rule decides when a part that no
page states lowers a verdict. Do this **before `p1-08`**, which copies verdicts from them.

Source: review of p1-24-verification-leftovers round 1.

## Acceptance criteria

- [x] AC1 (Medium) — `competitors` C5.2 no longer names a failure that cannot happen.
      https://makepdfbook.com/english lists the same six prices for the same A5 page counts, and says that
      the price is the same per page in seven languages, English among them. So the row carries no High,
      and the note on C5.3 no longer doubts the language. If C5.2 was corrected meanwhile to cite that
      page, a fresh `research-verifier` has judged the new text.
- [x] AC2 (Medium) — `verification-log.md` §Findings calls the open points of `competitors` C5.2 and
      `payments-india` C7.4 what they are: new points from the second check, not remains of the old ones.
      It says where each is filed, or that it is closed.
- [x] AC3 (Medium) — The log states when a part that no page says in so many words makes a row `PARTIAL`,
      and all rows follow it. Now `pdf-rendering` C9.5 and `image-consistency` C6.3 are `CONFIRMED`, while
      `competitors` C2.5, `ai-cost` C4.1 and `ai-cost` C7.1 are `PARTIAL` for the same kind of gap.
      For C9.5, the pages say "runs without stopping" and also "An instance can stop at any time".
- [x] AC4 — The counts in the log and in each changed row file match the rows.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/researcher.md` | role |
| `factory/skills/research-with-verification/SKILL.md` §Pass 2 | what each verdict means, and what becomes a finding |
| `research/verification-log.md` | §Findings, §The second check |
| `research/verification-competitors.md` | C2.5, C5.2, the note on C5.3 |
| `research/verification-pdf-rendering.md` | C9.5 and its note |
| `research/verification-image-consistency.md` | C6.3 and its note |
| `research/verification-ai-cost.md` | C4.1, C7.1 |
| `research/verification-payments-india.md` | C7.4 |

## Out of scope

- The claims themselves: `p1-18` and `p1-23` correct C5.2 and C7.4.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-research.md`'s checklist (verification card) on 2026-12-21, 1 item fixed
      (the log did not say that the search for inferred parts was by keyword).

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-research`

| Criterion | Evidence |
|---|---|
| AC1 | `4320cea` made C5.2 cite the English page. `competitors-C5-r3`, a fresh agent, opened both pages: `CONFIRMED`. The entry in "What does not hold" is gone, and the note on C5.3 is rewritten |
| AC2 | Log §Findings: "No finding is open", with what each of the two points was and how it closed. `payments-india-C7-r3` gave C7.4 `PARTIAL`; the row says what fails and why that is no finding |
| AC3 | Log §How far a verdict reaches. C9.5 is now `PARTIAL`; C6.3 stays `CONFIRMED`, and its note says from what it follows |
| AC4 | Verdicts counted by script in all six row files: 236, 52, 0, 20, the same as each head and the log. 308 rows, ids as in the research files, no quote over 25 words |

- Round 1:

```
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | projects/ebook-generator/research/verification-log.md:86-87; verification-image-consistency.md:65 and :84, :66 and :85; verification-book-design.md:49 and :100 | AC3 is not met. The log's rule says a part is `PARTIAL` "if the pages are silent on the part and it says something about the product or the world". Line 87 then says "Only `pdf-rendering` C9.5 broke the rule". But three `CONFIRMED` rows have notes admitting a part that no page states. (a) `image-consistency` C5.1 says "higher stays closer to the source", and its note says this "is read from the wording". The Ideogram page says only "How closely the result should follow the source image, from 1 to 100", with no direction (I checked). (b) `image-consistency` C5.2 is headed "What restyling loses", but its note says "the page does not speak of restyling" (I checked: the mode is for multi-turn edits). (c) `book-design` C2.1 says "type size only", and its note says the page "does not say that the other settings stayed the same" (I checked: it does not). This is the same kind of gap that keeps `ai-cost` C4.1 ("only implied by 'programmatic'") and now C9.5 at `PARTIAL`. | `p1-08` copies verdicts from these files, and "How to cite" says "`CONFIRMED`: cite the claim". The upload-restyling spec would then cite C5.1 as a confirmed vendor statement and set Ideogram `image_weight` high to keep a buyer's photo, a direction that Ideogram never states. Meanwhile an equally inferred part elsewhere is barred from citation. The one rule the card had to establish gives two verdicts for one kind of gap, and the log says it does not. |
| 2 | Medium | projects/ebook-generator/research/verification-book-design.md:77, :104 | `book-design` C6.5 (third check, `CONFIRMED`) says "For interiors the page says only that spot colours must be converted to CMYK". The IngramSpark page (I checked) has three more interior rules: images in black-and-white books go to grayscale, no "registration" black, and "Text that is 24 pt. or below, please use 100% black only." The note reads "only" as being about CMYK alone, and it names two of the three rules but not the text rule. | A spec for black-and-white interiors that cites C6.5 as confirmed leaves out grayscale conversion and 100% black small text. IngramSpark then flags or misprints the files. |
| 3 | Low | projects/ebook-generator/research/verification-competitors.md:113 | The note says "the word counts and 9.5 pt stand on the home page only". https://makepdfbook.com/english shows "≈ 33 pages A5 · text size 11 pt / 9.5 pt" on every price row. | A later session corrects the claim to cite the home page for 9.5 pt when the English page already supports it. Wording only. |
| 4 | Low | projects/ebook-generator/research/verification-log.md:128 | "Commit `4320cea` reworded those three `PARTIAL` claims" comes straight after the bullet naming C1.3, C8.1 and C3.5, so "those three" points to the wrong claims. It means C5.2, C6.5 and C7.4. | A reader of the log takes the lowered claims C1.3, C8.1 and C3.5 to have been reworded and checked a third time. |
| 5 | Low | projects/ebook-generator/research/verification-log.md:87 vs :107-109; verification-pdf-rendering.md:94 | Line 87 says the session opened both Vercel Daemons pages in a real browser, but the list of "Pages seen in a real browser" leaves them out. The C9.5 row quotes a part that holds (the quota stop), not the weaker form, as `PARTIAL` asks ("An instance can stop at any time" is the quote that matters). The row also still shows `pdf-rendering-C9` and 2026-12-20, though the session set the verdict on 21 December. | Whoever audits who judged C9.5, and on what, gets three different accounts from the log, the row and the note. |

Notes: I graded the working tree of the `-verify` checkout. HEAD is 66b345c (master), and I had no git, so I could not run `git show d3f44e4` or confirm that commit is in that history. The research files there are taken as the 4320cea text. I checked AC4 by hand: all six row files match their headers and the log (236/52/0/20, 308 rows), and the line counts in INDEX.md are right. Sources I opened myself: makepdfbook.com/english and the home page (C5.2 holds; AC1 met), Razorpay purpose-codes (C7.4 `PARTIAL` and its note hold; AC2 met), Vercel daemons and daemons/limits (C9.5 `PARTIAL` holds; "An instance can stop at any time" is there), the OpenAI image-generation guide (C6.3 `CONFIRMED` is consistent with the rule; it also showed C5.2 is about multi-turn edits), the Ideogram remix page, bbebooksthailand, and IngramSpark. None refused me. I could not check that 4320cea was written by a session other than 2bf63931: the handoff logs of p1-18, p1-19 and p1-23 in this checkout record only "claimed" by 312bee73, and no correction. Finding 1 is graded High because it breaks a stated acceptance criterion and the log's claim that only C9.5 broke the rule is false. Note for the orchestrator: the p1-24 reviewer graded the same kind of defect (C9.5 then) Medium.
```

| Finding | Reproduced? | Change | Verified by |
|---|---|---|---|
| 1 | Yes: `image-consistency` C5.1 and C5.2 and `book-design` C2.1 stood `CONFIRMED` with notes saying a part was read, not stated. A search of every note and every verifier answer for "not stated", "inferred", "rests on silence" and the like then found `competitors` C3.6 too ("not pages" rests on silence) | The four rows are `PARTIAL`, each with what fails, what holds, and why it is no finding; their old notes are gone. The log's rule lists them as examples, and says the first search missed them. Counts: 232, 56, 0, 20 | The check script: 308 rows, counts match each head and the log. The same search returns no `CONFIRMED` row with an unstated part outside the rule's "follows" cases |

Findings 2 to 5 (one Medium, three Low) are filed as `p1-26-verification-notes`, not fixed in this loop.

- Round 2:

```
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | projects/ebook-generator/research/verification-book-design.md:82 and :109 | `book-design` C7.2 is `CONFIRMED`, but its claim says Kindle body text "must" have "no imposed font colour throughout the book". The row's own note says the page uses "should not" for font colour. I opened the page (KDP GH4DRT75GWWAGBTU), which says: "Body text should not have an imposed font color throughout the book." By the skill's verdict table, when the source supports only a weaker version the verdict is `PARTIAL`. The log's new rule covers only parts on which the pages are silent, so this row slips past it. | A spec cites C7.2 as a confirmed KDP "must" and makes a whole-book font colour a hard reject. The page also says forced colours "will be removed", so the only cost is a needlessly strict check. This violates a standard, with no material failure, so Medium. |
| 2 | Low | projects/ebook-generator/research/verification-log.md:102-105; verification-image-consistency.md:64-65; verification-book-design.md:50; verification-competitors.md:62 | The four rows lowered in the fix still name the verifiers that returned `CONFIRMED` (`image-consistency-C5`, `book-design-C2`, `competitors-C3`) and those verifiers' dates. The log's "Who set the verdicts" still says the verifiers set every verdict except for calculations. This is round 1 finding 5, now on four more rows, but `p1-26` AC4 covers C9.5 only. | Someone auditing who judged `image-consistency` C5.1 credits `PARTIAL` to a verifier that confirmed it, and no row or bullet says the session lowered it on 21 December. |

Notes: Graded the working tree of knowledge-repo-verify. Finding 1 fix, checked in the files: C5.1, C5.2 (image-consistency :31-32, :64-65), C2.1 (book-design :25, :50) and C3.6 (competitors :26, :62) are `PARTIAL`, each with what fails, what holds and a finding verdict. Their old notes are gone. The log rule lists them (:81-84), and :87-91 says how the first keyword search missed them. My scan of every note in all six row files found no other `CONFIRMED` row resting on a part the pages are silent about. C6.3, C7.6, C1.5, C11.4 and C2.3 fall under the rule's "follows" cases, and payments C4.3 "whatever the amount" follows from a rule that has no threshold.
AC1-AC4 hold. I counted the verdicts by hand: 232/56/0/20, 308 rows, each file head equal to the log. The claims were corrected by 312bee73 (handoff logs of p1-18, p1-19, p1-23) and verified by 2bf63931.
Sources I opened: Ideogram remix (`image_weight` gives no direction, so C5.1 `PARTIAL` is right); Youbooks pricing (never measures length in pages, so C3.6 `PARTIAL` is right); bbebooksthailand (does not say trim, margins or leading were kept the same, so C2.1 `PARTIAL` is right); Vercel daemons ("An instance can stop at any time" is there, so C9.5 `PARTIAL` is right); KDP GH4DRT75GWWAGBTU (finding 1); KDP G75V4YX5X8GRGXWV (C7.3 holds); Scrivibe docs (C11.6 holds).
open.maricopa.edu returned 403. I did not get around it, so the "Chicago order" in book-design C5.1 and C5.2 is unchecked.
I had no Bash, so no git and no wc. INDEX.md gives one line fewer than Read shows for each of the six row files, and the same number for the log. That pattern fits a missing final newline, but I did not confirm it.
```

Findings 1 and 2 of round 2 are added to `p1-26-verification-notes` (AC5, and AC4 widened).

## Handoff log

- 2026-12-21 s-Prashants-MacBook-Pro-2bf63931: filed from round 1 of `p1-24`.
- 2026-12-21 s-Prashants-MacBook-Pro-2bf63931: claimed.
- 2026-12-21 s-Prashants-MacBook-Pro-2bf63931: three reworded claims checked by fresh verifiers, all four criteria done. Next: independent review.
- 2026-12-21 s-Prashants-MacBook-Pro-2bf63931: released to review/ (round 1). three reworded claims checked; rule for unstated parts; counts 236/52/0/20
- 2026-12-21 s-Prashants-MacBook-Pro-2bf63931: round 1 FAIL (1 High). Fixed the High; findings 2 to 5 filed as `p1-26`. Next: round 2 by a fresh reviewer.
- 2026-12-21 s-Prashants-MacBook-Pro-2bf63931: round 2 PASS (0 Critical/High). Its Medium and Low are added to `p1-26`. Closing.
- 2026-12-21 s-Prashants-MacBook-Pro-2bf63931: released to in-progress/. round 1 FAIL; High fixed in 131caf0
- 2026-12-21 s-Prashants-MacBook-Pro-2bf63931: released to review/ (round 2). round 2: the fix of 131caf0
- 2026-12-21 s-Prashants-MacBook-Pro-2bf63931: the card had stayed in review/ after the round 1 FAIL, so the script still counted round 1. Moved it to in-progress/ and back to open round 2; the reviewer graded the fix of `131caf0`, which is what stands. Round 2 PASS pasted again.
- 2026-12-21 s-Prashants-MacBook-Pro-2bf63931: released to done/. round 2 PASS; leftovers in p1-26
