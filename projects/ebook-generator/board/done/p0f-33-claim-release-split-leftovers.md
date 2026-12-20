---
id: p0f-33-claim-release-split-leftovers
title: Small leftovers in claim.sh, release.sh and split.sh
phase: 0
agent: implementer
status: done
modules: []
depends_on: []
repo: knowledge-repo
severity: Medium
source: reviews of p0f-04, p0f-06, p0f-14, p0f-15, p0f-25 and p0f-28 round 1, 2026-12-20
claimed_by: s-Prashants-MacBook-Pro-312bee73
claimed_at: 2026-12-20T10:30:31+0530
branch: 
created: 2026-12-20
review_round: 2
review_records: 1
---

# p0f-33 — Small leftovers in claim.sh, release.sh and split.sh

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Six places where a script does the wrong thing in a less common case, or prints a step that cannot be followed as printed.

## Acceptance criteria

- [ ] AC1 — A review round that ends with no verdict is given back on every move out of `review/`. → `p0f-33-claim-release-split-leftovers.f1-round-after-blocked` and `.f2-late-verdict-dead-end`
- [x] AC2 — A fix card starts with its parent's `modules`, and `modules` written as a block list is read or refused, never treated as empty. (two forms that are not block lists → `p0f-39`)
- [x] AC3 — When git keeps refusing a push with "cannot lock ref", the last message shows git's own words.
- [x] AC4 — The printed recovery command runs from any directory. `--claimed-as` with `--force-stale` is refused.
- [x] AC5 — `split.sh` marks every part of a `risk-` card that has to be filled in, keeps the severity, and prints the reminder about the gate before the release command. If git cannot put uncommitted edits back, the scripts stop before they move the card. Each behaviour of this card has a check.

## Files to load

| Path | Why |
|---|---|
| `factory/scripts/lib.sh` | `kr_push`, `kr_sync`, `fm_list` |
| `factory/scripts/release.sh` | rounds, recovery command |
| `factory/scripts/split.sh` | the cards it writes |
| `factory/templates/fix-card.md` | its `modules` line |
| `factory/scripts/tests/board-scripts.sh` | the suite to extend |

## Out of scope

- Reading verdicts → `p0f-31`.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist on 2026-12-20, 0 items fixed.

## Review

**What changed, per criterion**

| AC | Change | Checked by |
|---|---|---|
| 1 | Given back on every move out of `review/` | `tests/board-scripts.sh` "33 AC1" |
| 2 | `split.sh` copies the parent's modules to fix cards and `risk-` cards. Lists with one item per line are read; one that is not closed on its line is refused at claim time | "33 AC2" |
| 3 | Git's words are in the last message | "33 AC3", with a lock that is never removed |
| 4 | The command has the full path. The two flags exclude each other | `tests/session-identity.sh` "25" now runs the printed command from a directory that is no checkout; "33 AC4" |
| 5 | A `risk-` card has a slot for the finding, the reproduction, the severity, the cost and what would change the decision. The gate is a step before the release. When git cannot combine your edits with origin's, the script stops before the card moves and names the files | "33 AC5" |

- Reviewer agent: `reviewer-code`
- Round 1: 2026-12-20, independent `reviewer-code` agent

```
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|---|---|---|---|
| 1 | High | release.sh:129-133; lib.sh:250-251 | A graded round is given back, silently, when its FAIL is on the card but not in the counted form, or not pasted yet. The cap of two rounds does not hold; the scripts before this card refused these cases | Two FAILs under bold round lines: `release in-progress` sets the round to 1 and a third graded round starts. The same with both blocks below the two round lines, a fence inside round 1, or round 2 not pasted |
| 2 | High | lib.sh:182-199 | AC2 does not hold: a comment after the key empties a block list, a comment or blank line in the middle drops the rest, `[a, b]` on the next line reads as empty; also for `depends_on` | Two checkouts claim two cards on one module, both exit 0. A card is claimed while its dependency is open. No card uses a block list today |
| 3 | Medium | release.sh:129-133 | Same cause as 1: a FAIL pasted after the card went back makes the card impossible to close | "2 verdicts after 1 review round(s) ... probably a quote", and neither is |
| 4 | Medium | split.sh:183 | A fix card always gets `severity: High` (older than this card) | A Critical that survives round 2 is filed as High |
| 5 | Low | lib.sh:297-298 | Running a command again before settling the files gives a wrong reason | "rebase conflict on the board", while the conflict is in the author's file |
```

**Fixes after round 1**

