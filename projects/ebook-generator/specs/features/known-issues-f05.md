# Known issues — feature 05, book types

> Folded by `p0f-55-lean-review` on 2026-12-28 from the 11 open `p2-06-feature-05-book-types.…` follow-up cards, under
> `factory/standards/review-loop.md` §Follow-up cards. One entry per card: its id, severity, source, title, Goal and
> acceptance criteria, copied word for word. "This card" in a criterion means the entry.

## INDEX
1. [How to use this list](#how-to-use-this-list) — read first, when you plan or build feature 05
2. [Medium](#medium) — 5 entries; each can change a criterion of `feature-05-book-types.md`, two touch cost and images
3. [Low](#low) — 6 entries; traces, terms, table columns, card records

## How to use this list

- Read it when you plan (Phase 5) or build (Phase 6) feature 05, beside
  [feature-05-book-types.md](feature-05-book-types.md). Its Phase 5 planning card lists this file in `Files to load`.
- An entry that still applies becomes a criterion of a code card, citing its card id; one that no longer applies is
  dropped with a line why, on the planning card. No card is filed per entry.
- `p2-15`, which the criteria name, is done: an owner answer goes into [ANSWERS-F01-F06.md](../ANSWERS-F01-F06.md),
  as `p2-15`'s did. The cards themselves are in `board/done/` once released.

## Medium

### m1-picture-extras-per-book
`p2-06-feature-05-book-types.m1-picture-extras-per-book` · Medium · review of p2-06-feature-05-book-types round 1, 2026-12-23 (finding 3, Medium)
**Feature 05: picture-book extras per book vs feature-04 AC8**

AC17 and AC19 put a picture book's extras once per book, but feature-04 AC8 checks extras in every chapter, and feature-02 AC6/AC7 offer extras "after each chapter" to picture books too; the handoff names neither file.

- [ ] AC1 — The conflict with feature-04 AC8 and feature-02 AC6/AC7 is resolved: feature-05 states how the per-chapter check applies to a picture book, and the change each sibling file and SPEC F2/R2 needs is recorded for `p2-15`. Any choice with more than one real answer goes to the owner (spec-interview), or is recorded as "owner-delegated" if delegated.
- [ ] AC2 — Any owner answer, and any change another feature file or SPEC.md needs, is recorded on this card for `p2-15`.

### m2-page-size-bleed-files
`p2-06-feature-05-book-types.m2-page-size-bleed-files` · Medium · review of p2-06-feature-05-book-types round 1, 2026-12-23 (finding 4, Medium)
**Feature 05: page size vs bleed, wrap cover and fixed EPUB**

AC24 gives "any of its PDFs" exactly the type's page size, but feature-08 AC18 adds 0.125 in bleed to a print interior with art to the edge, the wrap cover is a PDF sized by its spine, and a fixed-layout EPUB has no page size in inches.

- [ ] AC1 — AC24 names the trim size per file: screen PDF, print interior (trim plus feature-08 AC18's bleed where art reaches the edge), the wrap cover excluded (feature-08 AC19), and what a fixed-layout EPUB keeps (the page shape). Any choice with more than one real answer goes to the owner (spec-interview), or is recorded as "owner-delegated" if delegated.
- [ ] AC2 — Any owner answer, and any change another feature file or SPEC.md needs, is recorded on this card for `p2-15`.

### m3-required-images-vs-n1
`p2-06-feature-05-book-types.m3-required-images-vs-n1` · Medium · review of p2-06-feature-05-book-types round 1, 2026-12-23 (finding 5, Medium)
**Feature 05: required images per page vs N1's Basic cost**

Q11 makes every picture-book page and every case photo a required image in every tier, so a 50-page Basic picture or case book needs about 40 to 45 images, while N1 caps a Basic book at ₹10 including images; the handoff does not tell `p2-15` or the owner.

- [ ] AC1 — The tension between Q11 and N1 / C8 is stated in feature-05 and recorded for `p2-15` (and Phase 4's cost model), with the owner asked (or owner-delegated) whether Basic picture and case books are exempt, priced apart, or left to Phase 4's measurement. Any choice with more than one real answer goes to the owner (spec-interview), or is recorded as "owner-delegated" if delegated.
- [ ] AC2 — Any owner answer, and any change another feature file or SPEC.md needs, is recorded on this card for `p2-15`.

### m8-overflow-continuation-page
`p2-06-feature-05-book-types.m8-overflow-continuation-page` · Medium · review of p2-06-feature-05-book-types round 2, 2026-12-23 (finding 1, Medium)
**Feature 05: a saved overflow's continuation page vs AC12, AC15, AC21**

AC30/D3 let a user's edit saved past its warning run a case over two pages or continue a picture-book page onto the next page, but the preamble applies AC12 (one page per case), AC15 (a picture on every content page) and AC21 (every required place filled) to every version, the user's edits included; whether a continuation page needs a picture is unstated.

- [ ] AC1 — feature-05 states which criteria a continuation page made by AC30 is exempt from, and whether it is a content page needing a picture (a free text edit cannot make an AI image). Any choice with more than one real answer goes to the owner (spec-interview), or is recorded as "owner-delegated" if delegated.
- [ ] AC2 — Any owner answer, and any change another feature file or SPEC.md needs, is recorded on this card for `p2-15`.

### m9-tier-count-fixed-place-types
`p2-06-feature-05-book-types.m9-tier-count-fixed-place-types` · Medium · review of p2-06-feature-05-book-types round 2, 2026-12-23 (finding 2, Medium)
**Feature 05: tier image count for types with no optional places**

A5 bounds the tier's count T by required + optional places, but case books and picture books have no optional places, so T would have to equal a required count that changes with N and the number of cases and is the same in every tier; the handoff passes on only the lower bound.

- [ ] AC1 — feature-05 says how the tier's image count applies to case books and picture books (with the owner, or owner-delegated, where it is a choice), and the rule is recorded for `p2-15` and Phase 4 alongside feature-06 AC7. Any choice with more than one real answer goes to the owner (spec-interview), or is recorded as "owner-delegated" if delegated.
- [ ] AC2 — Any owner answer, and any change another feature file or SPEC.md needs, is recorded on this card for `p2-15`.

## Low

### m4-n5-template-values
`p2-06-feature-05-book-types.m4-n5-template-values` · Low · review of p2-06-feature-05-book-types round 1, 2026-12-23 (finding 6, Low)
**Feature 05: AC9 checks N5 only book against book**

AC9 compares two books with each other, never with the template's values, and N5's reflowing-EPUB half is not pointed to feature-04 AC14.

- [ ] AC1 — AC9 compares pages with the template's values and points to feature-04 AC14 for N5, the reflowing-EPUB half included. Any choice with more than one real answer goes to the owner (spec-interview), or is recorded as "owner-delegated" if delegated.
- [ ] AC2 — Any owner answer, and any change another feature file or SPEC.md needs, is recorded on this card for `p2-15`.

### m5-research-trace-wording
`p2-06-feature-05-book-types.m5-research-trace-wording` · Low · review of p2-06-feature-05-book-types round 1, 2026-12-23 (finding 7, Low)
**Feature 05: traces that lean on research beyond its safe form**

AC6 cites C5.7 for "3 or 4 short paragraphs" though C5.7's safe form says four; D5 cites C4.2 for 8.5×8.5 in picture books though C4.2 names colouring and art activity books; AC8 cites C5.5 without "(not followed)".

- [ ] AC1 — Each trace cites research only in its safe form and marks where the choice (D1, D5, Q9) is the real source. Any choice with more than one real answer goes to the owner (spec-interview), or is recorded as "owner-delegated" if delegated.
- [ ] AC2 — Any owner answer, and any change another feature file or SPEC.md needs, is recorded on this card for `p2-15`.

### m6-subtitle-content-page
`p2-06-feature-05-book-types.m6-subtitle-content-page` · Low · review of p2-06-feature-05-book-types round 1, 2026-12-23 (finding 8, Low)
**Feature 05: subtitle, 'content page' and picture-book answer key**

AC5 always requires a subtitle while AC4 says "when there is one"; a picture book's "content page" is undefined (title, copyright, "Let's talk and play", answer-key pages?); AC20 groups answers under each chapter's title, which does not fit a picture book's single set of extras.

- [ ] AC1 — AC5 shows the subtitle only when there is one; "content page" is defined in Terms; AC20 says how a picture book's answer key is grouped. Any choice with more than one real answer goes to the owner (spec-interview), or is recorded as "owner-delegated" if delegated.
- [ ] AC2 — Any owner answer, and any change another feature file or SPEC.md needs, is recorded on this card for `p2-15`.

### m7-open-questions-columns
`p2-06-feature-05-book-types.m7-open-questions-columns` · Low · review of p2-06-feature-05-book-types round 1, 2026-12-23 (finding 9, Low)
**Feature 05: Open questions table columns**

The Open questions table drops the template's "Asked of Amit on <date>" column and puts the date inside each answer.

- [ ] AC1 — The table has the template's columns, each date in its own column. Any choice with more than one real answer goes to the owner (spec-interview), or is recorded as "owner-delegated" if delegated.
- [ ] AC2 — Any owner answer, and any change another feature file or SPEC.md needs, is recorded on this card for `p2-15`.

### m10-card-line-count
`p2-06-feature-05-book-types.m10-card-line-count` · Low · review of p2-06-feature-05-book-types round 2, 2026-12-23 (finding 3, Low)
**Feature 05: card records 274 lines, file has 281**

The card's What changed table gives the file as 274 lines; after the round-1 fixes it is 281.

- [ ] AC1 — The card's record matches the file's line count. Any choice with more than one real answer goes to the owner (spec-interview), or is recorded as "owner-delegated" if delegated.
- [ ] AC2 — Any owner answer, and any change another feature file or SPEC.md needs, is recorded on this card for `p2-15`.

### m11-d3-date
`p2-06-feature-05-book-types.m11-d3-date` · Low · review of p2-06-feature-05-book-types round 2, 2026-12-23 (finding 4, Low)
**Feature 05: D3's delegation date**

D3 was re-chosen in the round-1 fix on 2026-12-23 but carries "owner-delegated 2026-12-22".

- [ ] AC1 — D3's label carries the date it was chosen, and the trace rows match. Any choice with more than one real answer goes to the owner (spec-interview), or is recorded as "owner-delegated" if delegated.
- [ ] AC2 — Any owner answer, and any change another feature file or SPEC.md needs, is recorded on this card for `p2-15`.
