# Known issues — print-files prototype

> Medium and Low review findings on `prototypes/print-files/README.md`, kept here instead of as cards
> (`factory/standards/review-loop.md` §Follow-up cards, rule of `p0f-55`). Read when the renderer or print-file
> ADR is written (Phase 4/5) or the print-file module is built (Phase 6). Each entry keeps its source and is
> copied unchanged from the verdict.

## INDEX
1. [p4-10-print-files round 1, findings 1-5](#p4-10-print-files-round-1-findings-1-5) — q95 is a 1:1 upper bound; Typst tags pictures with ICC; undisclosed design changes; CSV line endings; KB truncation

## p4-10-print-files round 1, findings 1-5

Source: `board/done/p4-10-print-files.md` §Review, round 1 (2026-12-29, `reviewer-architecture`, high, PASS).
Module: `prototypes/print-files` (README and its data files; app branch `card/p4-10-print-files`).

| # | Severity | File:line | Finding | Concrete failure |
| 1 | Medium | projects/ebook-generator/prototypes/print-files/README.md:26, :79, :97 (and app `619ba17` QUESTION.md stop rule) | The README calls the floor "SSIMULACRA2 ≥ 85 at print size", but the meaning it quotes for 85 is cut short. The source says "Distortion not noticeable by an average observer in the condition of in-place comparison **at 1:1 from a normal viewing distance**" (https://github.com/cloudinary/ssimulacra2, README line 31). The 300 dpi render of a 300 ppi picture changes nothing: the PNG crop matches the source with max difference 0. So every score is a 1:1 screen score, and the README says itself (:101-102) that 1:1 shows a pixel about 2.7 times its printed size. That makes 95 an upper bound that leans safe, not "the lowest quality with no visible loss" at print size (AC1). The README never says this about the metric, only about the by-eye check | The renderer or print-file ADR takes q95 as the minimum, with no evidence that print needs it. The landscape photo is 466 KB at q95 against 260 KB at q90 (+79%). That extra weight goes on every picture of an image-heavy book, while the README's own 1:1 by-eye check saw no loss at 90 |
| 2 | Medium | projects/ebook-generator/prototypes/print-files/README.md:25, :59-62 | Answers row 2 says Typst with `cmyk()` "meets rows 8 and 9; an RGB picture stays RGB". Q1 says "Pictures are another matter (not tried)". But file B did try a picture. In `check-B.json` both pictures come out ICCBased(N=3), and in the re-run the source PNG and JPEG carry no ICC profile. So Typst tags pictures with an ICC profile by itself | A renderer ADR reads row 2 as "a cmyk() theme fixes IngramSpark row 8 (no ICC) and Pothi row 7 in Typst" and plans no colour step for images. Yet any Typst book with a picture still fails both rules, as B's own data shows |
| 3 | Medium | projects/ebook-generator/prototypes/print-files/README.md:211 | The README says "No step, picture or rule changed after the results". The pre-committed QUESTION.md (`619ba17`) said file B would have "a TrimBox and BleedBox" and "a picture to the bleed edge", and margins "from a 72 dpi render". The actual B has no BleedBox, a colour band (not a picture) at the edge, and margins measured at 300 dpi. None of these three changes is disclosed | The next session trusts that the run followed the committed design, so it takes "picture into the bleed" as tested. It was not: only a vector rectangle reached the bleed |
| 4 | Low | projects/ebook-generator/prototypes/print-files/README.md:213-214, :204 | The README says the CSV "repeats byte for byte". `jpeg_grid.py` writes CRLF line endings (the csv module's default), but the committed `jpeg_grid.csv` has LF. Every value matches | No failure scenario identified. A byte-level `cmp` of a re-run against the committed file reports a difference |
| 5 | Low | projects/ebook-generator/prototypes/print-files/README.md:27, :83-92 | The KB figures are cut off, not rounded. For example, 428.6 KB shows as 428, 133.7 as 133, 206.6 as 206, and PNG 92.6 as 92 | No failure scenario identified |
