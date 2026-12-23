---
id: p3-12-indian-language-samples.m2-actualtext-and-page-1
title: "Hindi and Urdu samples: the text-extraction limit stated truly, page 1's side"
phase: 3
agent: ui-designer
reviewer: reviewer-design
status: in-progress
modules: [projects/ebook-generator/design/book-themes/indian-languages]
depends_on: [p3-12-indian-language-samples.m1-round-1-mediums]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-fad310b9
claimed_at: 2026-12-23T20:58:02+0530
branch: 
created: 2026-12-23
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

- [ ] AC1 — INDEX.md's known limit says what was measured and with which extractor, names the /ActualText spans, and does not say the renderer cannot produce correct text unless an ActualText-aware extractor (if one is installable without downloads, else say none was available) shows it.
- [ ] AC2 — Page 1's side under right-to-left binding agrees with its geometry in style-spec.md, tokens.md, INDEX.md and build.py's comments.
- [ ] AC3 — The p5 gap is recorded as measured.
- [ ] AC4 — Line counts exact.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/ui-designer.md` | role |
| `board/done/p3-12-indian-language-samples.m1-round-1-mediums.md` | the findings |
| `projects/ebook-generator/design/book-themes/indian-languages/` | the module |

## Out of scope

- Anything else.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-design.md`'s checklist on <date>, <n> items fixed.

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-design`
- Round 1: pending
- Round 2: pending (only after a round-1 FAIL; a fresh reviewer)

## Handoff log

- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: filed from `p3-12-indian-language-samples.m1-round-1-mediums` round 1.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: claimed.
