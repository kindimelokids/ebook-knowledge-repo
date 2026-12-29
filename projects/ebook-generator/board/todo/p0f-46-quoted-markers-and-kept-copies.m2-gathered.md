---
id: p0f-46-quoted-markers-and-kept-copies.m2-gathered
title: "p0f-46 leftovers, round 1 of the m1 card: the hold's scope and file format, the fallback, the pattern type"
phase: 0
agent: implementer
reviewer: reviewer-code
status: todo
severity: Medium
modules: [factory/scripts/lib.sh, factory/scripts/tests/board-scripts.sh, factory/standards/claim-protocol.md, factory/standards/INDEX.md]
depends_on: [p0f-46-quoted-markers-and-kept-copies.m1-gathered]
milestone: side
repo: knowledge-repo
claimed_by:
claimed_at:
branch:
created: 2026-12-29
---

# p0f-46-quoted-markers-and-kept-copies.m2-gathered — p0f-46 leftovers

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Source: round 1 of `p0f-46-quoted-markers-and-kept-copies.m1-gathered` (FAIL on a High, fixed there: repair when safe, otherwise hold). Findings 2 to 8 (Medium and Low), each row word for word, are follow-up cards by `review-loop.md` §Follow-up cards. The line numbers are those of `135e57d8`; the repair added later is in `kr_refuse_taken` / `kr_repair`.

Effort: implementer Sonnet at `high`; reviewer `reviewer-code`, Opus at `high`.

## Acceptance criteria

- [ ] AC1 — Round 1 finding 2 (Medium) of `p0f-46-quoted-markers-and-kept-copies.m1-gathered`, verbatim below. Done when the hold is tied to the branch that carries the refused commit, and `kr_hold_check` does not run (or delete the file) while another HEAD is checked out or a rebase is paused (`require_no_conflict` first); both sequences (a) and (b) leave the next claim refused.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 2 | Medium | lib.sh:670-680, 729 (`kr_hold_check`, called before `require_no_conflict`) | The hold is lifted, and its file deleted, by the state of whatever HEAD is checked out when claim, release or split starts. It is not tied to the branch that carries the refused commit. The check also runs before `require_no_conflict`, so it runs during a paused rebase. | (a) After S17: `git checkout -b look <before>`, then `split.sh no-such-card slug` (refused: "no card") deletes `.git/factory-no-push`. Then `git checkout master` and `claim.sh a2` exits 0 and pushes `before` plus `claim(a1)`. Origin's tip lacks `v.txt`. (b) After S17: `git rebase -i --autostash <before>^` paused at `edit`, then any `claim.sh` (the hold is gone), then `rebase --abort`, then `claim.sh h3` exits 0. Origin's tip lacks `u1.txt`. Both need the original race plus a script run on another HEAD. |

- [ ] AC2 — Round 1 finding 3 (Medium) of `p0f-46-quoted-markers-and-kept-copies.m1-gathered`, verbatim below. Done when (a) a hook amend that changes the message, with the reflog wiped, still writes a hold (or repairs), and (b) the fallback path sets `KR_NO_PUSH`, so no "To keep it" advice is printed under "It takes back what landed before it"; each has a check that fails without the fix.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 3 | Medium | lib.sh:698-706 (fallback), 563-569 (`kr_undo_move`) | The fallback for "no reflog entry holds the token" has two problems. (a) It looks for the token in HEAD's history, so a hook amend that changes the message (no token left) writes no hold. (b) When the fallback does write a hold, `KR_NO_PUSH` is empty. The EXIT trap then prints "To keep it: git pull --rebase --autostash && git push" right under "It takes back what landed before it". This is f1 round 1 Medium 3's advice defect again, on the path this card added. | (a) A commit adding `w.txt` lands first, and the hook runs `--amend -m 'my words'` and then `reflog expire --expire=now --all`. Exit 1, no hold. The next `claim n3` exits 0 and origin gets `my words`, which removes `w.txt`. (b) The same with `--amend --no-edit`: a hold is written, and running the printed "To keep it" command publishes the deletion (origin lacks `w.txt`). Both need a hook that wipes the reflog. |

