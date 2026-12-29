---
id: p0f-56-fold-release.m1-gathered
title: "release.sh --folded: gather the five Medium/Low findings of round 1"
phase: 0
agent: implementer
reviewer: reviewer-code
status: todo
modules: [factory/scripts/release.sh, factory/scripts/tests/board-scripts.sh, factory/standards/claim-protocol.md]
depends_on: [p0f-56-fold-release]
milestone: side
repo: knowledge-repo
claimed_by:
claimed_at:
branch:
created: 2026-12-29
---

# p0f-56-fold-release.m1-gathered — release.sh --folded: gather the five Medium/Low findings of round 1

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Gathered per speed-up (b). Source: `p0f-56-fold-release` round 1 (FAIL, High 1 fixed on that card), findings 2-6,
verbatim from the reviewer. Run after the fold has been run on the 155 `p2-` cards if finding 3 or 4 would change what
that run accepts; otherwise any time after `p0f-56-fold-release` is done.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 2 | Medium | git show 759ba5e --stat | The diff edits `README.md`, `factory/INDEX.md` and `factory/standards/definition-of-done.md`, none of which are in the card's `modules`. The handoff log discloses this, and AC1 itself requires the definition-of-done.md edit. | No failure scenario identified: no card in `in-progress/` or `review/` declares these files. It is still a deviation from the declared-module rule. |
| 3 | Medium | factory/scripts/release.sh:66-68 | The "holds the id" check passes if the id appears anywhere in the list. It does not check for an entry, and it ignores the card's severity. claim-protocol.md and definition-of-done.md, however, limit the fold to "a document card's Medium/Low follow-up" whose list "holds each id". | `known-issues-f01.md` names `p2-15` in its "How to use" section and in each entry's AC2. If `p2-15` (an owner-answer card, not a folded follow-up) were in `todo/`, `--folded specs/features/known-issues-f01.md -m '...known-issues-f01.md' p2-15` would close it. Today `p2-15` is in done/. I checked every current todo card against every list: no non-p2 card matches, and each of the 155 p2 cards matches exactly one list. So nothing fails today. |
| 4 | Medium | factory/scripts/release.sh:46,53 | The list is only checked to exist in the working tree. `require_clean_board` covers the board, not `specs/`, so an untracked or uncommitted `known-issues-*.md` passes. | A session that writes a new list and folds before committing it pushes `done/` cards that point to a file origin does not have. If that session dies, the list is gone, though each card's own text survives in done/. All 13 lists needed for AC5 are already committed, so the planned run is not affected. |
| 5 | Low | factory/scripts/tests/board-scripts.sh (56 block) | Three refusals have no test: a duplicate id, a list outside the checkout, and the `claimed_by` check at release.sh:64. The test "56 AC2 a claimed card" is actually refused by the column check, because `claim.sh` had already moved fold-claimed to `in-progress/`. | Deleting release.sh:58 (the duplicate check) or release.sh:64 (the claimed check) leaves board-scripts green. |
| 6 | Low | factory/scripts/release.sh:78-82 | The temp file `$dst.tmp.$$` is written into `done/` but is not in `MOVE_PATHS`, so `kr_undo_move` does not remove it. | A Ctrl-C between the `awk` and the `mv` during a 155-card run leaves an untracked file on the board. `require_clean_board` then refuses every board script until someone deletes it by hand. |

## Round 2 findings

Verbatim from `p0f-56-fold-release` round 2 (PASS). Not fixed.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | factory/scripts/release.sh:95-98 (factory/scripts/tests/board-scripts.sh, "56 R1" block) | Two branches the fix added have no test: the retry limit (`lost`, exit 2 after FACTORY_CLAIM_ATTEMPTS rejected pushes) and a push refused for a reason other than origin moving (take back, then `die`). Both work today: I checked them by hand in a sandbox (scenarios 1, 1b and 2 below). | Deleting line 97 makes a fold on a busy board retry forever, and board-scripts stays green. Deleting line 95 makes a refusing hook or a permission error retry 4 times and then report "LOST ... the board is busy", and no test notices. |
| 2 | Low | factory/scripts/release.sh:19-23; factory/standards/claim-protocol.md:96 | The fold can now exit 2 and reads FACTORY_CLAIM_ATTEMPTS. Neither the script header nor the protocol row says so. Both still say "one commit and one push". README.md:66 describes the setting as claim retries only. | The coordinator running AC5 on 155 cards gets exit 2. The protocol's exit-2 guidance (claim-protocol.md:69-74, AGENTS.md rule 2) is about losing a claimed card ("pick another card"), not about retrying the fold later. |

## Acceptance criteria

- [ ] AC1 — Finding 2 (Medium): either `README.md`, `factory/INDEX.md` and `definition-of-done.md` are declared in the
  `modules` of the card that next edits them, or the deviation is recorded as accepted on `p0f-56-fold-release`.
- [ ] AC2 — Finding 3 (Medium): `--folded` accepts a card only when the list holds it as an entry (not in prose), or
  the protocol states that presence anywhere is enough; a test covers the choice.
- [ ] AC3 — Finding 4 (Medium): `--folded` refuses a list that is untracked or has uncommitted changes, or the protocol
  says why it need not; a test covers the choice.
- [ ] AC4 — Finding 5 (Low): tests cover a duplicate id, a list outside the checkout, and the `claimed_by` check on a
  card in `todo/` (a card the column check would let through); each fails when its check is deleted.
- [ ] AC5 — Finding 6 (Low): the temporary file is written outside `done/`, or is in `MOVE_PATHS`; an interrupt leaves
  the board clean.
- [ ] AC6 — `board-scripts.sh` and `any-tool.sh` pass.
- [ ] AC7 — Round 2 finding 1 (Medium): tests cover the retry limit (exit 2, nothing moved) and a push refused for another reason (exit 1, nothing moved); each fails when its branch is deleted.
- [ ] AC8 — Round 2 finding 2 (Low): the `release.sh` header and the `claim-protocol.md` fold row state the exit 2 and FACTORY_CLAIM_ATTEMPTS; README.md says the setting covers the fold too.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `factory/scripts/release.sh` | the `--folded` block |
| `factory/scripts/tests/board-scripts.sh` | the "56" checks |
| `factory/standards/claim-protocol.md` | §Releasing a card |

## Out of scope

- The High 1 push-race fix, which is on `p0f-56-fold-release`.
- Running the fold on the real `p2-` cards.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-code`
- Round 1: pending

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-f577650c: filed from `p0f-56-fold-release` round 1 findings 2-6.
- 2026-12-29 s-Prashants-MacBook-Pro-f577650c: round 2 findings 1-2 appended under "Round 2 findings"; AC7 and AC8 carry them.
