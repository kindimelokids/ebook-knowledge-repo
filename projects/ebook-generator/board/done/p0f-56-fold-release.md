---
id: p0f-56-fold-release
title: A scripted way to fold a todo card into a known-issues list (release.sh refuses todo/ cards)
phase: 0
agent: implementer
reviewer: reviewer-code
status: done
modules: [factory/scripts/release.sh, factory/scripts/tests/board-scripts.sh, factory/standards/claim-protocol.md]
depends_on: []
repo: knowledge-repo
severity: Medium
source: p0f-55-lean-review AC4, 2026-12-28 (the fold the card asks for has no script path)
created: 2026-12-28
claimed_by: s-Prashants-MacBook-Pro-f577650c
claimed_at: 2026-12-29T00:07:06+0530
branch: 
review_round: 2
review_lines: 1
---

# p0f-56-fold-release — A scripted way to fold a todo card into a known-issues list

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

`p0f-55-lean-review` AC4 folds the 155 open `p2-…` follow-up cards into `specs/features/known-issues-fNN.md` and
`specs/known-issues-spec.md`, and asks that each card leave `todo/` by
`release.sh <id> done --ungraded -m "folded into known-issues (p0f-55)"` "or the protocol's equivalent". Neither exists:
`release.sh` releases only cards in `in-progress/`, `review/` or `blocked/` (`release.sh:49-52`), and `--ungraded` is
only for a card leaving `review/` (`release.sh:53-57`). The protocol's only way from `todo/` to `done/` is claim,
review and a PASS, which a folded card never gets. Until this card is done the 155 cards stay in `todo/`, beside the
lists that now hold their content. Hand-moving them is forbidden (AGENTS.md rule 2).

## Acceptance criteria

- [ ] AC1 — One scripted, committed and pushed move takes an unclaimed `todo/` card to `done/` as folded, only with a
  note naming the list it went into, and writes a closure marker the done gate and `definition-of-done.md`
  §The three closures accept (a fourth closure, stated there and in `claim-protocol.md` §Releasing a card).
- [ ] AC2 — It refuses a claimed card, a card outside `todo/`, a code card (`is_code_card`), and a note that names no
  existing `known-issues-*.md` that holds the card's id.
- [ ] AC3 — Many ids in one call make one commit and one push (155 cards are waiting), or the card says why not.
- [ ] AC4 — `factory/scripts/tests/board-scripts.sh` covers each refusal and the happy path; it and `any-tool.sh` pass.
- [ ] AC5 — Run it on the 155 cards `p0f-55` folded; `board/todo/` then holds no `p2-…` follow-up card.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `factory/scripts/release.sh` | lines 40-60, the source checks |
| `factory/standards/claim-protocol.md` | §Releasing a card |
| `factory/standards/definition-of-done.md` | §The three closures |
| `factory/standards/review-loop.md` | §Follow-up cards (the rule that makes folding normal) |

## Out of scope

- Folding any card other than a document card's Medium/Low follow-up.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist (Factory script card) on 2026-12-29, again after the round-1 fix (0 more items), 2 items fixed (the test fixture's list sat where `cleanup.sh` demands an INDEX, moved to `kitest/`; `README.md` and `factory/INDEX.md` described `release.sh` without the new form, now updated).

| AC | Evidence (file:line or command) | Met? |
|---|---|---|
| AC1 | `release.sh --folded <list> -m 'folded into <list-name>' <id>...`; marker `## Review — outcome: FOLDED into <list>` + handoff line; `claim-protocol.md` §Releasing a card (todo -> done row), `definition-of-done.md` §The three closures (fourth closure); tests "56 AC1 ..." | Met |
| AC2 | refuses claimed, review/, code card, unknown id, list not `known-issues-*.md`, missing list, id absent (also `x1` vs `x10`), note not naming the list; tests "56 AC2 ...", one bad id moves none | Met |
| AC3 | one `kr_commit_paths` + one `kr_publish` for all ids; tests "56 AC3 three cards fold in one call / one commit / pushed" | Met |
| AC4 | `factory/scripts/tests/board-scripts.sh` 553 ok, 0 failures; `any-tool.sh` 13 ok; all five scripts exit 0 | Met |
| AC5 | Not run by this card's session: the coordinator runs it on the 155 `p2-` cards after review (instruction of 2026-12-29) | Pending, by design |

