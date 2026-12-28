# Prototype: print files — do our PDFs meet the print services' rules, and how low can JPEG quality go

> Card `p4-10-print-files` (research rows 19-20, P4-e), **the PDF half only** (owner, 2026-12-28: local first; the
> question to print services is written below and waits for the owner to send it). Measured on this machine on
> 2026-12-28/29: Intel Core i7-8850H, 16 GB, macOS 15.7.9, Chrome 159.0.8154.113, Typst 0.15.1, Node 24.14.0,
> Python 3.12 with Pillow 13.0.0 (libjpeg-turbo 3.2.0), pypdf 7.4.2, `ssimulacra2` 0.3.0. Nothing was printed or
> sent; no account, key or paid service was used. This informs the renderer and print-file ADRs; it decides nothing.

## INDEX
1. [Answers](#answers) — read first
2. [Q1: what the PDFs pass and fail](#q1-what-the-pdfs-pass-and-fail) — two files against 16 rules of KDP, IngramSpark, Pothi; a CMYK test
3. [Q2: the JPEG floor](#q2-the-jpeg-floor) — four pictures, nine steps, two subsamplings, scored at print size
4. [The question for the print services](#the-question-for-the-print-services) — ready for the owner to send
5. [The rules, quoted](#the-rules-quoted) — each with its URL; what is `UNVERIFIED`
6. [Not tested, and what is UNVERIFIED](#not-tested-and-what-is-unverified)
7. [Re-run it](#re-run-it) — commands; what repeats exactly
8. [Question and stop rule](#question-and-stop-rule) — committed before the results
9. [Files beside this one](#files-beside-this-one)

## Answers

| Question | Answer, measured here | Detail |
|---|---|---|
| Do our PDFs pass the print rules? | **Not yet.** Both files fail three rules on colour and file structure: Pothi's "Grayscale or CMYK" (both are RGB), IngramSpark's "100% black only" for text ≤ 24 pt as written, and KDP's "no bookmarks, comments, annotations". The Typst file also fails IngramSpark's "no ICC profiles"; the demo also fails two layout rules, bleed (its covers reach the edge on a plain A4 page) and Pothi's margin (its folio sits 0.427 in from the edge). Both pass fonts embedded, text ≥ 7 pt, no transparency, KDP's margins; the Typst file passes bleed exactly and 300 ppi | [Q1](#q1-what-the-pdfs-pass-and-fail) |
| Is RGB the blocker? | Only Pothi's page asks for greyscale or CMYK. KDP's pages fetched say nothing on interior colour; IngramSpark's forbids ICC profiles and asks for 100% black text. Chrome writes RGB only (`pdf-rendering` C6.3). **Typst can write CMYK**: in file C, `cmyk()` text and a panel came out DeviceCMYK, text 0/0/0/1, no ICC profile, which meets rows 8 and 9; an RGB picture stays RGB, and Typst has no PDF/X (C6.6). **Whether a printer converts RGB pictures itself is the question to send** | [Question](#the-question-for-the-print-services) |
| How low can JPEG quality go? | **Quality 95** by the committed rule (every picture SSIMULACRA2 ≥ 85 at print size), at 4:2:0 and at 4:4:4. At 90 the landscape photo scores 83.0 (4:2:0) and 84.7 (4:4:4). By eye at 1:1 (larger than print), 90 and 95 looked the same as the original; 75 softened sand ripples | [Q2](#q2-the-jpeg-floor) |
| What does 95 cost in bytes? | Per 2008×1340 picture (170 mm wide at 300 ppi), 4:2:0: photos 466 and 428 KB; flat art 133 KB; diagram 206 KB. **As PNG, lossless, flat art is smaller (92 KB) and the diagram about the same (211 KB)**; photos as PNG are 3.1 and 2.0 MB. KB = 1,024 bytes | [Q2](#q2-the-jpeg-floor) |
| Do the renderers keep the JPEG? | Yes: in all 72 test pages Typst embedded each JPEG byte for byte (`embedded_bytes_identical` in `jpeg_grid.csv`), as `p4-04` found for all three renderers | `jpeg_grid.csv` |

## Q1: what the PDFs pass and fail

**File A** — the demo's PDF as the app makes it today: Chrome, `ebook-app/demo` with `DEMO_SAMPLE_TEXT=1`, a 24-page
Course workbook (a screen PDF: the demo makes no print interior). **File B** — `print.typ`, a 6-page Typst print interior
in the same look: A4 trim, 0.125 in bleed on top, bottom and the outside edge (`bleed: (outside, top, bottom)`,
inside 0), binding left, a colour band to the edge on page 3, one JPEG photo (q85 4:2:0) and one PNG diagram, each
2008×1340 px placed 170 mm wide. Contact sheets: `pages/A-sheet.png`, `pages/B-sheet.png`.

From `grades.json` (made by `grade.py` from `check-A.json` and `check-B.json`; margins from 300 dpi renders):

| # | Rule ([quoted below](#the-rules-quoted)) | A: demo, Chrome | B: Typst print interior | Measured |
|---|---|---|---|---|
| 1 | Page count ≥ 24 (KDP) | pass | n/a, a sample | A 24, B 6 |
| 2 | Trim size A4 (all three) | pass | pass | A 594.96×841.92 pt, off A4 by −0.32 / +0.03 pt (0.11 mm narrow; tolerance 0.5 pt is ours, none is published); B 595.28×841.89 exact |
| 3 | Bleed where art reaches the edge (KDP, IngramSpark) | **FAIL** | pass | A: pages 1 and 24 (covers) ink to the edge on a page with no bleed and no TrimBox. B: page 604.28×859.89 pt = trim + 9 pt wide + 18 pt high; a TrimBox on every page puts the bleed on the outside edge (right on odd pages, left on even); no BleedBox (it defaults to the MediaBox) |
| 4 | Fonts embedded (all three) | pass | pass | A 18 fonts, B 4, all TrueType in Type0 with FontFile2 |
| 5 | Fonts fully embedded, not subsets (KDP "recommend") | advice not met | advice not met | every font is a subset in both |
| 6 | Images ≥ 300 ppi (KDP; IngramSpark "recommended") | n/a, no images | pass | B 300.0 and 300.0 ppi |
| 7 | Colour space Grayscale or CMYK (Pothi) | **FAIL** | **FAIL** | A DeviceRGB only; B ICCBased RGB (images, accent) and ICCBased grey (text) |
| 8 | No ICC profiles (IngramSpark) | pass | **FAIL** | B tags every colour with an ICC profile |
| 9 | Text ≤ 24 pt in 100% black only (IngramSpark) | **FAIL as written** | **FAIL as written** | A: 25,298 runs RGB 0,0,0, 408 white on colour; B: 103 runs ICC grey 0, 1 in the accent colour. Neither is CMYK 0/0/0/100; whether the printer's conversion makes them K-only is `UNVERIFIED` |
| 10 | Transparency flattened (KDP; Pothi "images flattened") | pass | pass | no soft mask, alpha < 1, blend mode or transparency group in either |
| 11 | Text ≥ 7 pt (KDP) | pass | pass | smallest 9.0 pt in both |
| 12 | PDF/X, X-1a preferred (KDP) | advice not met | advice not met | no `GTS_PDFXVersion`, no OutputIntent |
| 13 | No bookmarks, comments, annotations (KDP) | **FAIL** | **FAIL** | A 22 link annotations (contents page); B bookmarks (Typst writes one per heading) |
| 14 | KDP margins: inside by page count, outside / top / bottom 0.25 in (0.375 with bleed) | pass | pass | A inside 0.58, outside 0.58, top 0.61, bottom 0.427 in; B 0.763, 0.678, 0.852, 0.569 |
| 15 | IngramSpark margins ≥ 0.5 in every side ("recommended") | advice not met | pass | A bottom 0.427 in (the folio) |
| 16 | Pothi margins ≥ 0.6 in, or 0.5 in plus 0.25 in gutter | **FAIL** | pass | A bottom 0.427; B passes by the gutter form: inside 0.763 ≥ 0.75, all ≥ 0.5 |

- **File C** (`cmyk.typ`, added after A and B's results to see whether the colour fails are the renderer's or the theme's;
  not graded by the rows above): one Typst page with text in `cmyk(0%, 0%, 0%, 100%)` and a panel in `cmyk(…)`.
  `check-C.json`: colour operators DeviceCMYK only (2), text fill DeviceCMYK [0, 0, 0, 1], no ICCBased. So for text and
  panels, rows 7-9 turn on the theme's colour values in Typst; in Chrome they cannot (RGB only). Pictures are another matter (not tried).
- Margins are the inked area's distance to the trim, over pages whose ink does not reach the trim edge (A: 2-23,
  B: 1, 2, 4-6). A's margins do not mirror: left 0.79 in on pages 3-23, right 0.58-0.59.
- A is a screen PDF: feature-05 AC25 replaces its covers in the print interior, so its row 3 says what Chrome's
  output does without a bleed step, not what a finished print interior would do.
- Not graded, no published rule found: KDP on interior colour (the two pages fetched say nothing), IngramSpark on
  bleed for an interior without art at the edge, any service on PDF version (A is PDF 1.4, B 1.7).

## Q2: the JPEG floor

Four 2008×1340 pictures (170 × 113.4 mm at 300 ppi): two macOS desktop photos converted to sRGB
(`photo-landscape` = Mojave Day: smooth sky and sand ripples; `photo-detail` = Flower 1: fine detail on black), and two
drawn by `pictures.py` (`flat-illustration`: flat colour, dark outlines, a sky gradient; `labelled-diagram`: 7-14 pt
lettering, hairlines). Each was encoded at nine steps, placed in a Typst A4 page at exactly 300 ppi, the page rendered at
300 dpi with CoreGraphics and the picture's area cropped, so one pixel is 1/300 in of the printed page. The reference
is the PNG's page; its crop equals the source PNG exactly (max difference 0). Raw rows: `jpeg_grid.csv`.

**SSIMULACRA2 against the reference / JPEG size in KB (1,024 bytes).** Rule: ≥ 85 for all four (bold = the floor).

| Quality | landscape 4:2:0 | detail 4:2:0 | flat 4:2:0 | diagram 4:2:0 | landscape 4:4:4 | detail 4:4:4 | flat 4:4:4 | diagram 4:4:4 |
|---|---|---|---|---|---|---|---|---|
| 40 | 52.02 / 39 | 63.70 / 96 | 61.64 / 43 | 68.21 / 87 | 54.07 / 56 | 70.29 / 126 | 68.27 / 64 | 73.37 / 110 |
| 50 | 58.88 / 48 | 69.07 / 111 | 67.31 / 47 | 70.65 / 96 | 61.27 / 66 | 74.71 / 146 | 71.52 / 69 | 75.49 / 121 |
| 60 | 63.46 / 60 | 72.55 / 127 | 72.04 / 51 | 73.29 / 103 | 65.29 / 79 | 77.77 / 167 | 73.92 / 74 | 78.50 / 130 |
| 70 | 68.81 / 83 | 75.95 / 152 | 74.30 / 58 | 75.46 / 115 | 70.96 / 105 | 80.30 / 200 | 77.90 / 82 | 79.90 / 145 |
| 75 | 73.07 / 99 | 78.50 / 168 | 76.92 / 63 | 77.62 / 122 | 75.29 / 122 | 83.01 / 222 | 81.09 / 88 | 82.27 / 154 |
| 80 | 76.50 / 128 | 80.54 / 193 | 79.89 / 71 | 80.02 / 133 | 78.17 / 155 | 84.79 / 257 | 83.57 / 97 | 84.82 / 167 |
| 85 | 79.30 / 173 | 83.00 / 228 | 81.68 / 79 | 82.60 / 146 | 81.07 / 209 | 86.94 / 306 | 85.42 / 112 | 87.01 / 184 |
| 90 | 83.01 / 260 | 85.81 / 288 | 84.67 / 97 | 85.35 / 167 | 84.74 / 312 | 89.32 / 387 | 87.18 / 132 | 89.80 / 209 |
| **95** | **86.22 / 466** | **89.20 / 428** | **86.57 / 133** | **88.51 / 206** | **88.22 / 580** | **91.91 / 575** | **88.95 / 184** | **92.91 / 260** |
| PNG | 100 / 3,143 | 100 / 2,030 | 100 / 92 | 100 / 211 | | | | |

| Threshold (SSIMULACRA2's own meaning) | Floor 4:2:0 | Floor 4:4:4 | Held back by |
|---|---|---|---|
| 80, "not noticeable … side-by-side" | 90 | 85 | landscape (79.30 at 4:2:0 q85; 78.17 at 4:4:4 q80) |
| **85, "not noticeable … in-place comparison" (the rule)** | **95** | **95** | landscape (83.01 and 84.74 at q90) |
| 90, "visually lossless … flicker test" | not reached by 95 | not reached by 95 | landscape 86.22 / 88.22 at q95 |

- **By eye** (the committed check, done by the agent, not by a person): `pages/eye-landscape-worst.png` (the 300×300 px
  window, on a 50 px grid, with the largest error at q90) and `pages/eye-landscape-sky.png` show reference, 95, 90, 75 at 1:1. At 1:1 a
  300 ppi pixel is about 2.7 times its printed size on a 110 ppi screen (300 / 110), so this is stricter than print. No difference
  was seen at 95 or 90; at 75 the sand ripples are slightly softer. The floor stays at 95. `pages/eye-diagram.png`:
  reference, 95, 85, 75 of the 7-14 pt lettering, no ringing seen at that view.
- The hardest picture is always the landscape photo: SSIMULACRA2 weighs block and banding errors in smooth areas
  (its sky). Flat art as PNG is smaller than as JPEG 95, and lossless.
- 4:4:4 adds 1.67-6.63 points over 4:2:0 at the same quality, for 20-48% more bytes; it does not lower the floor at 85.
- Check of the Python port against the original's published mapping (https://github.com/cloudinary/ssimulacra2:
  libjpeg-turbo 4:2:0 q70 ≈ 70, 4:4:4 q90 ≈ 85, 4:4:4 q95 ≈ 90, "typical output"): here 68.8-76.0, 84.7-89.8 and
  88.2-92.9. Close, not proof of equality: the port is a third-party reimplementation (`UNVERIFIED` equal to the C++ tool).
- SSIM (luma, in `jpeg_grid.csv`) is reported, not used: on `photo-detail` it dips at q40 (0.890) and q70 (0.902)
  between 0.97 values, on a mostly black picture, which SSIMULACRA2 does not. Unexplained; it does not move the floor.

## The question for the print services

Ready for the owner to send, as is or shortened; nothing has been sent. Send to two or three of: **Pothi.com**
(its rules: https://pothi.com/print-book-interior-specification), **Notion Press** (no file rules found on its site;
its page gives publish@notionpress.com: https://notionpress.com/publish), and one more the owner prefers (no third
service's rules were found in one search: `UNVERIFIED`).

> Subject: Print file question before we send books — colour PDF, A4
>
> Hello, we make A4 colour workbooks (24 to 300 pages, perfect bound) as PDF, and want our files to pass your checks
> the first time. Could you tell us:
>
> 1. **Colour.** Our PDFs are RGB (sRGB): text, colour panels and photos. Do you accept an RGB colour interior and
>    convert it to CMYK yourselves, or must we send CMYK? If CMYK, which profile and total ink limit should we use?
> 2. **Black text.** Our text is black in RGB (0,0,0) or greyscale. Does it print as pure black ink (K only), or must
>    text be CMYK 0/0/0/100 in the file?
> 3. **Colour profiles.** Is an embedded ICC profile (sRGB) a problem?
> 4. **Fonts.** Our fonts are embedded as subsets. Is that accepted, or do you need fully embedded fonts?
> 5. **Bleed.** Is 0.125 in (3.175 mm) bleed on top, bottom and the outside edge, none on the spine side, with a
>    TrimBox set, right for A4 (page 213.2 × 303.4 mm)? Do pages without art to the edge need bleed too?
> 6. **Images.** We place photos as JPEG at 300 ppi. Do you re-compress or resample images? Is 300 ppi your minimum?
> 7. **PDF type.** Do you need PDF/X (X-1a, X-3 or X-4), and do bookmarks or links in the PDF cause a rejection?
> 8. **Checking.** Do you have a file checker, or a proof copy, we can use before ordering?
>
> Thank you.

Until a reply: every answer above is `UNVERIFIED`. **Revisit when:** the first reply arrives, or before Phase 6 builds
the print-file module (feature-08 AC18-AC19), whichever comes first.

## The rules, quoted

Fetched 2026-12-28. Pothi: https://pothi.com/print-book-interior-specification. KDP: G202145060 =
https://kdp.amazon.com/en_US/help/topic/G202145060, GVBQ = https://kdp.amazon.com/en_US/help/topic/GVBQ3CMEQW3W2VL6,
GX56 = https://kdp.amazon.com/en_US/help/topic/GX56BFPW4BKNPGFW. IngramSpark: https://www.ingramspark.com/blog/file-requirements-for-print-books.

| Service | Rule, quoted | Source | Row |
|---|---|---|---|
| KDP | "Embed all fonts in your native file prior to submission." "We recommend that fonts be fully embedded, rather than embedding as subsets." | G202145060 | 4, 5 |
| KDP | "All images (both cover and manuscript) should be at least 300 DPI." | G202145060 | 6 |
| KDP | "Flatten transparent objects and layers in the native file before publishing." | G202145060 | 10 |
| KDP | "Text is at least 7-point font" | G202145060 | 11 |
| KDP | "PDF/X-1a is preferred, but if you are submitting non-PDF/X files (for example, PDF/A), any comments, forms, or other non-printing objects could be removed during our review." | G202145060 | 12 |
| KDP | "Submitted files should not contain crop marks, trim marks, bookmarks, comments, invisible objects, annotations, placeholder text, or metadata." | G202145060 | 13 |
| KDP | Objects "must extend past where the page will be trimmed by 0.125" (3.2 mm)"; a 6 x 9 in trim has a 6.125 x 9.25 in page | GVBQ | 3 |
| KDP | Inside margin 0.375 in for 24-150 pages (0.5, 0.625, 0.75, 0.875 at 151, 301, 501, 701); outside "at least 0.25 in (6.4 mm)", with bleed "at least 0.375 in (9.6 mm)" | GVBQ | 14 |
| KDP | 24 pages minimum; standard colour not offered at A4 (black and premium colour are) | `book-design` C6.1, https://kdp.amazon.com/en_US/help/topic/G201834180 | 1, 2 |
| KDP | Interior colour space: **no rule** on G202145060 or GX56 ("Color Ink Options") | — | not graded, `UNVERIFIED` |
| IngramSpark | "All fonts must be embedded" | IngramSpark | 4 |
| IngramSpark | "The resolution for all images is recommended to be 300ppi." | IngramSpark | 6 |
| IngramSpark | "Do not include spot colors or ICC profiles." | IngramSpark | 8 |
| IngramSpark | "Text that is 24 pt. or below, please use 100% black only" | IngramSpark | 9 |
| IngramSpark | "Bleed should be added as 0.125 inches (3mm) on the top, bottom, and outside edges of the interior pages only." "Bleed should not be added to the bind/gutter side of the pages." | IngramSpark | 3 |
| IngramSpark | Margins recommended to be a minimum of 0.5 in on all sides | `book-design` C6.5 (CONFIRMED), IngramSpark | 15 |
| Pothi | "The page size of the file submitted should be the same in which you want it printed." "A4 (8.27 in x 11.69 in)" is listed | Pothi | 2 |
| Pothi | "Minimum 0.6" margin should be there around the content on all pages." "If you are setting gutter, then minimum margin of 0.5" with 0.25" gutter would work." | Pothi | 16 |
| Pothi | "Please ensure that all fonts are embedded in your PDF file, and that all images are flattened before submission." | Pothi | 4, 10 |
| Pothi | "The colorspace of the file should be either Grayscale or CMYK." | Pothi | 7 |
| Pothi | Bleed, image resolution, PDF/X, transparency: **not on its page** | — | not graded |
| Notion Press | **No published file rules found** (its /publish page and two searches) | — | all `UNVERIFIED` |

Readings of ours, open to the reviewer: row 9 reads "100% black" as CMYK 0/0/0/100; row 13 treats Chrome's contents
links as "annotations"; row 3 for A treats the covers as art at the edge.

## Not tested, and what is UNVERIFIED

- **A physical print.** No page was printed and no proof copy ordered; the floor is a screen measure at print
  resolution. `UNVERIFIED` until a proof copy is printed. Revisit when: the owner orders the first proof.
- **CMYK conversion** of text, panels or photos, and how it moves colours: not tried (needs a tool and a profile the
  printer names; the question asks for it). Ghostscript and similar were not installed.
- **AI-made pictures**: none exist (`p4-09` deferred); the floor rests on two photos and two drawn pictures.
- **A person's eye**: the by-eye check was the agent's. A blind check by a person is `UNVERIFIED`.
- **The wrap cover** (feature-08 AC19: CMYK, spine): no cover file exists yet in either renderer.
- **A real print interior from the demo**: the demo makes only the screen PDF; A was graded as it is.
- **A printer's own checker** (KDP's previewer, IngramSpark's validator): needs an account; not used.

## Re-run it

App repo, branch `card/p4-10-print-files`, folder `prototypes/print-files` (`QUESTION.md`, `pictures.py`,
`jpeg_grid.py`, `print.typ`, `cmyk.typ`, `check_pdf.py`, `grade.py`, `evidence.py`, `raster.swift`, `run_all.sh`):

```sh
d="$(mktemp -d)" && git -C ebook-app worktree add "$d/app" card/p4-10-print-files
TYPST=/path/to/typst "$d/app/prototypes/print-files/run_all.sh" "$d/work" "$d/results"   # about 10 minutes
```

Typst 0.15.1: https://github.com/typst/typst/releases/download/v0.15.1/typst-x86_64-apple-darwin.tar.xz, sha256
`7f9fdd9584866245de9a79e0add8f9236fae6f40a8a45e2c4771ccc14db4e0fa` (the same as `renderer-bench/installs.json`),
run from a scratch folder, not on PATH. Python packages come from PyPI through `uv`, cached under the work folder.

Repeated in full on 2026-12-29 into fresh folders: every number in this README came out the same. What repeats
exactly: the four PNGs (sha256 in `pictures.json`), the JPEG bytes (`jpeg_sha256` column), every SSIMULACRA2 and SSIM
value, the three checks' page boxes, fonts, colours, images and margins. The demo PDF's bytes differ from run to run
(Chrome writes a date); its checks do not.

## Question and stop rule

Committed before any result: `QUESTION.md`, app commit `619ba17`, which states both questions, the files, the checks,
the four pictures and steps, the ≥ 85 rule and the by-eye check. No step, picture or rule changed after the results.
Added after them, and marked where they appear: file C (a CMYK test, not graded by the 16 rows) and `evidence.py`
(the README's pictures). After the first run `jpeg_grid.py`'s `embedded_as` text lost its Python object ids, so the
CSV repeats byte for byte; no score was touched.

## Files beside this one

| File | Holds |
|---|---|
| `jpeg_grid.csv` | 76 rows: picture, quality, subsampling, JPEG and PNG bytes, how it was embedded, bytes identical, SSIMULACRA2, SSIM |
| `check-A.json`, `check-B.json`, `check-C.json` | every value `check_pdf.py` read: boxes and inked margins per page, fonts, colour operators, images, text sizes and fills |
| `grades.json` | rows 1-16 per file, with the measured value behind each grade |
| `pictures.json` | the pictures' sources and sha256 |
| `installs.json` | Typst's download and sha256, the Python packages and versions, the macOS tools |
| `pages/` | made by `evidence.py`: `A-sheet.png`, `B-sheet.png` (every page), `eye-landscape-worst.png`, `eye-landscape-sky.png`, `eye-diagram.png` |
