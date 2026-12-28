# Prototype: render engine — what Typst can do that ADR 0003 rests on

> Card `p4-13-adr-render-engine`. **Every number below was measured on this machine on 2026-12-29**: Intel Core
> i7-8850H, 12 threads, 16 GB, macOS 15.7.9, Typst 0.15.1 (release binary, sha256
> `7f9fdd9584866245de9a79e0add8f9236fae6f40a8a45e2c4771ccc14db4e0fa`, the same as `p4-04` and `p4-10`), Chrome
> 159.0.8154.113, Python 3.12 with Pillow 13.0.0 and pypdf 7.4.2. No account, key or paid service. It informs
> ADR 0003; it decides nothing. The code is thrown away after Phase 4.

## INDEX
1. [Answers](#answers) — read first
2. [Q1: a Typst print interior against the print rules](#q1-a-typst-print-interior-against-the-print-rules) — file D, two variants
3. [Q2: overflow of a fixed box](#q2-overflow-of-a-fixed-box) — file E, three fillings
4. [Q3: fonts from a folder, and the Heavy face](#q3-fonts-from-a-folder-and-the-heavy-face) — file F
5. [Q4: time and memory](#q4-time-and-memory) — `p4-04` re-run, and a 301-page book
6. [Q5: what sets the reading direction](#q5-what-sets-the-reading-direction) — five files; round 1, High 1
7. [Not tested](#not-tested)
8. [Re-run it](#re-run-it) — commands; what repeats exactly
9. [Question and stop rule](#question-and-stop-rule) — committed before the code and the results
10. [Files beside this one](#files-beside-this-one)

## Answers

| Question (`QUESTION.md`) | Answer, measured here |
|---|---|
| Q1. Can a Typst print interior pass the rows both `p4-10` files failed? | **Yes.** D2 passes rows 7 (CMYK), 8 (no ICC), 9 (text ≤ 24 pt 100% black) and 13 (no bookmarks or annotations), and every row `p4-10`'s B passed. D1 failed row 9 on one run only: a 17 pt heading in the theme's accent colour, a theme choice |
| Q2. Can the renderer tell that text overflowed a fixed box, without counting pages? | **Yes.** `typst query` listed exactly the parts cut at their row in all three fillings (0, 1 and 4 of 7); the text is clipped to its row, none drawn into the next |
| Q3. Output independent of host fonts; whose is the Heavy-face gap? | **Yes, byte for byte:** compiling with only four font files on `--font-path` and system fonts ignored gives the same PDF as with system fonts. Weight 800 embeds AvenirNext-Bold and **900 embeds AvenirNext-Heavy**: the gap `p4-04` saw is the port's weight value |
| Q5. What sets `/Direction /R2L`? | **The document-level language:** a root `set text(lang: "ur")` as the file's first rule gives `/R2L`, also with an English title page in `text(lang: "en")`; a language set only per chapter, or a root rule after the title page, gives `/L2R`. With `binding: auto` the binding side follows the language of each page's content, so it flips inside a mixed book |
| Q4. Time and memory | `p4-04` re-run: Typst **1.07 s** median (4.71 CPU s), Chrome 10.17 s, react-pdf 10.70 s; same pages. A **301-page** book in Typst: **1.35 s** median wall, 6.75 CPU s, 1,224 MB max RSS |

## Q1: a Typst print interior against the print rules

**File D** (`d-print-cmyk.typ`) is `p4-10`'s `print.typ` with the four named changes: every colour in `cmyk()`, text
`cmyk(0%, 0%, 0%, 100%)`; pictures converted to CMYK JPEG (Pillow, quality 95, 4:4:4, no ICC; `pics.json`) and one
2560×1110 photo placed to the top and outside bleed edge on page 7 (305 ppi); `heading(bookmarked: false)`; a contents
page whose entries are drawn without `link()`. **D2** adds one change, named before it ran: 17 pt level-2 headings in
ink instead of the accent colour. B, `p4-10`'s file, is re-made beside it as the baseline. Graded by `p4-10`'s
`check_pdf.py` and `grade.py` (app `a25b29c`), copied unchanged; their labels say "A" for B and "B" for D.

| # | Rule (`p4-10` README §The rules, quoted) | B (re-made) | D1 | D2 | D2 measured (`check-D2.json`) |
|---|---|---|---|---|---|
| 2 | Trim size A4 | pass | pass | pass | 595.28×841.89 pt |
| 3 | Bleed where art reaches the edge | pass | pass | pass | ink at the trim on pages 3 (band) and 7 (photo); TrimBox on every page |
| 4 | Fonts embedded | pass | pass | pass | 4 fonts, all embedded |
| 5 | Fully embedded, not subsets (KDP "recommend") | advice not met | advice not met | advice not met | 4 of 4 subsets |
| 6 | Images ≥ 300 ppi | pass | pass | pass | 300, 300, 305 ppi |
| 7 | Grayscale or CMYK (Pothi) | **FAIL** | pass | pass | DeviceCMYK only |
| 8 | No ICC profiles (IngramSpark) | **FAIL** | pass | pass | no ICCBased: the CMYK JPEGs are DeviceCMYK |
| 9 | Text ≤ 24 pt in 100% black (IngramSpark) | **FAIL as written** | **FAIL as written** | pass | 506 runs DeviceCMYK [0, 0, 0, 1]; D1: 505, plus 1 in the accent |
| 10 | Transparency flattened | pass | pass | pass | none found |
| 11 | Text ≥ 7 pt | pass | pass | pass | smallest 9.0 pt |
| 12 | PDF/X (KDP "preferred") | advice not met | advice not met | advice not met | no `GTS_PDFXVersion`, no OutputIntent |
| 13 | No bookmarks, comments, annotations (KDP) | **FAIL** | pass | pass | bookmarks: none; annotations: 0, with a contents page |
| 14-16 | KDP, IngramSpark, Pothi margins | pass | pass | pass | inside 0.763, outside 0.678, top 0.852, bottom 0.569 in |

- B re-made gives `p4-10`'s values again: ICCBased grey text (103 runs) and RGB pictures, bookmarks.
- `pages/D-p7-bleed-photo.png`: the CMYK photo shows in its colours (no inversion) and runs off the top and outside
  edges. `pages/D-p2-contents.png`: contents with page numbers, no links. `pages/D-p4-photo.png`: the body photo.
- The RGB→CMYK conversion is Pillow's, with no profile: it shows what Typst writes, not what colours a printer gets.

## Q2: overflow of a fixed box

**File E** (`e-case-overflow.typ`): one case page, seven parts, each in a row of `p4-03`'s capacity in lines
(`page-fit/ac3_part_capacity.csv`), Charter 10 pt. Each row measures its text (`measure` inside `layout`); if the text
is taller than the row it writes `metadata` labelled `<overflow>`; the text is clipped to the row. Words: the sample's
mean per part, then Treatment ×1.5, then every part ×2. Text is `lorem(n)`, which ends with a full stop.

| Filling | Parts flagged (`E-*-overflow.json`): needed / row height, pt | PNG (`pages/E-*.png`) |
|---|---|---|
| base | none | every row ends on its full stop |
| treat15 | Treatment (59 words): 91.3 / 81.5 | Treatment cut mid-sentence at its row; the rest end on their full stop |
| all2 | Investigations 58.7 / 48.9, Treatment 107.6 / 81.5, Follow-up 42.4 / 32.6, Complications 58.7 / 48.9 | exactly those four are cut mid-sentence; Complaints, Diagnosis, Advice end on their full stop inside the row |

Typst 0.15.1 prints a warning that `typst query` is deprecated, with `typst eval 'query(<overflow>)…'` as the
replacement. The query compiles the document again; its time was not measured.

## Q3: fonts from a folder, and the Heavy face

**File F** (`f-fonts.typ`): Avenir Next at weight 800 and 900, Hindi in Kohinoor Devanagari, Urdu in Noto Nastaliq
Urdu, compiled with system fonts and with `--ignore-system-fonts --font-path DIR`, DIR holding copies of four macOS
font files (Charter, Avenir Next, Kohinoor, Noto Nastaliq; not committed). The two PDFs are **identical** (`F-cmp.txt`).
Both embed AvenirNext-Bold (800), AvenirNext-Heavy (900), Charter-Roman, KohinoorDevanagari-Regular-Identity-H,
NotoNastaliqUrdu (`F-fonts.json`). `typst fonts --variants` lists Avenir Next Heavy as weight 900, so a theme's 800
must be written 900 in a Typst port to get the face Chrome picks for 800. Licences of these fonts: not checked.

## Q4: time and memory

**(a) `p4-04` re-run** (app `ab859de`, `run_all.sh` unchanged, scratch copy; `bench-rerun-runs.csv`,
`bench-rerun-summary.json`). Load average 3.2-5.3 before the runs (`p4-04`: 2.9-3.8).

| Renderer | Pages | Wall s, runs 1/2/3 | Median (p4-04) | CPU s median (p4-04) | Max RSS MB median (p4-04) |
|---|---|---|---|---|---|
| Chrome | 201 | 10.42 / 10.13 / 10.17 | 10.17 (9.79) | 14.45 (13.79) | 955.1 (955.3); tree 1,789.7 (1,773.0) |
| Typst | 201 | 1.08 / 1.04 / 1.07 | 1.07 (0.96) | 4.71 (4.38) | 824.4 (822.6) |
| react-pdf | 194 | 10.77 / 10.70 / 10.65 | 10.70 (9.72) | 14.30 (12.92) | 672.4 (671.6) |

Pages repeat exactly. File bytes are 7 smaller than `p4-04`'s for every renderer, as are the pictures' (45,556,546 vs
45,556,553: Chrome's canvas draws them). Times are 4-12% slower than on 2026-12-25, at a higher load.

**(b) A 301-page book** (`q4_300.sh`): `p4-04`'s model with 26 English, 6 Hindi, 6 Urdu chapters (its 17:4:4 ratio),
sized by one untimed compile (301 pages) before the timed runs; 38 openers and 152 section pictures. `q4b_runs.csv`:

| Run | Pages | Wall s | CPU s (user + sys) | Max RSS MB | File MB |
|---|---|---|---|---|---|
| 1 / 2 / 3 | 301 | 1.35 / 1.35 / 1.38 | 6.75 / 6.65 / 6.86 | 1,223.9 / 1,220.2 / 1,227.2 | 72.9 (all equal) |

## Q5: what sets the reading direction

Added for round 1, High 1 (`QUESTION-R2L.md`, app `dd0ca55`; code `d0402e3`). `g-r2l.typ`, A5, `binding: auto`, 3 mm
bleed on top, bottom and outside; one compile per case; `r2l.json` from `r2l_read.py`.

| Case | Root `set text(lang:)` | Content | `/Direction` | `/Lang` | Outside (bleed) edge per page |
|---|---|---|---|---|---|
| G1 | `ur`, first line | all Urdu | **/R2L** | ur | left, right |
| G2 | none | English chapter, then Urdu chapter, `lang` set inside each | /L2R | en | right, right |
| G3 | none | English title page, then Urdu chapters with `lang: "ur"` inside | /L2R | en | right, right, left |
| G4 | `ur`, first line | English title page in `text(lang: "en")`, then Urdu | **/R2L** | ur | left, right, left |
| G5 | `ur`, after the title page | English title page, then Urdu | /L2R | en | right, right, left |

- **Rule:** `/Direction` and `/Lang` follow the `text(lang)` in force at the document's start: a root set rule before
  any content. A later root rule (G5) or chapter-level rules (G2, G3, `p4-04`'s way) leave `/L2R`.
- **Binding** with `binding: auto`: G1 and G4 alternate as a right-bound book throughout. In G2, G3 and G5 page 1 is
  left-bound and the Urdu pages right-bound, so the outside edge repeats (right, right): one book, two binding sides.
  The per-page column (`r2l-bleed-all-pages.json`) comes from `r2l_all_pages.py`, added after the first results (app
  `c7cd593`); the pre-committed reader reads pages 1 and 2 only, which already show the flip. Run twice: identical.
- An explicit `binding: right` was not tried; `p4-10`'s file B shows an explicit `binding: left` alternates correctly.

## Not tested

A server, Vercel or a 2-vCPU limit (`p4-07` deferred); a colour-managed CMYK conversion or a printer's profile; a
printed proof; a wrap cover file; EPUB in any engine; an explicit `binding: right` (Q5);
the overflow query's time; a native reader of Hindi or Urdu; the licences of the theme fonts; Typst versions other
than 0.15.1.

## Re-run it

App repo, branch `card/p4-13-adr-render-engine`, folder `prototypes/render-engine` (`p410/` holds `p4-10`'s five files,
unchanged). Typst: the release binary above, run from a scratch folder.

```sh
d="$(mktemp -d)" && git -C ebook-app worktree add "$d/app" card/p4-13-adr-render-engine && P="$d/app/prototypes/render-engine"
VARIANT=2 TYPST=/path/to/typst "$P/run_all.sh" "$d/work" "$d/results"          # Q1-Q3; VARIANT=1 for D1
git -C ebook-app archive ab859de prototypes/renderer-bench | tar -x -C "$d"      # Q4: two copies of p4-04's bench
(cd "$d/prototypes/renderer-bench/reactpdf" && npm ci --cache "$d/npm")
KR=/path/to/knowledge-repo TYPST=/path/to/typst "$d/prototypes/renderer-bench/run_all.sh" "$d/qa" "$d/qa-results"
mkdir "$d/b" && git -C ebook-app archive ab859de prototypes/renderer-bench | tar -x -C "$d/b"
KR=/path/to/knowledge-repo TYPST=/path/to/typst "$P/q4_300.sh" "$d/b/prototypes/renderer-bench" "$d/q4b" "$d/q4b-results" 26 6 6
TYPST=/path/to/typst "$P/run_r2l.sh" "$d/q5" "$d/q5-results"                       # Q5
```

Run three times for Q1-Q3 (D1 once, D2 twice): grades, checks (apart from the file path), overflow marks, font
lists and the CMYK pictures repeated byte for byte. Times vary from run to run.

## Question and stop rule

`QUESTION.md`, app commit `1b981bf`, before any code; the code in `ead176a`, before any result. D1 failed row 9, so
D2's one change was committed (`23e6413`, its rule form corrected in `3542516`) before D2 ran; the stop rule allowed
three variants and two were used. Q5: `QUESTION-R2L.md` (`dd0ca55`) before its code (`d0402e3`), before its results; `c7cd593` added the every-page reader after them. No port or file changed after its timed or graded run. Trial compiles while
writing the files checked syntax only, on blank pictures; no result comes from them.

## Files beside this one

| File | Holds |
|---|---|
| `grades-D1.json`, `grades-D2.json` | every row for B and D, from `p4-10`'s `grade.py` |
| `check-B.json`, `check-D1.json`, `check-D2.json` | what `check_pdf.py` read: boxes, margins, fonts, colours, images, text fills |
| `pics.json` | the three CMYK JPEGs: mode, ICC (none), size, bytes |
| `E-base-overflow.json`, `E-treat15-overflow.json`, `E-all2-overflow.json` | the overflow marks per filling |
| `F-fonts.json`, `F-cmp.txt` | embedded font names per compile; whether the two PDFs are identical |
| `bench-rerun-runs.csv`, `bench-rerun-summary.json` | Q4(a): the nine runs and the medians |
| `q4b_runs.csv` | Q4(b): the three 301-page runs |
| `r2l.json`, `r2l-bleed-all-pages.json` | Q5: `/Direction`, `/Lang`, page boxes of pages 1-2; the outside edge of every page |
| `typst-version.txt` | `typst 0.15.1 (9dfd3a08)` |
| `pages/` | `D-p2-contents.png`, `D-p4-photo.png`, `D-p7-bleed-photo.png`, `E-base.png`, `E-treat15.png`, `E-all2.png`, `F-fontdir.png` |
