---
id: feature-04-validator-curriculum
title: Check a curriculum book covers its syllabus and nothing outside it, and every book keeps to its region
flow: F4
priority: must
status: draft
spec: ../SPEC.md
parent: feature-04-validator.md
created: 2026-12-30
---

# feature-04, curriculum and region checks — Every syllabus topic, nothing outside it, the region's values

> Section I of [feature-04-validator.md](feature-04-validator.md), in a file of its own so that both stay within 300
> lines (`p2-q3-curriculum-and-region`, 2026-12-30). feature-04's terms, criteria and decisions hold here, and those
> of [feature-04-validator-book-wide.md](feature-04-validator-book-wide.md); its numbers continue: AC39 to AC46, D19 to
> D24. The order's side is [feature-02-order-curriculum.md](feature-02-order-curriculum.md); the outline's is feature-03
> AC21 and AC22. The evidence is `prototypes/book-quality-review/README.md` (I3 to I5).

## INDEX
1. [Acceptance criteria](#acceptance-criteria) — the contract; read first
2. [User story](#user-story)
3. [States and edge cases](#states-and-edge-cases)
4. [Data in / data out](#data-in--data-out)
5. [Out of scope](#out-of-scope)
6. [Open questions](#open-questions) — D19 to D24, owner-delegated 2026-12-30
7. [Traceability](#traceability)

## Acceptance criteria

Terms are feature-02-order-curriculum's (*curriculum*, *unit*, *syllabus list*, *topic*, *list id*, *required*,
*chosen topics*, *curriculum values*, *region*, *region sheet*; also in [GLOSSARY.md](../GLOSSARY.md)) and feature-03
AC21's (*section line*, *practice*). A passage *teaches* a concept when it defines, explains, derives or works an
example of it, or a question asks about it; one sentence that names a concept without explaining it ("generators are
studied in Class 12") does not. The *example list* is feature-02-order-curriculum's: CBSE Science (086), Class 10,
2026-27, Units III and IV, with Unit IV's motor, electromagnetic induction and electric generator as optional topics
("assessed only formatively") and the curriculum value "mains supply: AC 220 V, 50 Hz" from NCERT chapter 12, §12.4.
The *2025-26 list* is the same subject's list for 2025-26
(https://cbseacademic.nic.in/web_material/CurriculumMain26/Sec/Science_Sec_2025-26.pdf, read 2026-12-30), whose Unit IV
names no motor, induction or generator; an order may still use it with AC34's confirmation.

These rules hold for every check below:

- AC39 to AC41 run only on a book whose order has a curriculum; for any other book the record says "no curriculum".
  AC43 and AC46 run on every book. AC39 is a free check; AC40, AC41, AC43 and AC46 are asked of the AI judge inside
  calls it already makes (AC31's and AC16's), so they add no AI call and change no cap of AC38.
- They run where AC16 and AC31 run: on an order's version, on a free preview's parts (AC6), on the parts a rewrite
  with AI or a fix changes (AC2, AC3), where an entry on a part not changed is a warning, and in a paid check with AI
  (AC5), which reports them and fails nothing. Previewed parts keep their preview results in the order's version (AC7).
- A failure fails one named part, regenerated as AC18 says with the entries as what to fix; still failing after 2
  regenerations, the attempt fails (AC20). A check that cannot run is AC21's case. Book-wide AC37 holds for AC40, AC46.
- An entry has AC16's fields. Three placeholder strings are allowed, for the *syllabus* kind only, and leave the answer valid
  (D23): a missing topic's statement as written is "(not stated)" and what is wrong is "topic missing"; an off-syllabus
  section line's correct statement may be "(drop the section)". Any other empty field voids the answer (AC16, AC21).

- **AC39** — *Outline coverage, before writing.* Given the contents page of a curriculum book, with its section lines
  (feature-03 AC21), when the free checks run, then each required chosen topic that no section line names is a
  *missing topic*, and each list id a line names that is not a chosen topic, or a line that names no id and is not
  marked practice, is an *outside topic*; either fails the contents page, the entry naming the topic by its list name
  and unit and, for an outside one, the section. Must fail, on the example list: no line naming "Refraction; laws of
  refraction, refractive index" (one missing entry, I3); no line naming "Domestic electric circuits" (one, I3: earthing
  and wire colours); a line naming a Unit II topic when only Units III and IV were chosen (one outside entry). Must
  pass: every required topic named at least once, and the optional "Motor" named by no line.
- **AC40** — *Outline teaching, before writing.* Given the same contents page, when the AI judge makes AC31's call,
  then it also reads each section line against the topics it names, and lists as a *syllabus* entry (AC42) each line
  that would teach a concept outside the chosen topics or an excluded item; the entry names the section and the
  concept, and its correct statement is the line rewritten within its topics or "(drop the section)". Each fails the
  contents page, which is regenerated with the entries. Must fail, on the example list: "3.6 The lens maker's formula"
  under "Power of a lens"; "6.5 Kirchhoff's laws" under "Series combination of resistors"; "4.6 Why the sun looks red at
  sunrise" under scattering of light (an excluded item). Must fail, on the 2025-26 list (I4): "7.1 Electromagnetic
  induction", "7.2 The electric generator" and "7.3 The electric motor" under "Magnetic effects of current", one entry
  each. Must pass, on the example list: those three lines, each naming its optional topic; "6.4 Domestic circuits:
  earthing, the fuse and wire colours" under "Domestic electric circuits"; "7.5 Practice: problems on power".
- **AC41** — *Book coverage, after writing.* Given a chapter of a curriculum book with its extras, when the AI judge
  makes AC16's call, then it is also given the topics its section lines name, their excluded items and the chosen
  units' topic names, and lists as *syllabus* entries: each passage, MCQ, QnA, worksheet task or tip that teaches a
  concept outside the chosen topics or an excluded item (its correct statement: what in the syllabus to put there); and
  each required topic its section lines name that the chapter does not teach (place: the section; statement as written
  "(not stated)"; what is wrong "topic missing"; correct statement: what the topic needs taught). Any entry fails the
  chapter, as AC16 says, and the chapter is regenerated with its entries (AC18); the judge's answer stays valid. Must
  fail, then be regenerated: a chapter whose section names "Refraction; laws of refraction, refractive index" and never
  states the laws of refraction (I3, Snell's law); an MCQ on the sun's colour at sunset; on the 2025-26 list, a worked
  example finding a generator's output (I4). Must pass: "Electromagnetic induction, which makes generators work, is
  taught in Class 12" as one sentence, with no question on it, on the 2025-26 list.
- **AC42** — *The kinds and the bar.* Given AC16's list of errors, when the AI judge answers, then besides AC16's five
  kinds an entry may be of the kind *syllabus* (AC40, AC41) or *region* (AC43, AC46): seven in all, and an entry of
  another kind still makes the answer invalid (AC21). A book with no curriculum gets no syllabus entry. AC16c's sample
  grows, per language a tier is sold in, by: at least 10 planted syllabus errors in chapters (I3's and I4's items among
  them, on the list each needs); at least 10 off-syllabus section lines planted in contents pages, I4's three on the
  2025-26 list among them, with at least 20 clean contents pages, for AC40; and at least 10 planted region errors, I5's
  among them, each in its context: "230 V" as the reader's mains in a chapter of a book on the example list (whose
  curriculum value is 220 V), and a 13 A plug fuse as the reader's own in an India book with no curriculum. Each kind,
  and AC40, must list at least 90% of its planted errors at their place, every I3, I4 and I5 item among them, and AC40
  at most 10% of clean contents pages; AC16c's bar on clean chapters is unchanged. A tier takes new orders only while
  the judge meets this (AC16b). Must fail: a judge missing I5's 230 V on the example list. Must pass: a judge that does
  not list 230 V in a no-curriculum India chapter whose region sheet gives 230 V.
- **AC43** — *Region, in chapters.* Given any chapter with its extras, when the AI judge makes AC16's call, then it is
  given the book's conventions (AC46), the order's region, its region sheet's values (or the name alone, feature-02
  AC45) and the list's curriculum values, and lists as a *region* entry each value, unit, rating, currency amount or
  example given as the reader's own that either belongs to another region, or differs from a curriculum value of the
  book's list (D20); its correct statement is the book's value. A value stated as another country's ("in the UK, plugs
  carry a 13 A fuse") is not an entry. Must fail, for an India book: a 13 A plug fuse given as the reader's own (I5;
  the 13 A fuse as UK practice is UNVERIFIED here); a worked example pricing a bulb in dollars. Must fail, for a book on
  the example list: "the mains supply is 230 V" (I5; the list's 220 V wins). Must pass: an India book with no
  curriculum stating the mains voltage India's region sheet gives (India's nominal value, 230 V or 240 V under IS 12360,
  is UNVERIFIED: the BIS text was not read); a book on the example list stating 220 V.
- **AC44** — *Coverage in the record.* Given a delivered version of a curriculum book, when its validation record is
  read (AC28), then it lists each required chosen topic with the sections that name it and the chapter that passed
  AC41 for it, and each warning AC39 to AC43 gave; a required topic with no passing chapter cannot be delivered: the
  version fails as AC37 says, naming the topic. Must hold: the example list's book records "Refraction of light
  through a prism" (I3: prism deviation) with the section naming it and its chapter's AC41 pass. Must fail: a version
  whose chapter naming that topic has no AC41 pass recorded is not delivered, and the record names the topic.
- **AC45** — *Error path, fail closed.* Given any order, free preview, rewrite with AI or fix, of any book, whose
  recorded syllabus list version or region sheet version (feature-02 AC43, AC45) cannot be read, when writing or a check
  would use it, then nothing is written or checked without it: the attempt counts as one that cannot finish (AC21) and
  goes on as AC20 says (F3's, F7's or F10's failure path after the last), and the record names what could not be read.
  "No region sheet" recorded at acceptance is not this case. Must fail: an India book with no curriculum whose sheet
  version cannot be read; a rewrite of a chapter of a book on the example list whose list version cannot be read. Must
  pass: a book recorded with "no region sheet", written with the country's name alone.
- **AC46** — *Conventions hold the list's and the sheet's values.* Given a book's conventions (feature-03 AC20, AC22),
  when the AI judge makes AC31's call, then it also lists as a *region* entry each convention that differs from a
  curriculum value of the book's list or, where the list has none, from the region sheet; the curriculum value wins
  (D21). The entry fails the contents page, which is regenerated before any chapter is written; so every chapter is
  written and checked against conventions that hold those values, and AC32 and AC43 ask the same of it. Must pass,
  walked through (`p2-q3` round 1, High 1): an order on the example list whose conventions are first written with
  "mains supply 230 V" → AC46 lists it, the contents page fails and is regenerated with 220 V → the electricity chapter
  writes 220 V → AC32 (against the convention) and AC43 (against the curriculum value) both pass. A preview's
  conventions pass AC46 before it is shown, and a preview whose list version, sheet version or region differs at
  payment is not kept (feature-02 AC40), so no previewed convention can hold another value. Must fail: conventions
  stating 230 V for a book on the example list.

## User story

As a student ordering a book for my board's syllabus, I want it checked before I get it, so that every topic I will be
examined on is taught, nothing I will not be examined on takes my pages, and its values and examples are my country's.

## States and edge cases

| State | What the user sees | Notes |
|---|---|---|
| no curriculum | Nothing new | AC39 to AC41 not run, recorded; AC43 runs |
| loading | The progress page's contents and checking stages (feature-03 AC1) | AC39, AC40 before chapters |
| error (recoverable) | Nothing new | The part is regenerated with the entries (AC18) |
| error (fatal) | F3's, F7's or F10's failure messages | AC44, AC45 |
| success | The version shows it passed | The coverage list in the record (AC44) |
| rewrite or fix | A warning for an entry on a part it did not change | The rules above |
| no region sheet | Nothing different | The judge has the country's name only; the record says so |
| list or sheet version unreadable | F3's, F7's or F10's failure messages after the last attempt | AC45, fail closed |
| conventions with another value | Nothing new | The contents page regenerated before chapters (AC46) |

## Data in / data out

**In:** the order's curriculum, units, syllabus list version and region (feature-02 AC46); the list's topics, excluded
items and curriculum values; the region sheet's values; the contents with its section lines and their ids (feature-03
AC21); each chapter with its extras.
**Out:** per part, pass or fail with its syllabus and region entries; the coverage list (AC44).
**Persisted:** with the version's validation record (AC28), for as long as the version exists (C2).

## Out of scope

- Which topics a board sets, and keeping the lists and sheets → the admin (feature-02 AC41 to AC45).
- How many pages each topic gets in the delivered book; the form's page rule is feature-02 AC35 to AC37.
- Question formats per curriculum → `p2-q4-practice-mix-by-type`. Model choice and cost → `p4-adr-judge-different-model`,
  `p4-measure-quality-check-cost`. Code → the planner, after review.

## Open questions

None open. By delegation, under the owner's standing instruction (HANDOFF §Decisions 2026-12-28), options weighed, for
the owner's next bulk review; the owner's answers to the card's five questions are feature-02 D5 to D9. D21 to D24
settle round 1's Highs 1 to 3 and Medium 7 (`p2-q3` round 1, decided 2026-12-31).

| # | Question | Blocks | Decided | Answer |
|---|---|---|---|---|
| D19 | How is coverage checked, before and after writing? | AC39 to AC41, AC44 | owner-delegated 2026-12-30: recommended option (`p2-q3`) | (a) before writing, a free count over the section lines' topic ids, and the AI judge, inside AC31's call, reading each line against its topics; after, inside AC16's call per chapter, the judge listing what is taught outside the list and what a section's topic leaves untaught. Weighed: (a) — **recommended**: no added AI call, a missing topic named without an AI, and each fault fails the part that can mend it; (b) one coverage call over the whole book — a 300-page book may not fit one call (UNVERIFIED, as book-wide D16) and one gap would regenerate everything; (c) after writing only — a missing topic costs written chapters, and a preview's contents could not change (AC7) |
| D20 | Is a value from another region an error, of which kind, and which values win? | AC42, AC43 | owner-delegated 2026-12-30: recommended option (`p2-q3`) | (a) a kind of its own, *region*, with the curriculum's values winning over the region sheet's, and a value marked as another country's allowed. Weighed: (a) — **recommended**: a textbook's own value (NCERT's 220 V, https://ncert.nic.in/textbook/pdf/jesc112.pdf §12.4) is what the exam marks, and its own kind gets its own share of AC16c's sample; (b) a factual error — 230 V is not false for India, so the judge would be asked to call a true statement false; (c) a score, not an entry — I5 would pass at 4 |
| D21 | How do the conventions, AC32 and AC43 agree on a region or curriculum value? (round 1, High 1) | AC46, AC43; feature-03 AC22 | owner-delegated 2026-12-31: recommended option (`p2-q3` round 1) | (a) one rule: the conventions are built from the list's curriculum values and the region sheet, the curriculum value winning, and AC31's call checks them for a *region* entry before any chapter is written. Weighed: (a) — **recommended**: a chapter then meets the same value under AC32 and AC43, and a wrong convention costs one contents rewrite; (b) AC43 ignores values the conventions fix — a wrong convention is delivered; (c) AC32 skips region values — the conventions and the chapters may differ |
| D22 | Where may a curriculum value come from? (round 1, High 2) | feature-02 AC41, AC42; AC43 | owner-delegated 2026-12-31: recommended option (`p2-q3` round 1) | (a) a list has one or more sources, the board's syllabus first and any document it prescribes after it; each curriculum value names its own source and place. The CBSE 086 syllabus states no mains value (2025-26 and 2026-27 PDFs read); NCERT's chapter 12 states 220 V, 50 Hz (§12.4, read 2026-12-31). Weighed: (b) the syllabus document only — the value the exam uses cannot be cited, so the curriculum-wins rule never fires; (c) values without sources — breaks C10 |
| D23 | What does an entry give when nothing was written? (round 1, High 3) | AC40, AC41; AC16; book-wide AC37 | owner-delegated 2026-12-31: recommended option (`p2-q3` round 1) | (a) three placeholder strings, for the *syllabus* kind only: "(not stated)" and "topic missing" for a missing topic, "(drop the section)" as an off-syllabus line's correct statement; the answer stays valid and the part is regenerated. Weighed: (b) let a missing field void the answer — I3's main case becomes AC21's "cannot finish" and costs an attempt; (c) a separate entry shape — a second format for the judge and the record |
| D24 | Does a topic's list id survive a new version of its list? (round 1, Medium 7) | feature-02 AC43; AC39; feature-03 AC21 | owner-delegated 2026-12-31: recommended option (`p2-q3` round 1) | (a) yes: kept while the topic stays, renamed or moved included; never given again once removed. Weighed: (b) new ids per version — a rename would read as one topic missing and one outside; (c) the topic's name as its id — a reworded name breaks the same way |

## Traceability

| AC | Source |
|---|---|
| AC39 | SPEC F4 steps; R52; `prototypes/book-quality-review` I3; feature-03 AC21; owner-delegated 2026-12-30 (D19; feature-02 D7, D9) |
| AC40 | SPEC F4 steps; R52; `prototypes/book-quality-review` I4; book-wide AC31; the example and 2025-26 lists' sources (above); owner-delegated 2026-12-30 (D19, D23) |
| AC41 | SPEC F4 steps; R52; `prototypes/book-quality-review` I3, I4; AC16, AC18; owner-delegated 2026-12-30 (D19, D23) |
| AC42 | AC16, AC16b, AC16c (D12, D13); book-wide AC36; ADR 0004 §The release bar (90%); owner-delegated 2026-12-30 (D19, D20); `p2-q3` round 1, Mediums 4, 5 |
| AC43 | SPEC F4 steps; R54; `prototypes/book-quality-review` I5; feature-02 AC38, AC41, AC45; NCERT ch. 12 §12.4; owner-delegated 2026-12-30 (D20, D22; feature-02 D8) |
| AC44 | AC28; book-wide AC37; R52; owner-delegated 2026-12-30 (D19) |
| AC45 | AC20, AC21; R53; C10; owner-delegated 2026-12-30 (feature-02 D7, D8); `p2-q3` round 1, Medium 6 |
| AC46 | book-wide AC31, AC32; feature-03 AC20, AC22; R54; C10; owner-delegated 2026-12-31 (D21, D22); `p2-q3` round 1, High 1 |
