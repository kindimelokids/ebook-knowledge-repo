---
id: p2-06-feature-05-book-types
title: "Feature file 05: Lay out a book by its type"
phase: 2
agent: spec-writer
status: done
modules: []
depends_on: [p2-01-spec, p2-14-spec-leftovers, p2-16-spec-leftovers-2, p2-17-spec-leftovers-3, p2-18-spec-leftovers-4, p2-19-spec-leftovers-5]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-68a4addf
claimed_at: 2026-12-22T10:37:21+0530
branch: 
created: 2026-12-22
review_round: 2
review_lines: 1
---

# p2-06-feature-05-book-types — Feature file 05: Lay out a book by its type

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

`specs/features/feature-05-book-types.md` holds the acceptance criteria for flow F5 of `specs/SPEC.md`, so a
test-writer can write failing tests from it without asking anyone.

## Acceptance criteria

- [x] AC1 — The file follows `factory/templates/feature.md`, and covers every step, success state and failure
      mode of F5 in SPEC.md, and every requirement (R-id) and NFR that F5 names.
- [x] AC2 — Every criterion is `Given / when / then` and observable; at least one is an error path.
- [x] AC3 — Every criterion traces to SPEC.md's R-ids, KICKOFF, a citable research claim, or an owner answer with
      its date. Anything SPEC.md leaves open is asked of the owner (`spec-interview`), never guessed; no `TBD`.
- [x] AC4 — No implementation choice. SPEC.md and `specs/INDEX.md` are not edited here (`p2-15` does it).
      A gap SPEC.md leaves is asked of the owner and recorded on this card for `p2-15` to carry into SPEC.md.

### What changed, per criterion

| AC | Change | Checked by |
|---|---|---|
| AC1 | `specs/features/feature-05-book-types.md` (274 lines) from `factory/templates/feature.md`: F5's trigger (every version, intro), steps (AC1–AC26: covers, contents, chapters in type order, extras, images, disclaimer page; the four templates in B–E), success (AC27; N3, N5) and both failure modes (AC28 generated/rewritten/fixed, AC29 user's edit); R3, R18, R6, R46, R33, N3, N5 cited | each F5 clause mapped to an AC in the Traceability table |
| AC2 | 31 criteria, all Given/when/then; error paths AC28–AC31 | read each AC |
| AC3 | Traceability row per AC: SPEC R-ids, KICKOFF §3/§6, `book-design` claims (PARTIAL ones in safe form), owner 2026-12-22 (Q1–Q12), owner-delegated 2026-12-22 (D1–D9); assumptions A1–A7 kept apart; no TBD | grep TBD: none |
| AC4 | No library, schema or API; theme values left to Phase 3, words per page and image counts to Phase 4; SPEC.md, TRACEABILITY.md, INDEX.md untouched; gaps listed below for `p2-15` | `git diff --stat` shows only the feature file and this card |

### Fixes before round 2

| Finding | Reproduced? | Change | Verified by |
|---|---|---|---|
| 1 (High) AC30 blocks a save that feature-07 AC13 and R28 allow | Yes: R28 (owner 2026-12-22) makes every failure but the page count a warning; AC30 refused the save | AC30 is now a warning the user may save past (R28, feature-07 AC13); D3 is re-scoped to how a saved overflow is laid out (the place grows, nothing cut); A4 says a user's edit is only warned; State table and AC30 trace updated; handoff D3 corrected | AC30 read against feature-07 AC12, AC13 and TRACEABILITY R28 |
| 2 (High) The tier's image count read as optional places only | Yes: AC22 filled optional places "up to the tier's count" while feature-06 AC7 makes it the book's total | Terms define the tier's image count as the whole book's (feature-06 AC7, AC8); AC22 fills required places first, then optional ones until the book holds T in all and no more; A5 states required ≤ T ≤ required + optional | The reviewer's example (6 required, 8 optional, T = 10) now gives 10 images by AC22 |

Findings 3–9 (Medium/Low) are filed as `p2-06-feature-05-book-types.m1` to `.m7` in `board/todo/`.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/spec-writer.md` | role |
| `factory/templates/feature.md` | the shape |
| `specs/SPEC.md` | F5, its R-ids, NFRs and constraints |
| `specs/TRACEABILITY.md` | the R-ids the flow cites, with their sources |
| `KICKOFF.md` §3, §6 | settled decisions the criteria trace to |
| `research/book-design.md` C3.3, C5, C6.1, C7.2, C8, C9 | the template research and the rows F5 and N5 cite; read the matching `verification-*.md` verdicts |

## Out of scope

- Other flows' feature files; prices as numbers (Phase 4).

## Pre-flight

- [x] Checked against `factory/agents/reviewer-spec.md`'s checklist on 2026-12-23, 3 items fixed (AC2 contradicted feature-08's blank last print page; AC28 lacked feature-07 AC21's rewritten-part-only rule; AC13 relied on a topic-check result nobody records).

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-spec`
- Round 1:

