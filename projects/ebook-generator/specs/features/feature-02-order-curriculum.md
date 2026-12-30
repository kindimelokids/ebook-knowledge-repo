---
id: feature-02-order-curriculum
title: An order may name a curriculum, and every order carries a region
flow: F2
priority: must
status: draft
spec: ../SPEC.md
parent: feature-02-order.md
created: 2026-12-30
---

# feature-02, curriculum and region — An order may name a curriculum, and every order carries a region

> The curriculum and region part of [feature-02-order.md](feature-02-order.md), in a file of its own so that both stay
> within 300 lines (`p2-q3-curriculum-and-region`, 2026-12-30). feature-02's terms, criteria and decisions hold here;
> its numbers continue: AC30 to AC46, D5 to D9. The evidence is `prototypes/book-quality-review/README.md` (I3 to I5).
> The outline built from the syllabus is feature-03 AC21 and AC22; the coverage and region checks are
> [feature-04-validator-curriculum.md](feature-04-validator-curriculum.md).

## INDEX
1. [Acceptance criteria](#acceptance-criteria) — the contract; read first
2. [User story](#user-story)
3. [States and edge cases](#states-and-edge-cases)
4. [Data in / data out](#data-in--data-out)
5. [Assumptions](#assumptions)
6. [Out of scope](#out-of-scope)
7. [Open questions](#open-questions) — D5 to D9, the card's owner questions 1 to 5, owner-delegated 2026-12-30
8. [Traceability](#traceability)

## Acceptance criteria

Terms. A *curriculum* is a board, a class and a subject as the board names it, such as CBSE Class 10 Science (subject
code 086). A *unit* is a numbered part of its syllabus as the board's document names it, such as "Unit III: Natural
Phenomena". A *syllabus list* is the admin's record of one curriculum's syllabus for one academic year (AC41); its
*topics* each belong to one unit and are *required* or *optional*. The *chosen topics* are the topics of the units
chosen on the order. The *current academic year* is the one that began on the latest 1 April, India time: on
2026-12-30 it is 2026-27 (D7). The *region* is the country whose units, mains values, currency and examples the book
follows; a *region sheet* is the admin's record of those values for one country (AC45).

### Curriculum on the form (D5, D6)

- **AC30** — Given a course / workbook order, when the user fills the form, then they may choose a curriculum: board
  (CBSE, the only one at first), class (9, 10, 11 or 12), a subject of that class with a published syllabus list, and
  one or more of its units, every unit chosen until the user unticks some; or no curriculum, the default. With a
  curriculum chosen the form shows the list's academic year and a link to its source. Must pass: CBSE, Class 10,
  Science, Units III (Natural Phenomena) and IV (Effects of Current), the physics units of the 2025-26 syllabus
  (source: https://cbseacademic.nic.in/web_material/CurriculumMain26/Sec/Science_Sec_2025-26.pdf, read 2026-12-30).
- **AC31** — Given a reference / case book, a how-to / guide or a children's picture book, when the user fills the form,
  then no curriculum is offered; and given a curriculum was chosen and the user switches the type to one of these, then
  the curriculum and its units are no longer on the order and the form says so, as AC7 does for the checklist.
- **AC32 (error)** — Given a request for a price, a preview or a payment whose order names a curriculum that is not
  offered (a type other than course / workbook; a board other than CBSE; a class outside 9 to 12; a subject with no
  published list; or no unit), when it is made, then it is refused, the curriculum or the missing unit is named, and
  nothing is generated or charged. Must fail: "CBSE Class 10 Physics" (CBSE Class 10 has Science and no Physics
  subject: https://cbseacademic.nic.in/curriculum_2026.html, read 2026-12-30); "CBSE Class 8 Science"; "ICSE Class 10
  Physics"; CBSE Class 10 Science with no unit; a how-to / guide naming CBSE Class 10 Science.
- **AC33** — Given a curriculum chosen, when the form fills the topic, then the topic starts as the board, class and
  subject ("CBSE Class 10 Science"), followed by the chosen units' names when not every unit is chosen; the user may
  edit it; the topic check (AC10, AC10a) runs on it as on any topic. What the book covers is the chosen topics, not the
  topic's words (feature-03 AC21). With no reader level chosen the order carries teen (A8), not AC8's adult.
- **AC34 (error)** — Given a chosen list whose academic year is earlier than the current academic year, when the user
  asks for a price, a preview or to pay, then the form says the year the list is for and that the current year's
  syllabus may differ, and goes on only once the user confirms it; the confirmation is recorded with the order; without
  it no price, preview or payment is offered (D7). Must show the notice: a 2025-26 list on 2026-04-01. Must not: a
  2025-26 list on 2026-03-31, or a 2026-27 list on 2026-04-01.

### The pages the syllabus needs (D9)

- **AC35** — Given a curriculum and its units chosen, when the form shows them, then it shows the *syllabus pages* S:
  the sum of the page figures (AC41) of the required chosen topics, and at least 24; it shows S again within the same
  screen whenever the units change. Optional topics add nothing to S. Must show: required figures 6, 8, 10, 6 and 8 →
  "This syllabus needs at least 38 pages".
- **AC36 (error)** — Given a curriculum with syllabus pages S and a page count N below S, when the user enters N, or
  changes the units so that S rises above N, then N is refused with S shown and the three ways on: more pages, fewer
  units, or no curriculum; no price, preview or payment is offered until N ≥ S. Must fail: S = 38, N = 30. Must
  pass: S = 38, N = 38.
- **AC37 (error)** — Given S above the chosen tier's maximum, when the form shows it, then it says so and names each
  tier whose maximum holds S, or, when none does, that fewer units are needed; no price, preview or payment is offered
  for that tier. Must fail: Basic (50 pages) with S = 64, naming Premium (300), and Standard when its maximum, set in
  Phase 4, is 64 or more. Must pass: Premium with S = 64 and N = 64.

### Region (D8)

- **AC38** — Given any order, of any type, when it is accepted, then it records as its region the account's billing
  country (feature-09 AC2) at that moment. A free preview records as its region the billing country when it is asked
  for, and India when the account has none yet. The form shows the region ("Book conventions: India, from your
  account") with no control to change it; only the admin changes a billing country (feature-09 AC3).
- **AC39 (error)** — Given an order request that names a region, when the order is accepted, then the region recorded
  is still the account's billing country; the named one is ignored. Must hold: an account billed in India whose request
  names the United Kingdom records India.
- **AC40** — Given a preview whose region, syllabus list version (AC43) or list year differs from the order's when
  the user pays (for example a preview made for India by default, then the billing country set to another country at
  the price), when the user pays, then they are told before paying that the book will not keep the preview, as AC24.

### Syllabus lists and region sheets (D7)

- **AC41** — Given the admin, when they keep a syllabus list, then they alone create, edit, publish and withdraw it;
  a user never can. A list holds: the board, class, subject and subject code; the academic year it is for, as the
  source states it ("2025-26"); the official source's URL; its units, in the source's order; and for each unit its
  topics, each with its name as the source words it, required or optional, the items the source excludes from it (such
  as "colour of the sun at sunrise and sunset", under scattering of light), and its *page figure*, a whole number of
  pages from 1 to 50 that the topic needs, its share of the book's extras and front pages included. A list may also
  hold *curriculum values*: a name, a value with its unit, and where in the source it stands.
- **AC42 (error)** — Given a list with no source URL (an `https://` address), with a year not of the form "YYYY-YY"
  for two consecutive years, with no unit, with a unit without a topic, with a topic without a page figure from 1 to
  50, or with a curriculum value without its place in the source, when the admin publishes it, then publishing is
  refused and each missing or wrong field is named; the list stays a draft, and the form does not offer it.
- **AC43** — Given a published list, when the admin edits it, then a new version is published and the earlier one is
  kept. An order records the version it was accepted with, and its book, every rewrite with AI and every fix of it
  use that version, whatever is published after. A withdrawn list is offered to no new order; orders already accepted
  keep their version.
- **AC44** — Given the admin view, when the admin opens the syllabus lists, then each published list whose academic
  year is earlier than the current academic year is marked out of date, with its year.
- **AC45** — Given the admin, when they keep a region sheet for a country, then it holds values each with a name, the
  value with its unit and its source URL: mains voltage and frequency, household circuit and plug ratings, the currency,
  the number grouping (India: lakh and crore) and the measurement system; publishing a value without a source URL is
  refused, the value named. India's sheet is published before any tier opens (A9). A country with no sheet still
  records its region; the writer and the judge are given its name only, and the record says "no region sheet".

### The record

- **AC46** — Given an accepted order, when the user or the admin looks at it, then besides AC29's fields it records:
  the curriculum, its units and the syllabus list's version and year, or none; the user's confirmation of an out-of-date
  list (AC34); the syllabus pages S; and the region with its region sheet's version, or "no region sheet".

## User story

As a student or teacher ordering a course book for a board exam, I want to name my board, class, subject and units,
so that the book covers my syllabus, every topic of it and nothing outside it, in my country's values and examples,
and I learn before paying how many pages that takes.

## States and edge cases

| State | What the user sees | Notes |
|---|---|---|
| no curriculum | The form as feature-02; region shown | AC30, AC38 |
| curriculum chosen | Units ticked, the list's year and source link, S | AC30, AC35 |
| type switched away | Curriculum dropped, the user told | AC31 |
| curriculum not offered | The curriculum or missing unit named; nothing charged | AC32 |
| list out of date | The list's year; confirm to go on | AC34 |
| pages below S | S and three ways on; no price | AC36 |
| S above the tier's maximum | The tiers that hold S, or fewer units | AC37 |
| preview's region or list differs at payment | Told the book will not keep the preview | AC40 |
| admin: list incomplete | Each missing field named; stays a draft | AC42 |
| admin: list out of date | Marked with its year | AC44 |

## Data in / data out

**In:** curriculum (optional, course / workbook only): board, class, subject, units; the user's confirmation of an
out-of-date list; the account's billing country (feature-09). From the admin: syllabus lists and region sheets.
**Out:** S on the form; the order's curriculum, list version and region, passed to generation (feature-03 AC21, AC22).
**Persisted:** AC46's fields with the order; every published version of each list and sheet.

## Assumptions

Points with one real answer, stated here rather than asked:

- A8 — With a curriculum and no reader level chosen, the reader level is teen: classes 9 to 12 are taught to teenagers
  (CBSE's senior school), and AC8's default for a course book, adult, would write above them.
- A9 — India's region sheet is published before any tier opens: India is the first market (D6) and the default region
  (D8), so most books need it; a tier open without it would write India's books with no region values.

## Out of scope

- The admin screens for lists and sheets, and how a list is entered → the planner, after review (card §Out of scope).
- Question formats per curriculum → `p2-q4-practice-mix-by-type`. Boards other than CBSE, and classes outside 9 to 12.
- The outline from the syllabus → feature-03 AC21; the coverage and region checks → feature-04 AC39 to AC45 (§I).
- Hindi and the other languages: feature-12 applies unchanged; a list's topic names are in the source's language.
- How a billing country is chosen or changed → feature-09, feature-11.

## Open questions

None open. D5 to D9 are the card's owner questions 1 to 5, each taken as its recommended option under the owner's
standing instruction (HANDOFF §Decisions 2026-12-28), for the owner's next bulk review.

| # | Question | Blocks | Decided | Answer |
|---|---|---|---|---|
| D5 | Is a curriculum on the order? (card Q1) | AC30, AC31, AC33 | owner-delegated 2026-12-30: recommended option | (a) optional, offered for course / workbook books only. Weighed: (b) required for course books — a course on a topic no board teaches could not be ordered; (c) not in v1 — I3 and I4 stay uncaught |
| D6 | Which curricula at first? (card Q2) | AC30, AC32 | owner-delegated 2026-12-30: recommended option | (a) CBSE classes 9 to 12, by subject; a subject's units may be narrowed, so "Class 10 physics" is CBSE Class 10 Science, Units III and IV (CBSE Class 10 has no Physics subject: https://cbseacademic.nic.in/curriculum_2026.html). Weighed: (b) CBSE and state boards — many more lists to keep before launch; (c) any curriculum the user types — nothing to check coverage against |
| D7 | Where do syllabus lists come from? (card Q3) | AC34, AC41 to AC45 | owner-delegated 2026-12-30: recommended option | (a) kept by the admin, one list per curriculum and year, with the official source URL and its academic year, versioned; no list is made by an AI at order time. An out-of-date list (its year before the current one, which starts each 1 April, India time) is offered with a notice the user confirms, and marked for the admin. CBSE's session starting in April is UNVERIFIED (no CBSE page fetched); the rule stands on its own. Weighed: (b) extracted by AI from the official URL at order time — a guessed list cannot be checked against. On staleness: hiding a stale list stops every curriculum order each April until the admin updates it; offering it silently hides that the syllabus may have changed |
| D8 | Region (card Q4) | AC38 to AC40, AC45 | owner-delegated 2026-12-30: recommended option | (a) the account's billing country, India until one is set, for units, mains values, currency and examples; values come from the admin's region sheet, each with a source, as D7 does for lists. Weighed: (b) chosen on the order — one more field, and a book's region could contradict its currency; (c) none — I5 stays uncaught |
| D9 | A syllabus the pages cannot hold (card Q5) | AC35 to AC37 | owner-delegated 2026-12-30: recommended option | (a) the form shows before paying the pages the syllabus needs, from the list's page figures, and offers no price below them. Weighed: (b) cover the topics more thinly — the I3-like thin coverage this card exists to stop |

## Traceability

| AC | Source |
|---|---|
| AC30 | SPEC F2 step 2; `prototypes/book-quality-review` I3, I4; owner-delegated 2026-12-30 (D5, D6); CBSE Science 086 syllabus 2025-26 (URL in AC30) |
| AC31 | owner-delegated 2026-12-30 (D5); feature-02 AC7 (the same rule for the checklist) |
| AC32 | SPEC F2 failure modes; owner-delegated 2026-12-30 (D5, D6); https://cbseacademic.nic.in/curriculum_2026.html |
| AC33 | feature-02 AC8, AC10, AC10a; assumption A8 |
| AC34 | owner-delegated 2026-12-30 (D7) |
| AC35 | owner-delegated 2026-12-30 (D9); SPEC F2 step 1 (24 pages at least) |
| AC36 | owner-delegated 2026-12-30 (D9); feature-02 AC5 |
| AC37 | owner-delegated 2026-12-30 (D9); R6 |
| AC38 | owner-delegated 2026-12-30 (D8); feature-09 AC2, AC3; R8 |
| AC39 | owner-delegated 2026-12-30 (D8) |
| AC40 | feature-02 AC24; R45 |
| AC41 | owner-delegated 2026-12-30 (D7); SPEC F11; https://cbseacademic.nic.in/curriculum_2026.html (year and source per subject) |
| AC42 | owner-delegated 2026-12-30 (D7) |
| AC43 | owner-delegated 2026-12-30 (D7); C2 (a book's content is versioned) |
| AC44 | owner-delegated 2026-12-30 (D7) |
| AC45 | owner-delegated 2026-12-30 (D8); assumption A9 |
| AC46 | feature-02 AC29; R24 (choices recorded with the order) |
