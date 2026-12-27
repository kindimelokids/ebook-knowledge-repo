# Page-fit prototype (card p4-03) — measured report

> Evidence for research rows 4, 5 and 6 (P4-g, `research/INDEX.md`). Run on **this machine** on 2026-12-27:
> macOS 15.7.9, arm64, Google Chrome 159.0.8154.113 headless, Python 3.10.6, theme system fonts.
> Every number here was measured here from rendered PDFs or the rendered DOM. Nothing is projected to Vercel
> (`p4-07`), and no other renderer was tested (`p4-04`). This is throwaway prototype evidence: no app code
> builds on it and no architecture decision is taken here.

## INDEX
1. [Answers in brief](#answers-in-brief) — read this first; one answer per question + what was not tested
2. [How to repeat the run](#how-to-repeat-the-run) — run in a temp copy; before citing a number
3. [Q1 — words per page and extras pages](#q1--words-per-page-and-extras-pages) — body words/page and extras pages per sample
4. [Q2 — fit loop for 24, 60 and 120 pages](#q2--fit-loop-for-24-60-and-120-pages) — renders, times, misses per book
5. [Q3 — long case pages](#q3--long-case-pages) — per-part caps, what overflow does, the writer rule
6. [Pre-registration, raw results and choices](#pre-registration-raw-results-and-choices) — git order and author choices
7. [What was not tested](#what-was-not-tested) — still open after this card

## Answers in brief

- **Q1 — words per page (body text).** Measured means: course/workbook **177.5** words per body page (166–194),
  how-to/guide **147.5** (133–168), reference/case book **164.3** (152–175), picture book **19.1** (12–25),
  Hindi course/workbook **189.5** (189–190), Urdu picture book **19.5** (18–23). Extras pages per chapter of all
  five extras: course 3 distinct pages (tips share a content page; worksheet+MCQs share; QnA+checklist share),
  how-to 4, case book 2; picture book 3 extras pages per book for 4 extras (no checklist); Hindi excerpt 3 pages
  for the one chapter; Urdu excerpt has no extras pages (stated and measured; see Q1).
- **Q2 — fit loop.** **Yes.** All 12 books (4 types × N=24, 60, 120) landed inside N to N+2 with at most
  **2 renders** (pre-registered bar was ≤3); 9 of 12 missed on the first render and were fixed in one adjustment;
  3 landed on the first render. Every final book had **0 overflowing boxes** in the DOM probe. Renders took
  1.30–2.24 s each on this machine.
- **Q3 — long case pages.** **Yes, a long case overflows in one page and does not flow on.** In the
  reference/case-book theme the seven fixed-ratio `.part` boxes clip with `overflow: hidden`; the PDF page count
  stays unchanged (4 long cases → 4 PDF pages; 5 cases at 2× → 5 pages). The baseline case (~183 words) fits;
  1.5× (261 words) overflows in the DOM. Measured per-part caps total **190 body words** across the seven parts;
  the writer rule is stated in [Q3](#q3--long-case-pages).

**Still open after this card:** Hindi/Urdu were measured for words/page and extras pages, not run through the
24/60/120 fit loop; only headless Chrome on this Mac; synthetic prose and placeholder art, not real generated
content or real images; user-saved overflow continuation (feature-05 D3) is not implemented by these themes and
was not measured. Full list: [What was not tested](#what-was-not-tested).

## How to repeat the run

Copy this folder alone into a temp directory, as the reviewer rule does, and run the three scripts from there.
They use only Python 3 stdlib and the local Google Chrome (`CHROME` env var overrides the default path); they
write `results/` beside themselves and download nothing.

```sh
d="$(mktemp -d)"; cp -R projects/ebook-generator/prototypes/page-fit "$d/page-fit"; cd "$d/page-fit"
python3 measure_samples.py        # ~10 s: renders the six sample HTMLs, counts words/pages -> results/samples.*
python3 fit_prototype.py          # ~45 s: the 12-book fit loop -> results/fit.*
python3 measure_case_overflow.py  # ~8 s: case caps + long-case renders -> results/case-overflow.json
```

Page and word counts are deterministic; wall times vary slightly per run. `samples/` holds copies of the six
committed Phase 3 sample HTML files (themes in `design/book-themes/`), `templates/` holds the `<style>` blocks
extracted from them, and `pdftext.py` is the PDF text extractor used because PDFKit returned no text for the
Hindi and Urdu PDFs (`p3-12` §Known limit).

## Q1 — words per page and extras pages

**Method.** Each sample HTML is rendered to PDF with headless Chrome (`--no-pdf-header-footer`). `pdftext.py`
reads each page's content stream: `/ActualText` spans for Devanagari/Urdu clusters plus each font's
`/ToUnicode` CMap for plain glyphs. A word is a whitespace token with a letter or digit, joining a line-wrap
hyphen to the next token; headings, captions, running head and folio numbers on the page are included. Body
pages are the prose pages named by each theme's style-spec page map (course section pages 6,7,...; how-to chapter
pages 5,6,11,12,17,18; case pages; picture story pages; Hindi section pages 6–7; Urdu story pages 5–8). Extras
pages come from the same page maps and are checked against the rendered PDF's page count. Raw per-page words:
`results/samples.json` / `results/samples.csv`.

| Sample | PDF pages | Body pages | Body words per page (in page order) | Mean (min–max) |
|---|---:|---|---|---:|
| course / workbook | 26 | 8 | 177, 178, 170, 194, 187, 181, 167, 166 | 177.5 (166–194) |
| how-to / guide | 25 | 6 | 133, 134, 155, 168, 149, 146 | 147.5 (133–168) |
| reference / case book | 24 | 11 | 172, 175, 155, 166, 169, 156, 160, 152, 166, 173, 163 | 164.3 (152–175) |
| picture book | 25 | 16 | 25, 19, 19, 18, 24, 17, 20, 21, 24, 17, 12, 17, 21, 18, 16, 17 | 19.1 (12–25) |
| Hindi course / workbook (excerpt) | 9 | 2 | 190, 189 | 189.5 (189–190) |
| Urdu picture book (excerpt) | 9 | 4 | 23, 19, 18, 18 | 19.5 (18–23) |

**Extras pages** — pages on which each extra appears in the rendered sample (count in brackets). Pages can be
shared, so the per-extra counts are not additive; the last column is the distinct extras-page cost per chapter.

| Sample | Tips | Worksheet | MCQs | QnA | Checklist | Pages per chapter (all 5) |
|---|---|---|---|---|---|---:|
| course / workbook | 7,12,17,22 (4) | 8,13,18,23 (4) | 8,13,18,23 (4) | 9,14,19,24 (4) | 9,14,19,24 (4) | 3 (tips share a content page) |
| how-to / guide | 7,13,19 (3) | 8,14,20 (3) | 9,15,21 (3) | 10,16,22 (3) | 10,16,22 (3) | 4 |
| reference / case book | 10,16,21 (3) | 10,16,21 (3) | 11,17,22 (3) | 11,17,22 (3) | 11,17,22 (3) | 2 |
| picture book | 21 (1) | 21 (1) | 22 (1) | 23 (1) | — | 3 per book (no checklist) |
| Hindi course / workbook (1 chapter) | 7 (1) | 8 (1) | 8 (1) | 9 (1) | 9 (1) | 3 |
| Urdu picture book (excerpt) | — | — | — | — | — | — (no extras pages in the 9-page excerpt) |

For the Urdu excerpt the source picture-book theme's extras are at pages 21–23 and the answer key at 24 of its
25-page sample (measured above); the Urdu excerpt stops at story page 8 and back cover page 9.

## Q2 — fit loop for 24, 60 and 120 pages

**Method.** `fit_prototype.py` builds each book as HTML from the theme's own CSS and page classes (a simplified
throwaway template, with synthetic prose and placeholder SVG, not the production layout). One render is one
headless-Chrome `--print-to-pdf`; pages are counted from the PDF's `/Type /Page` objects. The first draft comes
from the theme's page map (chapters = floor((N − fixed)/pages-per-chapter), four cases per case-book chapter,
four story pages per picture-book part, all extras ordered). When the count misses N..N+2 (SPEC N3,
feature-05 AC27), the loop adjusts whole-page units: content pages per chapter (course 1–3, how-to 1–2), cases
per chapter (case book), story pages per part (picture book); it recounts until in range, max 5 renders. After
the final render the same HTML is loaded in Chrome (`--dump-dom`) and every `.page`, `.body`, `.parts` and
`.part` is probed for `scrollHeight > clientHeight` (or width); overflow count must be 0.

`N to N+2` is treated as "the ordered page count" (SPEC.md N3, feature-05 AC27). Per-render seconds are in
`results/fit.csv` / `results/fit.json`; wall time varies slightly on repeat.

| Type | N | Render 1 | Adjustment | Render 2 | Final pages | Renders | Overflow |
|---|---:|---|---|---|---:|---:|---:|
| course / workbook | 24 | 21 p, 1.36 s — **miss below N** | content pages 2→3 in 3 chapters | 24 p, 1.45 s | 24 | 2 | 0 |
| course / workbook | 60 | 60 p, 1.61 s | — | — | 60 | 1 | 0 |
| course / workbook | 120 | 126 p, 1.95 s — **miss above N+2** | content pages 2→1 in 4 chapters | 121 p, 1.99 s | 121 | 2 | 0 |
| how-to / guide | 24 | 25 p, 1.40 s | — | — | 25 | 1 | 0 |
| how-to / guide | 60 | 64 p, 1.65 s — **miss above N+2** | content pages 2→1 in 2 chapters | 62 p, 1.68 s | 62 | 2 | 0 |
| how-to / guide | 120 | 130 p, 1.95 s — **miss above N+2** | content pages 2→1 in 8 chapters | 122 p, 1.90 s | 122 | 2 | 0 |
| reference / case book | 24 | 19 p, 1.40 s — **miss below N** | add 5 cases (2 chapters) | 24 p, 1.45 s | 24 | 2 | 0 |
| reference / case book | 60 | 58 p, 1.75 s — **miss below N** | add 2 cases | 60 p, 1.74 s | 60 | 2 | 0 |
| reference / case book | 120 | 123 p, 2.24 s — **miss above N+2** | remove 1 case | 122 p, 2.24 s | 122 | 2 | 0 |
| picture book | 24 | 21 p, 1.34 s — **miss below N** | add 3 story pages | 24 p, 1.30 s | 24 | 2 | 0 |
| picture book | 60 | 59 p, 1.40 s — **miss below N** | add 1 story page | 60 p, 1.40 s | 60 | 2 | 0 |
| picture book | 120 | 121 p, 1.53 s | — | — | 121 | 1 | 0 |

**Result:** 12/12 reached N..N+2; max renders 2 (bar ≤3 met); 9 first-render misses, all fixed in one
adjustment; final overflow count 0 on every book. One-page-trim changes in course/how-to use a 1-content-page
chapter (shortened text, no image); in the case book one case is one page; in the picture book one story page is
one page.

## Q3 — long case pages

**Method.** `measure_case_overflow.py` renders the reference/case-book `.page` with the theme's CSS in Chrome
and probes each `.part` (the seven fixed-ratio rows of `--case-rows`) for overflow. Word numbers below are body
words generated in that part's structure (bullets, paragraph, numbered treatment lines), measured in 10-word
steps; item counts use 8 words per item. Headings are the medical set (feature-05 AC13) and the non-medical set
was swept the same way (same caps). Baseline is a case with the sample's part structure (3 complaints, 1
diagnosis, 3 investigations, 3 treatments, 3 advice, 1 follow-up, 3 complications).

| Part (medical / non-medical heading) | Max body words without overflow | First overflow | Max items at 8 words | Non-medical max words |
|---|---:|---:|---:|---:|
| Complaints / Situation | 30 | 40 | 4 | 30 |
| Diagnosis / What it is | 20 | 30 | 1 (paragraph) | 20 |
| Investigations / How to check | 20 | 30 | 3 | 20 |
| Treatment / What to do | 50 | 60 | 5 | 50 |
| Advice / Advice | 30 | 40 | 4 | 30 |
| Follow-up / When to review | 20 | 30 | 1 (paragraph) | 20 |
| Complications / What can go wrong | 20 | 30 | 3 | 20 |
| **Total across the seven parts** | **190** | | | **190** |

| Long case (× baseline words) | Words on case page (PDF) | DOM overflow | PDF pages for 4 such cases |
|---|---:|---|---:|
| 1× (baseline) | 183 | no | 4 |
| 1.5× | 261 | **yes** | 4 |
| 2× | 278 | **yes** | 4 |
| 3× | 329 | **yes** | 4 |

Five 2× cases in one book render as **5 PDF pages**: a long case stays one page and never continues onto a
second. The theme's CSS clips it inside its fixed boxes: `.part { overflow: hidden }` and
`.page { overflow: hidden }` (style-spec §Rules the renderer must keep says the same; the continuation page D3
is a rule for Phase 4, not drawn in the sample). Raw numbers: `results/case-overflow.json`.

**Writer rule (from these measurements).** A generated case must stay within the per-part caps above — **at most
30 / 20 / 20 / 50 / 30 / 20 / 20 body words, total ≤ 190 words**, and within the measured item caps (4 bullets,
3 bullets, 5 treatment lines, 4 bullets, 3 bullets at ~8 words each) — with the validator checking the rendered
page, not only the word count. A case over a cap is regenerated or shortened (feature-05 AC28, A4); it is never
shrunk or clipped. A user's own saved edit that overflows must continue onto the next page (feature-05 AC30,
D3); that continuation is not implemented in the Phase 3 theme and is Phase 4 layout work. The sample's longest
case page is 175 words (`results/samples.json`), inside the 190-word cap.

## Pre-registration, raw results and choices

- **Pre-registered before the run:** `QUESTION.md` was committed and pushed as `93bf93f`, before any result file
  existed; it fixes the three questions and the Q2 bar (≤3 renders, all 12 inside N..N+2). The results were
  produced after that commit and committed separately.
- **Raw files:** `results/samples.json` (per-page words, kinds, extras, stats), `results/samples.csv` (one row
  per page), `results/fit.json` (all renders, params, times, overflow), `results/fit.csv` (one row per render),
  `results/case-overflow.json` (caps, long-case runs). Scripts: `pdftext.py`, `measure_samples.py`,
  `fit_prototype.py`, `measure_case_overflow.py`; fixture copies in `samples/` and `templates/`.
- **Copies in the app repo:** the same prototype source is committed on branch `card/p4-03-page-fit` in
  `ebook-app-wt/knowledge-repo/p4-03-page-fit/prototype/page-fit/` (throwaway; no app module imports it).
- **Choices made by this session (owner unavailable; also in the card's handoff log):**
  1. "Ordered page count" means N to N+2, as SPEC N3 and feature-05 AC27 define it.
  2. Q1 words are the PDF text-layer tokens on the body pages named by the theme style specs; headings, captions,
     running head and folio are included; word-wrap hyphens rejoin.
  3. The Urdu excerpt has no extras pages; the picture-book theme's extras page counts stand in for the template
     and the absence in the excerpt is reported, not guessed.
  4. The fit loop uses synthetic prose and simplified page assembly with each theme's own CSS; it measures page
     arithmetic and template page budgets, not visual design or prose quality.
  5. All extras are ordered in every fit-loop book (matching the Phase 3 samples); the case-book builder keeps
     the disclaimer page (as its sample does).
  6. Q3 caps come from the medical and non-medical heading sets (identical caps); baseline is a generated case
     mirroring the sample's longest case structure, whose 183 words sit near the sample's 175-word longest page.

## What was not tested

- No Vercel render, function limit, memory or cold start (that is `p4-07`); no other renderer (`p4-04`).
- No Hindi/Urdu fit loop at 24/60/120 pages, and no Hindi/Urdu case book (no such sample exists); only the six
  sample PDFs were measured for Q1.
- No real generated prose, real images, real fonts beyond the macOS system fonts used in Phase 3, no back-cover
  or cover overflow, and no check of the rendered appearance beyond DOM overflow.
- No measurement of the D3 continuation page for a user's saved long case (not implemented in the theme).
- No decision (renderer, fonts, production templates) is made here; an ADR card does that.
