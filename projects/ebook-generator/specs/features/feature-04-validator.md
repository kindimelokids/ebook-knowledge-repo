---
id: feature-04-validator
title: Validate every generated, rewritten and fixed version of a book
flow: F4
priority: must
status: draft
spec: ../SPEC.md
created: 2026-12-22
---

# feature-04 — Validate every generated, rewritten and fixed version of a book

## INDEX
1. [User story](#user-story)
2. [Acceptance criteria](#acceptance-criteria) — the contract; read first
3. [Assumptions](#assumptions) — points with one real answer, stated here, not the owner's
4. [States and edge cases](#states-and-edge-cases)
5. [Data in / data out](#data-in--data-out)
6. [Out of scope](#out-of-scope)
7. [Open questions](#open-questions) — answered by the owner (Q1–Q4) or by delegation (D1–D5 2026-12-22, D6–D10 2026-12-29, D11–D13 2026-12-30)
8. [Traceability](#traceability)
9. [Book-wide checks](feature-04-validator-book-wide.md) — §H, AC31 to AC38 and D14 to D18, in a file of its own: overlap, contradictions, promises, the solver, repetition; and [curriculum and region checks](feature-04-validator-curriculum.md) — §I, AC39 to AC46, D19 to D24: syllabus coverage, the region's values, the conventions' values (AC46)

## User story

As a user who ordered, rewrote or had a book fixed, I want every version the AI makes to be checked before I get
it, so that I receive a book that is complete, correct, readable at my reader level, the right length, and
carries a disclaimer page when its content needs one.

## Acceptance criteria

Terms are SPEC's glossary: *free checks*, *AI judge*, *attempt*, *version*, *reader level*, *topic check*. A
*part* is a chapter, or one of its extras (MCQs, QnA, tips, worksheet, "how much did you learn" checklist), an
image, the contents page, the cover text, or the disclaimer page. A *kind* is medical, legal or financial.

### A. When the validator runs

- **AC1** — Given an accepted order, when an attempt has written the book, then the free checks and then the AI
  judge run on it (the AI judge on previewed parts as AC7 says) before any file is delivered; no version made for an order
  reaches the library unchecked.
- **AC2** — Given a "rewrite with AI" of one part, when the rewritten version is made, then the free checks run on
  the whole version and the AI judge runs on the rewritten part, judging its repetition against the rest of the
  book; only the rewritten part may be regenerated. A check that fails only on a part that was not rewritten
  does not fail the attempt: it is shown to the user as a warning, as after their own edit (AC4). The page count
  (AC13), every failure in the rewritten part, and a character that cannot be shown (AC15) on any page decide the
  result, as in AC18 to AC20; an AC14 difference on a page not rewritten is a warning (D1, D4).
- **AC3** — Given a fix (F10), when the fixed version is made, then it is validated as in AC2, with the parts the
  fix may change (feature-10 AC11, AC12) in the place of the rewritten part, whether the whole book or one chapter
  was fixed: text the user edited that the request does not name is never judged or regenerated, and a template
  difference on a page the fix did not touch is a warning (owner 2026-12-23, [SIGN-OFF.md](../SIGN-OFF.md) X5, X11).
  In a whole-book fix the previewed parts are parts it may change (D5).
- **AC4** — Given a user's own edit, when the user saves it, then only the free checks run: no AI judge and no
  regeneration. A page count outside N to N+2, or a character the book's language cannot show (feature-12 AC23 and
  its owner answer 2), prevents the save; any other failed check is shown as a warning and the user may save anyway (F7).
- **AC5** — Given a paid "check with AI" on a version, when it runs, then the AI judge's findings for that version
  are reported to the user, and no part is regenerated, no version is made and no disclaimer page is added.
- **AC6** — Given a free preview (contents page and chapter 1), when it has been written, then it passes the free
  checks that apply to those parts and the AI judge before the user sees it, each part regenerated up to 2 times.
  A preview that still fails is not shown, the user is told it could not be made, and it does not count toward
  the 3 free previews a month.
- **AC7** — Given the version made for a paid order whose contents and chapter 1 were previewed, in any of its
  attempts, when it is validated, then those parts are not regenerated to meet another part's check: a repetition between them and a later chapter is fixed by regenerating the later chapter.
  The AI judge does not judge them again: its preview results stand and are recorded with the book (D3). Every
  free check (AC8 to AC15) runs on the whole paid version, the previewed parts and their pages included, as on any
  version. A check over the whole book (page count, repetition) is met by changing other parts; a failure on a
  previewed part's own content or pages regenerates that part like any part (R49), and the ready notice tells the
  user which part changed and why (feature-02 AC23, feature-03 AC10; owner 2026-12-23, SIGN-OFF.md X9).
  Every later version of the book (a rewrite with AI, a fix, the user's own edit) treats those parts like any
  other part: AC2, AC3 and AC4 govern them, not this criterion (D5).

### B. Free checks — each fails the version when its condition is not met

- **AC8** — Given a version, when the counts are checked, then every chapter in the contents page is in the book,
  and every chapter has each extra the order asked for, in the number its type's template sets (feature-05); in a
  children's picture book the extras come once, at the end of the book, and are counted there (feature-05 Q6, X8).
  The "how much did you learn" checklist is not required in a children's picture book.
- **AC9** — Given a version, when the sections are checked, then it has the front cover, back cover, contents
  page and chapters in its type's order, and the sections its type's template requires (feature-05).
- **AC9a** — Given a version, when its pictures are checked, then every image place its type's template fills
  holds a picture that was made (or uploaded); a place whose picture is missing or could not be made fails that
  place. How many places a book has is feature-05's and feature-03 D7's, never checked here as a count (F6, R6).
- **AC10** — Given a version with MCQs or QnA, when they are checked, then every MCQ has exactly one answer marked
  correct and that answer is one of its options (D6), and every QnA question has a model answer that is not empty.
- **AC11** — Given a chapter, its reader level (the one chosen, else its type's default) and the book's language,
  when readability is checked, then its sentence length and word length are within that pair's limits, set in
  Phase 4 (R43), measured as D8. A pair with no limits (AC30) is recorded as not checked here, not as passed or failed.
- **AC12** — Given a version that must carry a disclaimer page (AC23 to AC26), when it is checked, then the page is
  present and carries the admin's wording for each kind AC26 names, as in force when the book was ordered. A later
  change of a wording applies to books ordered after it, never to a later version (rewrite, fix or the user's own
  edit) of a book ordered before it (D2). A missing page or a wording that differs fails.
- **AC13** — Given a version of N ordered pages, when its pages are counted, then the screen PDF, the print interior
  PDF and a fixed-layout EPUB each have N to N+2 pages, the disclaimer page included; a reflowing EPUB has the PDF's content (N3).
- **AC14** — Given a version's files, when each page is compared with its type's template, then no page of the
  PDFs or a fixed-layout EPUB differs in fonts, colours or spacing; in a reflowing EPUB no text style's font
  differs, body text is at the reading app's default size and line height, and no font colour or background is
  imposed on body text (N5). A difference is not regenerated: the attempt fails (D10).
- **AC15** — Given a page in any of the nine languages, when it is checked, then every character shows; a missing
  or broken character fails the part on that page (F12). In a rewrite or a one-chapter fix a part that was not
  rewritten or fixed is not regenerated for it, as feature-12 AC21 would: the attempt fails (AC2, D4); a previewed
  part of an order's version is regenerated like any part (AC7, X9).

### C. AI judge

- **AC16** — Given a generated or AI-rewritten chapter with its extras, in any of the nine languages, when the AI
  judge runs, then it scores the chapter from 1 to 5 on simplicity at the reader level, repetition and fit to the
  topic, and lists every *error* it finds in the chapter and its extras (D12). An entry gives its place (the section,
  by its heading, or the extra and its item, such as "MCQ 3"), the statement as written, its kind, what is wrong, and
  the correct statement; the statement and its correction are in the book's language. The kinds are: a factual error
  (a statement that is false, or false in a case the chapter itself covers, such as a focus defined only as where
  reflected rays meet, which a convex mirror's never do; or a reason that does not lead to what it is said to show);
  a formula error; a unit error; a sign error; and a question error (AC16a). The chapter passes only with 4 or more on
  each of the three scores and no entry: one entry fails it, whatever its scores. An entry with a field missing or
  empty (§I's three *syllabus* placeholder strings aside, D23), or a kind not one of the five (seven with §I's *syllabus* and *region*, AC42), makes the judge's answer invalid, and no valid answer is AC21's case.
- **AC16a** — Given a chapter's MCQs, QnA questions and worksheet tasks, when the AI judge runs, then it reads each as
  a student at the reader level would and answers it. A question that reads two ways with different answers ("two 6
  ohm and 3 ohm resistors in parallel"), lacks a value or condition it needs, or (an MCQ) has no correct option or
  several, is a question error, its correct statement the question reworded to have one answer. A wrong marked MCQ
  answer or QnA model answer is an entry of its own kind (factual, formula, unit or sign) at that item.
- **AC16b** — Given a part the AI judge judges, when it runs, then the record names the judge's and the writer's model
  (a *model* is the model id its provider reports serving; the *writer* is the model that wrote or last rewrote the
  part). A paying tier takes new orders only while its judge is a different model from its writer and has passed
  AC16c (D11); a judge made by the writer's company is allowed and marked *same company*. A local or test book on one
  model (ADR 0004 Decision 1) is marked *same model*. If a settings change breaks either condition for an open tier,
  it takes no new orders until both hold again; orders already taken are judged as set, and marked.
- **AC16c** — Given a tier's judge model and, per language the tier is sold in, a labelled sample of at least 10 known
  errors of each of the five kinds (and of §I's two, AC42), each planted alone in a chapter a person has checked (I2's three statements and
  I12's question among them, translated for other languages; `prototypes/book-quality-review/README.md`), and at least
  20 checked chapters with none, when the judge judges the sample before the tier opens and after any change of its
  judge model, then it lists an entry at the place of at least 90% of the known errors and of every I2 and I12 item,
  and at least 90% of the clean chapters get no entry (D13). Measured in ADR 0004's release-bar run, as
  `p4-adr-judge-different-model`'s ADR extends it, and again in Phase 7, as N7's sample is.
- **AC17** — Given a version, when the AI judge checks it, then it records whether the content is medical, legal or
  financial: each kind it finds, or none.

### D. Regeneration and attempts

- **AC18** — Given a part that fails a free check or the AI judge (except as AC2, AC3 and AC7 say), when the attempt
  continues, then that part is regenerated, up to 2 times within the attempt, without asking the user, and the checks
  run again on the version as changed. The pass is recorded only for content that passed every check as it is
  delivered. A chapter the AI judge failed is regenerated with the judge's entries (each place, statement as written,
  what is wrong and correct statement) and each score under 4, as what to fix; the judge then judges it afresh (D12).
- **AC19** — Given a version outside N to N+2 pages, when it is validated, then parts are lengthened or shortened
  (never the previewed parts of an order's version, AC7; only the rewritten part of a rewrite, AC2; only the fixed
  chapter of a one-chapter fix, AC3); each change is one of that part's 2 regenerations (F5).
- **AC20** — *Error path:* Given a part that still fails after its 2 regenerations, when the attempt ends, then
  the attempt fails, and the next of the 3 more attempts (R32, R38, R39) starts while one is left: 4 attempts in
  all. When the 4th attempt fails, the order follows F3's failure path, the rewrite F7's, the fix F10's.
- **AC21** — *Error path:* Given the free checks or the AI judge cannot run or cannot finish, when an attempt reaches
  validation, then the attempt counts as one that cannot finish, as in AC20; no version is delivered without its checks.
- **AC22** — *Error path:* Given a version that fails AC20 for the last time, when it ends, then the version is
  not added to the library, and the record shows which check each failing part failed.

### E. Disclaimer page

- **AC23** — Given a ticked book, when it is validated, then it carries the disclaimer page (N7).
- **AC24** — Given an unticked book the user did not confirm as not sensitive, when the AI judge finds a kind in
  it, then the disclaimer page is added before delivery within the N to N+2 pages, without asking the user, and
  the notice that the book is ready (R17) and the version both tell the user it was added and why.
- **AC25** — Given an unticked book the user confirmed at order time is not medical, legal or financial, when the
  AI judge finds a kind in it, then it is delivered without a disclaimer page, and the finding is recorded with the
  version and listed for the admin (F11).
- **AC26** — Given a version that carries the disclaimer page, when its wording is set, then the page carries the
  admin's wording for each kind the order's topic check or the AI judge found (which judging counts: D7); a ticked book in which neither
  found a kind carries all three wordings.
- **AC27** — Given a version with a disclaimer page, when any later version of the book is made, then that has the page too.

### F. Success and record

- **AC28** — Given a version that passes, when it is delivered, then the pass is recorded with the version: each
  check's result, the AI judge's three scores per chapter, the regenerations used with the judge's entries that caused
  each, the judge's and writer's models (AC16b), and any kind found; the user sees on the version, in the library and
  on the progress page, that it passed the validator.
- **AC29** — Given an admin viewing a book (F11), when they open a version, then they see its validation record.

### G. Readability limits (Phase 4, before launch)

- **AC30** — Given the calibration of R43 for a reader-level and language pair, when chapters are written and
  scored, then at most 20 at-level chapters and at most 20 harder chapters are written for the pair, and the
  record shows, per pair, how many of each were written and how many scored as hoped (4+ at level, 2 or less
  harder). A pair that reaches 20 of either kind without 5 gets no free readability check (AC11); the AI judge
  alone checks its readability (N6). The limits are derived as D9.

### H. Book-wide checks: AC31 to AC38, in [feature-04-validator-book-wide.md](feature-04-validator-book-wide.md); I. Curriculum and region: AC39 to AC46, D19 to D24, in [feature-04-validator-curriculum.md](feature-04-validator-curriculum.md)

## Assumptions

Points with one real answer, stated by this file's author; not owner answers.

| # | Assumption | Rests on |
|---|---|---|
| A1 | "Counts as one of the 3 retries" (R49) means the failed attempt is followed by one of R32's "up to 3 more": 4 attempts in all, each with up to 2 regenerations per part (AC20) | R32, R38, R39, R49; SPEC glossary "Attempt" |
| A2 | Regenerations are counted per part, not per version | R49 "a failing part" |
| A3 | A validator that cannot run is an attempt that cannot finish (AC21) | F3 step 3 and failure modes |
| A4 | A rewrite may regenerate only its own part; the AI judge checks the rewritten part, its repetition against the rest included (AC2) | R47; F7 |
| A5, A9 | Withdrawn: each was a choice, now D2 (A5, round 1 finding 2) and D4 (A9, `p2-05-…f1` round 1 finding 1) | — |
| A6 | A disclaimer page stays in every later version (AC27) | SPEC roles: a user cannot remove a disclaimer page |
| A7 | Extras are judged with their chapter (AC16) | N6 scores "each chapter" |
| A8 | Withdrawn 2026-12-23 by `p2-20`: it said a failure on a previewed part fails the attempt; the owner settled that such a part is regenerated (SIGN-OFF.md X9, AC7). "Paid book" here means the version made for the order only (D5) |

## States and edge cases

| State | What the user sees | Notes |
|---|---|---|
| empty | Nothing: the validator has no screen of its own | A version not yet written is not validated |
| loading | The progress page's validation stage (F3) | 5 minutes for a preview, a rewrite or a check with AI; 30 for an order or a fix (N2) |
| partial / in progress | The same stage while parts are regenerated | Never waits for the user (N4) |
| error (recoverable) | Nothing new: a failed attempt is followed by the next (AC20) | Up to 4 attempts |
| error (fatal) | F3's, F7's or F10's failure messages | AC20, AC22 |
| success | The version shows it passed; a disclaimer page added is explained | AC24, AC28 |
| ticked, nothing found | The page with all three wordings | AC26 |
| confirmed not, judge finds a kind | The book as written, no page | Admin sees the finding (AC25) |
| pair with no readability limits | Nothing different | Free readability check skipped; AI judge only (AC30) |

## Data in / data out

**In:** a version's content and files; the order's book type, reader level (or the type's default), language,
N pages ordered, extras ordered, tick, topic check result and the user's recorded confirmation; the admin's
disclaimer wordings; the readability limits for the pair (Phase 4).
**Out:** pass or fail per check and per part; the AI judge's three scores and its entries per chapter, and the
judge's and writer's models; the regenerations used; the kinds found; whether a disclaimer page was added and why.
**Persisted:** the validation record, with the version it belongs to, for as long as the version exists (C2);
a confirmed-not finding, listed for the admin.

## Out of scope

- The four templates, their sections and the numbers of extras per chapter → feature-05.
- What a new attempt regenerates beyond the failing parts, progress messages, delay and refund → feature-03.
- The editor, its warnings and the paid actions' credits → feature-07. Fix windows → feature-10. The order-time
  topic check and the tick → feature-02. The admin view → feature-11. How the pass looks → Phase 3 design.
- The readability limits as numbers and their measure, and the disclaimer wordings (R13) → Phase 4 and the owner.

## Open questions

| # | Question | Blocks | Asked of Amit on | Answer |
|---|---|---|---|---|
| Q1 | Pass mark for accuracy, repetition and topic fit | AC16 | 2026-12-22 | 4 or more out of 5 each, per chapter, as simplicity. Narrowed by D12 (2026-12-30): accuracy is no longer a score but the judge's list of errors, and one error fails the chapter |
| Q2 | Is the free preview validated, and may the paid book regenerate it? | AC6, AC7 | 2026-12-22 | Validated before it is shown; never regenerated in the paid book (D5: the version made for the order only, in all its attempts); a failed preview is not shown and not counted. Narrowed by the owner on 2026-12-23 (SIGN-OFF.md X9): a previewed part that fails its own check is regenerated |
| Q3 | Which wording(s) a disclaimer page carries | AC12, AC26 | 2026-12-22 | Each kind the topic check or AI judge found; a ticked book with none found carries all three |
| Q4 | A stop and a record for R43's "written until 5 do" (card AC6) | AC30 | 2026-12-22 | At most 20 per kind per pair; rates recorded; a pair at 20 without 5 has no free readability check, AI judge only |

**Kept by the owner, 2026-12-23:** at the Phase 2 sign-off the owner kept every answer then marked "owner-delegated"
below (D1–D5) as their own ([SIGN-OFF.md](../SIGN-OFF.md) §1). By delegation: D1–D5 after round 1 (the owner's
go-ahead of 2026-12-22 for each recommended option); D6–D10 by `p5-03-plan-f04-validator` (2026-12-29) and D11–D13
by `p2-q1-judge-lists-every-error` (2026-12-30, from `prototypes/book-quality-review/README.md` I2, I12), under the
owner's standing instruction (HANDOFF §Decisions 2026-12-28), options weighed, for the owner's next bulk review.

| # | Question | Blocks | Decided | Answer |
|---|---|---|---|---|
| D1 | In a rewrite or a one-chapter fix, what does a failing part that was not rewritten do? | AC2, AC3 | owner 2026-12-23 (delegated 2026-12-22, kept) | It is a warning, as after the user's own edit; it does not fail the attempt. Narrowed by D4: the page count and a character that cannot be shown, on any page, still decide the result. Narrowed by the owner on 2026-12-23 (SIGN-OFF.md X5, X11): every fix, whole book or one chapter, is validated as AC2 with the parts it may change in the rewritten part's place (AC3) |
| D2 | Which disclaimer wording does a later version of an older book carry? | AC12 | owner 2026-12-23 (delegated 2026-12-22, kept) | The wording in force when the book was ordered; an admin's change applies only to books ordered after it |
| D3 | Are previewed parts judged again in the paid book (D5: the version made for the order only)? | AC1, AC7 | owner 2026-12-23 (delegated 2026-12-22, kept) | No: the AI judge's preview results stand; book-wide checks are met in other parts. Scope narrowed to the AI judge by `p2-05-…f1`; a previewed part failing its own check is regenerated (owner 2026-12-23, SIGN-OFF.md X9) |
| D4 | In a rewrite or a one-chapter fix, does a page or file check (AC13 to AC15) failing on a page not rewritten decide the result? | AC2, AC3 | owner 2026-12-23 (delegated 2026-12-22, kept) | The page count (AC13) and a character that cannot be shown (AC15) decide it, on any page; an AC14 difference from the template on a page not rewritten is a warning, as D1. Narrowed by the owner on 2026-12-23 (SIGN-OFF.md X5, X11): this holds for every fix through AC3, the parts it may change in the rewritten part's place |
| D5 | Which rule governs a previewed part in a later version of the book (a rewrite, a fix, the user's edit)? | AC7, AC2, AC3, AC4 | owner 2026-12-23 (delegated 2026-12-22, kept) | AC7 governs only the version made for the order, in all its attempts; in every later version a previewed part is like any other part (AC2 to AC4), so in a rewrite or one-chapter fix it is a part not rewritten (D1, D4), and a whole-book fix (AC3, as AC1) may regenerate it. Since X5, X11 (owner 2026-12-23) AC3 validates a whole-book fix as AC2, not AC1, with the previewed parts among the parts it may change |
| D6 | How many options of an MCQ may be correct? (known-issues-f04 m1) | AC10 | owner-delegated 2026-12-28: recommended option (`p5-03`) | Exactly one. Weighed: (a) one — **recommended**: book schema 1.1's `Mcq.answer` is one index, the themes print one answer in the key, F5's answer key lists one; (b) one or more — a schema change (major, `book-schema.md` §Versioning) and a new key layout for one format |
| D7 | Which run of the AI judge sets the disclaimer page's kinds? (known-issues-f04 m2) | AC24, AC26 | owner-delegated 2026-12-28: recommended option (`p5-03`) | The judging of the content as delivered: for each chapter its latest judging in the attempt; a kind found only in a chapter later regenerated away adds nothing. In a later version (a rewrite, a fix) a kind found in the part judged is added to the page the book already has; kinds only grow (AC27; module map rule 6). Weighed: (a) as delivered — **recommended**: the page matches the book the user gets; (b) every run of the attempt — a page for words no longer in the book; (c) only the first run — misses a kind a regeneration brings in |
| D8 | How are a chapter's sentence and word length measured for AC11? | AC11 | owner-delegated 2026-12-28: recommended option (`p5-03`) | Over the chapter's running text (intro, section paragraphs, callouts, summary, tips, QnA model answers; not headings, MCQ options, worksheet labels or checklist lines): mean words per sentence and mean letters per word, letters counted as user-perceived characters (grapheme clusters), so a Devanagari vowel sign or virama is not a letter of its own; sentences end at `.` `?` `!` and, in Hindi, `।` `॥`. The pair's limits are a maximum of each. Weighed: (a) means over running text — **recommended**: two numbers per pair, stable on short chapters; (b) the longest sentence — one quotation fails a chapter; (c) a readability formula (Flesch and the like) — none is set for Hindi |
| D9 | How are a pair's limits derived from AC30's chapters? | AC11, AC30 | owner-delegated 2026-12-28: recommended option (`p5-03`) | Each limit is the 90th percentile of the at-level chapters that scored 4 or more, so 90% of them pass; the pair keeps the limits only if 90% of the harder chapters that scored 2 or less exceed at least one of them, else it has no limits (not checked, AC11) and the record says why. Weighed: (a) percentile, then test — **recommended**: SPEC's two 90% targets, checked in that order; (b) the limit that best separates the two sets — may pass fewer than 90% at level; (c) hand-set — not from the measured chapters R43 asks for |
| D10 | What does a page that differs from its template (AC14) do in an attempt? | AC14, AC18 | owner-delegated 2026-12-28: recommended option (`p5-03`) | It is not regenerated: fonts, colours and spacing come from the template (C3), so new words cannot change them; the attempt fails (AC20) and the record names the page. Weighed: (a) fail the attempt — **recommended**: the next attempt renders again; (b) regenerate the part on the page — spends 2 regenerations on a fault no text causes; (c) a warning — breaks N5's 0 pages |
| D11 | Which model judges? | AC16b, AC16c, AC28 | owner-delegated 2026-12-30: recommended option (chosen by the coordinator after `p2-q1` round 1) | For a paying tier, a different model from the writer's, by model id, which may come from the same company (ADR 0004 Decision 6's rule), marked *same company* when it does, and which has passed AC16c; another company's model is preferred once a second key exists. A live tier whose judge and writer become one model takes no new orders until they differ. `p4-adr-judge-different-model` records and extends Decision 6 (ADR 0004 stays accepted); `p4-measure-quality-check-cost` measures the cost. Weighed: (c) a different model, same company allowed — **recommended**: the owner's "DeepSeek for now" with no other budget keeps a paid launch possible on one key, and AC16c's recall bar is what catches a judge with shared blind spots; (a) another company's model — fewest shared blind spots (KICKOFF §3 "independent LLM judge"; ADR 0004 B5: the same-model judge passed 97–98%), but no paying tier could open before a second company's key; (b) the writer's model with a stricter prompt — not independent, the judge that passed I2 |
| D12 | What fails a chapter? | AC16, AC16a, AC18 | owner-delegated 2026-12-30: recommended option (`p2-q1`) | Any factual, formula, unit or sign error, or any question error (AC16a: a question that reads two ways, lacks a value or condition it needs, or, an MCQ, has no correct option or several), each listed with its place and correct statement; one fails the chapter, and the list is the regeneration's feedback (AC18). Simplicity, repetition and topic fit stay scores. Weighed: (a) those five kinds — **recommended**: catches I2's loose statements and I12's garbled question; (b) factual errors only — I12 passes, and a wrong unit or sign may be argued as not factual |
| D13 | How well must the judge catch errors? (`p2-q1` round 1, High 1) | AC16b, AC16c | owner-delegated 2026-12-30: recommended option (`p2-q1`) | AC16c: per language, ≥ 10 planted errors of each kind and ≥ 20 clean chapters; ≥ 90% of the errors listed at their place, every I2 and I12 item listed, ≥ 90% of clean chapters with no entry; run before a tier opens and on any judge change. Weighed: (a) 90% recall, the named items always, 90% clean — **recommended**: the release bar's own 90% figure, and N7's way of naming the cases that must never pass; (b) 100% recall — a model's judging varies run to run, so no tier would open; (c) count the I1–I12 caught on one book (`p4-measure-quality-check-cost` AC2) — one book, and it gates nothing, so a judge that never flags passes |

## Traceability

| AC | Source |
|---|---|
| AC1 | SPEC F3 step 3, F4 trigger, glossary "Free checks"; R10; KICKOFF §3 Content validator; owner-delegated 2026-12-22 (D3) |
| AC2 | SPEC F4 trigger, F7, N3, N5, F12; R28, R47; A4; owner-delegated 2026-12-22 (D1, D4) |
| AC3 | SPEC F10 steps; R12, R41; owner-delegated 2026-12-22 (D1, D4, D5); feature-10 O5, D1, AC11-AC13; owner 2026-12-23 (X5, X11) |
| AC4 | SPEC F4 trigger, F7; R28; feature-12 AC23 and its owner answer 2 (known-issues-f04 f1.m3) |
| AC5 | SPEC F7, glossary "Check with AI"; R29 |
| AC6 | owner 2026-12-22 (Q2); R15, R35, R45 |
| AC7 | owner 2026-12-22 (Q2); R45; SPEC glossary "Free checks", N5, F12; owner-delegated 2026-12-22 (D3, D5); owner 2026-12-23 (X9) |
| AC8 | SPEC F4 steps ("counts"); R2, R33, R46; KICKOFF §3 Content validator, §6 Form inputs; feature-05 Q6 (X8) |
| AC9 | SPEC F4 steps, F5; R3; KICKOFF §3 Book types, §6 Book contains |
| AC9a | SPEC F6 failure modes; R6; known-issues-f04 m3; feature-03 D7 (how many places) |
| AC10 | SPEC F4 steps; R33; KICKOFF §3 Content validator; owner-delegated 2026-12-28 (D6) |
| AC11 | SPEC F4 steps; R25, R31, R43; owner 2026-12-22 (Q4); owner-delegated 2026-12-28 (D8, D9) |
| AC12 | SPEC F4 steps, N7, C6, F11 success; R13; owner 2026-12-22 (Q3); owner-delegated 2026-12-22 (D2) |
| AC13 | SPEC N3; R18; KICKOFF §3 Page count; print interior PDF: feature-08 Q1 (known-issues-spec p2-20.m2) |
| AC14 | SPEC N5; `book-design` C7.2 (PARTIAL: KDP's font-colour rule is a "should"; N5 is stricter, which `verification-book-design` says rejects nothing KDP needs); owner-delegated 2026-12-28 (D10) |
| AC15 | SPEC F12 failure mode; R4; the exception to feature-12 AC21 (known-issues-f04 f1.m1) |
| AC16 | SPEC F4 steps, N6; R31; owner 2026-12-22 (Q1, narrowed by D12); A7; owner-delegated 2026-12-30 (D12); `prototypes/book-quality-review` I2 |
| AC16a | SPEC F4 steps; R33; owner-delegated 2026-12-30 (D12); `prototypes/book-quality-review` I12 |
| AC16b | KICKOFF §3 Content validator ("independent LLM judge"); ADR 0004 Decisions 1, 2 (model id), 3, 5, 6; owner-delegated 2026-12-30 (D11) |
| AC16c | SPEC N7 (a labelled sample, as the model); ADR 0004 §The release bar (90%); owner-delegated 2026-12-30 (D13); `prototypes/book-quality-review` I2, I12 |
| AC17 | SPEC F4 steps; R36 |
| AC18 | SPEC F4 steps; R49; N4; A2; owner-delegated 2026-12-30 (D12: the judge's entries are the feedback) |
| AC19 | SPEC F5 failure modes; R18, R49; KICKOFF §3 Page count; AC2, AC7; AC3 (known-issues-f04 f1.f1.m2) |
| AC20 | SPEC F3, F4, F7, F10 failure modes; R32, R38, R39, R49; A1 |
| AC21 | SPEC F3 failure modes; R32; A3 |
| AC22 | SPEC F3, F7, F10 failure modes; C2 |
| AC23 | SPEC N7, C6; R24 |
| AC24 | SPEC F4 failure modes, N7; R17, R36 |
| AC25 | SPEC F4 failure modes, F11; R36 |
| AC26 | owner 2026-12-22 (Q3); R13, R24, R36; SPEC "Left to Phase 4" (wordings drafted from common practice, `book-design` C5.5); owner-delegated 2026-12-28 (D7) |
| AC27 | SPEC Users and roles (cannot remove a disclaimer page); A6 |
| AC28 | SPEC F4 success; C2; owner-delegated 2026-12-30 (D11, D12) |
| AC29 | SPEC F11 (sees every book); R23 |
| AC30 | SPEC "Left to Phase 4" (readability limits); R43; owner 2026-12-22 (Q4); owner-delegated 2026-12-28 (D9) |
