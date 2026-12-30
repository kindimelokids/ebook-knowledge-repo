---
id: feature-02-order
title: Order a book, with its price shown first
flow: F2
priority: must
status: draft
spec: ../SPEC.md
created: 2026-12-22
---

# feature-02 — Order a book, with its price shown first

## INDEX
1. [Acceptance criteria](#acceptance-criteria) — the contract; read first
2. [User story](#user-story)
3. [States and edge cases](#states-and-edge-cases)
4. [Data in / data out](#data-in--data-out)
5. [Assumptions](#assumptions) — points with one real answer, stated rather than asked
6. [Out of scope](#out-of-scope)
7. [Open questions](#open-questions) — all answered by the owner
8. [Traceability](#traceability) — every AC to its source
9. [Curriculum and region](feature-02-order-curriculum.md) — AC30 to AC46 and D5 to D9, in a file of its own: the curriculum, the pages a syllabus needs, the region, syllabus lists

"Owner 2026-12-22" and "owner 2026-12-23" are answers given in this card's interview (`p2-03`); "owner-delegated
2026-12-22: recommended option" is a choice the owner delegated that day ("go ahead with your recommended approach"):
the option recommended here was taken, and the owner reviews it at the Phase 2 sign-off. Other R-ids are in
[TRACEABILITY.md](../TRACEABILITY.md). "The tier's maximum" is 50 pages for Basic, 300 for Premium, and for Standard
the number Phase 4 sets (SPEC [Left to Phase 4](../SPEC.md#left-to-phase-4)).

## Acceptance criteria

Numbered, observable, independently checkable. Error paths are marked **(error)**.

### Who may order, and the form

- **AC1** — Given a signed-in user, when they start a new book, then the order form offers: topic, book type (course /
  workbook, reference / case book, how-to / guide, children's picture book), book language (one of the nine), tier
  (Basic, Standard, Premium), pages and the author name, which starts as the account's name (D4); and the optional
  extras of AC6.
- **AC2 (error)** — Given a visitor who is not signed in, when they try to start a new book, then no order form is
  shown; they are asked to sign up or sign in (F1), and nothing is generated or charged.
- **AC3 (error)** — Given an order with an empty topic or author name, or with no book type, language, tier or page count chosen,
  when the user asks for the price, a preview or to pay, then the request is refused, the missing field is named,
  and nothing is generated or charged.

### Pages

- **AC4** — Given tier T and a page count N with 24 ≤ N ≤ T's maximum, when the user enters N, then it is accepted
  and the order goes on to the price (AC14).
- **AC5 (error)** — Given a page count below 24, or above the chosen tier's maximum, when the user enters it, or
  changes the tier to one whose maximum is below it, then the count is refused with the tier's allowed range shown
  (for example "Basic: 24 to 50 pages"), and no price, preview or payment is offered until it is in range.
- **AC5a (error)** — Given a page count that is not a whole number (for example "30.5" or "abc"), when the user enters
  it, then it is refused as not a whole number with the tier's allowed range shown, and no price, preview or payment
  is offered until it is a whole number in range.

### Optional extras

- **AC6** — Given any book type but the children's picture book, when the user fills the form, then they may add:
  a reader level (child, teen, adult or expert), MCQs with answers, QnA (open questions with model answers, separate
  from MCQs), the "how much did you learn" checklist, tips after each chapter, worksheets after each chapter,
  uploaded images, and the "this book is medical, legal or financial" tick; each choice is recorded with the order.
- **AC7** — Given the book type is children's picture book, when the user fills the form, then the checklist is not
  offered; and given the user had chosen the checklist and then switches the type to children's picture book, then
  the checklist is no longer chosen on the order. Every other extra of AC6 is offered as for other types.
- **AC8** — Given the user chooses no reader level, when the order is recorded, then it carries the type's default:
  child for a children's picture book, expert for a reference / case book, adult for a course / workbook and a
  how-to / guide; an order with a curriculum carries teen instead (AC33, A8 of the curriculum part).
- **AC9 (error)** — Given an uploaded image the app cannot read, or one showing refused content, when the user adds
  it, then it is refused with the reason, before any preview or charge (the image rules are feature-06's).

### Topic check

- **AC10 (error)** — Given a topic on the refused list (illegal activity, sexual content, hate, harassment), when
  the topic check runs before the price, a preview or a payment, then the order is refused with the reason and a
  link to the public refused-topics list; nothing is generated, previewed or charged.
- **AC10a (error)** — Given the topic check cannot run (the text AI errors, times out or gives no valid answer), when
  the user asks for the price, a preview or to pay, then the request is refused with a message that the check could
  not run and that they may try again; the form keeps its fields; nothing is generated, previewed or charged (D3).
- **AC11 (error)** — Given the sensitive box is not ticked and the topic check judges the topic medical, legal or
  financial, when the user tries to pay or spend credits, then payment is not offered until the user either ticks
  the box or confirms that the book is not medical, legal or financial; the choice is recorded with the order.
- **AC12** — Given the user ticked the box, when the order is accepted, then the order records the tick, and the
  book is made with the disclaimer page (its presence is checked by feature-04 and laid out by feature-05).
- **AC13** — Given the box is not ticked and the topic check does not judge the topic sensitive, when the user pays,
  then no tick or confirmation is asked for.

### Price, shown before ordering

- **AC14** — Given a complete order within range that passed the topic check, when the user looks at it before
  ordering, then its price is shown both in credits and as a fixed price per book: in rupees for a user in India and
  in US dollars elsewhere; no credits or money are taken by showing it.
- **AC15** — Given two orders that differ only in extras or book language, when their prices are shown, then the
  prices are the same; given the user changes the tier, or changes the page count into another of the admin's page
  ranges for that tier, then the new price is shown before any payment. The price is the one the admin set for the
  order's tier and page range.
- **AC16** — Given the user has seen a price and the admin changes it, when the user pays without changing the order
  or leaving the form, then they are charged the price they saw.
- **AC17** — Given the user has seen a price and the admin changes it, when the user changes the order, or leaves
  the form and comes back to the order later, then the current price is shown again before they can pay.

### Free preview: contents page and chapter 1

- **AC18** — Given a complete order within range that passed the topic check, and fewer than 3 previews counted for
  the account this calendar month (India time), when the user asks for a preview, then it counts as one of the 3 from
  that moment (AC21 gives a failed one back), and they are shown the contents page
  and chapter 1, with the extras ordered after it and its images at the tier's quality, within 5 minutes (AC20 when
  it takes longer); no credits or money are taken; and the number of previews left this month is shown.
- **AC19 (error)** — Given the account has 3 previews counted this calendar month (India time), whether shown or
  still being made, when the user asks for another, in any order or browser tab, then it is refused, the user is told that previews reset on the 1st of next month, and they may still
  order without a preview.
- **AC20** — Given a preview not done at 5 minutes, when the user is waiting, then they are told it is taking
  longer; given it is done before 30 minutes, then it is shown and stays counted as one of the 3.
- **AC21 (error)** — Given a preview that fails, or is not done at 30 minutes, when it ends, then the user is told
  it could not be made, it no longer counts toward the 3, and they may ask again or order without a preview.
- **AC22** — Given an order that was previewed and not changed afterwards, when it is paid and delivered, then the
  book has the same chapter titles in the same order as the previewed contents page, and chapter 1 with the same
  text, extras and images as previewed; any change made to fit N to N+2 pages is made in other chapters.
- **AC23** — Given a previewed part (the contents or chapter 1) that fails the validator while the paid book is
  made, when it is regenerated (feature-04), then the user is told, with the delivered book, which previewed part
  changed and why.
- **AC24** — Given an order that was previewed, when the user changes any field of it (topic, type, language, tier,
  pages, reader level, an extra, the curriculum or its units) before paying, then they are told, before paying, that the book will not keep the
  preview; the paid book is made whole; the preview already taken still counts toward the 3; and a new preview of the
  changed order, if asked for, counts as another. Ticking the sensitive box, or giving AC11's confirmation that the
  book is not sensitive, is not a change here: the order keeps its preview.

### Paying, and the order accepted

- **AC25** — Given credits at least the order's price in credits, when the user chooses to spend credits, then the
  balance falls by exactly that price, the order is accepted, and the user is taken to the progress of its making
  (feature-03), with no further step asked of them.
- **AC26** — Given the user chooses to pay the per-book price, when the payment is confirmed (feature-09), then the
  order is accepted, a receipt is given, and the making of the book starts with no further step asked of them.
- **AC27 (error)** — Given fewer credits than the order's price in credits, when the user tries to spend credits,
  then the order is not accepted and no credits are taken; the user is offered a credit pack, the monthly plan (if
  they have no active plan), or the per-book price.
- **AC28 (error)** — Given a payment that fails or is cancelled, when the user returns to the order, then nothing is
  charged, no order is accepted, the order's fields are kept as entered, and the user may try again.
- **AC29** — Given an accepted order, when the user or the admin looks at it, then it records the topic, type,
  language, tier, pages, the author name, every extra, the reader level (chosen or default), the sensitive tick or the user's
  confirmation, whether it was previewed and kept the preview, and the price paid and whether in credits or money;
  and AC46's curriculum and region fields.

### Curriculum and region: AC30 to AC46, in [feature-02-order-curriculum.md](feature-02-order-curriculum.md)

## User story

As a signed-in user, I want to describe a book in a short form, see what it costs, and optionally see its contents
and first chapter free, so that I pay only for a book I know I want, at a price I saw before paying.

## States and edge cases

| State | What the user sees | Notes |
|---|---|---|
| empty | The order form with no topic; type, language, tier and pages to choose; extras off | AC1 |
| incomplete / out of range | The missing field or allowed page range named; no price, preview or pay | AC3, AC5 |
| refused topic or upload | The reason; link to the refused-topics list for a topic | AC9, AC10 |
| topic check unavailable | The check could not run; try again; the form kept | AC10a |
| sensitive, unticked | A choice to tick the box or confirm the book is not sensitive, before paying | AC11 |
| priced | The price in credits and per book, in rupees or US dollars | AC14 to AC17 |
| preview loading | Progress; "taking longer" after 5 minutes | AC18, AC20 |
| preview ready | The contents page and chapter 1; previews left this month | AC18 |
| preview failed | It could not be made; not counted; try again or order | AC21 |
| no previews left | When previews reset; order still possible | AC19 |
| order changed after preview | Told the book will not keep the preview | AC24 |
| too few credits | Pack, plan (if none active) or per-book price | AC27 |
| payment failed | Nothing charged; the order kept; try again | AC28 |
| success | The order accepted; the progress of its making (feature-03) | AC25, AC26 |

## Data in / data out

**In:** topic (required, free text); book type (required, one of four); book language (required, one of nine);
tier (required, one of three); pages (required, whole number, 24 to the tier's maximum); author name (required,
free text, starting as the account's name, D4); optional: reader level
(one of four), MCQs, QnA, checklist (not for picture books), tips, worksheets (each on or off), uploaded images,
sensitive tick; and, when AC11 applies, the user's tick or confirmation. A curriculum and the region: AC30 to AC46.
**Out:** the price shown in credits and per book; a free preview (contents page and chapter 1); an accepted order
that starts the making of the book (feature-03); a receipt for a per-book payment (feature-09).
**Persisted:** the accepted order with everything AC29 lists; the account's previews taken this calendar month;
an order's preview, kept for the paid book while the order is unchanged.

## Assumptions

Points with one real answer, stated here rather than asked:

- A1 — Topic, type, language, tier and pages are required; an order missing one cannot be priced, previewed or paid
  (AC3), since F2 step 1 lists them as what the user "fills in" and F2 step 2 alone is optional.
- A2 — The topic check for refused topics runs before a preview as well as before payment (AC10): R16 refuses a
  refused topic outright, and a preview is generation.
- A3 — The sensitive tick-or-confirm is asked before paying, not before a preview (AC11): F2 step 2 says "before
  paying".
- A4 — A book is paid wholly in credits or wholly by the per-book price (AC25 to AC27): F2's failure mode offers a
  pack, the plan or the per-book price when credits are too few, not a mix.
- A5 — The plan is offered on too few credits only to a user without an active plan (AC27): one cannot subscribe
  twice.
- A6 — "Keeps the previewed contents" means the chapter titles and their order; the page numbers on the contents
  page follow the delivered layout (AC22), since layout is the template's (C3).
- A7 — There is no paid preview beyond the 3 a month (AC19): SPEC offers none, and ordering needs no preview.

## Out of scope

- The prices as numbers, the page ranges, and Standard's maximum pages → the admin view (feature-11) and Phase 4.
- How the app decides a user is in India, and the payment flows, receipts and renewals → feature-09.
- Making the book after acceptance, its progress page and refunds → feature-03.
- What the validator checks, including in a preview, and the disclaimer page's wording → feature-04, feature-11.
- Section templates, the disclaimer page's place and the N to N+2 fit → feature-05.
- Upload rules, image counts per tier and "keep original" → feature-06.
- The order form's and preview's language rendering → feature-12.

## Open questions

**Kept by the owner, 2026-12-23:** at the Phase 2 sign-off the owner kept every answer marked "owner-delegated" below as their own ([SIGN-OFF.md](../SIGN-OFF.md) §1).

Q1-Q9 were asked of the owner with `AskUserQuestion` and answered; D1-D2 were delegated by the owner; D3 was taken at
Phase 5 planning (`p5-01-plan-f02-order`) and D4 by `p5-author-name-on-the-book` under the owner's standing delegation,
for the owner's next bulk review; none is open.

| # | Question | Blocks | Asked of the owner on | Answer |
|---|---|---|---|---|
| Q1 | When F4 or F5 would change a previewed part, which wins? (card AC5) | AC22, AC23 | 2026-12-22 | Kept unless it fails: only a previewed part that fails the validator is regenerated, and the user is told |
| Q2 | A previewed order changed before paying? (card AC5) | AC24 | 2026-12-22 | Any change drops the preview; the user is told; the used preview still counts |
| Q3 | A preview that fails or is late? (card AC5) | AC20, AC21 | 2026-12-22 | Like a rewrite: "taking longer" after 5 minutes; failed or not done at 30 minutes is not counted |
| Q4 | Checklist on picture-book orders? (card AC6) | AC7 | 2026-12-22 | Not offered, and dropped on switching to that type; R46 stands |
| Q5 | What the per-book price depends on | AC15 | 2026-12-22 | Tier and page range, set by the admin; extras and language do not change it |
| Q6 | How long a seen price holds | AC16, AC17 | 2026-12-22 | While the order is open and unchanged; otherwise the current price is shown again |
| Q7 | Which month for 3 previews a month | AC18, AC19 | 2026-12-22 | Calendar month, India time |
| Q8 | Does the preview's chapter 1 include its extras? | AC18, AC22 | 2026-12-23 | Yes, and the paid book keeps them |
| Q9 | Does the preview's chapter 1 include its images? | AC18, AC22 | 2026-12-23 | Yes, at the tier's quality, and the paid book keeps them |
| D1 | Does the sensitive tick, or AC11's confirmation, after a preview drop the preview? (round 1, finding 1) | AC24 | owner 2026-12-23 (delegated 2026-12-22, kept) | owner-delegated 2026-12-22: recommended option: neither drops it |
| D2 | When does a preview count toward the 3? (round 1, finding 2) | AC18, AC19, AC21 | owner 2026-12-23 (delegated 2026-12-22, kept) | owner-delegated 2026-12-22: recommended option: from when it is asked for; a failed one is given back |
| D3 | What happens when the topic check cannot run? (known-issues-f02 m3) | AC10a | delegated 2026-12-28 (HANDOFF §Decisions) | owner-delegated 2026-12-28: recommended option: refuse with "try again", form kept, nothing charged. Weighed: letting the order through to check later breaks R16's "before any charge"; an admin review queue adds an owner task per failure that SPEC does not have |
| D4 | Whose name is on the book? (`p6-f03-10` round 1, finding 6) | AC1, AC3, AC29; feature-05 AC4-AC6, D8 | delegated 2026-12-30 (HANDOFF §Decisions) | owner-delegated 2026-12-30: recommended option: an "Author name" field on the form, required, starting as the account's name (the name Google gives at sign-in; none for an email-link account or the local stand-in, so it starts empty); the order passes it to generation, which puts it on the cover, title page, copyright page (as holder) and back cover. Its length is not capped at the form until `layout` gives the cover's author cap (feature-07 Q7, capped to what fits). Weighed: always the account's name (no pen name, and an email-link account has none); a name field on the account (one more F1 screen, and still no pen name) |

## Traceability

| AC | Source |
|---|---|
| AC1 | SPEC F2 trigger and step 1; R1, R2, R3, R4, R27; owner-delegated 2026-12-30 (D4) |
| AC2 | SPEC Users and roles (a visitor cannot generate anything); R1 |
| AC3 | SPEC F2 step 1; R2; assumption A1 |
| AC4 | SPEC F2 step 1; R6, R11 |
| AC5 | SPEC F2 failure modes (page count outside the tier's range); R6, R11 |
| AC5a | SPEC F2 step 1 (pages, 24 to 300); R11; Data in ("whole number"); known-issues-f02 m6 |
| AC6 | SPEC F2 step 2; R2, R24, R25, R33, R46; KICKOFF §6 Form inputs |
| AC7 | R46; SPEC Glossary ("not in picture books"); owner 2026-12-22 (Q4) |
| AC8 | R25; feature-02-order-curriculum AC33, A8 (`p2-q3` round 1, Low 10) |
| AC9 | SPEC F6 failure modes; R16 |
| AC10 | SPEC F2 failure modes; R16; SPEC Users and roles (public refused-topics list); assumption A2 |
| AC10a | R16 (refused before any charge); N7; owner-delegated 2026-12-28 (D3); known-issues-f02 m3 |
| AC11 | SPEC F2 step 2; R24; N7; C6; assumption A3 |
| AC12 | R24; C6; N7; KICKOFF §3 Sensitive topics as narrowed (HANDOFF decision 2026-12-22) |
| AC13 | R24 |
| AC14 | SPEC F2 step 3; R7, R8 |
| AC15 | R7; owner 2026-12-22 (Q5) |
| AC16 | R7; SPEC F11 success; owner 2026-12-22 (Q6) |
| AC17 | R7; owner 2026-12-22 (Q6) |
| AC18 | SPEC F2 step 4; R15, R35, R45; N2; owner 2026-12-22 (Q7); owner 2026-12-23 (Q8, Q9); owner-delegated 2026-12-22 (D2) |
| AC19 | R45; owner 2026-12-22 (Q7); owner-delegated 2026-12-22 (D2); assumption A7 |
| AC20 | N2; owner 2026-12-22 (Q3) |
| AC21 | owner 2026-12-22 (Q3); owner-delegated 2026-12-22 (D2) |
| AC22 | R45; SPEC F5; N3; owner 2026-12-22 (Q1); owner 2026-12-23 (Q8, Q9); assumption A6 |
| AC23 | R45, R49; SPEC F4; owner 2026-12-22 (Q1) |
| AC24 | R45; R24; N7; owner 2026-12-22 (Q2); owner-delegated 2026-12-22 (D1); feature-02-order-curriculum AC40 (`p2-q3` round 1, Low 11) |
| AC25 | SPEC F2 step 5 and success; R7, R24 ("generation never waits for the user"); N4 |
| AC26 | SPEC F2 step 5 and success; SPEC F9 success; R7; N4 |
| AC27 | SPEC F2 failure modes (too few credits); R7; assumptions A4, A5 |
| AC28 | SPEC F9 failure modes |
| AC29 | R24 (the choice recorded with the order); R7; SPEC F11 (the admin sees every book and payment) |
