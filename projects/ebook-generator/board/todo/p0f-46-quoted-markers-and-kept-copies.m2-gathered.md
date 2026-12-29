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

- [ ] AC5 — Round 1 finding 6 (Low) of `p0f-46-quoted-markers-and-kept-copies.m1-gathered`, verbatim below. Done when quoted paths are stored and read so that `HEAD:<path>` resolves (for example `-z` output), and a blank, emptied or CRLF-edited hold file is not read as "nothing held"; a check for each of the four cases.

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

- [ ] AC8 — Every `factory/scripts/tests/*.sh` passes under /bin/bash 3.2.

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
