---
id: p1-02-research-book-design
title: Research ebook interior and cover design conventions for the book types
phase: 1
agent: researcher
status: done
modules: []
depends_on: []
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-312bee73
claimed_at: 2026-12-19T22:36:08+0530
branch: card/p1-02-research-book-design
created: 2026-12-19
---

# p1-02-research-book-design — Research ebook interior and cover design conventions for the book types

## INDEX
1. [Goal](#goal)
2. [Questions to answer](#questions-to-answer)
3. [Acceptance criteria](#acceptance-criteria)
4. [Files to load](#files-to-load)
5. [Out of scope](#out-of-scope)
6. [Pre-flight](#pre-flight)
7. [Review](#review)
8. [Handoff log](#handoff-log)

## Goal

Collect the concrete layout conventions the deterministic templates must implement, per book type (course/workbook, and reference/case book as in KICKOFF §3), so Phase 3 designs rest on convention rather than taste.

## Questions to answer

1. For a visual/practical workbook: typical trim size, margins, type scale, words per page, image-to-text ratio.
2. For a reference/case book (complaint → diagnosis → investigations → treatment → advice → follow-up → complications): how is a repeating per-case layout usually structured?
3. What front and back matter is conventional (TOC, copyright, disclaimer, about the author, back cover)?
4. How many words per page should a template assume, by trim size and type scale? This number drives the page-count guarantee — cite it.
5. What are the practical constraints of the common distribution formats (print-on-demand trim sizes, PDF/X, EPUB reflow)?
6. ZebraLearn (brand orange #FF5612) and digitotal.store: what do their preview pages actually do, page by page?

## Acceptance criteria

- [x] AC1 — `projects/ebook-generator/research/book-design.md` exists, opens with a priority-sorted INDEX, and is ≤300 lines (split by question if longer).
- [x] AC2 — Every claim carries a source URL **and** a retrieval date, or a visible `UNVERIFIED` tag with a note on how it could be verified.
- [x] AC3 — Claims are grouped into clusters of 3–7 with stable ids (`C1.1`…), so one verifier can check one cluster independently.
- [x] AC4 — Each question above is answered, or explicitly listed under "Open questions / needs measurement" with the prototype that would settle it.
- [x] AC5 — Vendor promises are labelled separately from observed behaviour, and the file contains **no recommendations** — facts only.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/researcher.md` | role |
| `factory/skills/research-with-verification/SKILL.md` | method |
| `factory/standards/index-first.md` | document shape |
| `projects/ebook-generator/research/INDEX.md` | what already exists; do not duplicate |
| `KICKOFF.md` §9, §10 | the open risks and the reference links |

## Out of scope

- Choosing our themes → Phase 3.
- PDF rendering mechanics → `p1-03-research-pdf-rendering`.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-research.md`'s checklist on 2026-12-19, 0 items fixed.

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-research`
- Round 1: 2026-12-19, independent `reviewer-research` agent

```
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | projects/ebook-generator/research/book-design.md:105 (C6.1) | "KDP paperbacks: 24 pages minimum; the maximum depends on size, ink and paper" is wrong for standard colour ink. KDP's trim tables give **72-600** pages for "Standard color ink & white paper". The cited page (G201834180) shows this for 5x8. The sister page G201857950 shows it for every size that offers standard colour, including 6x9 and 8.5x11. Only black and premium colour start at 24. G201857950 also lists standard colour as not available at 8.27x11.69 (A4). KDP's prose does say "the minimum page count is 24 pages", but its tables override that for standard colour. The claim is marked Rule / High confidence with no caveat. | A print-export spec takes 24 as the floor. A 24-71 page illustrated colour workbook passes our validation, but falls below KDP's published minimum for standard colour ink. |
| 2 | High | book-design.md:159, also :22 | An `UNVERIFIED` claim is restated as fact. C4.7 says only that no ratio "was found in two searches" (Low confidence). Line 159 says "Nobody publishes one (C4.7)", and line 22 says "No source gives an image-to-text ratio or a words-per-page figure for visual workbooks". Neither line carries the tag. C4.7 does not support a universal negative. | The brief is marked "read this first". A Phase 3 author reads it and writes "no published norm exists" into a spec as settled. `p1-07` checks claim rows, so it would grade C4.7 and never catch the stronger wording. |
| 3 | Medium | book-design.md:25 | The words-per-page brief shows the dissenting source only at 6x9. It gives "about 240-260 at 5x8" with no caveat, but C1.4 gives 200 at 5x8. It also omits the observed ranges in C1.2 (170-335 at 5x8, 250-440 at 6x9). | A spec author sizing a 5x8 book from the brief thinks the sources agree, and sets the page-count tolerance too tight. |
| 4 | Medium | book-design.md:38 (covers C1.5) | "All figures are for pages full of running text. None is for pages with images or boxes" has no source for MakePDFBook. Its page never says what its pages contain. It does say the PDF has a contents page, and its table fits a fixed overhead of about 3 pages plus 100 words per A5 page (5,000 words = 53 pages, 10,000 = 103, 20,000 = 203). Line 25 repeats the framing by listing the figure under "Full text pages". | A template author treats 100 (A5) and 154 (A4) as measured text-only density and compares them directly with the 240-390 figures, though the basis is unknown. |
| 5 | Medium | book-design.md:22 | The brief says "inner margin about 0.75 in". C4.3 says **at least** 0.75 in for glued workbooks and 0.5 in for wire-bound, from one printer. The minimum, the binding condition and the single-vendor origin are all lost. | A workbook template treats 0.75 in as a typical value that can go lower, and a glued book loses content in the spine. |
| 6 | Low | book-design.md:108 (C6.4) | "Spine text needs at least 79 pages" cites two KDP pages that disagree, and the claim does not say so. G201953020 says "at least 79 pages"; G201857950 says "more than 79 pages". | Only a book of exactly 79 pages is affected. |

Notes:
- Opened, supports its claims: Gatekeeper, ebookpbook, BB eBooks, publishing.co.uk, MakePDFBook (C1.5 division is correct: 100, 154, 91, 136); KDP GVBQ3CMEQW3W2VL6, G201953020, G202145060, GDDYZG2C7RVF5N9J, GH4DRT75GWWAGBTU, GZ8BAXASXKB5JVML, G75V4YX5X8GRGXWV; IngramSpark, Pothi, PrintNinja, Hadley House, Inkfluence, Practical Typography (3 pages), Wiley, Perlego, Kindlepreneur, Reedsy, Digitotal text. C1.1-C1.6, C2.1-C2.6, C6.2, C6.3, C6.5-C6.7 and C7.2-C7.4 match. KDP G201834180 and G201857950 gave findings 1 and 6. WebFetch returns a model's extract, so re-read the KDP table when fixing finding 1.
- C4.7: I have no search tool, so I could not repeat the two searches. None of the three C4 sources gives a ratio or words-per-page figure, which fits "not found" but does not prove "nobody publishes one".
- Could not check, not graded as wrong: C8, C9, C5.6 and C5.7 describe images. ZebraLearn's fetched text had only title and navigation, so the 270 and 436 page counts and #FF5612 are unchecked. Digitotal's text confirms C3.3 and C9.6 and contradicts nothing in C9. The Pressbooks guide (C5.1, C5.2) returned 403; W3C EPUB (C7.1) was not opened.
- Contract otherwise met: 54 claims in 9 clusters of 4-7, dated sources, vendor and seen labels, all six questions answered or listed as open, 171 lines. The book-design rows of research/INDEX.md pass: clusters, line count and "read it when" match the file.
```

**Fixes after round 1** (Critical and High only)

| Finding | Reproduced? | Change | Verified by |
|---|---|---|---|
| 1 | Yes: KDP's raw tables on both pages give 72 - 600 for standard colour at 5×8, 5.5×8.5, 6×9, 7×10 and 8.5×11, and "Not available" at A4 | C6.1 gives the limits by ink, names the conflict with KDP's own prose, and cites both pages | Read the tables from the page HTML, not a summary |
| 2 | Yes: lines 22 and 159 said more than C4.7 supports | Both now say two searches found none, tagged `UNVERIFIED` | Searched the file for "nobody", "no source", "none" and "no published": no other line outruns its claim |

The handoff line below, "No published image-to-text ratio exists", has the same fault. Read
it as "none was found in two searches". Findings 3 to 6 are in `p1-10-book-design-follow-ups`.

- Round 2: 2026-12-19, independent `reviewer-research` agent

```
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | projects/ebook-generator/research/book-design.md:23 | The brief says the seven-part order "matches Digitotal's sales page" and cites C9. It leaves out C9.3: on the pages actually seen there was no "Investigations" heading, and tests sat in a column headed "Advice". | A Phase 3 author who reads only the brief thinks the observed pages use the KICKOFF §3 seven-part layout. C9.3 says they differ. |
| 2 | Medium | book-design.md:22 | The workbook row gives "body type in print 10–12 pt" as a workbook norm. Its claim, C2.5, is general typography advice. The file's own workbook source (Hadley House, cited for C4.1 and C4.5) says type size "depends entirely on your audience" and gives 14–24 pt for children. No C4 claim covers workbook type size, and it is not listed as open. | A workbook template takes 10–12 pt as a sourced workbook convention. For a children's workbook that is below what the cited workbook guide advises. |
| 3 | Medium | book-design.md:24 | "Disclaimers **usually** sit on the copyright page" says more than C5.5, which calls a disclaimer "an optional item" there. Kindlepreneur and Reedsy both place it on that page, but the extracts I got give no frequency. C5.6 reports a disclaimer on every Digitotal case page seen, and the brief omits that. | A spec author puts the medical disclaimer only on the copyright page, and misses that the one case book observed repeats it on each case page. |
| 4 | Low | book-design.md:158 | "C1 covers text-only pages" repeats the unsupported framing in round 1 finding 4. `p1-10` AC2 names only the note above C1 and brief row 4, so this line would survive that card. | `p1-10` closes with the wording still in the open-questions table. |

Notes:
- Round 1 fixes hold. Finding 1: KDP's tables give standard colour 72–600 at 5×8 (both pages) and at 5.5×8.5, 6×9, 7×10 and 8.5×11 (G201857950), and "Not available" at 8.27×11.69. They also confirm black and premium from 24, the 828 top limit, the custom size limits and 6×9 as most common. The flat "24 pages" text is there too, so C6.1 is right. Finding 2: lines 22 and 159 now match C4.7 and carry the tag. I found no new error in either fix.
- Opened, and supports its claims: W3C EPUB 3.3 (C7.1: reflow by default, `pre-paginated` as a declared mode); KDP GDDYZG2C7RVF5N9J (C5.3, C5.4) and GVBQ3CMEQW3W2VL6 (C6.2, C6.3); PrintNinja (C4.2–C4.4); Hadley House (C4.1, C4.5); Kindlepreneur and Reedsy (C5.5); Digitotal text (C3.3, C9.6). WebFetch returns a model's extract, not raw HTML.
- Could not check, not graded as wrong: C5.1 and C5.2 (the Pressbooks guide returned 403 again, so neither round has opened it; `p1-07` needs another way in). C5.6, C5.7, C8 and C9 describe images: ZebraLearn's fetched text had only titles and navigation, and I could see only the first frame (the cover) of Digitotal's first preview GIF. I could not repeat the C4.7 searches. I did not reopen the C1, C2, C3.1, C3.2, C3.4, C4.6, C6.5, C6.6 or C7.2–C7.4 sources, or the G202145060 and G201953020 pages behind C6.4 and C6.7.
- Round 1 findings 3 to 6: none looks graded too low. G201857950 does say "more than 79 pages", which confirms finding 6.
- Contract met: 54 claims in 9 clusters of 4–7, each dated and sourced or tagged; all six questions answered or listed as open; 171 lines. The book-design rows in research/INDEX.md match the file. Findings 1 to 4 are new and not in `p1-10`.
```


## Handoff log

- 2026-12-19 phase-0-setup: card created.
- 2026-12-19 s-Prashants-MacBook-Pro-312bee73: claimed.
- 2026-12-19 s-Prashants-MacBook-Pro-312bee73: wrote research/book-design.md (9 clusters, 54 claims) from public pages and the two sites' preview pages. No published image-to-text ratio exists for visual workbooks; it is listed as open. Next: independent review by `reviewer-research`.
- 2026-12-19 s-Prashants-MacBook-Pro-312bee73: released to review/. book-design.md ready for round 1
- 2026-12-19 s-Prashants-MacBook-Pro-312bee73: released to in-progress/. round 1 FAIL: fixing two High findings
- 2026-12-19 s-Prashants-MacBook-Pro-312bee73: fixed both High findings from round 1; the rest are in p1-10. Next: round 2 by a fresh `reviewer-research`.
- 2026-12-19 s-Prashants-MacBook-Pro-312bee73: released to review/. round 1 High findings fixed; ready for round 2
- 2026-12-19 s-Prashants-MacBook-Pro-312bee73: released to done/. round 2 PASS; follow-ups in p1-10
