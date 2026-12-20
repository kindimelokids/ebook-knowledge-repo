# Verification — book design

> One row for each of the 54 claims in [book-design.md](book-design.md), checked by 9 separate agents, one per
> cluster. How the pass was run: [verification-log.md](verification-log.md). A spec may cite a claim that is
> `CONFIRMED`, or `PARTIAL` in the form that holds. Nothing else.

## INDEX
1. [What does not hold](#what-does-not-hold) — read it before you cite a `PARTIAL` claim
2. [Rows](#rows) — verdict and evidence per claim
3. [Notes](#notes) — limits of rows that passed

**Counts:** 34 `CONFIRMED` · 19 `PARTIAL` · 0 `CONTRADICTED` · 1 `UNSOURCED`. Findings filed: 6, in `p1-19-correct-book-design`.

## What does not hold

**Finding** is the severity by the table in the research skill, or why there is none. "None" means: no spec would rely on the part that fails, or the claim says so itself, or it is tagged `UNVERIFIED`.

| Claim | Verdict | What does not hold | What holds | Finding |
|---|---|---|---|---|
| C1.2 | PARTIAL | Not from finished books alone: "our own templates, fonts, and finished books" | All averages and ranges | None: the numbers hold |
| C1.3 | PARTIAL | "For novels": the page gives the chart for any manuscript | The three numbers | None: the numbers hold, and for more books than claimed |
| C3.1 | PARTIAL | The page is about another book, *Core Cases*, and says this of the "at a Glance" series, and of chapters, not topics | The double-page spread with diagrams and short text | None: the layout itself holds |
| C3.2 | PARTIAL | Not every condition opens with one sentence: two of the four in the excerpt have two | 200+ conditions, A to Z, the repeated capitalised headings | **High**: a fixed template for reference books would set a one-sentence limit that the book does not keep |
| C5.1 | PARTIAL | The list is not complete and does not say so. After illustrations come tables, foreword, preface, acknowledgements, introduction, abbreviations, chronology | The order of the items named | **High**: a spec for front matter would leave out foreword, preface and introduction |
| C5.2 | PARTIAL | Contributors, between bibliography and illustration credits, is missing, and so are the conditions ("if not in front matter") | The order of the items named | **High**: a spec for back matter would place acknowledgements twice or leave out contributors |
| C5.7 | PARTIAL | Both covers have four paragraphs, and both carry the website | Logo, quotation, photo and bio on one, app-store links on the other | None: a description of two covers; no rule rests on it |
| C6.5 | PARTIAL | Three-edge bleed is for interior pages only; covers need it on all four sides. CMYK is stated for covers only | 0.5 in margins, 300 ppi, no spot colours or ICC profiles, the barcode page | **High**: a cover made with three-edge bleed would lack it on the fourth side |
| C7.2 | PARTIAL | Colour is not banned: it may be set "in some sections", if not too light or dark | Default size and line height, no black or white background | **High**: an EPUB rule would strip colour that Amazon allows |
| C7.3 | PARTIAL | Not every image needs a description: decorative ones should have an empty alt text | Text and tables as HTML, not images; alt text on images that carry content | **High**: an EPUB rule would describe pictures that screen readers should skip |
| C8.1 | PARTIAL | The screenshot is not full-page: two lines of text and a highlighted line share the page | Everything else in (a), and all of (b) | None: a detail of one page seen |
| C8.3 | PARTIAL | The eleven steps carry no numbers, only white squares on a line | Everything else in (a), and (b) to (d) | None: a detail of one page seen |
| C8.4 | PARTIAL | The chapter opener has neither toolbar nor icon strip | The frame on the other five pages seen, and the accent colours | None: a detail of one page seen |
| C8.5 | PARTIAL | The two pages do not face each other: they are numbered 22 and 55 | What is on each page | None: the content of both pages holds |
| C8.6 | PARTIAL | Not on every page: the 51TS opener has a plain top header, and five pages show neither number nor name | Most numbered pages | None: a description of samples; no rule rests on "every page" |
| C8.7 | PARTIAL | The preview sizes: FMH is 1177×1654 (one 1165×1637), 51TS 1293×1816, served at 1200×1685 | #FF5612 on buttons, the 1:1.4 shape, no printed size in the text, 270 and 436 | None: the shape and the colour hold; pixel sizes of previews decide nothing |
| C9.1 | PARTIAL | "Every page": the cover and the contents page hold no single case | One case on each of the 19 case pages seen | None: the part a template would use holds |
| C9.2 | PARTIAL | Complications have round photos on some pages only; others show organ pictures or icons | The order of the parts, and the rest of the description | None: the order, which a template would use, holds |
| C9.5 | PARTIAL | Condition 6 has no Hindi in its title; condition 5 has a "PREVENTION" bar as well | Several pages per condition, the red bars in that order, bulleted boxes | None: the order of the bars holds |

Also `UNSOURCED`, and tagged `UNVERIFIED` in the research file, so no finding: C4.7.

## Rows

| Claim | Verdict | Verifier | Date | Evidence quote (≤25 words) |
|---|---|---|---|---|
| C1.1 | CONFIRMED | book-design-C1 | 2026-12-20 | "based on a 11.5 pt body font size and standard margins/spacing"; "6" x 9" books: 360-390 words/page" |
| C1.2 | PARTIAL | book-design-C1 | 2026-12-20 | "our own templates, fonts, and finished books"; "around 240 words per page (commonly 170 to 335)" |
| C1.3 | PARTIAL | book-design-C1 | 2026-12-20 | "As a rule of thumb, you can use the following chart to roughly estimate the page count"; "6x9”: 340 words/page" |
| C1.4 | CONFIRMED | book-design-C1 | 2026-12-20 | "about 200 for 5 × 8 in"; "300 for 7 × 10 in"; "about 10 pages for front and back matter" |
| C1.5 | CONFIRMED | book-design-C1 | 2026-12-20 | "30,000 words ≈ 300 pages A5 (9.5 pt) · ≈ 195 pages A4 (11 pt)"; 30,000÷300 = 100; 30,000÷195 = 154 |
| C1.6 | CONFIRMED | book-design-C1 | 2026-12-20 | "not know your exact page count until we've completed the layout"; "only ever a range until the book is formatted"; "only the formatted file gives" |
| C2.1 | CONFIRMED | book-design-C2 | 2026-12-20 | "11pt = 100 pages (~25,000 words)"; "11.5pt = 107 pages"; "12pt = 120 pages"; "12.5pt = 128 pages" |
| C2.2 | CONFIRMED | book-design-C2 | 2026-12-20 | "No leading = 88 pages"; "5% leading = 93 pages"; "10% leading = 97 pages"; "15% leading = 100 pages"; "20% leading = 103 pages" |
| C2.3 | CONFIRMED | book-design-C2 | 2026-12-20 | Rows, all 5x8”: 0.5” "100 pages"; 0.6” "108 pages"; 0.75” "122 pages"; 0.85” "133 pages"; 1” "158 pages" |
| C2.4 | CONFIRMED | book-design-C2 | 2026-12-20 | "roughly 240 pages of body text"; "about 330 pages with larger type and more generous spacing"; "about 175 pages with a denser setting" |
| C2.5 | CONFIRMED | book-design-C2 | 2026-12-20 | "optimal point size for body text is 10–12 point"; "between 120% and 145% of the point size"; "45–90 characters, including spaces" |
| C2.6 | CONFIRMED | book-design-C2 | 2026-12-20 | "Line spacing affects the length of a document more than point size." |
| C3.1 | PARTIAL | book-design-C3 | 2026-12-21 | "Each bite-sized chapter is covered in a double-page spread with clear, easy-to-follow diagrams, supported by succinct explanatory text" |
| C3.2 | PARTIAL | book-design-C3 | 2026-12-21 | "Reflux of blood from aorta into left ventricle (LV) during diastole." / "Aortic regurgitation (AR) is also called aortic insufficiency." |
| C3.3 | CONFIRMED | book-design-C3 | 2026-12-21 | "Every Case, Same Format": "Patient Complaints (C/O)", "Most Probable Diagnosis", "Required Investigations", "Exact Prescription + Dosage", "Practical Patient Advice", "Follow-up Timing", "Possible Complications" |
| C3.4 | CONFIRMED | book-design-C3 | 2026-12-21 | "1 Cardiovascular: Cases and Questions 1", "Answers 9", "2 Respiratory: Cases and Questions 19", "Answers 23" |
| C4.1 | CONFIRMED | book-design-C4 | 2026-12-20 | "In North America, almost all workbooks are letter size (8.5 × 11″)." |
| C4.2 | CONFIRMED | book-design-C4 | 2026-12-21 | "5.5″ x 8.5″", "Children's activity books, travel workbooks"; "8.5″ x 8.5″", "Coloring books, art activity books"; "For international distribution, A4 is the safer choice" |
| C4.3 | CONFIRMED | book-design-C4 | 2026-12-20 | "at least 0.75″ inner margins (gutter) for perfect-bound workbooks"; "Wire-bound books can use 0.5″ margins since pages lay flat." |
| C4.4 | CONFIRMED | book-design-C4 | 2026-12-20 | "Use light gray or 10% black fill to indicate writing zones."; "This is more effective than blank space for younger users" |
| C4.5 | CONFIRMED | book-design-C4 | 2026-12-20 | "use between 14 and 24 point type for reading, and even larger for copying or tracing"; "For adults, use a size that is readable" |
| C4.6 | CONFIRMED | book-design-C4 | 2026-12-20 | "A good ratio is 30% explanation and 70% exercises."; "Paid plans add EPUB export and additional projects." |
| C4.7 | UNSOURCED | book-design-C4 | 2026-12-21 | no source |
| C5.1 | PARTIAL | book-design-C5 | 2026-12-21 | "(Table of) Contents / (List of) Illustrations / (List of) Tables / Foreword / Preface / Acknowledgments (if not part of preface)" (from the supplied passage) |
| C5.2 | PARTIAL | book-design-C5 | 2026-12-21 | "Bibliography or References / (List of) Contributors / Illustration Credits (if not in captions or elsewhere) / Index(es)" (from the supplied passage) |
| C5.3 | CONFIRMED | book-design-C5 | 2026-12-21 | "Always falls on a right-facing page"; "Always falls on the first left-facing page after the title page"; "Doesn't contain page numbers or page headers" |
| C5.4 | CONFIRMED | book-design-C5 | 2026-12-21 | "Chapter one starts on a right-facing page"; "All subsequent chapters start on the next available page" |
| C5.5 | CONFIRMED | book-design-C5 | 2026-12-21 | Kindlepreneur: "The rest are optional details that publishers sometimes include when they're relevant." Reedsy: "Here are some popular examples of disclaimers:" |
| C5.6 | CONFIRMED | book-design-C5 | 2026-12-21 | Picture: a small two-line note starting "Disclaimer:" at the foot of all 19 case pages shown (frames 05 to 84) |
| C5.7 | PARTIAL | book-design-C5 | 2026-12-21 | 51 Trading Strategies: "Aseem Singhal has been trading for the past 7 years", "www.zebralearn.com". Financial Modeling Handbook: "Download our app", "www.zebralearn.com" |
| C6.1 | CONFIRMED | book-design-C6 | 2026-12-21 | "The minimum page count is 24 pages, and the maximum page count depends on ink, paper, and trim size options." Table, standard colour: "72 - 600" |
| C6.2 | CONFIRMED | book-design-C6 | 2026-12-21 | "701 to 828 pages", "0.875 in (22.3 mm)", "at least 0.25 in (6.4 mm)", "at least 0.375 in (9.6 mm)" |
| C6.3 | CONFIRMED | book-design-C6 | 2026-12-21 | "Even if just one page in your interior requires bleed, then your entire file should be set up with bleed." |
| C6.4 | CONFIRMED | book-design-C6 | 2026-12-21 | "Books need at least 79 pages to have spine text." / "We only print spine text on books with more than 79 pages." |
| C6.5 | PARTIAL | book-design-C6 | 2026-12-21 | "Bleed should be added as 0.125 inches (3mm) on the top, bottom, and outside edges of the interior pages only." |
| C6.6 | CONFIRMED | book-design-C6 | 2026-12-21 | "If you are setting gutter, then minimum margin of 0.5" with 0.25" gutter would work." |
| C6.7 | CONFIRMED | book-design-C6 | 2026-12-21 | "Your cover must be a single PDF file that includes the back cover, spine, and front cover as one image." |
| C7.1 | CONFIRMED | book-design-C7 | 2026-12-20 | "EPUB publications by default are intended to reflow to fit the available screen space." / "designated `pre-paginated` in the package document" |
| C7.2 | PARTIAL | book-design-C7 | 2026-12-20 | "If you prefer to use imposed font color in some sections of your book, do not use too light or too dark a color." |
| C7.3 | PARTIAL | book-design-C7 | 2026-12-20 | "For decorative images, set alt = “” or role = “presentation” in the image tag" |
| C7.4 | CONFIRMED | book-design-C7 | 2026-12-20 | "less than 100 rows and 10 columns" / "tables should not contain whole paragraphs of text or large pictures in a cell" |
| C8.1 | PARTIAL | book-design-C8 | 2026-12-21 | FMH sample page 2: "You can notice by looking at the template that each of these sheets and its components is divided into columns" |
| C8.2 | CONFIRMED | book-design-C8 | 2026-12-21 | FMH sample pages 4 and 5: "6.2 Filling Profit and Loss Sheet"; "Explainer Video"; "Tip"; "CONSOLIDATED STATEMENT OF PROFIT AND LOSS" |
| C8.3 | PARTIAL | book-design-C8 | 2026-12-21 | 51TS sample page 2: "FOLLOW THESE STEPS TO TAKE ENTRY:" "Select the daily timeframe and add a volume indicator to the chart." |
| C8.4 | PARTIAL | book-design-C8 | 2026-12-21 | 51TS sample pages 1 and 2: "Indicators", "Alert", "Replay", "Autosave", "Publish". Sample page 0: "CHAPTER 1 STRATEGIES BASED ON SWINGS" |
| C8.5 | PARTIAL | book-design-C8 | 2026-12-21 | TIH sample pages 2 and 3: "Potential Customers", page number "22"; "To sum up the process:", page number "55" |
| C8.6 | PARTIAL | book-design-C8 | 2026-12-21 | 51TS sample page 0, horizontal and centred at the top of the page: "51 Trading Strategies", then "Aseem Singhal" |
| C8.7 | PARTIAL | book-design-C8 | 2026-12-21 | Browser passage: "rgb(255, 86, 18)"; "270"; "436"; "five of 1177 x 1654, one of 1165 x 1637"; "all six 1293 x 1816"; "1200 x 1685" |
| C9.1 | PARTIAL | book-design-C9 | 2026-12-21 | Picture: one titled case per case page (first-29, 70); but the contents page lists many cases (first-05, 14, 140) |
| C9.2 | PARTIAL | book-design-C9 | 2026-12-21 | Picture: stated order holds (first-29, 47); complications are unframed organ pictures or icons, not round photos, on some pages (first-39, 84) |
| C9.3 | CONFIRMED | book-design-C9 | 2026-12-21 | Picture: "Advice" column holds BP measurement, nerve conduction study; numbered lines include sleep hygiene, stress counselling; no "Investigations" heading (first-29, 129) |
| C9.4 | CONFIRMED | book-design-C9 | 2026-12-21 | Picture: same sections, same order on 19 case pages; navy bars, orange doses, red complications heading (frames 14 to 84) |
| C9.5 | PARTIAL | book-design-C9 | 2026-12-21 | Picture: conditions span 2 to 4 pages with the stated red bars (second-00 to 91); "6. ANGINA PECTORIS" title has no Hindi (second-77, 81) |
| C9.6 | CONFIRMED | book-design-C9 | 2026-12-20 | "60+ real OPD cases · 📚 200+ Pages" |

## Notes

- C2.1: the page does not say that the other settings stayed the same while the type size changed.
- C5.1 and C5.2 were judged from a passage copied from a real browser, because the site refuses fetches.
- C5.6 and C9.1 to C9.5 were judged from still frames of the two animated previews.
- C6.1: 24 to 828 pages is not for every size. A4 allows 780 in black on white paper, 8.5×11 in 590. KDP does not print A4 in standard colour.
- C9.3 compares the page with C3.3, which is `CONFIRMED`, so the comparison holds.
