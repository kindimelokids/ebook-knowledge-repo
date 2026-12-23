---
id: p3-12-indian-language-samples.m3-p5-gap
title: "Hindi and Urdu samples: the page-5 gap as measured"
phase: 3
agent: ui-designer
reviewer: reviewer-design
status: done
modules: [projects/ebook-generator/design/book-themes/indian-languages]
depends_on: [p3-12-indian-language-samples.m2-actualtext-and-page-1]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-fad310b9
claimed_at: 2026-12-23T21:06:41+0530
branch: 
created: 2026-12-23
review_round: 1
review_lines: 1
---

# p3-12-indian-language-samples.m3-p5-gap — Hindi and Urdu samples: the page-5 gap as measured

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Round 1 of `p3-12-indian-language-samples.m2-actualtext-and-page-1` found a Medium: the p5 smallest line gap is recorded as 0.389 in, but two independent reviewers measured 0.333 in counting every ink mark (the kasra under پ on line 1 to the dots of ت on line 2). The figure that counts diacritics is the one the clearance rule needs.

## Acceptance criteria

- [x] AC1 — style-spec.md:79, tokens.md:57 and INDEX.md:63 give the p5 gap as 0.333 in, measured counting every ink mark including dots and diacritics, and name the method.
- [x] AC2 — Line counts exact.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/ui-designer.md` | role |
| `board/done/p3-12-indian-language-samples.m2-actualtext-and-page-1.md` | the finding |
| `projects/ebook-generator/design/book-themes/indian-languages/` | the module |

## Out of scope

- Anything else.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-design.md`'s checklist on 2026-12-23, 1 items fixed (the p5 figure).

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-design`
- Round 1: PASS (0 Critical, 0 High, 1 Low), reviewer-design, 2026-12-23, pinned e842cd5
  ```
  VERDICT: PASS
  | # | Severity | Where | Finding |
  |---|---|---|---|
  | 1 | Low | indian-languages/INDEX.md:63 | names the ink-mark rule but not the distance method (style-spec.md:79 and tokens.md:57 do) |
  ```
- Round 2: pending (only after a round-1 FAIL; a fresh reviewer)

## Handoff log

- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: filed from `p3-12-indian-language-samples.m2-actualtext-and-page-1` round 1.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: claimed.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: written by a ui-designer agent, for review. p5 gap recorded as 0.333 in (Euclidean, every ink mark counted; the kasra under پ to the dots of ت), re-measured with the reviewer's cc.swift at 600 dpi; counts unchanged.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 1). for review
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: PASS; the Low filed as `p3-12-indian-language-samples.m4-index-method`.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: released to done/. PASS (round 1)
