# Known issues — feature 08, library

> Folded by `p0f-55-lean-review` on 2026-12-28 from the 7 open `p2-09-feature-08-library.…` follow-up cards
> (`.f1-print-interior-covers.m*` and `.l1` included), under `factory/standards/review-loop.md` §Follow-up cards. One
> entry per card: its id, severity, source, title, Goal and acceptance criteria, copied word for word. "This card" in a
> criterion means the entry.

## INDEX
1. [How to use this list](#how-to-use-this-list) — read first, when you plan or build feature 08
2. [Medium](#medium) — 6 entries; print files (colour, bleed, spine, covers) and a `p2-15` record
3. [Low](#low) — 1 entry; a download that outlives its link

## How to use this list

- Read it when you plan (Phase 5) or build (Phase 6) feature 08, beside
  [feature-08-library.md](feature-08-library.md). Its Phase 5 planning card lists this file in `Files to load`.
- An entry that still applies becomes a criterion of a code card, citing its card id; one that no longer applies is
  dropped with a line why, on the planning card. No card is filed per entry.
- `p2-15`, which the criteria name, is done: an owner answer goes into [ANSWERS-F07-F12.md](../ANSWERS-F07-F12.md),
  as `p2-15`'s did. The cards themselves are in `board/done/` once released.
- The print entries meet `p4-10` (print files); read them with its result.

## Medium

### f1.m2-interior-vs-screen-pages
`p2-09-feature-08-library.f1-print-interior-covers.m2-interior-vs-screen-pages` · Medium · review of p2-09-feature-08-library.f1-print-interior-covers round 1, 2026-12-22 (finding 2, Medium)
**Feature 08: "page for page the screen PDF" against the print interior's bleed and margins**

AC15 says the print interior is "page for page" the screen PDF except two pages, which reads as identical pages, while AC18 gives the interior bleed and inner margins by page count (mirrored for Urdu, feature-12 AC17) that the screen PDF need not have.

- [ ] AC1 — AC15 says what "page for page" compares (the same content in the same order, one page for one page) and that page size, bleed and margins follow AC18 for the interior; traced to the existing sources.

### f1.m3-p2-15-reads-d3
`p2-09-feature-08-library.f1-print-interior-covers.m3-p2-15-reads-d3` · Medium · review of p2-09-feature-08-library.f1-print-interior-covers round 1, 2026-12-22 (finding 3, Medium)
**p2-15 must read D3, not the parent's Q1 row, for the print interior**

The parent card's closed "Owner answers for p2-15" Q1 row still says "N3's print-ready PDF is the print interior, covers included (A4)"; only its "A4 (OPEN)" row and the f1 card's D3 override it, and `p2-15`'s `depends_on` does not name the f1 card.

- [ ] AC1 — `p2-15` lists `p2-09-feature-08-library.f1-print-interior-covers` among the cards whose owner answers it carries, and says D3 replaces the parent's Q1 "covers included" wording (a dated note, the closed record unchanged).

### m1-small-text-black-vs-template
`p2-09-feature-08-library.m1-small-text-black-vs-template` · Medium · review of p2-09-feature-08-library round 1, 2026-12-22 (finding 4, Medium)
**Feature 08: 100% black small print text against the templates' colours**

AC18 requires all print-interior text of 24 pt or below in 100% black (IngramSpark, `book-design` C6.5), while the print files are colour only (owner Q15), N5 holds every PDF to its type template's colours, and AC14/AC15 require the same pages in every file. Coloured 10 to 18 pt text in a template (tip labels, picture-book text) would fail AC18, or fail N5 and AC15 if dropped from the print file only.

- [ ] AC1 — The owner chooses (spec-interview, or "owner-delegated" if delegated) between limiting every template's text of 24 pt or below to 100% black, letting the print interior differ from the screen PDF in text colour only, or not applying IngramSpark's rule; the feature file's AC18 (and AC15 if it changes) follows, traced to that answer.
- [ ] AC2 — The answer is recorded on this card for `p2-15` to carry into SPEC.md (N5, F5) and for feature-05.

### m2-bleed-whole-file
`p2-09-feature-08-library.m2-bleed-whole-file` · Medium · review of p2-09-feature-08-library round 1, 2026-12-22 (finding 5, Medium)
**Feature 08: bleed per page or for the whole print file, and margins on full-bleed art**

AC18 gives bleed "where art reaches the page edge", page by page, and margins of 0.5 in "on every side". KDP sets up the whole file with bleed when any page has art to the edge (`book-design` C6.3, not on research/INDEX.md's citable list: check its status first), and the text does not say whether the margin applies to art at the edge. A test writer either accepts mixed page sizes, which KDP refuses, or fails every full-bleed picture-book page on the margin.

- [ ] AC1 — AC18 says whether bleed applies to every page once any page has art to the edge, and that margins apply to text and not to edge-to-edge art; each traced to a citable research claim or an owner answer (asked, or "owner-delegated").
- [ ] AC2 — Any SPEC change is recorded on this card for `p2-15`.

### m3-kdp-ink-for-spine
`p2-09-feature-08-library.m3-kdp-ink-for-spine` · Medium · review of p2-09-feature-08-library round 1, 2026-12-22 (finding 6, Medium)
**Feature 08: which KDP colour ink the wrap cover's spine width follows**

AC19 sizes the wrap cover's spine by the chosen printer's rule "in colour on white paper", but KDP offers both standard colour and premium colour (`book-design` C6.1), and whether their spine rules differ is not in research (UNVERIFIED). (The page count the spine uses, the print interior's, was settled in the round-1 fixes.) A builder and a test writer may pick different inks, and a user's KDP setup then gets a cover of the wrong width.

- [ ] AC1 — Research (or the owner, by spec-interview or "owner-delegated") settles whether KDP's standard and premium colour give different spine widths; if they do, AC19 names the ink, or lets the user pick it, traced to the source or the answer.
- [ ] AC2 — Any SPEC change is recorded on this card for `p2-15`.

### m4-wrap-cover-stored-or-made
`p2-09-feature-08-library.m4-wrap-cover-stored-or-made` · Medium · review of p2-09-feature-08-library round 1, 2026-12-22 (finding 7, Medium)
**Feature 08: are both printers' wrap covers stored, or made when asked for**

The printer is chosen at download (owner Q14), so each version may have two wrap covers (KDP and IngramSpark). The file says "four files" and does not say whether both covers are made and kept with the version, or one is made when asked for. The feature-03 and feature-08 builders cannot tell which files generation makes, and AC22's "stored file of a format" is ambiguous for the cover.

- [ ] AC1 — The feature file states, from an owner answer (asked, or "owner-delegated"), what a version's stored files are for the wrap cover, and AC22 says how a cover that cannot be served is made again; traced to that answer.
- [ ] AC2 — The answer is recorded on this card for `p2-15` (R9, F3 step 4).

## Low

### l1-link-expiry-mid-download
`p2-09-feature-08-library.l1-link-expiry-mid-download` · Low · review of p2-09-feature-08-library round 1, 2026-12-22 (finding 8, Low)
**Feature 08: a download started before the 15-minute link expiry ends**

AC9 says a link "downloads the file for 15 minutes", without saying whether a download that starts before the 15 minutes end but finishes after them must complete. A large colour PDF started at minute 14 may be cut off, and tests cannot tell whether that is right.

- [ ] AC1 — AC9 and AC10 say whether the 15 minutes bound the start of a download or its end, traced to the owner's Q12 answer or a new answer (asked, or "owner-delegated").
