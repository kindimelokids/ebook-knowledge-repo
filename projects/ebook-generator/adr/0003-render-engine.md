---
id: 0003
title: Make every PDF with Typst, a pinned binary run as a child process inside the render module's adapter; EPUB is decided later
status: accepted
date: 2026-12-29
deciders: s-Prashants-MacBook-Pro-fe54cef2 (author), amit (accepts or rejects at the Phase 4 gate)
modules: [render]   # also constrains layout (an engine-neutral RenderInput with CMYK colour values) and validator (reads overflows)
supersedes:
---

# ADR-0003 — Make every PDF with Typst, a pinned binary run as a child process inside the render module's adapter; EPUB is decided later

## INDEX
1. [Decision](#decision) — read this alone if you only need the outcome
2. [The numbers it must meet](#the-numbers-it-must-meet) — page fit, scripts, print rules, time, cost: met, missed, accepted
3. [Alternatives rejected](#alternatives-rejected) — each with what would change our mind
4. [Consequences](#consequences) — costs, constraints, follow-ups
5. [Context](#context) — the forces
6. [Evidence](#evidence) — every fact, with its source and date
7. [Revisit when](#revisit-when) — the triggers that reopen this

Who chose what: "local first, outside services later", no paid service or account, and the Phase 4 gate with `p4-07`
deferred are the owner's (2026-12-28, E1). The `render` module and its port are the module map's (E2); rendering in
ADR 0002's worker as a child process is ADR 0002's (E3). **Every other choice here is the author's**, owner-delegated
2026-12-28: recommended option, for the owner's bulk review at the `p4-12` gate; the options weighed are in
[Alternatives rejected](#alternatives-rejected). `E<n>`: [Evidence](#evidence).

## Decision

1. **Typst makes every PDF:** the screen PDF, the print-ready interior and the wrap cover (F8). Version **0.15.1**, the
   release binary checked by its sha256 (E19), run as `typst compile` in a child process of ADR 0002's worker (E3). The
   host provides the binary; a Typst upgrade is its own card (Decision 8).
2. **Typst stays inside `render`'s adapter.** `src/modules/render/adapters/typst/` holds everything Typst: the source it
   writes, the element library that draws each of the four types' element kinds, the CLI flags, the colour space per
   format and picture conversion. The port stays vendor-neutral: `render(content, format) → {bytes, pages,
   overflows}`, where `overflows` lists `{partRef, neededPt, boxPt}` for text taller than its fixed box (Decision 5; an
   addition to the map's row). `layout.compose` gives an **engine-neutral** `RenderInput`: elements per page kind, token
   values resolved (each colour with an RGB **and** a CMYK value), page size and bleed, font files by path, pictures as
   bytes with their pixel size (neither `layout` nor `render` may call `blob-store`, E2), language and direction per run.
   No Typst string, type or file name crosses `render/index.ts`.
3. **Fonts come only from the theme.** Every compile runs with `--ignore-system-fonts --font-path <theme font folder>`,
   so a PDF depends on the files given, not on the host: with only four font files given, the PDF was byte-identical to
   the one made with system fonts (E14). A theme's weight is written as the face's own weight to Typst (Avenir Next
   Heavy is 900 to Typst, where CSS asks 800, E14).
4. **Print files are CMYK; the screen PDF is RGB.** For the interior and the wrap cover the adapter writes every colour
   from its CMYK value with `cmyk()`, text the theme sets black as `cmyk(0%, 0%, 0%, 100%)`, converts each picture to a
   CMYK JPEG with no ICC profile before Typst reads it (Typst tags an RGB picture with an ICC profile itself, E10, and
   embeds a CMYK JPEG as DeviceCMYK, E12), sets bleed with `page(bleed: …)` (TrimBox on every page, E4, E12), writes no
   bookmarks (`heading(bookmarked: false)`) and draws contents entries without links. The conversion must be
   colour-managed; its profile waits for the printers' answer (E9, `UNVERIFIED`). The screen PDF keeps sRGB, bookmarks
   and contents links, which help a reader and break no rule for a file that is not printed.
5. **Page count and overflow come from the render.** `pages` is counted from the PDF made. Each fixed box (a case part,
   a story page's lines) measures its text and writes a Typst `metadata` mark when it overflows, the text clipped to its
   box; the adapter reads the marks with `typst eval 'query(<overflow>)…'`, the replacement 0.15.1 names for the
   deprecated `typst query` (E13), and returns them as `overflows`. `validator` treats a non-empty list as a failed free
   check, the case `p4-03` found page counts cannot see (E8).
6. **Right to left, set by the template, with no post-step.** Typst writes `/ViewerPreferences /Direction` and `/Lang`
   from the `text(lang)` in force at the document's start (E25). So the adapter's first rule in every document is a
   root `set text(lang: <book language>)`, before any content; a page in another language (an English title page)
   sets its own `text(lang:)` locally. A language set only per chapter, or a root rule after the first page, leaves
   `/L2R` (E25, as `p4-04`'s mixed book, E6). The page's binding side is set explicitly from the book's direction,
   never `binding: auto`, which follows each page's language and flips inside a mixed book (E25).
7. **EPUB is not decided here.** Its adapter will take the same `RenderInput`; Typst's HTML export is experimental and
   behind a flag (E17), so nothing here assumes Typst makes the EPUB. The demo keeps Chrome until its render is rebuilt
   on this port; it is not product code.
8. **The version is pinned because the page count is a promise** (N3). Upgrading Typst is a card that re-runs the
   page-count fixtures and the print-rule check; it merges only if every fixture keeps its pages and passes.

## The numbers it must meet

| Need | Measured with Typst | Met? |
|---|---|---|
| **Page fit** (N3: N to N+2; `p4-03`) | The fit loop needed at most 5 renders at ±15% writer bias and 6 at +25%, no miss in 252 books (E7, in Chrome). Typst and Chrome break the 200-page bench book onto the same 201 pages, every opener on the same page number (E4) | **Met, by carry-over**: renders per book and words per page are re-measured on the Typst templates once built (follow-up). `UNVERIFIED` for Typst's own templates until then |
| **Overflow of a fixed box** (feature-05 D3, E23; `p4-03` AC3) | Marks listed exactly the parts cut at their row: 0, 1 and 4 of 7 in three fillings; clipped, never drawn into the next row (E13). Chrome draws the overflow over the next part, page count unchanged (E8) | **Met** |
| **Hindi** (Devanagari shaping) | Shaped; Kohinoor Devanagari as the tokens say (Chrome picked another face) (E4, E6) | **Met** by the agent's eye; a native reader before the core launch (owner, E1) is `UNVERIFIED` |
| **Urdu** (Nastaliq, right to left) | Nastaliq shaped, `lang: "ur"` sets the direction and starts the grid at the right (E4); a root `set text(lang: "ur")` writes `/Direction /R2L`, also with an English title page first (E25) | **Met** by Decision 6's template rule; an explicit `binding: right` is untested; native reader before Urdu ships, `UNVERIFIED` |
| **Print rules** (`p4-10` rows 2-16) | File D2 passes rows 7 (CMYK), 8 (no ICC), 9 (text ≤ 24 pt 100% black), 13 (no bookmarks or annotations) and every row Typst passed before: trim, bleed, fonts embedded, 300 ppi (305 for a photo into the bleed), no transparency, text ≥ 7 pt, all margins (E12) | **Met**, except two rules stated as advice: row 5 (fonts fully embedded, KDP "recommend": all subsets) and row 12 (PDF/X, KDP "preferred": Typst lists no PDF/X, E16). **Accepted** until a printer requires them ([Revisit when](#revisit-when)) |
| **Row 9 is the theme's too** | D1 failed row 9 on one 17 pt heading in the accent colour; D2, the heading in ink, passed (E12) | The engine does either; which one is the owner's (`p2-09-feature-08-library.m1`) |
| **Time per book** (N2: 30 min to 300 pages; ADR 0002: no step over 300 s) | 301 pages: **1.35 s** wall, 6.75 CPU s (E15). Worst loop, 6 renders: 6 × 1.35 = **8.1 s** here; 6 × 6.75 ÷ 2 = **20.3 s** if CPU-bound on 2 vCPUs | **Met** with a wide margin; the server figure is `UNVERIFIED` (no `p4-07` run) |
| **Memory** | 1,223.9 MB max RSS at 301 pages; 824.4 MB at 201 (E15, E5) | **Met** on this Mac (16 GB) at ADR 0002's 2 concurrent jobs; a host needs about 1.3 GB per concurrent render, `UNVERIFIED` until `p4-07` |
| **Cost** (N1: ≤ ₹10 per 50-page Basic book) | Locally ₹0 (no paid service). On a server: 6 renders × 50 pages = 300 pages × $0.00106 per 1000 (CPU-bound, E5, E20) = $0.000318 × ₹93.50 = **₹0.03** | **Met**; the server figure is laptop seconds at a research rate, `UNVERIFIED` |
| **Picture quality** | The engine keeps each JPEG byte for byte (E4; `p4-10`: 72 of 72 pages) | Not the engine's: the JPEG quality is the print-file work's, with q95 an upper bound measured at 1:1 (E11) |

## Alternatives rejected

| Alternative | Why rejected (measured) | What would change our mind |
|---|---|---|
| **Headless Chrome** (HTML and CSS; the demo's engine) | 10.17 s for the 201-page book against Typst's 1.07 s (E5); about 1.4 s of every render is Chrome starting (E7). RGB only (E21): `p4-10`'s file A fails rows 7 and 9 with no fix inside Chrome. CSS `bleed` ignored, no TrimBox; contents page numbers blank (`target-counter`); running heads only by a named page per chapter (E4, E6). An overflowing case part is drawn over the next part (E8) | A printer accepts RGB PDFs with no TrimBox and converts them itself (the `p4-10` question), **and** a theme needs a layout feature Typst cannot draw |
| **react-pdf** | Nastaliq fails: joins lost, glyphs overlap, also alone on a page (E4). Urdu is in scope (F12) | Urdu leaves the scope, or a react-pdf release shapes Nastaliq in the same test |
| **Prince** | USD 3,800 per server, one time (E18); the owner allows no paid service now (E1); its non-commercial licence marks every PDF (E18). Not tested | A printer requires PDF/X that Typst cannot make, and the owner accepts the licence |
| **WeasyPrint** | Not tested: it could not be installed on this Mac (E22). Whether it writes CMYK, no ICC and K-only text is `UNVERIFIED` | A Linux run shows it passes rows 7-9 and 13 where Typst fails one |
| **Two engines**: Chrome for the screen PDF, Typst for print files | Two ports of every template, and N3 and N5 checked twice on outputs that can break pages differently; Typst alone does both (E12) | A screen-only need that Typst cannot draw and the print file does not have |
| **Typst in the worker's process** (typst.ts in WebAssembly, research C4.4) instead of the binary | ADR 0002 runs CPU-heavy work in a child process so the job heartbeat never stalls, and has engines called as child processes (E3). Its speed was not measured | `p4-07` finds a host that runs Node but no binary, and typst.ts meets N2 there |

## Consequences

**Accepted costs**
- The four types are ported to a Typst element library: the Phase 3 themes are HTML and CSS. `p4-04`'s `book.typ` shows
  one type ported; the other three, the wrap cover and the demo's render remain to write.
- 1.2 GB of memory for a 301-page render (E15). The overflow query compiles the document a second time; its time is
  not measured (`UNVERIFIED`; at most one more render, about 1.35 s at 301 pages, if it costs a compile).
- No PDF/X and only subset fonts (rows 12 and 5), accepted while they are advice.

**Constraints this imposes**
- No module but `render` names Typst, a `.typ` file or a Typst flag. A Typst release is a card (Decision 8).
- Every theme colour carries a CMYK value beside its RGB value; every font is a file in the theme's folder, never a
  system font. The themes use macOS system fonts now, which a server cannot rely on (design tokens §Fonts, E24).
- Rendering never runs in a web request or a `db.tx` (ADR 0002, unchanged).

**Follow-ups**
- Module map: the `render` row's interface gains `overflows`; `layout` owns engine-neutral templates and `render` the
  Typst element library. For the next module-map card (not yet carded); this ADR moves no responsibility between modules.
- Words per page and renders per book re-measured on the Typst templates when `layout` and `render` are built (Phase 6).
- `p4-04-renderer-bench.m1-gathered` AC2: E14 traces Typst's Bold-for-800 to the port's weight value.
- Production fonts and their licences, which the theme tokens leave to Phase 4 (E24): not yet carded; for the gate packet.
- The CMYK profile and whether RGB is accepted: `p4-10`'s question to printers, sent by the owner.
- EPUB: its own ADR (not yet carded).
- `p4-07` (deferred): run Typst on the chosen host (ADR 0002 M3).

## Context

The map's `render` port (rank 4) "makes a file from a composed document and counts its pages", and names `p4-13` as
the card that picks its engine (E2). The engine must give N3's page count in every PDF, N5's consistency, the Hindi
and Urdu scripts (F12), print files a printer accepts (F8, `p4-10`'s rows), and a book within N2's 30 minutes. It runs
on this Mac first, with no paid service (E1), in ADR 0002's worker as a child process (E3). `p4-04` ranked Typst first
of three on time and features (E4); `p4-03` measured the fit loop in Chrome (E7, E8); `p4-10` graded Chrome's and
Typst's PDFs against the print rules and found both failing three (E9, E10). This card measured what the decision
would otherwise assume: that Typst can pass those rules, report an overflow, ignore host fonts, and render 300 pages
in time (E12-E15), and, after review, what sets the reading direction (E25).

## Evidence

| # | Claim | Source / measurement | Date |
|---|---|---|---|
| E1 | Local first; no paid service or account; `p4-07` deferred; delegated answers; Hindi native reader before the core launch, Urdu before Urdu ships | `board/HANDOFF.md` §Decisions (rows 2026-12-28, 2026-12-23) | 2026-12-28 |
| E2 | `render` (rank 4): `render(content, format) → {bytes, pages}`; `layout.compose → RenderInput`; neither may call `blob-store`; engine decided by `p4-13` | `architecture/module-map.md` §Modules, §Allowed calls, §Ports the map does not decide | 2026-12-24 |
| E3 | Rendering in the worker, engine as a child process through `render`; host provides the binary; no step over 300 s | `adr/0002-hosting-and-jobs.md` Decision 4, 5; constraints 3, 6 (proposed) | 2026-12-29 |
| E4 | 201-page bench: Typst 0.96 s, 4.38 CPU s, 822.6 MB; Chrome 9.79 s; react-pdf 9.72 s, 194 pages. Typst 7 of 7 features, Chrome 2 by workaround, react-pdf Nastaliq fails; same 201 pages in Chrome and Typst; JPEGs kept byte for byte; Typst bleed with TrimBox | `prototypes/renderer-bench/README.md` §AC1, §AC2, §AC3 (`p4-04`) | 2026-12-25 |
| E5 | Re-run of E4: Typst 1.07 s, 4.71 CPU s, 824.4 MB; Chrome 10.17 s, tree 1,789.7 MB; react-pdf 10.70 s; same pages; $0.00106 per 1000 pages for Typst CPU-bound | `prototypes/render-engine/README.md` §Q4, `bench-rerun-summary.json` | 2026-12-29 |
| E6 | In `p4-04`'s mixed book (language set per chapter) Typst writes `/Direction /L2R`, Chrome nothing; Chrome: no `target-counter`, no `string-set`, CSS `bleed` ignored; Chrome on this Mac never picks Kohinoor Devanagari | `prototypes/renderer-bench/README.md` §AC2, §How each port differs | 2026-12-25 |
| E7 | Fit loop: at most 5 renders at ±15%, 6 at +25%, 0 of 252 books outside N to N+2; Chrome render 1.32-2.60 s (477 renders), 1.39-1.45 s of it start-up | `prototypes/page-fit/README.md` §Answers, §A writer biased one way; recomputed here from `ac2_bias_books.csv`, `ac2_bias_renders.csv` | 2026-12-25, rechecked 2026-12-29 |
| E8 | Chrome PDF: a case part over its row is drawn over the next part; page count stays 1 | `prototypes/page-fit/README.md` §AC3 | 2026-12-24 |
| E9 | Chrome file A and Typst file B fail rows 7, 9, 13; B also row 8; `cmyk()` text is DeviceCMYK [0,0,0,1]; printers' question waits | `prototypes/print-files/README.md` §Q1, §The question for the print services | 2026-12-28 |
| E10 | Typst tags RGB pictures ICCBased by itself; re-made here: ICCBased grey text and RGB pictures, bookmarks | `prototypes/print-files/known-issues-print-files.md` finding 2; `prototypes/render-engine/check-B.json` | 2026-12-29 |
| E11 | JPEG q95 is an upper bound measured at 1:1; q90 showed no loss by eye | `prototypes/print-files/known-issues-print-files.md` finding 1 | 2026-12-29 |
| E12 | File D2 passes rows 2-4, 6-11, 13-16; rows 5, 12 advice not met; CMYK JPEGs DeviceCMYK, no ICC; 0 annotations with a contents page; D1 fails row 9 on one accent run | `prototypes/render-engine/README.md` §Q1, `grades-D1.json`, `grades-D2.json`; three runs | 2026-12-29 |
| E13 | Overflow marks: base none; Treatment 91.3 / 81.5 pt; four parts at ×2; `typst query` deprecated for `typst eval` | `prototypes/render-engine/README.md` §Q2, `E-*-overflow.json`, `pages/E-*.png` | 2026-12-29 |
| E14 | `--ignore-system-fonts --font-path`: byte-identical PDF; weight 800 → AvenirNext-Bold, 900 → AvenirNext-Heavy | `prototypes/render-engine/README.md` §Q3, `F-fonts.json`, `F-cmp.txt` | 2026-12-29 |
| E15 | 301 pages in Typst: 1.35 s median wall, 6.75 CPU s, 1,223.9 MB, three runs | `prototypes/render-engine/q4b_runs.csv` | 2026-12-29 |
| E16 | Typst exports PDF/A and PDF/UA-1; the page names no PDF/X | https://typst.app/docs/reference/pdf/; research `pdf-rendering` C6.6 (safe form) | 2026-12-29 |
| E17 | Typst's HTML export "is still very incomplete and only available for experimentation behind a feature flag" | https://typst.app/docs/reference/html/ | 2026-12-29 |
| E18 | Prince: USD 3,800 per server, one time; non-commercial licence marks every PDF | https://www.princexml.com/purchase/ (fetched 2026-12-29); https://www.princexml.com/license/ (via `p4-04`) | 2026-12-29 |
| E19 | Typst 0.15.1 release, sha256 `7f9fdd95…e0fa`, Apache 2.0 | https://github.com/typst/typst/releases/tag/v0.15.1; https://github.com/typst/typst/blob/main/LICENSE; download re-checked here | 2026-12-29 |
| E20 | 2 vCPU × $0.140 + 4 GB × $0.0116 = $0.3264 per hour (Vercel, Mumbai); ₹93.50 = $1 (ECB) | research `pdf-rendering` C1.3, C1.6 (`CONFIRMED`), arithmetic in `prototypes/renderer-bench/README.md` §Cost; https://api.frankfurter.dev/v1/latest?base=USD&symbols=INR (rate dated 2026-12-28) | 2026-12-29 |
| E21 | Chrome writes RGB only | research `pdf-rendering` C6.3 (safe form) | 2026-12-20 |
| E22 | WeasyPrint failed to install on this Mac | `prototypes/renderer-bench/installs.json` | 2026-12-25 |
| E23 | A case book's parts are fixed boxes; the long-case rule | `prototypes/page-fit/README.md` §AC3, feature-05 D3 | 2026-12-24 |
| E24 | The themes use macOS system fonts; the production fonts and licence are Phase 4's | `design/book-themes/reference-case-book/tokens.md` §Fonts and licensing; `design/compare.md` item 6 | 2026-12-24 |
| E25 | Root `set text(lang: "ur")` first: `/R2L`, `/Lang` ur, also with an English title page in `text(lang: "en")`; per-chapter language only, or a root rule after the title page: `/L2R`; `binding: auto` follows each page's language | `prototypes/render-engine/README.md` §Q5, `r2l.json`, `r2l-bleed-all-pages.json`; two runs | 2026-12-29 |

## Revisit when

- `p4-07` runs Typst on the chosen host: the binary cannot run there, a 300-page render takes over 300 s, or memory
  per render exceeds the host's.
- A printer answers `p4-10`'s question requiring PDF/X or fully embedded fonts, or rejects a file made as Decision 4.
- A native reader finds a Hindi or Urdu fault that no font or setting fixes in Typst.
- A Typst upgrade changes a fixture's page count (Decision 8), or the fit loop on the Typst templates misses N to N+2.
- `p4-08` measures a writer bias beyond ±25%, so a book may need more than 6 renders.
- The EPUB ADR picks an engine that can also make the PDFs.
