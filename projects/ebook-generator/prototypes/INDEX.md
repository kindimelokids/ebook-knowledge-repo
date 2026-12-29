# prototypes/ — INDEX

> Measured evidence behind Phase 4 ADRs. Each folder holds one card's README (results, commands, raw numbers);
> its throwaway code is on the app repo branch `card/<id>`. No app code builds on a prototype.

| # | File | Read it when | Lines |
|---|---|---|---|
| 1 | [page-fit/README.md](page-fit/README.md) | You need words per page, extras' pages, or how many renders and rewrites a book needs to land on its page count, with a writer biased −25% to +25% (`p4-03`, `p4-03…m1`, `…m2`) | 300 |
| 2 | [renderer-bench/README.md](renderer-bench/README.md) | You are choosing the PDF renderer: time, memory and file size of Chrome, Typst and react-pdf on one 200-page illustrated workbook with Hindi and Urdu, what each sets (shaping, right-to-left, heads, bleed), the ranking, licences and cost per 1000 pages (`p4-04`) | 201 |
| 3 | [ai-cost/README.md](ai-cost/README.md) | You need what a book's text costs per tier on DeepSeek (14 real books, judge and retries, tokens, JSON share, thinking tokens), whether Basic fits ₹20, or why chapters fail format (`p4-08`); its open findings in `ai-cost/known-issues-ai-cost.md` | 226 |
| 4 | [job-runner/README.md](job-runner/README.md) | You build `jobs` or a queue, or check ADR 0002: pg-boss 12 on local Postgres 17, transactional enqueue, one key ever, resume after a kill, sign-in capacity, schedules, backoff cap, dead letter on every last-try path, no job lost to retention (`p4-06`, `.f1`) | 151 |
| 5 | [print-files/README.md](print-files/README.md) | You are deciding the print interior: what our Chrome and Typst PDFs pass and fail of KDP's, IngramSpark's and Pothi's file rules (bleed, fonts, colour, ppi, margins), whether Typst writes CMYK, the lowest JPEG quality with no visible loss at print size, and the question for Indian print services (`p4-10`) | 225 |
| 6 | [print-files/known-issues-print-files.md](print-files/known-issues-print-files.md) | You write the renderer or print-file ADR from `p4-10`: its round-1 Mediums and Lows (q95 is a 1:1 upper bound, Typst tags pictures with ICC, undisclosed design changes, CSV line endings, KB truncation) | 21 |
| 7 | [render-engine/README.md](render-engine/README.md) | You check ADR 0003 or build `render`: a Typst print interior passing the print rules (CMYK, no ICC, K-only text, no bookmarks), overflow of a fixed box reported by the renderer, fonts from a folder only, the `p4-04` bench re-run, a 301-page Typst book, what sets `/Direction /R2L` and the binding side (`p4-13`) | 174 |
| 8 | [renderer-bench/known-issues-renderer-bench.md](renderer-bench/known-issues-renderer-bench.md) | You quote the bench's cost or fidelity, or plan `render`: its round-1 Mediums and Lows (Typst cost floor, untraced faces, react-pdf layout, WeasyPrint untested, a misdated log line) | 21 |
| 9 | [app-route-split/README.md](app-route-split/README.md) | You re-module screen cards under ADR 0011, or check its chain numbers: the longest open chain on `depends_on` with `src/app` per route and `languages` per feature (52 → 47), the exact edge list the planner applies, the whitelist of every upstream card a card loses, `diff_up.py` that checks them (`p4-a22`, `.f1`) | 100 |
