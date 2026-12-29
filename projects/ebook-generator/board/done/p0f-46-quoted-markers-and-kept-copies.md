---
id: p0f-46-quoted-markers-and-kept-copies
title: Quoted markers, hooks and kept copies in the board scripts
phase: 0
agent: implementer
status: done
modules: [factory/scripts/lib.sh, factory/scripts/split.sh, factory/scripts/release.sh, factory/scripts/worktree.sh, factory/scripts/cleanup.sh, factory/scripts/tests/board-scripts.sh, factory/standards/claim-protocol.md]
depends_on: [p0f-61-claim-respects-open-chains, p0f-62-chain-guard-script-gaps]
repo: knowledge-repo
severity: Medium
source: review of p0f-44 round 1, 2026-12-20 (five Medium, four Low)
claimed_by: s-Prashants-MacBook-Pro-b497c1a2
claimed_at: 2026-12-29T13:01:22+0530
branch: 
created: 2026-12-20
review_round: 2
review_lines: 1
---

# p0f-46 — Quoted markers, hooks and kept copies in the board scripts

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

What the review of `p0f-44` left over; its table on that card has the numbers used here. **No card waits for this one.** Until it is done: paste every review in a fence (finding 1), and do not add a git hook that changes files in this repo (finding 2).

## Acceptance criteria

- [ ] AC1 — (round 2: the user-commit half is carried by `p0f-46-quoted-markers-and-kept-copies.f1-newest-match-drops-user-commit`) Findings 1 and 2, both made worse by `p0f-44`: a quoted SPLIT or ACCEPTED heading closes no card and stops no split, while a card that was really split stays split. No commit of the user is undone when a hook changes files.
- [x] AC2 — Findings 3 and 5: an edit made during a move is kept whether or not it was staged. If the copy cannot be made, the file is not replaced, and the message says so.
- [x] AC3 — Finding 4: after two commits on top of ours, the printed command gives up the move and keeps both commits.
- [x] AC4 — Findings 6 to 8: a conflict from a merge gets its own message. `worktree.sh remove` refuses a worktree with a merge autostash. A `FACTORY_WT_ROOT` through a symlink gives the same results as the real path.
- [x] AC5 — Finding 9: no copy is made of what the script wrote itself; `cleanup.sh` lists the kept copies, and `claim-protocol.md` says what they are.
- [x] AC6 — Each behaviour has a check that fails without its fix. If a fix makes the move code in `lib.sh` longer again, look first for a simpler way to move a card, such as a temporary worktree.

## Files to load

| Path | Why |
|---|---|
| `factory/scripts/lib.sh` | `card_closure`, `kr_put_back`, `kr_commit_paths`, `kr_take_back`, `require_no_conflict` |
| `factory/scripts/split.sh`, `release.sh`, `worktree.sh`, `cleanup.sh` | the callers |
| `factory/standards/claim-protocol.md`, `review-loop.md` | what they promise |
| `factory/scripts/tests/board-scripts.sh` | the suite to extend |
| the card `p0f-44` | the findings |

## Out of scope

- The merge policy for split code cards → `p0f-26`.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist (factory script card) on 2026-12-29, 0 items fixed; again after round 1 on 2026-12-29, 1 item fixed (High 1) and 1 check added (Medium 2).

## Review

**What changed, per criterion** (tests: `factory/scripts/tests/board-scripts.sh`, section "p0f-46"; failing first in `b6ef4224`, fix in `830aa955`)

