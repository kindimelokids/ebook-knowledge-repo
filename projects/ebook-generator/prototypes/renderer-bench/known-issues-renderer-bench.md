# Known issues — renderer-bench prototype

> Medium and Low review findings on `prototypes/renderer-bench/README.md`, kept here instead of as cards
> (`factory/standards/review-loop.md` §Follow-up cards, rule of `p0f-55`). Read when a `render` card, ADR 0003 or the
> cost model quotes the bench's cost or fidelity. Each entry keeps its source and is copied unchanged from the verdict.

## INDEX
1. [p4-04-renderer-bench round 1, findings 1-5](#p4-04-renderer-bench-round-1-findings-1-5) — `render`: Typst cost floor from the wrong measure; heading and Devanagari faces untraced; react-pdf's different layout; WeasyPrint untested; a misdated log line

## p4-04-renderer-bench round 1, findings 1-5

Source: `board/done/p4-04-renderer-bench.md` §Review, round 1 (2026-12-27, `reviewer-architecture`, high, PASS), carried
by `p4-04-renderer-bench.m1-gathered`, folded here by the owner's Phase 4 gate answer (D9, 2026-12-29).
Module: `render` (ADR 0003 reads finding 1 and 2; `prototypes/render-engine/README.md` Q3 traced the Heavy face).

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | projects/ebook-generator/prototypes/renderer-bench/README.md:30, :106 | Typst's cost range "$0.0004 to $0.0010" starts from 0.96 laptop wall seconds billed as 2 busy vCPUs (1.92 CPU-s), but the measured run used 4.38 CPU-s (runs.csv), and README:25 itself says a 2-vCPU run takes "at least 2.2 s". | An ADR or cost model quoting the lower bound puts Typst's server cost about 2.3x too low; tagged `UNVERIFIED`; the ranking is unchanged (Typst cheapest either way). |
| 2 | Medium | README.md:139, :28 | Typst set the weight-800 headings in Avenir Next Bold ("embedded no Heavy face"); the README does not say whether Typst or the port caused it; AC2 grading does not count it, yet the Answers row says "all seven features natively". Chrome has a similar ungraded gap: Devanagari Sangam MN where the tokens name Kohinoor (README:138). | If the ADR picks Typst and the cause is Typst's font matching, the theme's heavy headings cannot be reproduced; the ADR inherits a theme-fidelity gap the rank-1 summary omits. |
| 3 | Low | README.md:70-72, :91 | The react-pdf port lays out a different book (194 pages vs 201, page breaks not traced, margins not mirrored, one `<Page>` per chapter); its time is compared on a different layout. | A reader comparing react-pdf's 9.72 s with Chrome's 9.79 s compares different outputs; the per-page note partly covers it. |
| 4 | Low | README.md:29 | The Answers table says only Prince was not tested; WeasyPrint's open status appears only in §Not tested. | A reader of the Answers table alone may think the ranking covers WeasyPrint, which research row 7 names. |
