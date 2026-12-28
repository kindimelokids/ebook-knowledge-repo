# Known issues — ai-cost prototype

> Medium and Low review findings on `prototypes/ai-cost/README.md`, kept here instead of as cards
> (`factory/standards/review-loop.md` §Follow-up cards, rule of `p0f-55`). Read when `p4-11` (cost model) or `p4-14`
> (text-AI ADR) quotes these figures, and when the generation module is planned (Phase 5) or built (Phase 6). Each
> entry keeps its source and is copied unchanged from the verdict.

## INDEX
1. [p4-08-ai-cost.m1-gathered round 1, findings 1-4](#p4-08-ai-costm1-gathered-round-1-findings-1-4) — §Answers still says "30 never valid JSON"; two wrong example units; two comparison wording slips

## p4-08-ai-cost.m1-gathered round 1, findings 1-4

Source: `board/done/p4-08-ai-cost.m1-gathered.md` §Review, round 1 (2026-12-29, `reviewer-architecture`, high, PASS).

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | README.md:31 | AC6 only partly met: round-2 finding 1 named :31, and the diff did not touch it. The §Answers row still says "30 never valid JSON (missing)", while §Failures :160 now says that of the 22 missing Premium chapters only 6 never gave valid JSON and 16 gave valid JSON that failed the checks (confirmed from `results/raw/` check files). | A `p4-14` or `p4-11` author reading only §Answers ("read first") believes a JSON-syntax fix recovers 30 chapters; §Failures says at most 6 of the 22 Premium, the 16 returning still failing length or schema. |
| 2 | Low | README.md:71-73 (card Pre-flight AC7 row) | Counts are right (71 outside the length window, 2 schema only) but the two schema-only units are named wrongly. Case Premium English chapter-06 is 2,382/930 words (2.56×) and picture book Premium Hindi part-42 is 79/120 (0.66×); both fail length and schema in their last check file. The real schema-only units are case Premium English chapter-18 (1.15×) and how-to Premium English chapter-07 (1.34×). | Someone opening chapter-06 to study a failure inside the length window finds a chapter 2.5 times too long. |
| 3 | Low | README.md:147-148 | "thinking-on settings scored ... lower or equal in Hindi" holds only against flash thinking-off's 4.8. Within `deepseek-v4-pro`, thinking on raised Hindi from 4.6 to 4.8 (table :141-142, `compare.csv`). | A reader concludes thinking never helped in Hindi, where for v4-pro the table beside it shows it did. |
| 4 | Low | README.md:149 | Hindi v4-pro thinking-off ratio is 0.040573 / 0.010125 = 4.007, so 4.01×, not "4.00×". The other five ratios and the 1.29× to 6.37× range check out. | Rounding slip: a check against `summary.json` finds a mismatch. |