| AC | Change | Checked by |
|---|---|---|
| AC1 | `card_verdicts` reads a SPLIT or ACCEPTED heading only below `## Handoff log`, where `split.sh` writes it (`handoff_log_heading` makes sure the heading exists first). `kr_commit_paths` finds its own commit (`kr_move_commit`) by its message (which holds the script's) and its paths, not by its whole tree, so a hook that changes files no longer makes the script take a user's commit for its own. Round 1 High 1: paths alone also match a user's commit that took the staged move along, so the message is needed too; such a race now refuses with "committed, not pushed", never prints a give-up command aimed at a user's commit, and loses no file | "46 AC1": quoted SPLIT closes no card and stops no split, quoted ACCEPTED likewise, a real split stays split with a FAIL below it, a pre-commit hook that stages a file while a user commit lands first; a user's `git commit` with no pathspec that sweeps up the staged move (`8d888775`, failing before `83cac374`) |
| AC2 | `kr_own` notes every state the script writes (`fm_set`, `handoff_append`, `insert_after`, new cards, the marker blocks, the paths at `kr_begin_move` and `kr_commit_paths`). `kr_put_back` keeps a copy of any disk or staged content outside that set, and does not replace a path whose copy failed (`kr_keep`) | "46 AC2": an edit staged by a pre-push hook is kept; with a `cp` that fails the file stays and the message says "could not be copied"; an edit that is only staged (disk saved over with older text) is kept (round 1 Medium 2: fails with the staged-blob branch disabled) |
| AC3 | `kr_move_commit` walks down from HEAD to the lowest commit of the newest run that holds the move, so `KR_MOVE_COMMIT` is ours with any number of commits on top | "46 AC3": two commits from a post-commit hook; the printed command works; card back, both commits kept |
| AC4 | `require_no_conflict` has its own message for `MERGE_HEAD`; `worktree.sh remove` refuses `MERGE_AUTOSTASH`; `WT_ROOT` is resolved with `pwd -P` as far as it exists | "46 AC4": conflict from `git merge` (claim and release, no mention of a stash); remove refused, edit comes back after `merge --abort`; `FACTORY_WT_ROOT` through a link: live, not stray, uncommitted file found |
| AC5 | Copies only for what the script did not write; `cleanup.sh` has a "kept copies of edits" section (lists, never deletes); `claim-protocol.md` §Kept copies | "46 AC5": add fails, undone, no `factory-kept.*`; cleanup lists a copy and `--apply` keeps it; the document names `factory-kept` |
| AC6 | Each check above was run on the unfixed scripts first: 22 of the new checks failed (`b6ef4224`), 0 after the fix. A temporary worktree for the move was considered and not taken: it would rewrite `claim.sh`, which no module of this card names. The move code grew by about 60 lines. Round 1: the sweep check (3 checks failed on `8d888775`) and the staged-only check were added | read the commits |

Beyond the card: a card whose Handoff log heading is missing gets one before the marker, so the marker is read; a SPLIT or ACCEPTED marker written by an older `split.sh` below no log heading would no longer count (none exists on the board).

- Reviewer agent: `reviewer-code`
- Round 1: 2026-12-29, independent `reviewer-code` agent

````
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High, regression | lib.sh:620-623, 647; claim.sh:72 | `kr_move_commit` can treat a user's commit as the script's own. It does this when the user's commit swept up the move that the script had already staged in the real index. Then the user's commit and the script's commit both match the move tree. The walk keeps the lowest match (the user's commit), and `U^ == base` takes the "theirs stands on ours" path. | Reproduced in the sandbox. A shim fires at the script's own-index `commit` and runs a user's `git add userwork.txt && git commit -m user` with no pathspec, which commits the whole index. Result: `claim pa` exits 0 with "claimed pa", and the pushed `claim(pa): s1` commit deletes `userwork.txt` (`userwork.txt \| 1 -`). The file is gone from HEAD and from origin; it survives only in history. This is finding 2's failure without any hook. On 388edc6 the same race refuses ("git refused the commit ... pathspec ... did not match") and pushes nothing. The AC1 check (board-scripts.sh:1047-1050) only uses `commit -- userwork-46.txt`, so it does not see this. Also, `KR_MOVE_COMMIT` becomes the user's commit, so a failed push would print a "give the move up" command aimed at that commit (not run). |
| 2 | Medium | lib.sh:564-567; board-scripts.sh:1060-1064 | The new staged-blob branch of `kr_put_back` has no check that fails without it. Mutant m5 replaced it with `if false && ...`, and all seven "46 AC2" checks stayed ok. The hook in the test stages the same text that is on disk, so the disk copy alone keeps it. | The case where an edit is staged but no longer on disk (staged, then an editor saves an older buffer over the file) has no check. If that branch broke, the staged edit would be lost and the suite would stay green. So AC6 ("each behaviour has a check that fails without its fix") is not met for this branch. |
| 3 | Low | board-scripts.sh:1113 | "46 AC4 ... its uncommitted file is found" passes on b6ef4224 and with the `pwd -P` resolution removed (mutant m8). It does not reproduce the missed-file half of finding 8. | If the uncommitted-file half of finding 8 came back, no check would fail. Only "not stray as well" guards the symlink fix. |
| 4 | Low | lib.sh:299 | The marker gate is any `## Handoff log` line above the marker, not where the log really starts. | If an unfenced review quotes a `## Handoff log` line and then `## Review — round 2 outcome: SPLIT`, `card_closure` still gives SPLIT (checked with a scratch card). This needs an unfenced paste, which review-loop.md already forbids. |

