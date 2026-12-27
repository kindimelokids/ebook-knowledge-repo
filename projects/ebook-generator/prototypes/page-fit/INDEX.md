# Page-fit prototype (p4-03) — INDEX

> The evidence behind the page-fit measurements (research rows 4–6, P4-g). Read `README.md` for the answers;
> run the three Python scripts from a copy of this folder to repeat them. Throwaway after Phase 4.

| # | Path | Read it when | Lines |
|---|---|---|---:|
| 1 | [README.md](README.md) | You need the measured answers, tables, commands or what was not tested | 201 |
| 2 | [QUESTION.md](QUESTION.md) | You check what was fixed before the run (committed as `93bf93f`) | 45 |
| 3 | [results/](results/) | You want the raw numbers: `samples.json` (1157), `samples.csv` (119), `fit.json` (850), `fit.csv` (22), `case-overflow.json` (127) | — |
| 4 | [measure_samples.py](measure_samples.py) | You repeat Q1: renders the six samples and counts words/pages | 165 |
| 5 | [fit_prototype.py](fit_prototype.py) | You repeat Q2: the 12-book write-render-count-adjust loop | 1061 |
| 6 | [measure_case_overflow.py](measure_case_overflow.py) | You repeat Q3: per-part case caps and long-case renders | 260 |
| 7 | [pdftext.py](pdftext.py) | You need the PDF text extractor (ActualText + ToUnicode, stdlib only) | 367 |
| 8 | [samples/](samples/) | You want the copied Phase 3 sample HTML fixtures (6 files) used by Q1 | — |
| 9 | [templates/](templates/) | You want the theme CSS extracted from those samples (6 files) used by Q2/Q3 | — |