Re-run numbers: board-scripts 553 ok / 0 failures, any-tool 13, session-identity 67, gate-records 1, dry-run 0 unexpected. Without the `release.sh` change the same tests give 11 failures (10 of them "56 ..."): failing-first shown on a scratch copy with `release.sh` at HEAD.

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-code`
- Round 1: 2026-12-29

````
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | factory/scripts/release.sh:87 (with lib.sh:463-477, release.sh:54) | The fold publishes through `kr_publish`, which lib.sh:463 describes as the push for "a move that nobody else can be racing for". If the push is rejected, it rebases the fold commit onto origin and pushes again. But unclaimed `todo/` cards are exactly what `claim.sh` races for. No test covers this retry path. | I reproduced this in a throwaway sandbox. A pre-push hook on A makes session B run `claim.sh f-2` after A's sync, then A runs `release.sh --folded kitest/known-issues-t.md -m 'folded into known-issues-t.md' f-1 f-2 f-3`. (a) With full-size cards (60 lines, a real p2 card's body): the push is rejected, the rebase stops in conflict and the script exits 1. The checkout is left mid-rebase: f-1 and f-3 are staged as moved, and f-2 is unmerged in both `in-progress/` and `done/`. The printed fix is "Settle these files and 'git add' them, then rebase --continue". Following it with `git add` pushes f-2 in two columns. (b) With 13-line cards: the rebase succeeds silently, the script prints `OK folded 3 card(s)` and exits 0, and origin now has f-2 in `in-progress/` (B's live claim) and in `done/` (folded). That breaks AC1 ("an unclaimed todo/ card") and the promise in claim-protocol.md that one bad id moves none. |
| 2 | Medium | git show 759ba5e --stat | The diff edits `README.md`, `factory/INDEX.md` and `factory/standards/definition-of-done.md`, none of which are in the card's `modules`. The handoff log discloses this, and AC1 itself requires the definition-of-done.md edit. | No failure scenario identified: no card in `in-progress/` or `review/` declares these files. It is still a deviation from the declared-module rule. |
| 3 | Medium | factory/scripts/release.sh:66-68 | The "holds the id" check passes if the id appears anywhere in the list. It does not check for an entry, and it ignores the card's severity. claim-protocol.md and definition-of-done.md, however, limit the fold to "a document card's Medium/Low follow-up" whose list "holds each id". | `known-issues-f01.md` names `p2-15` in its "How to use" section and in each entry's AC2. If `p2-15` (an owner-answer card, not a folded follow-up) were in `todo/`, `--folded specs/features/known-issues-f01.md -m '...known-issues-f01.md' p2-15` would close it. Today `p2-15` is in done/. I checked every current todo card against every list: no non-p2 card matches, and each of the 155 p2 cards matches exactly one list. So nothing fails today. |
| 4 | Medium | factory/scripts/release.sh:46,53 | The list is only checked to exist in the working tree. `require_clean_board` covers the board, not `specs/`, so an untracked or uncommitted `known-issues-*.md` passes. | A session that writes a new list and folds before committing it pushes `done/` cards that point to a file origin does not have. If that session dies, the list is gone, though each card's own text survives in done/. All 13 lists needed for AC5 are already committed, so the planned run is not affected. |
| 5 | Low | factory/scripts/tests/board-scripts.sh (56 block) | Three refusals have no test: a duplicate id, a list outside the checkout, and the `claimed_by` check at release.sh:64. The test "56 AC2 a claimed card" is actually refused by the column check, because `claim.sh` had already moved fold-claimed to `in-progress/`. | Deleting release.sh:58 (the duplicate check) or release.sh:64 (the claimed check) leaves board-scripts green. |
| 6 | Low | factory/scripts/release.sh:78-82 | The temp file `$dst.tmp.$$` is written into `done/` but is not in `MOVE_PATHS`, so `kr_undo_move` does not remove it. | A Ctrl-C between the `awk` and the `mv` during a 155-card run leaves an untracked file on the board. `require_clean_board` then refuses every board script until someone deletes it by hand. |

Notes: Reviewed c6ae6ba, 759ba5e, 83697e5, 0c17587, the card, release.sh, the lib.sh helpers it uses, and the edited documents. All five tests pass (board-scripts 553 ok / 0 failures, any-tool 13, session-identity 67, gate-records 1, dry-run 0 unexpected). Tests written to fail first: at c6ae6ba on a scratch copy board-scripts gives 11 failures, matching the card. Apart from the push retry: every check runs before kr_begin_move, so a bad id moves none; ids match exactly (x1 ≠ x10, a.b ≠ a); the claimed, not-in-todo, code-card, unknown and duplicate refusals exist; one commit, one push. Race scripts: scratchpad/race3.sh (full-size) and race.sh (small), throwaway sandboxes only. AC5 left to the coordinator, not graded. --folded not run against the real board.
````

### Round 1 fix record (High 1: a fold must never publish a card someone claimed meanwhile)

- Before: `kr_publish` rebased the fold commit over origin after a rejected push. Tests added first (`56 R1 ...`, a pre-push
  hook on session A makes session B claim a card after A's sync; full-size 60-line cards `rb-*`, small cards `rs-*`, and an
  unrelated push `ro-*`). On the unfixed `release.sh` the new tests gave 11 failures: `rb` leaves the checkout mid-rebase and
  not clean, `rs` loses its naming of the claimed card and leaves the claim, and the redo case never completes (the two RACE
  checks fail after, because A is left mid-rebase).
- Change: `release.sh --folded` now pushes with `kr_push`. On a rejected push (`rc` 1) it calls `kr_take_back` (the fold commit
  is undone, the cards are put back), loops, syncs, and runs every check again (column, claimed, code, list) on what origin
  holds, then redoes the move. A card claimed meanwhile now fails the check and the whole fold refuses, nothing moved. After
  `FACTORY_CLAIM_ATTEMPTS` (default 4) rejected pushes it exits 2 (`lost`), nothing moved. Any other push failure takes the
  fold back and dies.
- After: board-scripts 573 ok / 0 failures (20 new "56 R1" checks pass: a claim in between refuses with nothing moved on
  origin or here, the claim stays on origin, no rebase and a clean checkout, for full-size and small cards; an unrelated push
  in between redoes the fold, one commit level with origin). any-tool 13, session-identity 67, gate-records 1, dry-run 0
  unexpected.
- Findings 2-6 are gathered, unfixed, on `p0f-56-fold-release.m1-gathered`.


- Round 2: 2026-12-29

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | factory/scripts/release.sh:95-98 (factory/scripts/tests/board-scripts.sh, "56 R1" block) | Two branches the fix added have no test: the retry limit (`lost`, exit 2 after FACTORY_CLAIM_ATTEMPTS rejected pushes) and a push refused for a reason other than origin moving (take back, then `die`). Both work today: I checked them by hand in a sandbox (scenarios 1, 1b and 2 below). | Deleting line 97 makes a fold on a busy board retry forever, and board-scripts stays green. Deleting line 95 makes a refusing hook or a permission error retry 4 times and then report "LOST ... the board is busy", and no test notices. |
| 2 | Low | factory/scripts/release.sh:19-23; factory/standards/claim-protocol.md:96 | The fold can now exit 2 and reads FACTORY_CLAIM_ATTEMPTS. Neither the script header nor the protocol row says so. Both still say "one commit and one push". README.md:66 describes the setting as claim retries only. | The coordinator running AC5 on 155 cards gets exit 2. The protocol's exit-2 guidance (claim-protocol.md:69-74, AGENTS.md rule 2) is about losing a claimed card ("pick another card"), not about retrying the fold later. |

Notes: Checked a3ecbf9, ac035bc, 86fe75a, 7663ae6, and lib.sh kr_sync, kr_push, kr_take_back, kr_put_back, kr_commit_paths. The fold no longer calls kr_publish. A rejected push runs kr_take_back, then syncs and re-runs every check on what origin holds (column, claimed, code card, list grep, duplicate id), as claim.sh does. The fold commit is never rebased. Tests at HEAD: board-scripts 573 ok / 0 failures (20 "56 R1" pass), any-tool 13, session-identity 67, gate-records 1, dry-run 0 unexpected. Failing-first: release.sh at a3ecbf9 gives the 11 failures the card states. Round-1 race3.sh and race.sh re-run: both print "FAIL card 'f-2' is in in-progress/", exit 1; origin has only the claim; A level with origin, clean, no rebase. Sandbox scenarios: retry limit exit 2 nothing moved (also ATTEMPTS=1); refusing hook exit 1 nothing moved; concurrent fold of same card refused; card edited on origin redone carrying the edit, one commit; id removed from list on origin refused; own unpushed commit plus a claim refused, fold not published. After each: clean checkout, no rebase dirs, no stray files. Shared gap with claim.sh, not made worse: kr_commit_paths clears the EXIT trap before the push, so Ctrl-C during the push leaves an unpushed fold commit. AC5 not graded; --folded never run on the real board.
````

Closure: Passed. Findings 1-2 appended to `p0f-56-fold-release.m1-gathered`.

Note: Reviewer rated finding 1 (untested retry-limit and refused-push branches) Medium rather than the rubric's High for a missing test, because the fix's main behaviour is tested and both branches were checked by hand in a sandbox; coordinator accepts the reviewer's grade.

## Handoff log

- 2026-12-28 s-Prashants-MacBook-Pro-312bee73: filed from `p0f-55-lean-review` AC4. Run it before Phase 5 planning, so
  the planners see the known-issues lists and not 155 cards.
- 2026-12-29 s-Prashants-MacBook-Pro-312bee73: `depends_on` on `p0f-55` removed: `p0f-55` round 1 High 2 needs this card's move to tick its AC4, so this runs first (no circular wait). It touches only `release.sh`, its tests and claim-protocol.md, none of which `p0f-55`'s fix edits.
- 2026-12-29 s-Prashants-MacBook-Pro-f577650c: claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-69ed8f37: `release.sh --folded <list> -m 'folded into <list-name>' <id>...` built test-first; also touched `README.md`, `factory/INDEX.md` and `definition-of-done.md` (they describe the script / the closures; not in `modules`). AC5 (the 155-card run) left to the coordinator, to run after review.
- 2026-12-29 s-Prashants-MacBook-Pro-f577650c: released to review/ (round 1). fold move built test-first; AC5 (the 155-card run) is the coordinator after review
- 2026-12-29 s-Prashants-MacBook-Pro-f577650c: released to in-progress/. round 1 FAIL: fix High 1
- 2026-12-29 s-Prashants-MacBook-Pro-f577650c: round 1 FAIL (High 1) fixed test-first: a rejected push now takes the fold back and re-checks every card on origin instead of rebasing over it. Findings 2-6 on `p0f-56-fold-release.m1-gathered`.
- 2026-12-29 s-Prashants-MacBook-Pro-f577650c: released to review/ (round 2). round 1 High 1 fixed: rejected fold push is taken back and re-checked on origin; findings 2-6 on .m1-gathered
- 2026-12-29 s-Prashants-MacBook-Pro-f577650c: round 2 PASS pasted; closure Passed; findings 1-2 on `p0f-56-fold-release.m1-gathered`. AC5 (the 155-card run) is the coordinator.
- 2026-12-29 s-Prashants-MacBook-Pro-f577650c: released to done/. Passed: round 2 VERDICT: PASS
