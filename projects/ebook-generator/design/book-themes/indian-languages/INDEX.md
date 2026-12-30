# Indian-language samples (card p3-12)

## INDEX
1. [Files](#files): documents, sub-folders, PDFs
2. [Fonts: what is installed, what is not claimed](#fonts-what-is-installed-what-is-not-claimed)
3. [Acceptance criteria](#acceptance-criteria): AC1 to AC4, one line each
4. [What was checked](#what-was-checked): every page, the Urdu rules, the print numbers
5. [Defects found and fixed during the looks](#defects-found-and-fixed-during-the-looks)
6. [Known limit: extractable text](#known-limit-extractable-text)
7. [Open points](#open-points)
8. [Sub-folders](#sub-folders)

Two samples: the course / workbook theme in Hindi (A4, 9 pages), and the picture-book theme in Urdu (8.5 x 8.5 in,
screen PDF, print interior and wrap cover). Both use the source themes' tokens ([tokens.md](tokens.md) lists the few
changes) and are excerpts: see [style-spec.md](style-spec.md). Rendered 2026-12-23 with headless Chrome, for samples only.
The Hindi and Urdu text is the designer's own and has not had a native reader (Phase 4 needs one).

## Files

| File | Lines | Read it when |
|---|---|---|
| [INDEX.md](INDEX.md) | 119 | you want the files and what was checked |
| [style-spec.md](style-spec.md) | 111 | you want the page maps, the Urdu mirroring rules, the measured clearances, the decisions |
| [tokens.md](tokens.md) | 93 | you want the tokens, the fonts and what changed against the themes |

| PDF | Pages | Size | What it shows |
|---|---|---|---|
| [hindi-course-workbook/sample-screen.pdf](hindi-course-workbook/sample-screen.pdf) | 9 | A4 | front cover, title, copyright, contents, chapter 1 in full with every extra |
| [urdu-picture-book/sample-screen.pdf](urdu-picture-book/sample-screen.pdf) | 9 | 8.5 x 8.5 in | covers, title, copyright, contents, Part 1 (4 pages); pages run right to left |
| [urdu-picture-book/sample-print-interior.pdf](urdu-picture-book/sample-print-interior.pdf) | 9 | 8.5 x 8.5 in | the same, title page in the cover's place, blank last page |
| [urdu-picture-book/sample-wrap-cover.pdf](urdu-picture-book/sample-wrap-cover.pdf) | 1 | 17.32 x 8.75 in | front, spine, back, left to right |
| [urdu-picture-book/sample-wrap-cover-guides.pdf](urdu-picture-book/sample-wrap-cover-guides.pdf) | 1 | 17.32 x 8.75 in | the same with trim, spine and barcode guides |

Page counts were read from the PDFs (`/Type /Page` objects): 9, 9, 9, 1, 1. Beside them in each folder: the HTML each
PDF was made from, `build.py` (writes the HTML; run `python3 build.py` there; for Urdu, then render with Chrome and run `python3 set_r2l.py sample-screen.pdf sample-print-interior.pdf`), the theme CSS or art copied from the
source themes, and contact sheets (`contact-sheet-*.png`, every page of a PDF side by side; the Urdu sheets run right to left).

## Fonts: what is installed, what is not claimed

- Urdu: **Noto Nastaliq Urdu is installed** on this Mac (`/System/Library/Fonts/NotoNastaliq.ttc`; DecoType Nastaleeq
  Urdu is installed too). The Urdu text is set in it, so it is Nastaliq. Chrome embedded it in all four Urdu PDFs.
- Hindi: Devanagari Sangam MN and Kohinoor Devanagari, both installed and embedded.
- Nothing was downloaded. Font licences for sale are Phase 4's.

## Acceptance criteria

| AC | Met | Where |
|---|---|---|
| AC1 Hindi course sample: front cover, title, contents, one full chapter with its extras, tokens, no missing glyphs | met | [hindi-course-workbook/sample-screen.pdf](hindi-course-workbook/sample-screen.pdf): pages 1, 2, 4, and 5 to 9 (chapter 1: opener, 3 sections, summary, 3 tips, worksheet, 5 quiz questions, 3 QnA, self check); no glyph box on any page |
| AC2 Urdu picture-book sample: covers, title page, one full titled part; Nastaliq, right to left, mirrored, pages right to left, numbers and English left to right | met | [urdu-picture-book/sample-screen.pdf](urdu-picture-book/sample-screen.pdf) pages 1, 2, 5 to 9 and the wrap cover; rules in [style-spec.md](style-spec.md) §Urdu mirroring rules |
| AC3 Urdu wrap cover front, spine, back from left to right | met | [sample-wrap-cover.pdf](urdu-picture-book/sample-wrap-cover.pdf) (title and picture on the left, card and barcode area on the right; the guides file marks the spine between them) |
| AC4 every page looked at; this INDEX lists the files and the checks; PDFs committed | met | below; the PDFs are in the folders above |

## What was checked

Each PDF was turned into page images and every page looked at: Hindi 9, Urdu screen 9, Urdu print interior 9, wrap
cover 1, wrap cover with guides 1 (29 pages), most also at full size; the contact sheets are made from the images.

| Check | Result |
|---|---|
| Missing glyphs | none: no empty box, question mark or blank in place of a letter, on any page of any file |
| Shaping, Hindi | conjuncts (क्ष, त्र, भ्य, व्य, ठ्य), matras above and below, nukta forms (क़, ज़, फ़) and chandrabindu (ँ) drawn and placed; no clipped marks at the theme's leading |
| Joining, Urdu | letters joined in Nastaliq's diagonal flow, dots and marks in place, the hamza form (ئ) and the Urdu question mark (؟) drawn. Line collisions: every story page (5 to 8), the copyright and the back cover were looked at in 300 to 600 dpi crops; no stroke of one line touches the next (smallest gap between the ink of line 1 and line 2 at 600 dpi, connected-component method, closest Euclidean distance: page 5 0.333 in (every ink mark counted including dots and diacritics: the kasra under پ on line 1 to the dots of ت on line 2), page 6 0.184 in, page 7 0.038 in, page 8 0.303 in; copyright: ظ clears تقسیم) |
| Direction, Urdu | lines start at the right; part tab, head and page number at the outer corner of each side; page numbers at the outer bottom corner (left on odd pages, right on even); contents numbers and titles swapped |
| Page order, Urdu | pages 1 and 2 are one leaf; every odd page, page 1 included, is a left-hand page and every even page a right-hand page; contact sheets show 1 at the far right, later pages leftward. Catalog of both book PDFs carries `/Direction /R2L` and `/PageLayout /TwoPageRight`: read back with macOS CoreGraphics (`PageLayout=TwoPageRight Direction=R2L`, 9 pages each) and by walking the xref chain by hand (new xref at the end, `/Prev` to Chrome's, new catalog object with both keys); the wrap PDFs are single pages and carry neither |
| Wrap cover | front cover (title, byline, fox with kite) on the left, spine orange strip at 8.625 in, back cover card on the right; barcode area lower right, 0.25 in from the trim |
| Numbers, English | digits and "(read aloud)" keep left-to-right order inside right-to-left lines; page numbers 5 to 8 and contents numbers left to right |
| Black text | all text of 24 pt or less computes to `rgb(0, 0, 0)` in the four Urdu files (script, 0 exceptions) |
| Clearances (Urdu print interior) | story text ink ends at 7.352 to 7.417 in (pages 5 to 8); ink at least 0.567 in from the bottom trim and 0.587 in from the top on pages 5 to 8; page number 0.176 in below the story box (box bottom 7.58 in, number top 7.756 in); table in [style-spec.md](style-spec.md) |
| Consistency across pages | Urdu: frame, tab, story start and page number at the same place on pages 5 to 8 (mirrored by side); Hindi: running head, folio, columns and spacing as the English course on pages 5 to 9 |
| Self-contained | no script, link, external font or image in any HTML (grep: 0 hits); fonts are installed system faces embedded by Chrome |
| Tokens | no raw colour or length outside `:root` in the five HTML files (script check, 0 hits) |

## Defects found and fixed during the looks

- Urdu body text at first fell to Arial's Arabic letters (not Nastaliq): Arial removed from `--font-body`.
- Running head of even (right-hand) pages measured 0.493 in from the top trim (Nastaliq ink rises above its box): moved to 0.6 in.
- Nastaliq strokes collided between lines (page 7 kaf into the line above; copyright ظ into تقسیم): story leading raised to 2.85, copyright to 2.8, back cover to 2.3, with the story box ending at 7.58 in. The earlier 2.1 had been recorded as clean; it was not.
- The cover title's gaf stroke was 0.078 in from the top trim (screen cover and wrap cover); the title now starts at `--m-cover`, 0.535 in from the trim on the wrap (0.537 in on the screen cover; side ink 0.872 and 0.855 in on the wrap).
- A single word alone on the story's second line on three pages: `text-wrap: balance`.
- Back cover paragraphs ran together: paragraph gap restored to the theme's step.

## Known limit: extractable text

The pages are drawn correctly (every page looked at). The text that macOS PDFKit extracts from the Hindi and Urdu
screen PDFs (Chrome 159 output) is wrong, but that extractor is the only one tried and it is known to ignore
`/ActualText`, which these PDFs carry. What was measured:

- PDFKit, Hindi page 6: the title line reads `घर को सजाएँ, छोट -छोट  क़दम  म`; े and ें are missing and the lines
  come out in a different order than drawn. PDFKit, Urdu page 7: letters split ("پ ہار ڑی", "کھ ی ن چ ن ے"), lines
  scrambled.
- `/ActualText` is present: 1006 spans in the Hindi screen PDF, 504 in the Urdu one (counted in the decompressed
  content streams). A small CoreGraphics scanner (`CGPDFScanner`, written for this check, not kept) read the spans
  of one page each: Hindi page 6, 217 spans such as `छो`, `टे`, `में`, `क्षे`; Urdu page 7, 34 spans such as `ہ`, `ڑ`, `پِ`.
  They hold the clusters PDFKit lost. Plain glyphs carry no span; they rely on the ToUnicode map.
- Not available: an extractor that honours `/ActualText` end to end (`pdftotext`, `mutool`, `qpdf`, `gs`, `pypdf`, `PyPDF2`, `pdfminer`, `fitz` and `pikepdf`
  are not on this Mac; nothing was downloaded). So whether a conforming reader recovers the right text
  is `UNVERIFIED`, and the renderer is not shown to be at fault.
- Tried, same PDFKit text: Chrome's old headless mode and `--export-tagged-pdf`. A different font was not tried.

Phase 4, which owns the production renderer, must test search, copy and screen-reader output for these scripts with an
extractor that honours `/ActualText`, and with the renderer and fonts it picks. The glyphs are drawn and embedded, so
printing is unaffected.

## Open points

- A native Hindi and Urdu reader should check the text; translations and word choices are the designer's.
- The 2-line story limit and the line heights for Urdu, and the two font tokens for Hindi, are new values: a card on
  each source theme should adopt them if the owner picks these themes ([tokens.md](tokens.md)).
- The known picture-book page-number overlap is being fixed on another card; this sample uses its own clearances and is
  not the source of that fix.
- The other seven languages, the Hindi print files and the Hindi wrap cover are out of scope or not asked.

## Sub-folders

| Folder | What |
|---|---|
| [hindi-course-workbook/](hindi-course-workbook/) | Hindi sample: PDF, HTML, `build.py`, theme CSS copy, art copy, contact sheet |
| [urdu-picture-book/](urdu-picture-book/) | Urdu sample: four PDFs and HTML, `build.py`, `set_r2l.py` (adds right-to-left catalog keys), art copy, two contact sheets |