- [ ] AC3 — Round 1 finding 4 (Medium) of `p0f-46-quoted-markers-and-kept-copies.m1-gathered`, verbatim below. Done when the whole-line match no longer depends on the user's `grep.patternType` (an explicit pattern type, or a check that does not use `--grep`), and a check with `grep.patternType=fixed` claims, releases and splits.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 4 | Medium, regression (AC4) | lib.sh:645, 702 | The whole-line match is a regex (`--grep="^$token\$"`) with no explicit pattern type, so git applies the user's `grep.patternType`. With `fixed`, `^…$` is taken literally and never matches. The old code (`grep -qF`, `--fixed-strings`) ignored that setting. | `git config grep.patternType fixed`, then `claim.sh g1` exits 1 with "not clear which commit it is". The move is committed locally and not pushed. Every claim, release and split fails the same way. On the pre-fix lib.sh (14eab175) the same claim exits 0. `perl` and `fixedString` settings are fine. |

- [ ] AC4 — Round 1 finding 5 (Medium) of `p0f-46-quoted-markers-and-kept-copies.m1-gathered`, verbatim below. **Decided on `p0f-46-quoted-markers-and-kept-copies.m1-gathered`:** accepted. The coordinator sanctioned the edits and they only document the script. Nothing to fix; this card declares `claim-protocol.md` and `standards/INDEX.md` so that its own edits to them are in scope. Done when the handoff log says so.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 5 | Medium | claim-protocol.md:203-222, standards/INDEX.md:8 | The diff edits two files outside the card's `modules` (lib.sh, board-scripts.sh). The edits are recorded (handoff log, Review "Documents:"), but they are not allowed: claim-protocol §Module exclusivity says to stop, release, and let the planner re-cut. I graded this below the agent file's Critical default for four reasons: the edits only describe the script, which the factory gate requires ("Documented … match"); both parent cards declared claim-protocol.md; nothing collided; and p0f-26.m1 graded the same kind of edit Low. | While this card was in flight, claim.sh would have let a session claim `p0f-26-merge-policy-for-split-code-cards.m2-gathered`. It is in todo/, declares both files, and shares no module with this card, so the two sessions could have edited claim-protocol.md and INDEX.md at the same time. |