````
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | specs/features/feature-05-book-types.md:158 (AC30); feature-07-editor.md:80 (AC13) | AC30 blocks saving a user's edit that overflows a fixed-size place. Feature-07 AC13 says any free-check failure inside N to N+2 pages, other than the page count, is a warning the user may save past. A4 (line 236) makes overflow a feature-04 AC14 failure, and feature-04 AC7 counts AC14 as a free check. The handoff sends D3 to SPEC F7 and R28 only. Neither it nor the AC30 traceability row (line 273, which cites feature-07 AC9) records the contradiction with feature-07 AC13. | A user lengthens a case so it no longer fits its one page, then presses save. A test written from feature-07 AC13 expects a warning and a successful "save anyway". A test written from feature-05 AC30 expects the save to be refused, naming the place and how far over it is. Both tests cannot pass. |
| 2 | High | specs/features/feature-05-book-types.md:129 (AC22), :37 (Terms), :238 (A5); feature-06-images.md:59 (AC7) | The tier's image count is used two ways. A5 and feature-06 AC7 make it the book's total ("holds T's number of images"). AC22 compares it with the optional places alone and fills optional places "up to the tier's count". No criterion caps required plus optional places at the tier's count. | A course book has 6 required places (cover and 5 chapter openers) and 8 optional places, and the tier count is 10. AC22's Given (tier allows fewer than its optional places) is false, so nothing in the file stops all 8 optional places being filled: 14 images. Feature-06 AC7 requires exactly 10, so the two tests contradict. |
| 3 | Medium | specs/features/feature-05-book-types.md:109, :118 (AC17, AC19); feature-04-validator.md:69 (AC8) | A picture book's extras come once per book, after the last part. Feature-04 AC8 still says "every chapter has each extra the order asked for". The handoff sends Q6 to SPEC F2 and R2, but names neither feature-04 AC8 nor feature-02 AC6/AC7 (extras "after each chapter", which AC7 offers to picture books too). | A validator test written from feature-04 AC8 fails a 4-part picture book with MCQs ordered that follows AC16 and AC17, because parts 1 to 3 have no MCQs. |
| 4 | Medium | specs/features/feature-05-book-types.md:137 (AC24), :234 (A2); feature-08-library.md:88 (AC18) | AC24 says "any of its PDFs" has exactly the type's page size, and that the screen PDF and print interior share it. Feature-08 AC18 adds 0.125 in of bleed to the print interior where art reaches the edge. The wrap cover is also a PDF, and a fixed-layout EPUB has no page size in inches. | A picture book with art to the edge: its print interior must be 8.625×8.75 in to meet feature-08 AC18, but AC24 requires 8.5×8.5 in. A test that checks the wrap cover PDF's size against A4 fails by construction. |
| 5 | Medium | specs/features/feature-05-book-types.md:127, :238 (AC21, A5); SPEC.md:212 (N1) | Q11 makes every picture-book content page and every case photo a required image in every tier. A 50-page Basic picture book or case book therefore needs about 40 to 45 images. N1 caps the whole Basic book, images included, at ₹10. The handoff sends Q11 to R6, F6 and Left to Phase 4, but not to N1 or C8. | Phase 4 can find that N1 cannot be met for Basic picture and case books, and nothing tells p2-15 or the owner that Q11 and N1 pull against each other. |
| 6 | Low | specs/features/feature-05-book-types.md:70 (AC9) | N5 is checked only by comparing two books with each other, never against the template's values. N5's reflowing-EPUB half is absent and not pointed to feature-04 AC14. | A renderer that uses one fallback font in every book passes AC9 but fails N5. No failure inside this file, since feature-04 AC14 covers it. |
| 7 | Low | specs/features/feature-05-book-types.md:252 (AC6 trace), :225 (D5) | AC6 cites C5.7 for "3 or 4 short paragraphs". C5.7's safe form says both covers have four paragraphs, so the range comes from the part that does not hold. D5 cites C4.2 for 8.5×8.5 in picture books, but C4.2 names colouring and art activity books. AC8's trace cites C5.5 without "(not followed)". | A reader of the trace believes the research supports the 3-to-4 range and the picture-book size. The real source is D1 and D5 (owner-delegated). |
| 8 | Low | specs/features/feature-05-book-types.md:59, :104, :121 | AC5 always requires a subtitle; AC4 says "when there is one". "Content page" of a picture book is not defined: are the title, copyright, "Let's talk and play" and answer-key pages included? AC20 groups answers "under each chapter's title", which does not fit a picture book's single set of extras. | A test-writer cannot tell whether a picture book's answer-key page needs a picture (AC15, AC21), or whether a book with no subtitle fails AC5. |
| 9 | Low | specs/features/feature-05-book-types.md:200 | The Open questions table drops the template's "Asked of Amit on <date>" column and puts the date inside each answer. | Wording only. |

