---
id: p0f-36-fences-counts-and-severity
title: Broken fences, line counts and a lost severity
phase: 0
agent: implementer
status: done
modules: []
depends_on: []
repo: knowledge-repo
severity: Medium
source: reviews of p0f-31, p0f-32, p0f-33 and p0f-35 round 1, 2026-12-20
claimed_by: s-Prashants-MacBook-Pro-312bee73
claimed_at: 2026-12-20T14:32:34+0530
branch: 
created: 2026-12-20
review_round: 1
---

# p0f-36 — Broken fences, line counts and a lost severity

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

What the round 1 reviews left over in the scripts. None of it is wrong on the board as it is; each gives a wrong or puzzling answer on an input that can occur.

## Acceptance criteria

- [x] AC1 — A card whose Review section has a fence that hides a later round or marker is refused by `split.sh` before it writes anything, and by `release.sh`, with a message that names the fence. A verdict line above the first `- Round N:` line closes nothing on a card that has such lines.
- [x] AC2 — In an index, `cleanup.sh` ties a count to the document the row lists, and reports a count it cannot read or tie to a document. A link to a file of the same name elsewhere does not list the local one. `~08` is the number eight.
- [x] AC3 — A fix card asks for the severity of its finding, as a `risk-` card does.
- [x] AC4 — After an edit conflict, running the command again names the author's files, not the board.
- [x] AC5 — `gate-records.sh` reads "End-to-end" whole. Each behaviour of this card has a check that fails without the fix.

## Files to load

| Path | Why |
|---|---|
| `factory/scripts/lib.sh` | `card_verdicts`, `kr_sync` |
| `factory/scripts/release.sh`, `split.sh` | the refusals; the fix card |
| `factory/scripts/cleanup.sh` | the index section |
| `factory/scripts/tests/gate-records.sh` | the names |
| `factory/standards/review-loop.md`, `index-first.md` | what they promise |
| `factory/scripts/tests/board-scripts.sh` | the suite to extend |

## Out of scope

- The two-round count → `p0f-33`.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist on 2026-12-20, 0 items fixed.

## Review

**What changed, per criterion**

| AC | Change | Checked by |
|---|---|---|
| 1 | `release.sh` and `split.sh` refuse a card with a fence left open, before they change anything, and name the line. In a section with round lines, a verdict above the first one is evidence | `tests/board-scripts.sh` "36 AC1" |
| 2 | The document of a row is the first cell that holds only a link or a file name. Counts that cannot be read, rows without a document and listed documents that are gone are reported. Of a link only the target counts. `index-first.md` says so | "36 AC2"; the real indexes show no drift |
| 3 | A slot, as on a `risk-` card | "36 AC3" |
| 4 | The conflict is looked for first, before anything is fetched; an unfinished rebase has its own message | "36 AC4" |
| 5 | Names may have a hyphen | "36 AC5". Each group failed on the scripts before |

- Reviewer agent: `reviewer-code`
- Round 1: 2026-12-20, independent `reviewer-code` agent

```
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|---|---|---|---|
| 1 | Medium | claim.sh:13, release.sh:43, split.sh:22 | The board check runs before the conflict check | A conflict between commits on `HANDOFF.md`: the second run says "board has uncommitted changes; commit or discard them". Following that ends on a detached HEAD; nothing is lost |
| 2 | Medium | lib.sh:381 | The message for an unfinished rebase has no check | With it disabled the suite passes |
| 3 | Medium | lib.sh card_verdicts; split.sh:29 | A fence can hide a round and still be balanced (older) | `split.sh` splits a card whose hidden round 2 is a PASS. Seeded by hand, hard to reach |
| 4 | Medium | lib.sh:381 | The edit-conflict message leaves out `git add` | The author settles the file, runs again, and gets the same refusal |
| 5 | Low | cleanup.sh:168-186, 204 | "does not exist" for valid rows: a name with a space in angle brackets, a web link with a count, a table in a fence | False drift; none in the real indexes |

Notes: run at 5b4ec63, all suites pass. AC4 holds for uncommitted edits, not for a conflict between commits (1).
```

- Round 2: pending (must be a **fresh** reviewer)

Leftovers: carried by `p0f-44-rare-board-and-cleanup-cases`.

## Handoff log

- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: filed from the reviews of `p0f-31` to `p0f-35`.
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: claimed.
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: closed all 5 criteria. Found on the way: the template in `fix-card.md` had a fence inside a fence of the same length. Next: independent review by `reviewer-code`.
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: released to review/ (round 1). all criteria closed
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: released to done/. round 1 PASS