Notes: Release commit 694d4c9 in a throwaway worktree, every tests/*.sh under /bin/bash: all pass (board-scripts 619 ok, 0 failures; chain, session-identity 0 failures; dry-run 0 unexpected; gate-records 572 agree; known-issues-rule ok; any-tool ok). b6ef4224: 22 "46 ..." checks fail, AC1-AC5. Mutants m1, m2, m3, m4, m6, m7, m8 caught; m5 survived (finding 2). Marker walk: old and new lib.sh give identical card_verdicts/card_closure on all 567 real cards, including all 42 with SPLIT or ACCEPTED markers; every marker sits below the card's only ## Handoff log. chain.sh output identical before and after; chain functions byte-identical and none calls card_verdicts. Kept copies live in the git dir, unique names, listed never deleted by cleanup.sh --apply. worktree.sh refusal cannot strand cleanup (cleanup.sh:73 `|| warn`). Not verified: stale MERGE_AUTOSTASH without MERGE_HEAD; Linux or other git; a real two-session race.
````
- Round 2: 2026-12-29, fresh `reviewer-code` agent

````
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High, regression (introduced by the round 1 fix `83cac374`) | lib.sh:619-623, 644-650 | `kr_move_commit` returns the **newest** commit whose message contains the script's message and whose move paths match. A user's commit made **on top of** the script's commit, with a message that quotes the script's message, matches both tests. Because it is newer, it is chosen before the script's own commit. Its parent is the script's commit, not `base`, so `kr_commit_paths` treats it as its own stale commit and runs `update-ref HEAD "$head^"`, which drops the user's commit from HEAD. The next loop then has nothing to commit and dies. Round 1's code (the lowest commit of the newest run) and the pre-card code (388edc6, whole tree plus "theirs stands on ours") both keep that commit. | **Deterministic case, no race:** a post-commit hook that records notes with `git commit -qm "notes for: $(git log -1 --format=%s)" -- notes.txt`. On ecded54, `claim s4` exits 1 with a misleading "git refused the commit ... pathspec '.../todo/s4.md' did not match any files". HEAD is `claim(s4)` on `seed`, and the hook's commit has gone from HEAD (it survives only in the reflog). `notes.txt` is missing from HEAD and origin and is only staged (`A notes.txt`). The printed advice "To keep it: push" would publish the claim without the notes commit. Every claim, release and split fails the same way while that hook is installed. On 694d4c9 and on 388edc6 the same run exits 0 with "claimed s4", and both commits are pushed. **Race cases:** a user's `git commit --fixup=HEAD` or `git commit -C HEAD`, with no pathspec, made just after the script's own-index commit. Same result: the user's commit is dropped from HEAD and `u1.txt` is left only staged. Control: the same race with `-m user` is safe (exit 0, both commits pushed). This breaks AC1 ("No commit of the user is undone when a hook changes files") and the brief's rule that a user's file must never be lost from HEAD. |

Notes: Release ecded54, every factory/scripts/tests/*.sh under /bin/bash 3.2 exit 0 (board-scripts 627 ok 0 failures; chain 0; session-identity 0; dry-run 0 unexpected; gate-records 575 agree; known-issues-rule ok; any-tool ok). Round 1 High 1 original case closed (sweeping commit before the script's refuses and keeps the file, even with a look-alike message); amend passes; plain commit on top safe; no give-up command aimed at a user's commit. Medium 2 closed (mutant caught). Marker walk over all 570 real cards identical with 388edc6 and ecded54 lib.sh (41 SPLIT, 1 ACCEPTED); all 17 chain_* functions and the split-code-chains section byte-identical; chain.sh unchanged. Not checked: Linux, other git versions, a real two-session race. Lows 3 and 4 not re-raised.
````

## Handoff log

- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: filed from round 1 of `p0f-44`.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: coordinator edit 2026-12-29 (p5-11 round 1, High 4): modules were `[]`; now `factory/scripts/lib.sh`, `factory/scripts/split.sh`, `factory/scripts/release.sh`, `factory/scripts/worktree.sh`, `factory/scripts/cleanup.sh`, `factory/scripts/tests/board-scripts.sh`, `factory/standards/claim-protocol.md`, because its ACs change lib.sh and its callers split.sh, release.sh, worktree.sh, cleanup.sh, extend board-scripts.sh (AC6) and edit claim-protocol.md (AC5); `depends_on` gains `p0f-61-claim-respects-open-chains` (they share a module). No criterion changed.
- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: `depends_on` gains `p0f-62-chain-guard-script-gaps` (both hold `factory/scripts/lib.sh`; coordinator's ordering, the smaller card first).
- 2026-12-29 s-Prashants-MacBook-Pro-b497c1a2: claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-b497c1a2: tests first (`b6ef4224`, 22 checks failing), then the fix (`830aa955`), both rebased on origin 388edc63. Every `factory/scripts/tests/*.sh` run under /bin/bash (bash 3.2): board-scripts.sh 0 failures, chain.sh 0, session-identity.sh 0, any-tool.sh ok (re-run after the rebase), dry-run.sh 0 unexpected, gate-records.sh and known-issues-rule.sh no FAIL line. Files: `lib.sh`, `split.sh`, `release.sh` (one `kr_own` line), `worktree.sh`, `cleanup.sh`, `tests/board-scripts.sh`, `claim-protocol.md`; nothing else. The chain helpers in `lib.sh` were not touched. Released to review/.
- 2026-12-29 s-Prashants-MacBook-Pro-b497c1a2: released to review/ (round 1). 
- 2026-12-29 s-Prashants-MacBook-Pro-b497c1a2: released to in-progress/. 
- 2026-12-29 s-Prashants-MacBook-Pro-b497c1a2: round 1 FAIL (verdict pasted above), released to in-progress/. High 1 fixed test-first: failing check `8d888775`, fix `83cac374` (final ids, after the last rebase on origin 04cabb90): `kr_move_commit` now needs the script's message as well as its paths, so a user's whole-index commit that took the staged move along is never taken for the script's own; the script refuses instead ("committed, not pushed") and no give-up command points at a user's commit. Medium 2: staged-only check added; it fails with the staged-blob branch of `kr_put_back` switched off. Every `factory/scripts/tests/*.sh` under /bin/bash (3.2): board-scripts, chain, session-identity 0 failures; dry-run 0 unexpected; any-tool, gate-records, known-issues-rule exit 0. Low 3 (the symlink check does not reproduce the missed-file half of finding 8) and Low 4 (the marker gate is any `## Handoff log` line above it) are not fixed here: they go to `p0f-46-quoted-markers-and-kept-copies.m1-gathered`, which the coordinator seeds at closure. Released to review/ for round 2.
- 2026-12-29 s-Prashants-MacBook-Pro-b497c1a2: released to review/ (round 2). 

## Review — round 2 outcome: SPLIT

VERDICT: FAIL (round 2). The surviving finding(s) were moved to their own
cards with fresh review loops. This card's remaining scope passed and is
closed — it is **not** parked.

| Surviving finding | Fix card |
|---|---|
| newest-match-drops-user-commit | `p0f-46-quoted-markers-and-kept-copies.f1-newest-match-drops-user-commit` |

See standards/review-loop.md#the-split.
- 2026-12-29 s-Prashants-MacBook-Pro-b497c1a2: round 2 FAIL; split into 1 fix card(s). Remaining scope closed, not parked.
- 2026-12-29 s-Prashants-MacBook-Pro-b497c1a2: round 2 FAIL (verdict pasted above), High 1: `kr_move_commit` (`83cac374`) takes the newest commit that matches by message and paths, so a user's commit on top that quotes our message is dropped. Split into `p0f-46-quoted-markers-and-kept-copies.f1-newest-match-drops-user-commit`. Low 3 and Low 4 of round 1 go to `p0f-46-quoted-markers-and-kept-copies.m1-gathered` (seeded by this session). Closed as split.
- 2026-12-29 s-Prashants-MacBook-Pro-b497c1a2: released to done/. round 2 split into 1 fix card(s)
