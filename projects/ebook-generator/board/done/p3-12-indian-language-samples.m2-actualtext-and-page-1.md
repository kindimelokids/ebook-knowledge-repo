---
id: p3-12-indian-language-samples.m2-actualtext-and-page-1
title: "Hindi and Urdu samples: the text-extraction limit stated truly, page 1's side"
phase: 3
agent: ui-designer
reviewer: reviewer-design
status: done
modules: [projects/ebook-generator/design/book-themes/indian-languages]
depends_on: [p3-12-indian-language-samples.m1-round-1-mediums]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-fad310b9
claimed_at: 2026-12-23T20:58:02+0530
branch: 
created: 2026-12-23
review_round: 1
review_lines: 1
---

# p3-12-indian-language-samples.m2-actualtext-and-page-1 — Hindi and Urdu samples: the text-extraction limit stated truly, page 1's side

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Round 1 of `p3-12-indian-language-samples.m1-round-1-mediums` passed with two Medium and one Low findings, quoted verbatim on `board/done/p3-12-indian-language-samples.m1-round-1-mediums.md`: the known limit on extractable text ignores the /ActualText spans Chrome writes (PDFKit drops them); page 1 is still called right-hand under right-to-left binding; the p5 gap is recorded as 0.389 in where it measures 0.332 in.

## Acceptance criteria

- [x] AC1 — INDEX.md's known limit says what was measured and with which extractor, names the /ActualText spans, and does not say the renderer cannot produce correct text unless an ActualText-aware extractor (if one is installable without downloads, else say none was available) shows it.
- [x] AC2 — Page 1's side under right-to-left binding agrees with its geometry in style-spec.md, tokens.md, INDEX.md and build.py's comments.
- [ ] AC3 — The p5 gap is recorded as measured.
- [x] AC4 — Line counts exact.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/ui-designer.md` | role |
| `board/done/p3-12-indian-language-samples.m1-round-1-mediums.md` | the findings |
| `projects/ebook-generator/design/book-themes/indian-languages/` | the module |

## Out of scope

- Anything else.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-design.md`'s checklist on 2026-12-23, 0 items fixed (none).

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-design`
- Round 1: PASS (0 Critical, 0 High, 1 Medium), reviewer-design, 2026-12-23, pinned d8492fa
  ```
  VERDICT: PASS
  | # | Severity | Where | Finding |
  |---|---|---|---|
  | 1 | Medium | style-spec.md:79; tokens.md:57; INDEX.md:63 | the p5 gap is still recorded as 0.389 in; counting every ink mark (8-connected, thresholds 0.6-0.98) it is 0.333 in, from the kasra under پ on line 1 (y 6.395-6.455 in) to the dots of ت on line 2 (y 6.785-6.850 in); AC3 ticked but not met |
  (a) known limit now states only what was measured (ActualText counts confirmed); (b) page 1 left-hand in all four places. PDFs byte-identical to the round that passed; line counts exact.
  ```
- Round 2: pending (only after a round-1 FAIL; a fresh reviewer)

## Handoff log

- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: filed from `p3-12-indian-language-samples.m1-round-1-mediums` round 1.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: claimed.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: written by a ui-designer agent, for review. Known limit rewritten: measured with PDFKit only, which ignores /ActualText; spans present (1006 Hindi, 504 Urdu) with the right clusters; no ActualText-aware extractor on this Mac (nothing downloaded); renderer not shown at fault (UNVERIFIED); font change not tried. Page 1 called left-hand everywhere. p5 gap: the author re-measured 0.389 in at 600 and 1200 dpi and could not reproduce 0.332 in; both recorded with the method.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 1). for review
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: PASS; AC3 unticked (the p5 figure), filed as `p3-12-indian-language-samples.m3-p5-gap`.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: released to done/. PASS (round 1)