Notes: Reviewed the pinned copy only: the card (ACs, Pre-flight, the "What changed" table, handoff), feature-05 in full (274 lines, INDEX first, no TBD or placeholder), and SPEC F2–F7, N1/N3/N5, C3/C6 and the glossary. Also KICKOFF §3 and §6, TRACEABILITY rows R2/R3/R6/R9/R18/R21/R33/R46/R49, book-design and its verification verdicts, feature-04 AC7–AC9, AC14 and AC18–AC20, feature-06 AC6–AC9 and O9, feature-07 AC7–AC21, feature-08 AC15/AC18/AC19, feature-12 AC14/AC17, and feature-02 AC6–AC8.
Coverage: every F5 trigger, step, success state and failure mode maps to a criterion (AC1–AC9, AC21–AC23, AC27–AC29). There are four error paths. No implementation choice was found. No UNSOURCED or CONTRADICTED claim is cited. Owner answers (Q1–Q12) and delegated choices (D1–D9) are kept apart, and each delegated choice shows the options weighed. No KICKOFF §3 decision is contradicted or re-decided.
Other checks passed: page order against page count and blank pages (AC1/AC2/AC25 against feature-08 AC15), the wrap-cover order for Urdu, and the extras numbers against feature-04 AC8 apart from finding 3.
Not verified: the card's claim that `git diff --stat` shows only the feature file and the card. This review has no Bash, so SPEC.md, TRACEABILITY.md and INDEX.md being untouched is unchecked.
````

- Round 2:

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | specs/features/feature-05-book-types.md:43-45 (preamble), :88-90 (AC12), :105-107 (AC15), :128-129 (AC21) against :162-164 (AC30) | This is new with the round-1 fix. AC30/D3 now let a user's edit, saved past its warning, make a case run over two pages and a picture-book page continue onto the next page. But the preamble says every criterion holds for every version, the user's edits included. That covers AC12 (a case "fills exactly one page"), AC15 (every content page holds one large picture) and AC21 (every required place is filled). The file does not say whether the continuation page counts as a content page that needs a picture. A free text edit cannot make an AI image, and T caps the count. This is close to m6 ("content page" is not defined), but the fix created this new kind of page. | Take a picture-book version that was saved anyway with an overflowing page. A test written from AC21 or AC15 fails its continuation page, which has no picture. A test written from AC30 passes it. The test-writer has to ask which one holds. This is Medium, not High: AC30 is the specific exception, and R28 / feature-07 AC13 already let a user save past any free-check failure. |
| 2 | Medium | specs/features/feature-05-book-types.md:243-245 (A5); board/review/p2-06-feature-05-book-types.md:135-137 (handoff Q11) | The fix added an upper bound to A5: T ≤ required + optional places. Case books and picture books have no optional places (AC12, AC15, AC21). So for them T must equal the required count. That count changes with N and with the number of cases, and it comes out the same in every tier. A5's way of reaching T ("written with enough sections and steps") does not work for these two types. The handoff to p2-15 and Phase 4 passes on only the lower bound ("at least the required places"). This is not covered by m3, which is about cost. | Phase 4 sets one count per tier, say Premium T = 60. A 50-page case book has about 46 required places and no optional ones. A test from feature-06 AC7 expects 60 images, but AC22 stops at 46. Nothing given to p2-15 or Phase 4 warns of this. |
| 3 | Low | board/review/p2-06-feature-05-book-types.md:48 (What changed, AC1) | The card's record still gives the file as 274 lines. After the fixes it is 281. | Wording only. The record no longer matches the file. |
| 4 | Low | specs/features/feature-05-book-types.md:219-221, :227, :279 | The new D3 was chosen in the round-1 fix, on 2026-12-23. It still carries the label "owner-delegated 2026-12-22: recommended option". The paragraph above it does say the owner repeated the delegation on 2026-12-23. | Someone dating this decision for the Phase 2 sign-off gets the wrong day. |

