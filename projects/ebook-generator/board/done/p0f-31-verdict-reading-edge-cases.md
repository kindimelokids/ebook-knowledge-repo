---
id: p0f-31-verdict-reading-edge-cases
title: Quoted verdicts never close a card, and pasted ones are understood
phase: 0
agent: implementer
status: done
modules: []
depends_on: []
repo: knowledge-repo
severity: Medium
source: review of p0f-27 round 1, 2026-12-20 (findings 1 to 3)
claimed_by: s-Prashants-MacBook-Pro-312bee73
claimed_at: 2026-12-20T10:30:13+0530
branch: 
created: 2026-12-20
review_round: 1
---

# p0f-31 — Quoted verdicts never close a card, and pasted ones are understood

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

The scripts read the verdict from the card text. Some ways of quoting a card still count as a verdict, and one honest way of pasting a verdict does not.

## Acceptance criteria

- [x] AC1 — A Review section quoted in a `~~~` fence, an indented fence or a fence of four backticks does not count.
- [x] AC2 — A verdict line quoted as evidence inside a pasted review does not count; the reviewer's own verdict does.
- [x] AC3 — A verdict block indented under its bullet is either accepted, or refused with a message that names the indentation.
- [x] AC4 — Every card now in `done/` still reads as closed. Each case above has a check that fails without the fix.

## Files to load

| Path | Why |
|---|---|
| `factory/scripts/lib.sh` | `card_verdicts` |
| `factory/scripts/release.sh` | the refusal |
| `factory/standards/review-loop.md` | §The verdict |
| `factory/scripts/tests/board-scripts.sh` | the suite to extend |

## Out of scope

- The wording of the verdict itself.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist on 2026-12-20, 0 items fixed.

## Review

**What changed, per criterion**

| AC | Change | Checked by |
|---|---|---|
| 1 | Fences are read as Markdown defines them: `` ` `` or `~`, three or more, indented or not, closed by one at least as long | `tests/board-scripts.sh` "31 AC1": the three cases |
| 2 | One verdict per round: the first after the `## Review` heading or a `- Round N:` line. A card that shows more verdicts than it had rounds is refused by `release.sh` and `split.sh`, because one of them is a quote | "31 AC2": quoted in a longer fence, unfenced, in an inner fence, and after an inner fence that ends the outer one |
| 3 | Accepted when indented. A bold verdict is refused, and the message names the line, the round and "nothing else on that line" | "31 AC3" |
| 4 | All cards in `done/` read as closed | "27 AC2", over every card; and each case above failed before the fix |

- Reviewer agent: `reviewer-code`
- Round 1: 2026-12-20, independent `reviewer-code` agent

```
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|---|---|---|---|
| 1 | Medium | lib.sh:245-251; release.sh:107-114 | A review with a fenced block inside, pasted in an ordinary three-backtick fence, hides every later round and marker, and the refusal does not mention fences | Round 2 FAIL pasted that way: `split.sh` writes SPLIT, then `release done` is refused and says to run `split.sh`; a second run files a second fix card and the parent still cannot close |
| 2 | Medium | lib.sh:247, 255-261 | A bare verdict line before the first round line counts as the round's verdict | Evidence that quotes a PASS, then "Round 1: pending": `release done` succeeds with no review (the old scripts did the same) |
```

- Round 2: pending (must be a **fresh** reviewer)

Both findings are carried by `p0f-36-fences-counts-and-severity`.

## Handoff log

- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: filed from the round 1 reviews of the factory cards.
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: claimed.
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: closed all 4 criteria. `review-loop.md#the-verdict` says how to paste. A second verdict without its `- Round 2:` line is not counted; the refusal says so. Next: independent review by `reviewer-code`.
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: released to review/ (round 1). all criteria closed
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: released to done/. round 1 PASS
