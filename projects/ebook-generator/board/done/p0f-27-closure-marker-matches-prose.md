---
id: p0f-27-closure-marker-matches-prose
title: Stop release.sh accepting a closure marker that is only mentioned in prose
phase: 0
agent: implementer
status: done
modules: []
depends_on: []
repo: knowledge-repo
severity: Medium
source: found while working p0f-19-universal-gate-vs-split, 2026-12-19
created: 2026-12-19
claimed_by: s-Prashants-MacBook-Pro-312bee73
claimed_at: 2026-12-20T09:41:12+0530
branch: card/p0f-27-closure-marker-matches-prose
review_round: 1
---

# p0f-27-closure-marker-matches-prose — Stop release.sh accepting a closure marker that is only mentioned in prose

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

`release.sh` looks for the closure markers anywhere in the card. A card that merely
mentions one can be released to `done/` with no review at all. On 2026-12-19,
`p0f-11` and `p0f-19` both matched before any reviewer had seen them.

## Acceptance criteria

- [x] AC1 — Given an unreviewed card in `review/` whose Goal mentions a marker, when
      it is released to `done/`, then it is refused.
- [x] AC2 — Given a real pasted verdict block, or a marker written by `split.sh`, then
      the release is accepted. Every card already in `done/` still matches.
- [x] AC3 — Both have a check that fails without the fix.

## Files to load

| Path | Why |
|---|---|
| `factory/scripts/release.sh` | the marker check before `done/` |
| `factory/scripts/split.sh` | how the markers are written |
| `factory/standards/definition-of-done.md` | §The three closures |

## Out of scope

- How the card template records a verdict → `p0f-11`.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist on 2026-12-20, 0 items fixed.

## Review

**What changed, per criterion**

| AC | Change | Checked by |
|---|---|---|
| 1 | Only a line of its own in a `## Review` section counts, and the last one decides | `tests/board-scripts.sh` "27 AC1": in the Goal, and in a quoted Review section |
| 2 | — | "27 AC2": a pasted block, both markers of `split.sh`, and every card now in `done/` |
| 3 | The checks of AC1 fail on the old scripts | Finished suite run on both versions |

- Reviewer agent: `reviewer-code`
- Round 1: 2026-12-20, independent `reviewer-code` agent

```
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|---|---|---|---|
| 1 | Medium | lib.sh:214 | Only a line starting with three backticks is a fence | A Goal quoting a Review section in a `~~~`, indented or four-backtick fence closes an unreviewed card (3 cases reproduced) |
| 2 | Medium | lib.sh:218 | In the Review section, a PASS line quoted as evidence counts, and the last one wins | A pasted FAIL that quotes a card with a PASS line closes the failed card; split.sh then refuses |
| 3 | Medium | lib.sh:218; release.sh:102-105 | A verdict block indented under its bullet is not seen, and the refusal does not say why | The author is told to put it on a line of its own, where it already is |

Notes: eight single reverts each made the matching check fail.
```

- Round 2: pending (must be a **fresh** reviewer)

Medium and Low findings are carried by `p0f-31-verdict-reading-edge-cases`.

## Handoff log

- 2026-12-19 s-Prashants-MacBook-Pro-312bee73: filed while working p0f-19.
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: claimed.
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: closed all 3 criteria. `split.sh` reads the verdict the same way. A PASS followed by a FAIL no longer closes a card. Next: independent review by `reviewer-code`.
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: released to review/ (round 1). all criteria closed
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: released to done/. round 1 PASS