Notes: I graded only the pinned copy: the card, feature-05 in full (281 lines, INDEX first, no TBD or placeholder), SPEC F2–F7, F10, N1/N3/N5, C3/C5/C6, the glossary, TRACEABILITY R2–R49 as cited, KICKOFF §3 and §6, the verification-book-design verdicts, feature-04 AC7–AC9, AC14, AC18–AC20, feature-06 AC6–AC9 and O9, feature-07 AC7, AC9, AC10–AC13, AC21, feature-08 AC15, AC18, AC19, feature-12 AC14, AC17, and m3.
Round-1 finding 1 is fixed in the file. AC30 (:160-164) is now a warning the user may save past, which matches feature-07 AC13, R28 and SPEC F7. AC29 still refuses a save outside N to N+2. A4 (:240-242), the State table (:175), the AC30 trace (:279) and the D3 rows (card :150-156, file :227) are updated. D3 still lists the options weighed and no longer re-decides R28.
Round-1 finding 2 is fixed in the file. Terms (:38) make T the book's total. AC22 (:130-133) fills required places first, then optional ones until the book holds T. The example of 6 required, 8 optional and T = 10 now gives 10, which matches feature-06 AC7 and AC8.
Coverage: every F5 trigger, step, success state and failure mode maps to a criterion. Every criterion is Given/when/then, AC28–AC31 are error paths, and every criterion has a trace. Owner answers Q1–Q12 and delegated choices D1–D9 are kept apart, and assumptions A1–A7 are listed on their own. I found no implementation choice and no re-decided KICKOFF §3 or SPEC decision. Every research claim cited is CONFIRMED, or PARTIAL in its safe form.
The fix step added nothing at Critical or High. Findings 1 and 2 above are side effects of the two fixes, rated Medium.
Not verified: that SPEC.md, TRACEABILITY.md and INDEX.md are untouched, since this review has no Bash for git diff. Of the follow-up cards m1–m7, I read only m3 in full.
````


## Handoff log

