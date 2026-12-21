# Research — Ebook interior and cover design conventions

> Cards `p1-02`, `p1-10`, `p1-15`, `p1-19` and `p1-27` (2026-12-21). Sources retrieved **2026-12-19**; those behind the later corrections
> were re-read on **2026-12-20**. Checked by a second party: the verdict on each claim is in [verification-book-design.md](verification-book-design.md). No book was bought: preview pages were viewed on the sellers' own sites.

## INDEX
1. [Answers in brief](#answers-in-brief) — read this first; each line names its claims
2. [C1 — Words per page](#c1--words-per-page) — when specifying or testing the page-count guarantee
3. [C2 — What moves the page count](#c2--what-moves-the-page-count) — when a rendered book is too long or too short
4. [C3 — The per-case layout](#c3--the-per-case-layout-in-reference-books) — when templating a reference or case book
5. [C4 — Workbook conventions](#c4--workbook-conventions) — when templating a course or workbook
6. [C8 — ZebraLearn pages](#c8--zebralearn-preview-pages-as-seen) and [C9 — Digitotal pages](#c9--digitotal-preview-pages-as-seen) — when designing a theme
7. [C5 — Front and back matter](#c5--front-and-back-matter) — when building the page order
8. [C6 — Print files](#c6--print-on-demand-constraints) and [C7 — EPUB and Kindle](#c7--epub-and-kindle-reflow) — when choosing sizes or exports
9. [Open questions](#open-questions--needs-measurement)
10. [Questions this file answers](#questions-this-file-answers) and [how to read the tables](#how-to-read-the-tables)

## Answers in brief

| Question | Answer | Claims |
|---|---|---|
| 1. Workbook norms? | Letter size (8.5×11 in) in North America, A4 elsewhere; inner margin at least 0.75 in for glued workbooks and 0.5 in for wire-bound, from one printer. Type size: 14–24 pt for children, from one guide; no figure for adult workbooks was found (10–12 pt is general advice for print, C2.5). `UNVERIFIED`: two searches found no image-to-text ratio or words-per-page figure for visual workbooks (C4.7) | C4 |
| 2. Repeating case layout? | The same headings in the same order for every condition, often one condition per page or per two-page spread. The seven-part order in KICKOFF §3 matches Digitotal's sales page, but not the pages seen: they have no "Investigations" heading, and tests sit under "Advice" (C9.3) | C3, C9 |
| 3. Front and back matter? | Half title, title, copyright, dedication, contents, then foreword, preface and introduction if the book has them, then text (C5.1); then appendix, notes, glossary, bibliography or references, contributors, illustration credits if they are not in captions or elsewhere, and index (C5.2). KDP's page also lists an author bio among the back matter (C5.4). One guide lists a disclaimer as optional on the copyright page; the one case book seen repeats a short one on every case page seen (C5.5, C5.6) | C5 |
| 4. Words per page? | The sources disagree. Averages: 200 to 260 at 5×8 in and 250 to 390 at 6×9 in. One formatter's own finished books commonly range from 170 to 335 at 5×8 and 250 to 440 at 6×9. One Indian AI book seller's table works out at about 100 on A5 and 150 on A4, without saying what those pages contain | C1 |
| 5. Format constraints? | Print: exact page size, embedded fonts, 300 DPI, an inner margin that grows with page count. EPUB: the reader controls type size, so a fixed page count does not carry over | C6, C7 |
| 6. What do the two sites' pages do? | ZebraLearn mixes short text with annotated screenshots and diagrams. Digitotal puts one full case on one page with icons and a photo | C8, C9 |

## How to read the tables

**Kind:** `Rule` = a platform's published requirement. `Vendor` = a company's statement
about its own product or practice, not checked in use. `Guide` = advice from a designer or
publisher's guide. `Seen` = observed by the researcher on the live page. **Confidence** is
how clearly the source supports the claim.

## C1 — Words per page

C1.1 to C1.4 are general estimates. Only C1.2 and C1.3 talk about novels. None is stated for pages with images or
boxes. MakePDFBook (C1.5) does not say what its pages contain.

| id | Claim | Source | Kind | Confidence |
|---|---|---|---|---|
| C1.1 | Gatekeeper Press, 11.5 pt with standard margins: 240–260 (5×8), 300–330 (5.5×8.5), 360–390 (6×9), 450–490 (7×10), 620–680 (8.5×11) | https://kb.gatekeeperpress.com/help/how-many-pages-will-my-book-be | Vendor | High |
| C1.2 | Ebookpbook, from its own finished books: average 240 at 5×8 (common range 170–335), 290 at 5.5×8.5 (210–400), 345 at 6×9 (250–440) | https://www.ebookpbook.com/2026/06/30/estimate-book-page-count/ | Vendor | High |
| C1.3 | BB eBooks' rule of thumb for novels: 250 at 5×8, 290 at 5.5×8.5, 340 at 6×9 | https://bbebooksthailand.com/blog/print-page-count.html | Vendor | High |
| C1.4 | A UK calculator assumes fewer: 200 at 5×8, 225 at 5.5×8.5, 250 at 6×9, 300 at 7×10, plus about 10 pages of front and back matter | https://publishing.co.uk/tools/word-count-to-page-count/ | Vendor | High |
| C1.5 | MakePDFBook equates 30,000 words with about 300 A5 pages at 9.5 pt, or about 195 A4 pages at 11 pt. Dividing gives about **100 words per A5 page** and **154 per A4 page** (30,000÷300; 30,000÷195). Its 3,000-word row gives 91 and 136. Our reading, not the page's: its A5 rows up to 20,000 words all fit 3 fixed pages plus 1 page per 100 words | https://makepdfbook.com/ | Vendor | High |
| C1.6 | Three of these sources call their figures estimates only: the exact count is known only after the book is laid out | https://kb.gatekeeperpress.com/help/how-many-pages-will-my-book-be · https://www.ebookpbook.com/2026/06/30/estimate-book-page-count/ · https://publishing.co.uk/tools/word-count-to-page-count/ | Vendor | High |

At 6×9 the published averages run from 250 to 390 words. MakePDFBook's page does not say
why its figures are so much lower.

## C2 — What moves the page count

| id | Claim | Source | Kind | Confidence |
|---|---|---|---|---|
| C2.1 | Same 25,000-word novel, type size only: 100 pages at 11 pt, 107 at 11.5, 120 at 12, 128 at 12.5 | https://bbebooksthailand.com/blog/print-page-count.html | Vendor | High |
| C2.2 | Same novel at 11 pt, line spacing only: 88 pages with no extra leading, 93 at 5%, 97 at 10%, 100 at 15%, 103 at 20% | https://bbebooksthailand.com/blog/print-page-count.html | Vendor | High |
| C2.3 | Same novel at 5×8, outer margin only: 100 pages at 0.5 in, 108 at 0.6, 122 at 0.75, 133 at 0.85, 158 at 1 in | https://bbebooksthailand.com/blog/print-page-count.html | Vendor | High |
| C2.4 | Example of the range: a 70,000-word novel at 5.5×8.5 is about 240 pages on average, about 330 with larger, looser type and about 175 set densely | https://www.ebookpbook.com/2026/06/30/estimate-book-page-count/ | Vendor | High |
| C2.5 | Print body text: 10–12 pt, line spacing 120–145% of the type size, 45–90 characters per line | https://practicaltypography.com/point-size.html · https://practicaltypography.com/line-spacing.html · https://practicaltypography.com/line-length.html | Guide | High |
| C2.6 | Butterick says line spacing affects a document's length more than point size does | https://practicaltypography.com/line-spacing.html | Guide | High |

## C3 — The per-case layout in reference books

| id | Claim | Source | Kind | Confidence |
|---|---|---|---|---|
| C3.1 | *Medicine at a Glance* presents every topic as a double-page spread, with diagrams supported by short text | https://www.wiley-vch.de/en/areas-interest/medicine-health-care/medicine-at-a-glance-978-1-119-43051-3 | Vendor | High |
| C3.2 | *Rapid Medicine* covers 200+ conditions from A to Z. In its online excerpt, which shows four of them, each condition opens with a definition of one or two sentences, then repeats capitalised headings such as AETIOLOGY and EXAMINATION | https://www.perlego.com/book/1014294/rapid-medicine-pdf | Seen | Medium |
| C3.3 | Digitotal's OPD ebook lists seven parts for every case: patient complaints, most probable diagnosis, investigations, prescription with dosage, patient advice, follow-up timing, possible complications | https://www.digitotal.store/ | Vendor | High |
| C3.4 | *Medicine at a Glance: Core Cases* does not keep question and answer together: each chapter's cases and questions come first and its answers follow | https://www.wiley-vch.de/en/areas-interest/medicine-health-care/medicine-at-a-glance-978-1-119-43051-3 | Seen | High |

Two units of repetition were found: a two-page spread per topic (C3.1) and one page per case
(C9.1). *Rapid Medicine*'s page layout could not be seen.

## C4 — Workbook conventions

| id | Claim | Source | Kind | Confidence |
|---|---|---|---|---|
| C4.1 | Almost all North American workbooks are letter size, 8.5×11 in | https://hadleyhouse.substack.com/p/design-a-workbook | Guide | High |
| C4.2 | PrintNinja also lists 5.5×8.5 in and 8.5×8.5 in for activity books, and calls A4 the safer choice for international distribution | https://printninja.com/workbook-standards/ | Vendor | High |
| C4.3 | Inner margin of at least 0.75 in for glued (perfect-bound) workbooks, 0.5 in for wire-bound | https://printninja.com/workbook-standards/ | Vendor | High |
| C4.4 | Writing areas filled with light grey or 10% black are said to work better than blank space for younger users | https://printninja.com/workbook-standards/ | Vendor | High |
| C4.5 | Left-aligned text, uneven page lengths and flexible spacing are acceptable in workbooks, with generous margins. For children the guide gives 14 to 24 pt type for reading, larger for copying or tracing. For adults it gives no size, only "readable" type and lines of about 5 in at most, unless extra space is left between them | https://hadleyhouse.substack.com/p/design-a-workbook | Guide | High |
| C4.6 | Inkfluence, which sells a workbook generator, advises 30% explanation to 70% exercises | https://www.inkfluenceai.com/workbook-generator | Vendor | High |
| C4.7 | `UNVERIFIED` — No published image-to-text ratio or words-per-page figure for visual workbooks was found in two searches. Verify by measuring sample pages | none | — | Low |

## C5 — Front and back matter

| id | Claim | Source | Kind | Confidence |
|---|---|---|---|---|
| C5.1 | Front matter in the Chicago Manual of Style order, as given by a Pressbooks guide: half title, series title or frontispiece (or a blank page), title page, copyright page, dedication, epigraph, contents, illustrations, tables, foreword, preface, acknowledgements (if not part of the preface), introduction (if not part of the text), abbreviations and chronology (each if not in the back matter) | https://open.maricopa.edu/modpressguide/chapter/what-is-in-a-book/ | Guide | High |
| C5.2 | Back matter in the same guide: acknowledgements (if not in the front matter), appendixes, chronology and abbreviations (each if not in the front matter), notes, glossary, bibliography or references, contributors, illustration credits (if not in captions or elsewhere), index | https://open.maricopa.edu/modpressguide/chapter/what-is-in-a-book/ | Guide | High |
| C5.3 | Amazon KDP's page: half title, title page, dedication and contents fall on right-hand pages, the copyright page on the first left-hand page after the title page. Half title, title, copyright and contents pages carry no page numbers | https://kdp.amazon.com/en_US/help/topic/GDDYZG2C7RVF5N9J | Guide | High |
| C5.4 | Same page: chapter one starts on a right-hand page and later chapters on the next available page. Back matter lists references, author bio and index | https://kdp.amazon.com/en_US/help/topic/GDDYZG2C7RVF5N9J | Guide | High |
| C5.5 | A disclaimer is listed as an optional item **on the copyright page** by Kindlepreneur; Reedsy gives disclaimer wordings as part of that page | https://kindlepreneur.com/book-copyright-page-examples-ebook/ · https://reedsy.com/blog/guide/parts-of-a-book/copyright-page | Guide | High |
| C5.6 | Digitotal prints a short disclaimer at the foot of each case page seen | https://www.digitotal.store/ | Seen | Medium |
| C5.7 | ZebraLearn back covers seen carry the logo, a quotation, three or four short paragraphs about the book, and either an author photo and bio or app-store links and the website | https://zebralearn.com/books/51-trading-strategies-hardcopy-65be19a9f99ff072edcb42eb · https://zebralearn.com/books/financial-modeling-handbook-hardcopy-65a299dbf2089eb7952186e2 | Seen | High |

Legal wording and Indian rules for medical or financial disclaimers were not researched.

## C6 — Print-on-demand constraints

| id | Claim | Source | Kind | Confidence |
|---|---|---|---|---|
| C6.1 | KDP paperback page limits depend on ink, paper and size. Black or premium colour: 24 pages minimum, up to 828. **Standard colour: 72 to 600**, and not offered at A4 (8.27×11.69 in). KDP's text states a flat 24-page minimum; its size tables give 72 for standard colour. Custom sizes run from 4 to 8.5 in wide and 6 to 11.69 in high. 6×9 in is the most common US size | https://kdp.amazon.com/en_US/help/topic/G201834180 · https://kdp.amazon.com/en_US/help/topic/G201857950 | Rule | High |
| C6.2 | KDP minimum inner margin by page count: 24–150 pages 0.375 in; 151–300 0.5; 301–500 0.625; 501–700 0.75; 701–828 0.875. Outer margins 0.25 in, or 0.375 in with bleed | https://kdp.amazon.com/en_US/help/topic/GVBQ3CMEQW3W2VL6 | Rule | High |
| C6.3 | If one page has art to the edge, the whole KDP file must be set up with bleed: 0.125 in wider and 0.25 in higher than the trim size | https://kdp.amazon.com/en_US/help/topic/GVBQ3CMEQW3W2VL6 | Rule | High |
| C6.4 | KDP files: fonts embedded, images at least 300 DPI, text at least 7 pt, transparency flattened, PDF/X preferred (PDF/X-1a first). On spine text KDP disagrees with itself: "at least 79 pages" on the manuscript page, "more than 79 pages" in the submission guidelines, and both wordings on the cover page. Its Cover Creator and Cover Studio need 80 | https://kdp.amazon.com/en_US/help/topic/G202145060 · https://kdp.amazon.com/en_US/help/topic/G201857950 · https://kdp.amazon.com/en_US/help/topic/G201953020 | Rule | High |
| C6.5 | IngramSpark: 0.5 in margins recommended on all sides, 300 ppi, no spot colours or ICC profiles, and a barcode page added at the end. Bleed on interior pages is 0.125 in on the three outer edges only. **Covers need 0.125 in on all four sides**, or a 0.625 in wrap for case laminate hardcovers, and CMYK colour. For interiors the page asks for 100% black on text of 24 pt or below, greyscale images in a black-and-white book, no "registration" black, and spot colours converted to CMYK | https://www.ingramspark.com/blog/file-requirements-for-print-books | Rule | High |
| C6.6 | Pothi.com (India) lists 5×7, 5×8, 5.5×8.5, 6×9, 7×9 and 8×11 in, plus 5.83×8.26 in (A5) and 8.27×11.69 in (A4). It asks for a 0.6 in margin, or 0.5 in plus a 0.25 in gutter, embedded fonts, and greyscale or CMYK colour | https://pothi.com/print-book-interior-specification | Rule | High |
| C6.7 | A print cover is one PDF holding back cover, spine and front cover together, and the spine width depends on the page count | https://kdp.amazon.com/en_US/help/topic/G201953020 | Rule | High |

## C7 — EPUB and Kindle reflow

| id | Claim | Source | Kind | Confidence |
|---|---|---|---|---|
| C7.1 | EPUB publications reflow to fit the screen by default. Fixed layouts are possible as a separate, declared mode | https://www.w3.org/TR/epub-33/ | Rule | High |
| C7.2 | Kindle reflowable books must leave body text at the default size and line height, with no black or white background and no imposed font colour throughout the book. A font colour is allowed in some sections, if it is neither too light nor too dark | https://kdp.amazon.com/en_US/help/topic/GH4DRT75GWWAGBTU | Rule | High |
| C7.3 | Amazon asks for text and tables as HTML, not as images, and for image descriptions (alt text) on images that carry content. Decorative images should have an empty alt text or `role="presentation"`, so that screen readers skip them | https://kdp.amazon.com/en_US/help/topic/G75V4YX5X8GRGXWV · https://kdp.amazon.com/en_US/help/topic/GZ8BAXASXKB5JVML | Rule | High |
| C7.4 | Amazon advises keeping tables under 100 rows and 10 columns, and says they should not hold whole paragraphs or large pictures | https://kdp.amazon.com/en_US/help/topic/GZ8BAXASXKB5JVML | Rule | High |

## C8 — ZebraLearn preview pages, as seen

Sources are the sneak-peek pages of *Financial Modeling Handbook* (**FMH**), *51 Trading
Strategies* (**51TS**) and *The Industry Handbook* (**TIH**), linked in each row.
The previews are small, so body text could not be read word for word.

| id | Claim | Source | Kind | Confidence |
|---|---|---|---|---|
| C8.1 | Page by page, FMH: (a) a sideways full-page spreadsheet screenshot with a dashed box of handwriting-style notes; (b) a section opener, "6.1", on a pale tint, with two sub-headings, logos, a document image and two clipboard drawings with arrow labels | [FMH](https://zebralearn.com/books/financial-modeling-handbook-hardcopy-65a299dbf2089eb7952186e2) | Seen | High |
| C8.2 | FMH continued: (c) section "6.2" with a QR code beside the title, a screenshot, a sticky-note callout and a "Tip" box with a small character; (d) a source document linked by a dashed line to the filled-in spreadsheet | [FMH](https://zebralearn.com/books/financial-modeling-handbook-hardcopy-65a299dbf2089eb7952186e2) | Seen | High |
| C8.3 | Page by page, 51TS: (a) a sideways orange page listing numbered steps; (b) "THE STRATEGY", one short paragraph, a large chart and a caption box; (c) a dark opener, "3.3", with QR code, portrait photo and diagram; (d) two boxed definitions around one diagram | [51TS](https://zebralearn.com/books/51-trading-strategies-hardcopy-65be19a9f99ff072edcb42eb) | Seen | High |
| C8.4 | 51TS frames its pages like a software window, with a top toolbar and a side icon strip, and its accent colour differs between the spreads seen (orange and crimson, then green) | [51TS](https://zebralearn.com/books/51-trading-strategies-hardcopy-65be19a9f99ff072edcb42eb) | Seen | High |
| C8.5 | TIH: one page is mostly a radial diagram of icon notes around a centre circle, the facing page a flow of coloured boxes with handwriting-style notes and a dashed key-point box | [TIH](https://zebralearn.com/books/the-industry-handbook-hardcopy-65a290e1f2089eb79521863a) | Seen | High |
| C8.6 | The page numbers and the book or brand name run vertically or along the edge rather than in a plain top header | [FMH](https://zebralearn.com/books/financial-modeling-handbook-hardcopy-65a299dbf2089eb7952186e2), [51TS](https://zebralearn.com/books/51-trading-strategies-hardcopy-65be19a9f99ff072edcb42eb), [TIH](https://zebralearn.com/books/the-industry-handbook-hardcopy-65a290e1f2089eb79521863a) | Seen | Medium |
| C8.7 | The brand orange on the website is `rgb(255, 86, 18)`, which is #FF5612. Preview images are about 1004×1411 and 1024×1437 pixels, a 1:1.4 shape like A-series paper. The printed size is not stated. FMH is listed at 270 pages, 51TS at 436 | [FMH](https://zebralearn.com/books/financial-modeling-handbook-hardcopy-65a299dbf2089eb7952186e2), [51TS](https://zebralearn.com/books/51-trading-strategies-hardcopy-65be19a9f99ff072edcb42eb) | Seen | High |

Only the second and third spreads of FMH and 51TS and the second of TIH were viewed.

## C9 — Digitotal preview pages, as seen

Source for every row: the two animated previews on https://www.digitotal.store/ .
They are low resolution, so small text is partly unreadable.

| id | Claim | Source | Kind | Confidence |
|---|---|---|---|---|
| C9.1 | In the first preview, every page seen holds exactly one case (for example headache, neuropathic pain, dengue fever) | https://www.digitotal.store/ | Seen | High |
| C9.2 | Order on the page: navy title bar with a round icon; complaints as bullets beside a patient photo and symptom icons; diagnosis; numbered prescription lines with a small picture each; review date strip; complications with round photos; a row of four icons; a disclaimer | https://www.digitotal.store/ | Seen | High |
| C9.3 | No "Investigations" heading was seen. A narrow column headed "Advice" beside the prescription holds tests (blood pressure, nerve conduction study), while lifestyle advice appears among the numbered lines. This differs from the sales page's list in C3.3 | https://www.digitotal.store/ | Seen | Medium |
| C9.4 | The layout is the same on every case page seen: only the text, photo and icons change. Navy is the main colour, with orange for drug doses and red for complications | https://www.digitotal.store/ | Seen | High |
| C9.5 | The second preview, the bonus book, gives each condition several pages: a numbered title in English and Hindi, then red bars for introduction, causes, symptoms, diagnosis, treatment options and medicine options, with bulleted boxes and pictures | https://www.digitotal.store/ | Seen | High |
| C9.6 | The site advertises 60+ cases and 200+ pages for the case book | https://www.digitotal.store/ | Vendor | High |

## Open questions / needs measurement

| Question | Why it is open | What would settle it |
|---|---|---|
| How many words fit on **our** pages, per book type? | C1's sources differ by more than two times for similar page sizes, and none describes pages like ours | Render one sample chapter per book type in our template, count words and PDF pages, repeat at 3 type sizes |
| Type size for an adult workbook | The one workbook guide read gives a size for children only (C4.5) | Measure the type in 2 or 3 bought workbooks |
| Image-to-text ratio of a visual workbook page | Two searches found none (C4.7, `UNVERIFIED`) | Measure image area on 20 sample pages from 2 or 3 bought workbooks |
| ZebraLearn's printed size, type size and words per page | Not stated; previews are too small to read | Buy one book and measure it |
| Do case pages stay on one page when the text is long? | Only short cases were seen (C9.1) | Render the longest real case in a one-page template and check for overflow |
| What must a medical or financial disclaimer say in India? | Not researched here | A legal source or adviser; no Phase 1 card covers it |

## Questions this file answers

1. For a visual or practical workbook: typical trim size, margins, type scale, words per page, image-to-text ratio?
2. For a reference or case book: how is a repeating per-case layout usually structured?
3. What front and back matter is conventional?
4. How many words per page, by trim size and type scale?
5. What are the practical constraints of print-on-demand sizes, PDF/X and EPUB reflow?
6. What do ZebraLearn's and digitotal.store's preview pages actually do, page by page?