- [ ] AC5 — Round 1 finding 6 (Low) of `p0f-46-quoted-markers-and-kept-copies.m1-gathered`, verbatim below. Done when quoted paths are stored and read so that `HEAD:<path>` resolves (for example `-z` output), and a blank, emptied or CRLF-edited hold file is not read as "nothing held"; a check for each of the four cases. **Also** (round 2 of `p0f-46-quoted-markers-and-kept-copies.m1-gathered.f1-repair-proven`, notes): an old-format hold saved with CRLF line ends lifts and is deleted when the landed change **modified a file** (a CR stuck to the path means `HEAD:<path>` does not resolve); a check for that modified-file case, held until the file is restored.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 6 | Low | lib.sh:658-661, 673-676 | The hold file is parsed loosely. Paths that git quotes (containing `"`, `\`, tab or newline) are stored quoted, so `HEAD:<path>` never resolves. A blank, emptied or CRLF-edited hold file reads as "nothing held". | The landed commit modifies `q"t.txt`, then ours is covered: held, but the next claim exits 0 and pushes the revert. The landed commit adds `b\s.txt`: the user restores and commits it, and the hold still never lifts. With `: > .git/factory-no-push`, or the file saved with CRLF, the next claim pushes the deletion. |

- [ ] AC6 — Round 1 finding 7 (Low) of `p0f-46-quoted-markers-and-kept-copies.m1-gathered`, verbatim below. Done when a hold whose refused commit is gone says so (and clears itself, or names that nothing is held back by a commit), instead of "HEAD still has it".

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 7 | Low | lib.sh:680-683 | A stale hold says something false. After the user drops everything (`git reset --hard origin/master`), the refusal still says "HEAD still has it … Put the files back and commit". | S17, then reset to origin, then `claim k2`: refused with that text, although HEAD has no refused commit. The way out (delete the file) is named. |

- [ ] AC7 — Round 1 finding 8 (Low) of `p0f-46-quoted-markers-and-kept-copies.m1-gathered`, verbatim below. Done when a check fails with mutant m8 (the `rm -f` of a lifted hold dropped): the file is gone after the lift.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 8 | Low | lib.sh:679; board-scripts.sh 46m AC3 | The card says the hold file "is removed by itself once none is left", but no check covers that. Mutant m8 (drop the `rm -f`) passes the whole suite. | If the removal broke, a stale file would hold the checkout again the next time the user deliberately deletes that file, and no check would fail. |

- [ ] AC8 — Round 2 finding 3 (Medium) of `p0f-46-quoted-markers-and-kept-copies.m1-gathered`, verbatim below. Done when a landed symlink (mode 120000: to a file, to a directory, re-pointed, and a file-to-symlink type change) is compared by `readlink` / `hash-object --no-filters` of the link itself (not followed), repaired, and a refusal never gives a false reason; one check for each.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 3 | Medium | lib.sh:688 | The disk check uses `[ -f ]` and `git hash-object -- <path>`. Both follow a symlink, so a landed symlink (mode 120000) never matches what landed. It is not repaired, and the refusal gives a false reason. A symlink to a directory fails `-f` outright. This breaks (c)/(d) for symlinks. It fails safe: the checkout is held and nothing is published. The repo tracks two symlinks (`.claude/agents`, `.claude/skills`). | L adds `lnk2 -> mod.txt`: refused with "lnk2: the file on disk is not what landed (edited since?)". Status is `A  lnk2`, the hold is written, and the next claim is refused. Re-pointing `lnk` gives the same, and so does a file-to-symlink type change (`T  mod.txt`) and a new link to a directory. |

- [ ] AC9 — Round 2 finding 4 (Medium) of `p0f-46-quoted-markers-and-kept-copies.m1-gathered`, verbatim below. Done when the note after a repair says the claim (or release, or split) of this card is kept and will be pushed by the next script, and that a retry of the same card is not needed; and a **re-run of the same claim after a repair** says the card is already yours (in this checkout, committed, not pushed) instead of "somebody else has it" (exit 2); a check runs `claim c1` twice and reads the second answer.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 4 | Medium | lib.sh:728-731 (`kr_taken_note`); claim.sh:30 | After a repair, the refused move stays in HEAD, and the next script publishes it. The note says only "the next claim, release or split ... pushes it all". It never says that the claim of this card is kept. A retry then calls the card lost, which AGENTS.md says means: pick another card. | `claim.sh c1` exits 1 (FAIL, "restored"). Re-running `claim.sh c1` exits 2 with "card 'c1' is in in-progress/, not todo/ — somebody else has it". The session picks another card, and `claim.sh c2` exits 0 and pushes claim(c1) too. c1 is then claimed on origin by a session that was told somebody else has it, and nobody works on it until it goes stale. |

- [ ] AC10 — Round 2 finding 5 (Low) of `p0f-46-quoted-markers-and-kept-copies.m1-gathered`, verbatim below. Done when `kr_repair` checks that HEAD still takes each path back (`HEAD:<path>` is `<base>`'s blob) and that HEAD still holds the refused commit before it writes the landed version, and commits nothing otherwise; a check for each of the two hook sequences.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 5 | Low | lib.sh:677-709 | `kr_repair` never checks that HEAD still takes a path back (`HEAD:<path>` equal to `<base>`'s blob) before it writes the landed version. | A hook drops ours (`reset --hard HEAD^`): an empty "restore what landed before <sha>" commit is made on L, reported as "restored", and published by the next script. A hook runs `reset --soft HEAD~2`, so the user takes L back out of history: the repair commits L's file again as a factory commit on the base, and the next script publishes it. Both need a hook that rewrites history inside the window. |

- [ ] AC11 — Round 1 finding 2 (Medium) of `p0f-46-quoted-markers-and-kept-copies.m1-gathered.f1-repair-proven`, verbatim below. Done when a check uses a path with a **tab** and one with a **newline** (landed, then edited since so it is held, and landed and repaired), and mutants m-tabhold and m-tabrep (`#` changed to `##` in the two `${rec#*"$tab"}` splits) each fail one.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 2 | Medium | board-scripts.sh "46f1" r46-5..7; lib.sh:690, 725 (`path="${rec#*"$tab"}"`) | AC3 requires exact handling of a tab and a newline in a path, but no check uses either. Mutant m-tabhold (`#` changed to `##` at :725) and mutant m-tabrep (the same change at :690) both pass the whole suite: 816 ok, and the one failure is the environmental "27 AC2" described in Notes. The code is correct today. The checks AC3 lists (`b\s.md`, `q"t.txt`) are present. | Under m-tabhold, L modifies `mt<TAB>b.txt` and the user edits it again: held, "not repaired". The next `claim.sh w2` exits 0, and origin's tip has `mt<TAB>b.txt` = `base`, so L's change is taken back. On the shipped tree the same next claim exits 1. |

- [ ] AC12 — Round 1 finding 3 (Low) of `p0f-46-quoted-markers-and-kept-copies.m1-gathered.f1-repair-proven`, verbatim below. Done when a check has L modify `z?.txt` next to `z1.txt` (and `z*.txt`) and expects "restored", status clean; mutant m-lit (`--literal-pathspecs` dropped) fails it.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 3 | Low | lib.sh:692 (`--literal-pathspecs`) | No check covers `--literal-pathspecs`. Mutant m-lit drops it and passes the whole suite. Without it the code fails safe: a false hold, nothing published. | Under m-lit, L modifies `z?.txt` next to `z1.txt`. The claim reports "z?.txt: what is staged is not what landed", holds the checkout, and leaves `z?.txt` only staged. The shipped tree repairs the same case ("restored", status clean). |

- [ ] AC13 — Round 2 finding 1 (Medium) of `p0f-46-quoted-markers-and-kept-copies.m1-gathered.f1-repair-proven`, verbatim below. Done when a check has an old-format hold of two records with the last (the held one) cut before its newline, and mutant M4 (the `[ "$last" = 0a ]` test replaced by `true`) fails it.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | lib.sh:737 (`[ "$last" = 0a ] \|\| bad=...`); board-scripts.sh:1424 | The check that an old-format file ends in a newline can be deleted, and the whole hold suite still passes. Mutant M4 replaces the test with `true`. The only check for this case is "an old record cut before its newline", which has one record, so the `n=0` "no record" guard catches it anyway. The NUL format has a check for two records with the last one cut short; the old format does not. The shipped code is correct. | Under M4, an old-format hold of `# h\n<base>\tmod.txt\n<blob>\tkeep.t` (two records, the held one cut short) gives LIFTED, and the file is deleted, so the take-back is published. On the shipped tree the same file is refused with "cannot be read" and kept. |

- [ ] AC14 — Round 2 finding 2 (Medium) of `p0f-46-quoted-markers-and-kept-copies.m1-gathered.f1-repair-proven`, verbatim below. Done when the hold check compares the mode that landed as well as the blob (and the hold lifts, and its message is true, once a mode-only change is restored); a check for a `chmod +x` landed with an edited file, restored by checkout from L and commit.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 2 | Medium (pre-existing: the blob-only compare dates from eb485636; fails safe) | lib.sh:748-750 (`ob="${info%% *}"`, `[ "$cur" != "$ob" ]`) | `kr_hold_check` compares only the blob. The record now carries the mode that landed, but the check ignores it. When the landed change is only a mode change, the hold can never lift. Its message also stays false after the user has done exactly what it asks. | On the final code, L runs `chmod +x keep.txt` and edits `mod.txt`, and the user then edits `mod.txt` again, so both paths are held. The user checks out both files from L and commits; `git diff L HEAD` for them is empty and keep.txt is 100755. The next `claim.sh u2` still exits 1 with "it takes these files back: keep.txt". It runs only after the file is deleted by hand. |

- [ ] AC15 — Round 2 finding 3 (Low) of `p0f-46-quoted-markers-and-kept-copies.m1-gathered.f1-repair-proven`, verbatim below. Done when mutants M8 (`[[ "$info" =~ $rx ]]` dropped) and M9 (`[ -z "$path" ]` dropped) each fail a check: a hand-corrupted record (`<blob>XX<TAB>keep.txt`, and a record with an empty path) is "cannot be read" and kept.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 3 | Low | lib.sh:746 | Mutants M8 (the `[[ "$info" =~ $rx ]]` test dropped) and M9 (`[ -z "$path" ]` dropped) both pass every hold check. Only a hand-corrupted file triggers them. The shipped code is correct. | Under M8, the old record `df96...aXX<TAB>keep.txt` gives LIFTED and the file is deleted. The shipped tree gives "cannot be read" and keeps the file. |

- [ ] AC16 — Round 2 finding 4 (Low) of `p0f-46-quoted-markers-and-kept-copies.m1-gathered.f1-repair-proven`, verbatim below. Done when an unreadable hold file (`chmod 000`) gives the "cannot be read" refusal that names the way out, not a bare `tail: ... Permission denied`; a check.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 4 | Low | lib.sh:731 (`last="$(tail -c 1 "$f" \| ...)"` under `set -euo pipefail`) | An unreadable hold file stops the script through `set -e`, not through the "cannot be read" refusal. That refusal is the one that names the way out. | After `chmod 000 .git/factory-no-push`, the claim exits 1 and prints only `tail: …/factory-no-push: Permission denied`. The hold is kept and nothing is pushed, but the user is not told what the file is or how to go on. |

- [ ] AC17 — Round 2 finding 5 (Low) of `p0f-46-quoted-markers-and-kept-copies.m1-gathered.f1-repair-proven`, verbatim below. Done when a hold path that is not a regular file (a dangling symlink, a directory, a FIFO, a symlink to `/dev/null`) is treated as unreadable and kept, not as "nothing held"; a check for each.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 5 | Low | lib.sh:728 (`[ -f "$f" ] \|\| return 0`) | A hold path that is not a regular file is taken as "nothing held", without being parsed. No script ever writes one, so a user would have to make it. | A dangling symlink, a directory, a FIFO, or a symlink to `/dev/null` or to a directory at `.git/factory-no-push` gives rc=0: the push goes on, and the entry is left where it is. A symlink to a regular file is handled correctly: it holds, and lifting removes only the link. |

- [ ] AC18 — Every `factory/scripts/tests/*.sh` passes under /bin/bash 3.2.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `factory/scripts/lib.sh` | `kr_hold_check`, `kr_refuse_taken`, `kr_repair`, `kr_commit_paths`, `kr_own_commit`, `kr_undo_move` |
| `factory/scripts/tests/board-scripts.sh` | the "46m" checks |
| `factory/standards/claim-protocol.md`, `factory/standards/INDEX.md` | the hold paragraph; the line count |
| `projects/ebook-generator/board/done/p0f-46-quoted-markers-and-kept-copies.m1-gathered.md` (or `review/`) §Review | the verdicts these rows come from |

## Out of scope

- The repair itself and the first hold, done on `p0f-46-quoted-markers-and-kept-copies.m1-gathered`.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`
- Round 1: pending
- Round 2: pending (must be a **fresh** reviewer)

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-b497c1a2: filed from round 1 of `p0f-46-quoted-markers-and-kept-copies.m1-gathered` (findings 2 to 8, verbatim), by that card's author on the coordinator's instruction.
- 2026-12-29 s-Prashants-MacBook-Pro-b497c1a2: appended at the closure of `p0f-46-quoted-markers-and-kept-copies.m1-gathered` (round 2 FAIL, split into `p0f-46-quoted-markers-and-kept-copies.m1-gathered.f1-repair-proven`): ACs 8-10 (round 2 findings 3, 4, 5, verbatim; finding 4 also covers the retry message after a repair). The old AC8 is now AC11. Findings 1 and 2 are on the split card.
- 2026-12-29 s-Prashants-MacBook-Pro-b497c1a2: appended from round 1 of `p0f-46-quoted-markers-and-kept-copies.m1-gathered.f1-repair-proven` (FAIL on a High, fixed there: the hold file is read strictly, never deleted unless it parses): ACs 11-12 (findings 2 and 3, verbatim: the tab and newline path checks, and `--literal-pathspecs`). The old AC11 is now AC13.
- 2026-12-29 s-Prashants-MacBook-Pro-b497c1a2: appended at the closure of `p0f-46-quoted-markers-and-kept-copies.m1-gathered.f1-repair-proven` (round 2 PASS): ACs 13-17 (round 2 findings 1 to 5, verbatim). AC5 (CRLF) also covers the modified-file case the reviewer reproduced. The old AC13 is now AC18.