- 2026-12-22 s-Prashants-MacBook-Pro-fad310b9: filed by `p2-01-spec` (AC5).
- 2026-12-22 s-Prashants-MacBook-Pro-fad310b9: load list and AC4 changed by `p2-14` (round 1 finding 13 of `p2-01`).
- 2026-12-22 s-Prashants-MacBook-Pro-68a4addf: claimed.
- 2026-12-23 s-Prashants-MacBook-Pro-68a4addf: wrote `feature-05-book-types.md` after 12 owner questions in 3
  `AskUserQuestion` calls (2026-12-22); a fourth call was stopped, and the owner then told the coordinating
  session to go ahead with the recommended approach, so D1–D9 are delegated.

  **Owner answers for p2-15** (Q1–Q12 owner 2026-12-22; each in the feature file's Open questions). What each
  changes outside this file:
  - Q1–Q4 — The four section templates (course: opener page, numbered sections, Tip / Key point boxes, summary;
    case book: one page per case, seven parts; how-to: achieve, need, steps, mistakes, check; picture book: one
    picture and 1–3 sentences per page, titled parts). → SPEC F5 steps, glossary "Book type".
  - Q5 — Case books on non-medical topics use the same seven slots with neutral names. → SPEC F5, KICKOFF §3's
    medical seven parts generalised (record in HANDOFF decisions).
  - Q6 — Picture-book extras come once, at the end ("Let's talk and play"). → SPEC F2 step 2 ("after each
    chapter" is not so for picture books), R2.
  - Q7 — Extras order tips, worksheet, MCQs, QnA, checklist; all answers in one answer key at the back. → SPEC F5
    steps, R33.
  - Q8 — Every book has a title page and a copyright page. → SPEC F5 steps (the parts list), KICKOFF §6 list.
  - Q9 — The disclaimer page is its own page after the copyright page. → SPEC F5 steps, C6.
  - Q10 — Chapters start on the next page; no blank page is ever added. → N3 / F5.
  - Q11 — Required image places (cover, course chapter opener, case photo, picture-book page) in every tier;
    optional ones up to the tier's count, no gap. → R6, F6, Left to Phase 4 ("image counts per tier" must be at
    least the required places, A5).
  - Q12 — One fixed theme per type. → N5, glossary ("Theme").

  **Owner answers for p2-15, continued: delegated** (recorded as "owner-delegated 2026-12-22: recommended
  option"; the owner reviews them at the Phase 2 sign-off):
  - D1 (delegated) — Back cover. Weighed: (a, recommended) title, a 3–4 paragraph description written with the
    book, author, barcode area clear; (b) also an author bio from a new F2 field; (c) title and author only.
    Chose (a): matches the covers seen (`book-design` C5.7) with no new field. → SPEC F5 steps. **Gap:**
    feature-07 AC7 does not let the user edit the description (nor does KICKOFF §3's editable list); `p2-15`
    should ask the owner whether it is editable.
  - D2 (delegated) — Case grouping. Weighed: (a, recommended) chapters by category, title bar on the first case
    page, extras after each chapter; (b) one A to Z run, extras once at the end. Chose (a): keeps "extras after
    each chapter" (F2) for every text type. → SPEC F5.
  - D3 (delegated; corrected in round 1) — First recorded as "an edit that overflows a fixed-size place cannot be
    saved". That re-decided R28 (owner 2026-12-22: after a user's own edit, only the page count blocks a save;
    other failures are warnings), which SPEC settles, so it is withdrawn (round 1 finding 1). Now: how an overflow
    saved past its warning is laid out. Weighed: (a, recommended) the place grows, a taller box or the case or
    picture-book page continuing onto the next page, type unchanged and nothing cut; (b) text set smaller to fit;
    (c) overflowing text cut from the files. Chose (a): (b) breaks N5's type sizes, (c) loses the user's words
    (feature-07 AC10). → SPEC F7 failure modes (where the warning's text goes); no change to R28.
  - D4 (delegated) — Extras per chapter. Weighed: (a, recommended) fixed 3 tips, 1 worksheet, 5 MCQs, 3 QnA,
    4 checklist statements; (b) scaled to chapter length; (c) set by tier. Chose (a): one number per extra is what
    feature-04 AC8 can check, and the page use is predictable. → SPEC F2 step 2, R2.
  - D5 (delegated) — Page size per type. Weighed: (a, recommended) A4 course and case book, 6×9 in how-to,
    8.5×8.5 in picture book; (b) A4 for all; (c) letter size. Chose (a): the sizes the research names per kind
    of book (`book-design` C4.2, C6.1). IngramSpark's support for A4 and 8.5×8.5 is `UNVERIFIED` (A6). → SPEC
    F5, a new R-id; Phase 4 check.
  - D6 (delegated) — Which case headings a book gets. Weighed: (a, recommended) the order-time topic check
    records medical or not, kept for every version; (b) the AI judge's finding; (c) a field on the order form.
    Chose (a): settled before writing and stable across versions, no new field. → SPEC glossary "Topic check"
    and F2 (it must record "medical" on its own for case books).
  - D7 (delegated) — Captions. Weighed: (a, recommended) section and step images only; (b) every image; (c) none.
    Chose (a): images that explain need a caption; covers, openers, case photos and picture pages do not. → SPEC
    F6.
  - D8 (delegated) — Copyright page. Weighed: (a, recommended) ©, year, author as holder, title, nothing of the
    app; (b) also "made with" the app. Chose (a): R21, the user owns and sells the book. → SPEC F5.
  - D9 (delegated) — Case book contents page. Weighed: (a, recommended) chapters and every case; (b) chapters
    only. Chose (a): a reference book is looked up by case. → SPEC F5.
- 2026-12-23 s-Prashants-MacBook-Pro-68a4addf: released to review/ (round 1). AC1: F5 trigger, steps, success, failures and R3/R6/R18/R46/N3/N5 in AC1-AC31, templates in B-E; AC2: all GWT, error paths AC28-AC31; AC3: traceability row per AC, Q1-Q12 owner 2026-12-22, D1-D9 delegated, no TBD; AC4: no implementation, SPEC untouched, gaps recorded for p2-15
- 2026-12-23 s-Prashants-MacBook-Pro-68a4addf: released to in-progress/. round 1 FAIL: fixing findings 1-2 (High)
- 2026-12-23 s-Prashants-MacBook-Pro-68a4addf: round 1 FAIL (2 High); back to in-progress; findings 1–2 fixed; 3–9 filed as `.m1`–`.m7`.
- 2026-12-23 s-Prashants-MacBook-Pro-68a4addf: released to review/ (round 2). round-1 Highs fixed: AC30 a warning per R28 and feature-07 AC13 (D3 re-scoped); AC22 and A5 make the tier count the book total (feature-06 AC7)
- 2026-12-23 s-Prashants-MacBook-Pro-68a4addf: round 2 PASS; its findings 1–4 (2 Medium, 2 Low) filed as `.m8`–`.m11`.
- 2026-12-23 s-Prashants-MacBook-Pro-68a4addf: released to done/. round 2 PASS
