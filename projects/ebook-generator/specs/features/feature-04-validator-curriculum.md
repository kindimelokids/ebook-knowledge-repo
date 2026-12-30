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
> of [feature-04-validator-book-wide.md](feature-04-validator-book-wide.md); its numbers continue: AC39 to AC45, D19 and
> D20. The order's side is [feature-02-order-curriculum.md](feature-02-order-curriculum.md); the outline's is feature-03
> AC21 and AC22. The evidence is `prototypes/book-quality-review/README.md` (I3 to I5).

## INDEX
1. [Acceptance criteria](#acceptance-criteria) — the contract; read first
2. [User story](#user-story)
3. [States and edge cases](#states-and-edge-cases)
4. [Data in / data out](#data-in--data-out)
5. [Out of scope](#out-of-scope)
6. [Open questions](#open-questions) — D19, D20, owner-delegated 2026-12-30
7. [Traceability](#traceability)

## Acceptance criteria

Terms are feature-02-order-curriculum's (*curriculum*, *unit*, *syllabus list*, *topic*, *required*, *chosen topics*,
*region*, *region sheet*, *curriculum values*) and feature-03 AC21's (*section line*, a topic's *list id*,
*practice*). A passage *teaches* a concept when it defines, explains, derives or works an example of it, or a
question asks about it; one sentence that names a concept without explaining it ("generators are studied in Class
12") does not. The example list throughout is CBSE Science (086), Class 10, 2025-26, Units III and IV
(https://cbseacademic.nic.in/web_material/CurriculumMain26/Sec/Science_Sec_2025-26.pdf, read 2026-12-30): its Unit III
names laws of refraction and refractive index, refraction through a prism, dispersion and scattering of light (excluding
the colour of the sun at sunrise and sunset); its Unit IV names electric power, magnetic effects of current, alternating
current and domestic electric circuits, and names no electromagnetic induction, generator or motor.

These rules hold for every check below:

- AC39 to AC41 run only on a book whose order has a curriculum; for any other book the record says "no curriculum".
  AC43 runs on every book. AC39 is a free check; AC40, AC41 and AC43 are asked of the AI judge inside calls it
  already makes (AC31's and AC16's), so they add no AI call and change no cap of AC38.
- They run where AC16 and AC31 run: on an order's version, on a free preview's parts (AC6), on the parts a rewrite
  with AI or a fix changes (AC2, AC3), where an entry on a part not changed is a warning, and in a paid check with AI
  (AC5), which reports them and fails nothing. Previewed parts keep their preview results in the order's version (AC7).
- A failure fails one named part, regenerated as AC18 says with the entries as what to fix; still failing after 2
  regenerations, the attempt fails (AC20). A check that cannot run is AC21's case. Book-wide AC37 holds for AC40.

- **AC39** — *Outline coverage, before writing.* Given the contents page of a curriculum book, with its section lines
  (feature-03 AC21), when the free checks run, then each required chosen topic that no section line names is a
  *missing topic*, and each id a line names that is not a chosen topic, or a line that names no id and is not marked
  practice, is an *outside topic*; either fails the contents page, the entry naming the topic by its list name and unit
  and, for an outside one, the section. Must fail: the example list's contents with no line naming "Refraction; laws of
  refraction, refractive index" (one missing entry, I3); with no line naming "Domestic electric circuits" (one, I3:
  earthing and wire colours); a line naming a Unit II topic when only Units III and IV were chosen (one outside entry).
  Must pass: every required topic named at least once, and an optional topic named by no line.
- **AC40** — *Outline teaching, before writing.* Given the same contents page, when the AI judge makes AC31's call,
  then it also reads each section line against the topics it names and lists, as entries of the kind *syllabus*
  (AC42), a line that would teach a concept outside the chosen topics or an excluded item; each entry fails the
  contents page, naming the section and the concept. Must fail (I4): "7.1 Electromagnetic induction", "7.2 The electric
  generator" and "7.3 The electric motor" under "Magnetic effects of current", one entry each; "4.6 Why the sun looks
  red at sunrise" under scattering of light (an excluded item). Must pass: "6.4 Domestic circuits: earthing, the fuse
  and wire colours" under "Domestic electric circuits"; "7.5 Practice: problems on power" marked practice.
- **AC41** — *Book coverage, after writing.* Given a chapter of a curriculum book with its extras, when the AI judge
  makes AC16's call, then it is also given the topics its section lines name, their excluded items and the chosen
  units' topic names, and lists as *syllabus* entries: each passage, MCQ, QnA, worksheet task or tip that teaches a
  concept outside the chosen topics or an excluded item (its correct statement: drop it, or what in the syllabus to
  put there); and each required topic its section lines name that the chapter does not teach (its place: the section;
  its correct statement: what the topic needs taught). Any entry fails the chapter, as AC16 says. Must fail: a chapter
  whose section names "Refraction; laws of refraction, refractive index" and never states the laws of refraction
  (I3, Snell's law); a worked example finding a generator's output (I4); an MCQ on the sun's colour at sunset. Must
  pass: "Electromagnetic induction, which makes generators work, is taught in Class 12" as one sentence, with no
  question on it.
- **AC42** — *The kinds and the bar.* Given AC16's list of errors, when the AI judge answers, then besides AC16's five
  kinds an entry may be of the kind *syllabus* (AC40, AC41) or *region* (AC43): seven in all, and an entry of another
  kind still makes the answer invalid (AC21). A book with no curriculum gets no syllabus entry. AC16c's sample grows,
  per language a tier is sold in, by at least 10 planted syllabus errors (I3's and I4's items among them, on the
  example list) and 10 planted region errors (I5's among them), each alone in a checked chapter; the judge must list at
  least 90% of each kind at their place, and every I3, I4 and I5 item, with AC16c's bar on clean chapters unchanged.
  A tier takes new orders only while the judge meets this (AC16b).
- **AC43** — *Region.* Given any chapter with its extras, when the AI judge makes AC16's call, then it is given the
  order's region, its region sheet's values (or the name alone, feature-02 AC45) and the list's curriculum values, and
  lists as a *region* entry each value, unit, rating, currency amount or example that belongs to another region where
  the book's region or curriculum has its own, its correct statement in the book's value; a curriculum value wins over
  the region sheet's where both give one (D20). A value stated as another country's ("in the UK, plugs carry a 13 A
  fuse") is not an entry. Must fail, for an India book: a 13 A plug fuse given as the reader's own (I5; the 13 A fuse
  as UK practice is UNVERIFIED here); a worked example pricing a bulb in dollars. Must fail, for a CBSE Class 10
  Science book whose list holds the curriculum value "mains supply 220 V" (I5: the review read 220 V in NCERT; UNVERIFIED,
  no NCERT page fetched): "the mains supply is 230 V". Must pass: an India book with no curriculum stating the mains
  voltage that India's region sheet gives with its source (India's nominal value, 230 V or 240 V under IS 12360, is
  UNVERIFIED: the BIS text was not read).
- **AC44** — *Coverage in the record.* Given a delivered version of a curriculum book, when its validation record is
  read (AC28), then it lists each required chosen topic with the sections that name it and the chapter that passed
  AC41 for it, and each warning AC39 to AC43 gave; a required topic with no passing chapter cannot be delivered: the
  version fails as AC37 says, naming the topic. Must hold: the example list's book records "Refraction of light
  through a prism" (I3: prism deviation) with the section naming it and its chapter's AC41 pass. Must fail: a version
  whose chapter naming that topic has no AC41 pass recorded is not delivered, and the record names the topic.
- **AC45** — *Error path.* Given a curriculum book whose order's list version cannot be read, or a region sheet
  version the order recorded that cannot be read, when an attempt reaches the contents stage, then the attempt counts
  as one that cannot finish (AC21) and the record names what could not be read; no book is written from a guessed list
  or region values (feature-02 D7, D8).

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
the owner's next bulk review; the owner's answers to the card's five questions are feature-02 D5 to D9.

| # | Question | Blocks | Decided | Answer |
|---|---|---|---|---|
| D19 | How is coverage checked, before and after writing? | AC39 to AC41, AC44 | owner-delegated 2026-12-30: recommended option (`p2-q3`) | (a) before writing, a free count over the section lines' topic ids, and the AI judge, inside AC31's call, reading each line against its topics; after, inside AC16's call per chapter, the judge listing what is taught outside the list and what a section's topic leaves untaught. Weighed: (a) — **recommended**: no added AI call, a missing topic named without an AI, and each fault fails the part that can mend it; (b) one coverage call over the whole book — a 300-page book may not fit one call (UNVERIFIED, as book-wide D16) and one gap would regenerate everything; (c) after writing only — a missing topic costs written chapters, and a preview's contents could not change (AC7) |
| D20 | Is a value from another region an error, of which kind, and which values win? | AC42, AC43 | owner-delegated 2026-12-30: recommended option (`p2-q3`) | (a) a kind of its own, *region*, with the curriculum's values winning over the region sheet's, and a value marked as another country's allowed. Weighed: (a) — **recommended**: a textbook's own value (the review's 220 V) is what the exam marks, and its own kind gets its own share of AC16c's sample; (b) a factual error — 230 V is not false for India, so the judge would be asked to call a true statement false; (c) a score, not an entry — I5 would pass at 4 |

## Traceability

| AC | Source |
|---|---|
| AC39 | SPEC F4 steps; R52; `prototypes/book-quality-review` I3; feature-03 AC21; owner-delegated 2026-12-30 (D19; feature-02 D7, D9) |
| AC40 | SPEC F4 steps; R52; `prototypes/book-quality-review` I4; book-wide AC31; CBSE Science 086 syllabus 2025-26 (URL above); owner-delegated 2026-12-30 (D19) |
| AC41 | SPEC F4 steps; R52; `prototypes/book-quality-review` I3, I4; AC16; owner-delegated 2026-12-30 (D19) |
| AC42 | AC16, AC16b, AC16c (D12, D13); ADR 0004 §The release bar (90%); owner-delegated 2026-12-30 (D19, D20) |
| AC43 | SPEC F4 steps; R54; `prototypes/book-quality-review` I5; feature-02 AC38, AC45; owner-delegated 2026-12-30 (D20; feature-02 D8) |
| AC44 | AC28; book-wide AC37; R52; owner-delegated 2026-12-30 (D19) |
| AC45 | AC21; R53; owner-delegated 2026-12-30 (feature-02 D7, D8) |
