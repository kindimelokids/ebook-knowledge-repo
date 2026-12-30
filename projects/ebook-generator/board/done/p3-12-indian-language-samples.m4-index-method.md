---
id: p3-12-indian-language-samples.m4-index-method
title: "Hindi and Urdu samples: INDEX names the gap method"
phase: 3
agent: ui-designer
reviewer: reviewer-design
status: done
modules: [projects/ebook-generator/design/book-themes/indian-languages/INDEX.md]
depends_on: [p3-12-indian-language-samples.m3-p5-gap]
milestone: D
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-b97dc851
claimed_at: 2026-12-30T15:15:58+0530
branch: 
created: 2026-12-23
review_round: 1
review_lines: 1
---

# p3-12-indian-language-samples.m4-index-method — Hindi and Urdu samples: INDEX names the gap method

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Round 1 of `p3-12-indian-language-samples.m3-p5-gap` found a Low: INDEX.md:63 names the ink-mark rule but not the distance method (connected components, Euclidean) that style-spec.md and tokens.md name.

## Acceptance criteria

- [x] AC1 — INDEX.md:63 names the same method as style-spec.md:79 and tokens.md:57.
- [x] AC2 — Line counts exact.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/ui-designer.md` | role |
| `board/done/p3-12-indian-language-samples.m3-p5-gap.md` | the finding |
| `projects/ebook-generator/design/book-themes/indian-languages/INDEX.md` | the output |

## Out of scope

- Anything else.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-design.md`'s checklist on 2026-12-30, 0 items fixed (one edit, the card's own).

| AC | Evidence | Met? |
|---|---|---|
| AC1 | `indian-languages/INDEX.md:63` now reads "connected-component method, closest Euclidean distance", the method named at `style-spec.md:79` (connected-component method) and `tokens.md:57` (closest Euclidean distance); the page 5 figure 0.333 in and the every-ink-mark rule are unchanged | Yes |
| AC2 | `wc -l INDEX.md` 119 before and after; `git diff --stat` 1 insertion, 1 deletion; style-spec.md 111 and tokens.md 93 untouched | Yes |

Rendered-artifact items do not apply: the card edits one table row of an index, no PDF changed.

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-design`
- Round 1: PASS (0 Critical, 0 High, 0 Medium, 0 Low), reviewer-design, 2026-12-30
````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| - | - | - | No Critical, High, Medium or Low findings. | - |

Notes:
- AC1 met. INDEX.md:63 now says "connected-component method, closest Euclidean distance". style-spec.md:79 says "connected-component method". tokens.md:57 says "closest Euclidean distance". The page figures (0.333, 0.184, 0.038, 0.303 in) and the every-ink-mark rule are unchanged, and all three files agree.
- AC2 met. Commit 3bef364c changes one line of INDEX.md (1 insertion, 1 deletion). INDEX.md has 119 lines before and after, style-spec.md has 111 and tokens.md has 93, and neither of those two was touched.
- The card produced a themed-document edit and no screens or PDFs. I did not check screen states or rendered output, so those items do not apply.
- I checked only the diff and the three files. I did not re-render or re-measure the gaps, which is out of scope for this card.
````
- Closure: Passed (round 1, `VERDICT: PASS`)
- Round 2: pending (only after a round-1 FAIL; a fresh reviewer)

## Handoff log

- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: filed from `p3-12-indian-language-samples.m3-p5-gap` round 1.
- 2026-12-30 s-Prashants-MacBook-Pro-b97dc851: claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-b97dc851: released to review/ (round 1). 
- 2026-12-30 s-Prashants-MacBook-Pro-b97dc851: released to done/. round 1 PASS, no findings
