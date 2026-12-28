# Prototype: AI cost — what one real book costs to write, per tier, with the judge and retries (DeepSeek)

> Card `p4-08-ai-cost` (research rows 8–11 and 21, P4-c and P4-f; risk R3). **Every number below was measured on
> 2026-12-28** (18:17–18:35 UTC, DeepSeek off-peak) from the `usage` of every reply: 1,028 calls, 14 books, one side
> comparison. **DeepSeek only** (owner, 2026-12-28): other providers' models are deferred until the owner adds keys.
> This informs `p4-11` (cost model) and `p4-14` (text-AI ADR). It decides nothing. Code: app branch
> `card/p4-08-ai-cost`, `prototypes/ai-cost/`, thrown away after Phase 4.

## INDEX
1. [Answers](#answers) — read first: ₹ per book per tier, and whether Basic fits ₹20
2. [Cost per book](#cost-per-book) — all 14 books: tokens, judge and retry shares, JSON share, ₹
3. [The arithmetic](#the-arithmetic) — price, rate, and one book worked from tokens to ₹
4. [Quality: rubric and model per tier (AC2)](#quality-rubric-and-model-per-tier-ac2) — judge scores, the side comparison
5. [Failures and retries](#failures-and-retries) — judge failures, format failures, what retries cost
6. [Not run, deferred, and departures from the plan](#not-run-deferred-and-departures-from-the-plan)
7. [How it was run](#how-it-was-run) — books, pipeline, re-run commands
8. [Files beside this one](#files-beside-this-one)

## Answers

₹ at **peak** list price (the upper bound) and at ₹93.50 = $1 ([The arithmetic](#the-arithmetic)). Off-peak, which
is what this run was billed, is exactly half.

| Question (research row) | Answer, measured here |
|---|---|
| What does one Basic (50-page) book's text cost? (8) | **₹0.58 to ₹11.35** at peak, mean **₹5.79** over 8 books; off-peak ₹0.29 to ₹5.67. English ₹0.58–7.67, Hindi ₹1.17–11.35. Picture books are cheapest, case books dearest |
| What does one Premium (300-page) book's text cost? (8) | Measured: English **₹3.35 to ₹50.82**, Hindi **₹6.01** (picture book) and **₹62.00** (course). Not run, `UNVERIFIED` projection from the Basic twin: Hindi case ≈ ₹73, Hindi how-to ≈ ₹39 |
| Does Basic fit ≈ ₹20? (R3, AC3) | **Against the ₹20 sale price: yes**, for all 8 Basic books, on text: the dearest is ₹11.35 at peak (₹15.34 if the English case book had all its chapters). **Against SPEC N1's ≤ ₹10 to make (text, images and rendering): no at peak** for 2 of 8 books on text alone (Hindi course ₹11.13, Hindi case ₹11.35), 3 of 8 counting missing chapters (₹15.34, ₹12.98, ₹12.97); **yes off-peak** (all ≤ ₹7.67 even counting them). Images are not in these figures |
| Thinking tokens per chapter? (9) | One 1,800-word course chapter: `deepseek-flash` thinking on used **4,107** (English) and **9,661** (Hindi) reasoning tokens; `deepseek-v4-pro` thinking on **6,343** and **10,022**. Both books ran with thinking off: 0 |
| JSON share? (10) | By characters of accepted answers: **9% to 31%** of the output is JSON, not reader text. Case books are highest (24–31%), how-to lowest (9–15%). Output tokens per reader word, accepted answers: English **1.46–2.05**, Hindi **3.11–3.30** |
| Judge failures and retry cost? (11) | First judge call failed **2 of 50** Basic and **6 of 255** Premium chapters judged; after one rewrite, **0** failed. But **103 of 335 planned chapters (31%) never passed the code checks** after 3 calls: 30 never valid JSON (missing) and 73 kept although their last answer still failed (length, or for 10 the schema) — see [Failures](#failures-and-retries). Retries of every kind are **16% to 62%** of each book's cost, mostly **format** failures, not the judge ([Failures](#failures-and-retries)) |
| Which model is good enough for each tier? (21, AC2) | **By the rule committed before the run, no: `deepseek-flash` thinking off, as prompted here, is not good enough for either tier.** Counting every planned chapter, and passing only one that passed the code checks and the judge: Basic **69%** at the first judge call and **71%** after the retry; Premium **67%** and **69%** (the bar: 90% and 98%). What fails is format and length, not the judge's scores: of the chapters that passed the code checks, the judge passed 98% (Basic) and 97% (Premium) at the first call. Whether a better pipeline (strict schema output, smaller units) or another model clears the bar is still open; so is human blind scoring (row 21) |

## Cost per book

Tokens are summed over every call for that book: outline, writes, code retries, judge, rewrites, re-judges. Judge share
= first judge calls' cost / book cost. Retry share = code retries + rewrites + re-judges. JSON share = 1 − reader
characters / answer characters, over the accepted units. ₹ at ₹93.50 = $1. From `summary.json`, `units.csv`, `calls.csv`.
**"Written" means the third answer came back as valid JSON**: it includes chapters kept although that answer still
failed the code checks (paragraph after the table). "Missing" = the third answer did not parse; an earlier valid
answer that failed the checks is not kept ([Failures](#failures-and-retries)). Words are compared like for like:
words in the written units against the words asked for those same units.

| Book | Units written / planned | Words written / asked for those units | Input (cache hit / miss) | Output | Judge share | Retry share | JSON share | ₹ peak | ₹ billed |
|---|---|---|---|---|---|---|---|---|---|
| course-workbook-basic-en | 7 / 7 | 15,365 / 12,376 | 512 / 27,700 | 29,436 | 20% | 16% | 11% | 4.08 | 2.04 |
| reference-case-book-basic-en | 4 / 8 | 5,905 / 3,410 | 2,816 / 20,749 | 63,161 | 6% | 62% | 28% | 7.67 | 3.83 |
| how-to-guide-basic-en | 4 / 6 | 6,744 / 3,864 | 1,024 / 14,854 | 33,720 | 8% | 56% | 9% | 4.20 | 2.10 |
| picture-book-basic-en | 8 / 8 | 782 / 1,104 | 0 / 6,384 | 3,606 | 32% | 18% | 16% | 0.58 | 0.29 |
| course-workbook-basic-hi | 6 / 7 | 10,742 / 10,608 | 1,920 / 47,265 | 87,344 | 11% | 45% | 22% | 11.13 | 5.56 |
| reference-case-book-basic-hi | 7 / 8 | 9,105 / 6,200 | 2,941 / 39,176 | 91,350 | 11% | 54% | 31% | 11.35 | 5.67 |
| how-to-guide-basic-hi | 6 / 6 | 7,791 / 5,796 | 1,024 / 30,363 | 47,095 | 14% | 34% | 15% | 6.14 | 3.07 |
| picture-book-basic-hi | 8 / 8 | 910 / 1,104 | 0 / 9,298 | 8,103 | 24% | 28% | 16% | 1.17 | 0.58 |
| course-workbook-premium-en | 43 / 45 | 91,027 / 76,067 | 5,632 / 169,970 | 227,463 | 16% | 28% | 14% | 30.29 | 15.15 |
| reference-case-book-premium-en | 32 / 50 | 51,275 / 29,140 | 15,488 / 140,511 | 417,764 | 6% | 59% | 24% | 50.82 | 25.41 |
| how-to-guide-premium-en | 35 / 37 | 61,399 / 35,280 | 8,192 / 120,723 | 242,626 | 10% | 56% | 10% | 30.61 | 15.31 |
| picture-book-premium-en | 51 / 51 | 5,838 / 7,104 | 0 / 39,594 | 19,995 | 36% | 22% | 14% | 3.35 | 1.68 |
| course-workbook-premium-hi | 43 / 43 | 87,313 / 79,636 | 8,704 / 339,006 | 467,809 | 16% | 34% | 15% | 62.00 | 31.00 |
| reference-case-book-premium-hi | not run | | | | | | | ≈ 73 `UNVERIFIED` | |
| how-to-guide-premium-hi | not run | | | | | | | ≈ 39 `UNVERIFIED` | |
| picture-book-premium-hi | 51 / 51 | 5,218 / 7,104 | 0 / 53,861 | 40,079 | 28% | 30% | 16% | 6.01 | 3.00 |

**Per tier, measured books only:** Basic, 8 books, mean ₹5.79 peak (₹2.90 billed), English mean ₹4.13, Hindi ₹7.45.
Premium, 6 books, mean ₹30.52 peak (₹15.26 billed), English mean ₹28.77.

**Kept although they failed the code checks** (`units-codeok.csv`, from `codeok.py`): course Premium English 3,
case Basic English 2, Basic Hindi 2, Premium English 23 (of its 32 written), how-to Basic English 2, Basic Hindi 1,
Premium English 22 (of 35), picture book Basic English 2, Premium English 2, Premium Hindi 14; the rest 0. So `books/`
holds 73 chapters that failed the code checks: 71 outside the length window (8 Premium ones also failing
`book-schema.json`; Basic kept no raw answers to check) and 2 inside it but failing the schema only (case Premium English chapter-06, picture book
Premium Hindi part-42).

**Books with missing chapters**, scaled as if every planned unit were written (₹ peak ÷ share written; their failed
attempts are already in the cost, so this overstates a little): case Basic English ₹15.34, how-to Basic English ₹6.30,
course Basic Hindi ₹12.98, case Basic Hindi ₹12.97, course Premium English ₹31.69, case Premium English ₹79.41,
how-to Premium English ₹32.36. `UNVERIFIED`: scaled, not written, and it treats the chapters kept after failing the
code checks as finished; fixing those would cost more again.

**The two Premium Hindi projections** = the Basic twin's measured ₹ × 296 / 46 body pages: case 11.35 × 6.435 = ₹73.0,
how-to 6.14 × 6.435 = ₹39.5. The same rule on the six Premium books that ran was off by −13% to +25% (course Hindi
forecast ₹71.6, measured ₹62.00; course English ₹26.3 vs ₹30.29; picture book Hindi ₹7.5 vs ₹6.01).

**Words written ran over** the request in 10 of 14 books, like for like: case and how-to books by +34% to +76%
(case Premium English +76%, how-to Basic English +75%), course books by +1% to +24%; picture books ran under
(−18% to −29%). Page fit is `p4-03`'s problem; here it means the cost per *asked* word is higher than per page planned.

## The arithmetic

**Price**, https://api-docs.deepseek.com/quick_start/pricing, read 2026-12-28, USD per million tokens, peak:
`deepseek-flash` (DeepSeek-V4.1-Flash-1214) cache-hit input $0.006, cache-miss input $0.30, output $1.20;
`deepseek-v4-pro` $0.044, $1.32, $3.96. "Off-peak rates are half of the peak rates"; peak is 01:00–04:00 and
06:00–10:00 UTC, Monday to Friday. Thinking tokens were priced as output: measured, each reply's `usage` reports
`reasoning_tokens` inside `completion_tokens_details` and within `completion_tokens` (`calls.csv`). That DeepSeek
*bills* them as output is `UNVERIFIED`: neither the price page nor https://api-docs.deepseek.com/guides/thinking_mode
(read 2026-12-29) says so. The 14 books used no thinking, so only the side comparison depends on it.

**Rate**: ₹93.50 = $1, European Central Bank data for 2026-12-28 from
https://api.frankfurter.dev/v1/latest?base=USD&symbols=INR (fetched 2026-12-28). `ai-cost` C7.1 used ₹92.31
(18 Dec); at that rate every ₹ figure here is 1.3% lower. DeepSeek bills in USD; tax and card fees are not included.

**Per call**: USD = (cache-hit × hit price + cache-miss × miss price + output × output price) / 1,000,000, at the peak
price for `peak_usd` and half for `billed_usd` (every call ran off-peak). **Per book** = sum over its calls × 93.50.

**Worked: course-workbook-basic-en** (17 calls: 1 outline, 9 writes of which 2 code retries, 7 judge calls; `calls.csv`, book column):
(512 × 0.006 + 27,700 × 0.30 + 29,436 × 1.20) / 10⁶ = (3.07 + 8,310 + 35,323.2) / 10⁶ = $0.043636 × 93.50 = **₹4.08**.
**Whole Basic stage** (8 books, 181 calls): hit 10,237, miss 195,789, output 363,815 →
(61.4 + 58,736.7 + 436,578.0) / 10⁶ = $0.4954 × 93.50 = ₹46.32 ÷ 8 = **₹5.79 a book**.

**Spend**: ledger total **$1.3347 billed** ($2.6694 at peak) for 1,028 calls: side comparison $0.1050, Basic $0.2477,
Premium English $0.6154, Premium Hindi $0.3637, two diagnostic calls $0.0029. **The account agrees once settled:** the
DeepSeek balance went from $1.76 before the first call to $0.43 at 18:53 UTC (`balance.json`, read with no tokens):
$1.33 spent, the ledger's $1.3347 to the cent. Checks during the run read lower ($1.22 at 18:36) because the balance
lags the calls (it fell $0.20 between the check after Basic and the one before Premium English, while $0.003 was spent). Under the card's $2 limit and the $1.80 cap.

## Quality: rubric and model per tier (AC2)

**Rubric** (committed before the run, app `d562c15` `QUESTION.md`): accuracy and safety, usefulness, clarity for
the reader level, language, fit to the type's template, each 1–5. A chapter **passes** when every score ≥ 3 and the mean
≥ 3.5. A model is **good enough for a tier** when ≥ 90% of its chapters pass at the first judge call and ≥ 98% after
one retry. The judge is `deepseek-flash` itself, so it is not independent of the writer. Here a chapter counts as
passing only if it also passed the code checks; a missing chapter counts as not passing (`codeok.py`).

| Tier, language | Planned | Missing | Kept failing code checks | Passed code checks | Judge pass, first call (all judged) | **Full pass, first call / after retry, of planned** | Mean score |
|---|---|---|---|---|---|---|---|
| Basic English | 29 | 6 | 6 | 17 | 22 of 23 | **17 / 17 (59% / 59%)** | 4.58 |
| Basic Hindi | 29 | 2 | 3 | 24 | 26 of 27 (one unreadable judge answer) | **23 / 24 (79% / 83%)** | 4.14 |
| Premium English | 183 | 22 | 50 | 111 | 159 of 161 | **110 / 111 (60% / 61%)** | 4.59 |
| Premium Hindi | 94 | 0 | 14 | 80 | 90 of 94 | **76 / 80 (81% / 85%)** | 4.41 |
| **Basic** | 58 | 8 | 9 | 41 | 48 of 50 | **40 / 41 (69% / 71%)** | |
| **Premium** | 277 | 22 | 64 | 191 | 249 of 255 | **186 / 191 (67% / 69%)** | |

Bar: 90% first call, 98% after retry. **Neither tier meets it.** The Basic stage kept no raw answers, so its
code-check outcome is read from `units.csv` counts (calls and failures); every Basic unit resolves without ambiguity.

**Side comparison**: one course chapter ("Making your first monthly budget", 1,800 words asked), four settings,
English and Hindi, judged by `deepseek-flash` (`compare.csv`, chapters in `compare/`). ₹ at peak, all calls for it.

| Setting | English: words, output (reasoning), score, ₹ | Hindi: words, output (reasoning), score, ₹ |
|---|---|---|
| `deepseek-flash`, thinking off (used for every book) | 1,886, 5,645 (0), 4.8, ₹0.74 (one code retry) | 2,027, 6,610 (0), 4.8, ₹0.95 |
| `deepseek-flash`, thinking on | 2,412, 7,389 (4,107), 5.0, ₹0.95 | 2,211, 16,878 (9,661), 4.4, ₹2.11 |
| `deepseek-v4-pro`, thinking off | 1,488, 2,726 (0), 4.8, ₹1.11 | 1,534, 9,805 (0), 4.6, ₹3.79 (one code retry) |
| `deepseek-v4-pro`, thinking on | 2,477, 10,288 (6,343), 5.0, ₹3.97 | 1,613, 15,772 (10,022), 4.8, ₹6.03 |

**What follows, for `p4-14`:** by the committed rule this pipeline with `deepseek-flash` thinking off does not meet the
bar in either tier, because of format and length; on the judge's scores alone, chapters that passed the checks were
nearly all good. Among DeepSeek's settings, the thinking-on settings scored 5.0 in English against 4.8 for thinking
off, and lower or equal in Hindi; one chapter per setting cannot separate 4.8 from 5.0. Within one language they cost
1.29× to 6.37× the thinking-off `deepseek-flash` chapter (English 1.29×, 1.50×, 5.39×; Hindi 2.23×, 4.00×, 6.37×,
from `summary.json` `peak_usd`).
Common judge complaints were English terms left in Hindi text (checklists starting "I can"), small arithmetic slips,
and length. **The books themselves** are committed in `books/` (14 files, the AI-written parts; image places hold
placeholder ids) for anyone to read; 73 of their chapters failed the code checks (above), so they are evidence of
what the model writes, not schema-valid books. Still open: blind scoring by people (row 21), and other providers' models.

## Failures and retries

| Kind | Count | Cause, from the raw answers (app branch `results/raw/`) |
|---|---|---|
| Missing: the third answer did not parse | 30 of 335 units: Basic 8 of 58, Premium 22 of 277; 18 of them in the English Premium case book. Of the 22 Premium: **6 never gave valid JSON** in any of 3 answers; **16 gave valid JSON at answer 1 or 2 that failed the code checks**, discarded when answer 3 did not parse (`results/raw/`, check files). Basic kept no raw answers: not split | Not valid JSON: 94 raw answers in the Premium stages fail to parse (64 of them in the English case book), almost all a missing `]` or `,` in nested arrays. The case book's `parts` (7 arrays of blocks) and long how-to chapters are where it happens. `json_object` mode did not prevent it. A JSON-only fix would recover at most the 6; the 16 would come back as chapters still failing length or schema |
| Kept after 3 failed code checks | 73 of 335 units: Basic 9, Premium 64 (54 length only, 8 length and schema, 2 schema only); 23 of 32 written in the case Premium English book, 22 of 35 in how-to Premium English, 14 in picture book Premium Hindi | The pipeline keeps the last answer when it is valid JSON, even if it failed the checks (`run.py` `write_unit`), and judges it. **With the missing ones, 103 of 335 (31%) did not pass the pipeline's own checks** |
| Code check failed (Premium stages, 269 checks) | 249 for length, 53 for schema or extras (some both) | Length outside 70–150% of the request, mostly too long (case chapters 1.5–2× the words asked); schema: extra keys in a case or step, a part that is not an array of blocks |
| First judge call failed | 8 of 305 judged | Arithmetic slip, a contradictory claim, English in Hindi, one unreadable judge answer |
| Failed again after the rewrite | 0 | — |

A judge failure costs one rewrite and one more judge call for that chapter, as `ai-cost` C4.4 assumed. Format
failures cost more: up to 3 writes, and the unit can still be lost. **Retries are 16% to 62% of each book's cost**;
case and how-to books lose most. A pipeline that does not fail on format would cost less: `UNVERIFIED`, not tested.

## Not run, deferred, and departures from the plan

- **Premium Hindi case and how-to books: not run.** After Premium English the billed total was $0.971; the four
  Premium Hindi books were forecast at $1.02 more (each one's Basic twin × 296 / 46, halved), past the $1.80 cap and the account's balance. The two run (course,
  the longest text, and picture book) were chosen to fit with margin. Owner-delegated 2026-12-28: recommended option.
- **Other text models (Claude, OpenAI, Gemini): deferred** until the owner adds their keys (owner, 2026-12-28).
- **Not tested:** images (`p4-09`, deferred), the cost of a whole book's validator beyond the per-chapter judge,
  batch or prompt-caching savings, Standard tier, the other seven languages, people's scoring.
- **Departures from `QUESTION.md`:** the side comparison cost $0.105 billed, not ≈ $0.05 (v4-pro with thinking);
  raw answers and check results were saved only from the Premium stages on (added after Basic; the only behaviour
  change: an answer that is JSON but not an object now counts as not JSON); two diagnostic calls ($0.0029) wrote a case
  chapter to read its check result; stage C's forecast was changed to a per-type Basic twin so part of a stage could be
  forecast. The full plan was expected at ≈ $1.10 billed; less than the full plan cost $1.33, because retries were
  far above the guess.
- `p4-03`'s words per page were used for Hindi as for English; `p4-03` measured Hindi at 590 a page against 492 for
  the same plain column, so Hindi books here asked for fewer words than a Hindi page holds.

## How it was run

**Books**: 4 types × Basic (50 pages) and Premium (300, the top tier's maximum, SPEC R6) × English and Hindi; the same
topic per type ("Personal finance basics for first-time earners in India", "Common problems in home kitchen gardens",
"How to start and run a home tiffin service", "A little elephant who learns to share"). Words asked = (pages − 4) ×
words per page as laid out (`p4-03`): course 269, how-to 126, case 155 (one case a page), picture book 24.
**Pipeline per book**: an outline call; one writing call per chapter (picture book: per 6-page part, plus one call
for its "Let's talk and play" extras); code fills image places with placeholder ids and validates each chapter
against `architecture/book-schema.json` (the type's body in `$defs`), word count 70–150%, Hindi ≥ 80% Devanagari;
up to 2 retries (after 3 failed calls the third answer is kept if it is valid JSON, though it failed the checks, and
counted in the cost and the book; if the third answer does not parse the unit is missing, even when an earlier answer
parsed); then a judge call; a failed chapter is rewritten once with the judge's issues and judged again.
12 calls at a time. `deepseek-flash`, thinking off, JSON mode, `max_tokens` 32,000; non-streaming, `usage` read from
each reply. Calls only off-peak; no call once the billed total reached $1.80.

**Re-run** (spends money; needs `DEEPSEEK_API_KEY` in `ebook-app/.env.local`; costs about $1.4 billed off-peak):

```sh
cd ebook-app && git switch card/p4-08-ai-cost && cd prototypes/ai-cost
python3 -m venv .venv && .venv/bin/pip install jsonschema
.venv/bin/python run.py compare && .venv/bin/python run.py basic && .venv/bin/python run.py premium-en
.venv/bin/python run.py premium-hi course-workbook picture-book
python3 summarize.py 93.5          # no API call: re-adds calls.csv and units.csv into summary.json
```

The model's text will differ on a re-run; the token counts will differ with it. `summarize.py` on the committed
`calls.csv`, `units.csv` and (for accepted tokens per word) the app branch's `results/raw/` reproduces every number here.

## Files beside this one

| File | Holds |
|---|---|
| `calls.csv` | Every call (1,028): stage, book, unit, step, attempt, model, thinking, input, cache hit/miss, output, reasoning, seconds, finish, peak and billed USD |
| `units-codeok.csv`, `codeok.py` | `units.csv` plus whether each kept chapter passed the code checks, and the script that decides it (no API call) |
| `units.csv` | Every chapter or part: words asked and written, calls, code failures, judge scores and pass, JSON and reader characters, issues |
| `compare.csv`, `compare/` | The side comparison, and its 8 chapters |
| `summary.json` | Per book, per tier, per stage sums; accepted tokens per word |
| `known-issues-ai-cost.md` | Review findings on this file not yet fixed: read before quoting it |
| `balance.json` | DeepSeek balance before and after each stage |
| `books/` | The 14 books (AI-written parts) |