| Finding | Reproduced? | Change | Verified by |
|---|---|---|---|
| 1, and 3 with it | Yes, all four shapes: with the new checks on the round 1 scripts, each card got a third round | "No verdict" no longer counts as "not graded". `release.sh` notes on the card how many verdicts it had on entering `review/` (`review_records`), so it knows whether this round has one. Back to `in-progress/` needs it: PASS or FAIL spends the round, BLOCKED gives it back, none is refused with what to write. To `todo/` or `blocked/` a round with none is given back, with a warning and a line in the log, unless the section holds text that looks like an unread verdict | "33 AC1": bold round lines, both blocks under the last line, a fence inside round 1, a FAIL not pasted yet, an old BLOCKED, an abandoned round 2 |
| 2 | Yes: both cards claimed, and a card claimed with its dependency open | One reader for all lists. Comments and blank lines are skipped; any form it does not know makes `claim.sh` and `split.sh` refuse the card and name the field | "33 AC2": three cards with comments, eight in other forms. Every card on the board is still read |

AC1, as it now works: the round is given back on every move out of `review/`, but the move to
`in-progress/` first wants `VERDICT: BLOCKED` on the card if nobody graded the round. Otherwise
"not graded" and "not pasted" look the same to the script, which is finding 1.

- Round 2: 2026-12-20, independent `reviewer-code` agent

```
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|---|---|---|---|
| 1 | High | lib.sh:281-285; release.sh:134-150 | "Was this round graded?" is decided only by whether the number of verdict records went up. After a BLOCKED, a FAIL recorded where the template and review-loop.md put it is not recognised. Introduced by this fix | Round 1 is BLOCKED, goes back, and to review again (still round 1). The FAIL replaces the block under the one "Round 1" line, or is pasted below it: `release in-progress` is refused, with advice that is already followed. `release todo` then gives the graded round back, and after the next verdict every exit is refused |
| 2 | High | release.sh:148; lib.sh:269-275 | Round 1 finding 3 still happens through `todo/`, and the new warning leads the author into it. The dead end was there before; the warning is new | Release an ungraded round 1 to `todo/`; paste the FAIL as the warning says; claim, review, paste the next PASS. `done`, the other columns and `split.sh` all refuse with "probably a quote"; longer fences change nothing |
| 3 | Medium | lib.sh:287-293; release.sh:138-150 | A FAIL recorded in another common form is given back on the way to `todo/` (older; now with a warning) | "Round 1: FAIL, <date>" with no block, "Round 1: VERDICT: FAIL", or VERDICT in bold: `release todo` sets the round from 1 to 0 |
| 4 | Medium | lib.sh:180-199 | Some lists are still read as empty (older) | `modules : [ui]`, or `[core]` on the next line at column 0: two checkouts claim one module |
| 5 | Low | lib.sh:230 | The modules of a card in flight that cannot be read are ignored (older) | A holder edited to an unclosed list: another checkout claims its module |
| 6 | Low | release.sh:130-151; review-loop.md | The documents name only `todo/` as giving back a round with no verdict; `blocked/` does too | Wording of this fix |

Notes: run at 49575bc: 256, 67 and 0 unexpected. AC3 to AC5 hold; AC2 holds for block lists. The four shapes of round 1 finding 1 are gone.
```

Findings 4 and 5 are carried by `p0f-36-fences-counts-and-severity`. Finding 3 has the cause of finding 1 and goes with its fix.

Round 2: findings 3 to 6 are carried by `p0f-39-other-forms-of-lists-and-verdicts`.

## Handoff log

- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: filed from the round 1 reviews of the factory cards.
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: claimed.
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: closed all 5 criteria. Next: independent review by `reviewer-code`.
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: released to review/ (round 1). all criteria closed
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: released to in-progress/. round 1 FAIL, fixing findings 1 and 2
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: fixed findings 1 and 2, and 3 with them. Next: round 2, a fresh `reviewer-code`.
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: released to review/ (round 2). findings 1, 2 and 3 fixed

## Review — round 2 outcome: SPLIT

VERDICT: FAIL (round 2). The surviving finding(s) were moved to their own
cards with fresh review loops. This card's remaining scope passed and is
closed — it is **not** parked.

| Surviving finding | Fix card |
|---|---|
| round-after-blocked | `p0f-33-claim-release-split-leftovers.f1-round-after-blocked` |
| late-verdict-dead-end | `p0f-33-claim-release-split-leftovers.f2-late-verdict-dead-end` |

See standards/review-loop.md#the-split.
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: round 2 FAIL; split into 2 fix card(s). Remaining scope closed, not parked.
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: released to done/. round 2 split into 2 fix card(s)
