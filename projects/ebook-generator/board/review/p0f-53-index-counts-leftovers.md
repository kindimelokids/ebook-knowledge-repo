---
id: p0f-53-index-counts-leftovers
title: cleanup.sh line counts, the leftovers of p0f-52
phase: 0
agent: implementer
status: review
modules: [factory/scripts/cleanup.sh, factory/scripts/tests/board-scripts.sh]
depends_on: []
milestone: side
repo: knowledge-repo
severity: Medium
source: p0f-52 round-1 PASS (1 Medium, 4 Low), 2026-12-23
created: 2026-12-23
review_round: 1
review_lines: 1
claimed_by: s-Prashants-MacBook-Pro-0e0fb9a0
claimed_at: 2026-12-31T01:37:21+0530
branch: 
---

# p0f-53-index-counts-leftovers — cleanup.sh line counts, the leftovers of p0f-52

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

`p0f-52` passed with one Medium and four Lows (quoted on its done card, Round 1). Rule 6 makes each a card. Nothing on the board trips them today.

## Acceptance criteria

- [x] AC1 — A link with a title (`[a](a.md "title")`, `[a](<a b.md> "t")`) is the row's document, as before p0f-52; a test shows it.
- [x] AC2 — The text-file extensions are written once and used by both the link and the bare-name rule.
- [x] AC3 — The two weak 52 checks are either removed or made to fail on the pre-p0f-52 code.
- [x] AC4 — The earlier-cell rule is either kept and stated in the `line_counts` comment, or a `.md` link wins as before; a test shows which.
- [x] AC5 — The `line_counts` comment is wrapped; the whole suite passes.

## Files to load

| File | Why |
|---|---|
| `factory/scripts/cleanup.sh` §6 (`line_counts`) | the code |
| `factory/scripts/tests/board-scripts.sh` (tests 52) | the tests |
| `projects/ebook-generator/board/done/p0f-52-index-counts-for-html.md` | the findings |

## Out of scope

- Any other drift rule.

## Pre-flight

- AC1: `target()` strips a link title; tests "53 AC1" (3 checks, 2 fail on the old code). AC2: one `ext` awk variable for both rules. AC3: the two weak 52 checks removed (the row checks stay). AC4: earlier-cell rule kept, stated in the `line_counts` comment; test "53 AC4". AC5: comment wrapped; board-scripts.sh 944 ok, 0 FAIL; merge-card.sh 270 ok, 0 FAIL; dry-run.sh exit 0.
- [x] Checked against `factory/agents/reviewer-code.md`'s checklist on 2026-12-31, 0 items fixed.

## Review

- Round 1: pending

## Handoff log

- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: filed from `p0f-52-index-counts-for-html`'s round-1 PASS.
- 2026-12-31 s-Prashants-MacBook-Pro-0e0fb9a0: claimed.
- 2026-12-31 s-Prashants-MacBook-Pro-0e0fb9a0: released to review/ (round 1). implemented; board-scripts 944 ok
