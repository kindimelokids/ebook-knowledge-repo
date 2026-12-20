---
id: p0f-28-split-closing-steps-disagree
title: Make every document describe the same steps for closing a split card
phase: 0
agent: spec-writer
status: done
modules: []
depends_on: []
repo: knowledge-repo
severity: Medium
source: review of p0f-19-universal-gate-vs-split round 1, 2026-12-19 (findings 1-4 and 6)
created: 2026-12-19
claimed_by: s-Prashants-MacBook-Pro-312bee73
claimed_at: 2026-12-20T09:41:21+0530
branch: card/p0f-28-split-closing-steps-disagree
review_round: 1
---

# p0f-28 — Make every document describe the same steps for closing a split card

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

`definition-of-done.md#the-three-closures` requires fix and `risk-` cards to be filled
in, and the Known-gaps entry made, **before** the parent reaches `done/`. The rest of
the factory describes it differently:

- `split.sh` prints `next: release.sh ... done` without mentioning the unfilled cards,
  and `--accept` prints the HANDOFF step after the release. A session following the
  printed steps closes the parent while its fix card still says `<finding, verbatim>`.
- `review-loop.md` says `split.sh` closes the card and appends to `HANDOFF.md`. It does
  neither, so an accepted High can go missing from Known gaps.
- `claim-protocol.md`'s split row requires only "its closure", where the PASS row
  requires the whole definition of done, so unfiled Medium/Low findings are easy to miss.
- `definition-of-done.md` says an incomplete card "stays in the column it is in", but a
  failed or abandoned card moves to `in-progress/` or `todo/`.

## Acceptance criteria

- [x] AC1 — Given a round-2 FAIL, when a session follows `split.sh`'s printed steps in
      order, then every fix or `risk-` card is filled in, and any Known-gaps entry
      made, before the parent is released.
- [x] AC2 — `review-loop.md` attributes to `split.sh` only what the script does.
- [x] AC3 — Both `review` to `done` rows in `claim-protocol.md` require the whole
      definition of done.
- [x] AC4 — The opening of `definition-of-done.md` agrees with every move in
      `claim-protocol.md`'s release table.
- [x] AC5 — `p0f-19`'s AC3 evidence no longer says `p0-00` records that its marker was
      hand-written; it records that only for the fix cards.

## Files to load

| Path | Why |
|---|---|
| `factory/scripts/split.sh` | the printed next steps |
| `factory/standards/review-loop.md` | §The split, §Depth guard |
| `factory/standards/claim-protocol.md` | the release table |
| `factory/standards/definition-of-done.md` | opening and §The three closures |

## Out of scope

- Whether a split code card merges its branch → `p0f-26`.
- How `release.sh` detects a marker → `p0f-27`.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-spec.md`'s checklist on 2026-12-20, 0 items fixed.

## Review

**What changed, per criterion**

| AC | Change | Checked by |
|---|---|---|
| 1 | `split.sh` prints the steps in order: fill in the cards, Known gaps, file the rest and commit, release | `tests/board-scripts.sh` "28 AC1" |
| 2 | Step 4 is "prints what is left for you"; the Known-gaps entry is yours | Read against `split.sh` |
| 3 | Both rows say "the whole of" it | Read |
| 4 | A card that is not done "goes where `claim-protocol.md` sends it" | Read against the release table |
| 5 | Corrected and dated | Read |

- Reviewer agent: `reviewer-spec`
- Round 1: 2026-12-20, independent `reviewer-spec` agent

```
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|---|---|---|---|
| 1 | Medium | README.md:27-29, 36-38 | Still says split.sh "closes this card with the scope that passed" and goes straight to cleanup | A session following README never releases the parent |
| 2 | Medium | split.sh:49, 97-111, 123 | "Fill in every <...>", but a `risk-` card's reproduction and cost are plain prose, and its severity is `accepted` | The parent closes while the risk card has no cost, reproduction or severity |
| 3 | Low | definition-of-done.md:14-16 | After the colon only two of the release table's moves are listed | A reader misses the external-dependency move |
| 4 | Low | split.sh:53-54 | The reminder about the rest of the gate is printed after the release command | The parent is released before its broken criteria are unticked |

Notes: both printed orders walked on paper and right; release.sh accepts both markers.
```

- Round 2: pending (must be a **fresh** reviewer)

Search for text that cites this change (asked for by finding 2 of `p0f-18`), run 2026-12-20: `grep -rn "split.sh"` over `CLAUDE.md`, `README.md`, `factory/` and the project and board documents; it finds `README.md:27-39`, which finding 1 covers.

Medium and Low findings are carried by `p0f-35-records-and-descriptions-leftovers` (findings 1 and 3) and `p0f-33-claim-release-split-leftovers` (findings 2 and 4).

## Handoff log

- 2026-12-19 s-Prashants-MacBook-Pro-312bee73: filed from the round-1 review of p0f-19.
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: claimed.
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: closed all 5 criteria. Next: independent review by `reviewer-spec`.
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: released to review/ (round 1). all criteria closed
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: released to done/. round 1 PASS
