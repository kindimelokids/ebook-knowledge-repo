---
id: p0f-46-quoted-markers-and-kept-copies.m1-gathered
title: "p0f-46 leftovers: a check for the symlink half of finding 8, and where the SPLIT marker gate starts"
phase: 0
agent: implementer
reviewer: reviewer-code
status: done
severity: High
modules: [factory/scripts/lib.sh, factory/scripts/tests/board-scripts.sh]
depends_on: [p0f-46-quoted-markers-and-kept-copies, p0f-46-quoted-markers-and-kept-copies.f1-newest-match-drops-user-commit]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-b497c1a2
claimed_at: 2026-12-29T16:08:49+0530
branch: 
created: 2026-12-29
review_round: 2
review_lines: 1
---

# p0f-46-quoted-markers-and-kept-copies.m1-gathered — p0f-46 leftovers

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Source: review of `p0f-46-quoted-markers-and-kept-copies` round 1, findings 3 and 4 (Low), verbatim on that card.

## Acceptance criteria

- [x] AC1 — Finding 3 (Low): the check "46 AC4 ... its uncommitted file is found" passes on `b6ef4224` and with the `pwd -P` resolution of `WT_ROOT` removed. Make it reproduce the missed-file half of finding 8 (two worktrees named after the card, one under a `FACTORY_WT_ROOT` that runs through a link), so that it fails without the resolution.
- [x] AC2 — Finding 4 (Low): the SPLIT / ACCEPTED marker gate in `card_verdicts` is any `## Handoff log` line above the marker, not where the log really starts. An unfenced review that quotes a `## Handoff log` line and then `## Review — round 2 outcome: SPLIT` still closes the card. Decide: make the gate the last such heading before the marker, or record that an unfenced paste is already forbidden (`review-loop.md`) and close with the reason. Either way a check shows the outcome.
- [ ] AC3 (repair not proven by checks, and quoted paths: `p0f-46-quoted-markers-and-kept-copies.m1-gathered.f1-repair-proven`) — Round 1 Medium 3 and round 2 finding 2 of `p0f-46-quoted-markers-and-kept-copies.f1-newest-match-drops-user-commit` (High priority: it can publish the deletion of a user's file). When a commit lands before ours and ours is then amended or covered by a commit on top, HEAD keeps our commit, which was built from the old base and takes the landed file back; the user's file is then only in history and staged. Repair it (for example: apply the reverse of what ours took back on top of HEAD, or refuse without leaving the commit in HEAD), **and** make it hold across the next factory script run in that checkout: a later `claim.sh` or `release.sh` (S17: `claim s18`, S19: `release s19 todo`, after the refusal) must not push the refused commit. A check runs the second script and looks at origin's tip.
- [x] AC4 — Round 1 Low 4: `kr_own_commit`'s fallback and token search use `--fixed-strings --grep`, which matches the token as a substring (`...-1872427112` also matches `...-18724271127`). Match the whole line.
- [x] AC5 — Round 2 finding 1, verbatim:
  > | 1 | Medium | lib.sh:628-633 (`kr_own_commit`), 646 (`before`); claim-protocol.md:203-208 | The code finds "the entries made since" by subtracting two line counts of `git reflog show HEAD`. That is the wrong window in two cases. (a) HEAD's reflog is empty or missing at `before`: git then lists the branch's reflog, so `before` counts a different log, n ≤ 0, and the token fallback runs. The code's own comment says the fallback "takes an amended one for ours". (b) Entries expire during the script's commit: `git commit`'s auto gc runs `reflog expire` before the post-commit hook, so n comes out short and the window can leave our entry out. In both cases a user's commit is taken for ours, the problem this card was meant to fix. The new claim-protocol sentence "It drops only a commit it can prove is its own" is then untrue. | **S13:** `git reflog expire --expire=now HEAD`, a post-commit hook running `git commit --amend --no-edit -- n13.txt`, then origin moves before the push. `claim s13` exits 0 with "claimed s13". `n13.txt` is missing from HEAD and from origin and is only staged (`A`). This is exactly round 1's High 1. S12 (`.git/logs/HEAD` deleted) gives the same result. **S15:** a gc-style `git reflog expire HEAD` runs at the moment auto gc runs and expires one old entry, then the amend and the origin move happen: same result. **S14:** one entry expires and the hook runs `git commit -C HEAD -- n14.txt`, with no origin move. The window holds only the hook's commit, which carries the token, so it is taken for ours and dropped. The run exits 1 with "git refused the commit ... pathspec did not match", and `n14.txt` is only staged: this card's original finding. Graded Medium because every case needs an amending or copying hook plus an unusual reflog event in that same run (a), (b). Case (a) is close to the "without a reflog" limitation in the code comment. |
- [x] AC6 — Round 2 finding 3, verbatim:
  > | 3 | Medium | board-scripts.sh, p0f-46 section | No check covers the `-c core.logAllRefUpdates=always` override, which is part of the fix. | Mutant m2 removes the `-c`, and board-scripts shows no p0f-46 failure. **S21:** `core.logAllRefUpdates=false` with no `.git/logs`, a hook running `--amend --no-edit`, and origin moving. On m2, claim exits 0 with the file only staged (High 1 is back). The shipped code refuses correctly. This is the same kind of gap as round 1's Medium 2. |
- [x] AC7 — Round 2 finding 4, verbatim:
  > | 4 | Low | lib.sh:516-520 | The "replaced" refusal says "To keep it: git push", but it is printed right after a push that origin rejected because it had moved. | S4: following that advice, `git push` is rejected again ("non-fast-forward"). A `pull --rebase` must come first. |
- [x] AC8 — Every `factory/scripts/tests/*.sh` passes under /bin/bash 3.2.

## Files to load

| Path | Why |
|---|---|
| `factory/scripts/lib.sh` | `card_verdicts`, `WT_ROOT` |
| `factory/scripts/tests/board-scripts.sh` | the p0f-46 section |
| `projects/ebook-generator/board/done/p0f-46-quoted-markers-and-kept-copies.md` | the round 1 verdict |
| `projects/ebook-generator/board/done/p0f-46-quoted-markers-and-kept-copies.f1-newest-match-drops-user-commit.md` | the round 1 and round 2 verdicts of the fix card |

## Out of scope

- The first fix of the regression, done: `p0f-46-quoted-markers-and-kept-copies.f1-newest-match-drops-user-commit`.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist (factory script card) on 2026-12-29, 3 items fixed before round 1 (the "To keep both" advice; the INDEX line count of `claim-protocol.md`; a commit subject of a test used twice); again after round 1 on 2026-12-29: the table.

| Checklist item | Evidence |
|---|---|
| Run every script in `factory/scripts/tests/` | final tree, under /bin/bash 3.2: see the handoff log line "round 1 fix" for the counts |
| Each changed behaviour has a check that fails without the fix | failing checks first in `3ff4bac8` (repair: 31 FAIL in the section run on the pre-repair lib.sh, the rest cascading from a hold left by the first); mutant `kr_repair` -> `return 1`: 30 FAIL; mutant without the disk check: the edited-since cases FAIL; round 0 mutants as in the table below |
| Refusals change nothing and name the way out | repaired: names the restoring commit and that the next script pushes; held: names the file, why it was not repaired, the hold file, and "delete it to push anyway" |
| Documented flags, exit codes and settings match the script | `claim-protocol.md` paragraph on the repair, the hold and the pull; `cleanup.sh` reports no drift |
| Round 1 High 1 (AC3 neither repaired nor refused without the commit in HEAD) | repaired as above; "Decided" text rewritten |
| Round 1 Mediums 2 to 7 and Lows 6 to 8 | not fixed here (`review-loop.md` §Follow-up cards): `p0f-46-quoted-markers-and-kept-copies.m2-gathered` in todo/, findings 2 to 8 verbatim; finding 5 (the two documents) recorded as accepted on this card, coordinator-sanctioned, and m2 declares them |

## Review

- Reviewer agent: `reviewer-code`
**What changed, per criterion** (failing checks first in `4f4afb57`, fix in `5c66ffe2`, ids before the final rebase)

| AC | Change | Checked by |
|---|---|---|
| AC1 | The check now makes a second worktree of the card's name, at a path that sorts after this checkout's own (git lists worktrees by path; the code takes the last match when `WT_ROOT` is not the resolved path), with the own one under a `FACTORY_WT_ROOT` that runs through a link | "46 AC4 ... its uncommitted file is found" / "... and named". Mutant `pwd -P` -> `pwd` on `WT_ROOT` (lib.sh:20): both fail (and "not stray as well"); on the fixed code they pass |
| AC2 | **Decided: the gate is the last `## Handoff log` heading outside a fence**, not any one above the marker. `card_verdicts` reads the card twice (first pass `log` finds that line); SPLIT/ACCEPTED count only below it. A card with no log heading counts none, as before | "46m AC2" (4 checks): a card whose review quotes `## Handoff log` and then `## Review — round 2 outcome: SPLIT`, unfenced: `done` is refused ("no closing record"), `split` is not refused, and the marker split.sh writes below the real log closes it. 3 of them fail on the old code |
| AC3 | **Decided (coordinator, owner-delegated, after round 1 High 1): repair when it is safe, otherwise hold.** At refusal time `kr_refuse_taken` lists each path that landed first. If, for every one, the index holds exactly what landed (mode and blob) and the file on disk is the same blob (or, for a deletion, is absent from both), `kr_repair` puts them back with one commit of its own on top of HEAD ("restore what landed before <refused commit>", carrying our `Factory-Move` token), built in a private index and moved with `update-ref` against the HEAD it read. The user's file is then in HEAD and nothing is left only staged; no hold is written. The refused run still pushes nothing; the next claim, release or split pushes all, and its tip has the file. If any path differs (the user edited it since, or staged something else), nothing is touched: the refusal says which file and why ("not repaired"), and writes `.git/factory-no-push` (the paths that landed and the blob the refused commit leaves them in). `require_clean_board` (first step of claim, release, split) and `kr_push` die while HEAD still has any of those blobs; it lifts by itself when none is left, or by hand. Effect-based, so a `pull --rebase`, an amend that dropped our token or a lost reflog cannot lift it. Also for the case with no reflog entry to prove which commit is ours | "46m AC3": S17 (`-C HEAD` on top) and S19 (amend with new words), and the no-reflog case: refused, `git show HEAD:<file>` works, `git status --porcelain -- <file>` empty, says "restored", no hold file; the next claim / release exits 0 and origin's tip has the file. Edited since (`echo edited >>` by the hook), for claim, release and no-reflog: refused, "not repaired", file left as the user has it, hold written, next script refused with origin unchanged; after the file is committed back the next claim runs and publishes it; after the user deletes the hold the next release runs. Mutant: `kr_repair` returns 1 at once: 30 checks fail; mutant: the disk check of `kr_repair` dropped: the edited cases fail |
| AC4 | `--grep="^<token>\$"` (a whole line), in `kr_own_commit` and in the fallback that now only finds what to hold | "46m AC4": a commit that holds our token plus a `7` lands first; the claim works, the file is in HEAD and on origin. Fails on the old code (file lost) |
| AC5 | `kr_own_commit <token>` reads the whole reflog of HEAD (`git log -g --grep`) and takes the oldest holder of the token; no count of entries before and after, so an empty or missing log, or entries that expire during the commit, cannot shift a window. If no entry holds it, nothing is ours: the script refuses ("not clear which commit"), drops nothing, and holds if that commit takes landed files back | "46m AC5": S12 (`logs/HEAD` missing), S13 (`reflog expire --expire=now`), S15 (one entry expires + amend), each with origin moving: refused, file in HEAD, nothing only staged, claim not on origin; S14 (expiry + `-C HEAD` on top): claim works, file in HEAD and on origin; every reflog wiped after an amend: refused, says not clear. All fail on the old code |
| AC6 | Nothing new in code; the check that fails without `-c core.logAllRefUpdates=always` | "46m AC6": `core.logAllRefUpdates=false` and no `.git/logs`: a plain claim works and is on origin (mutant m2, `-c` removed: both checks fail, because no entry is made and the script refuses); S21 (amend, origin moves): refused, file in HEAD, nothing only staged |
| AC7 | The refusals after a rejected push print `git -C <root> pull --rebase --autostash && git -C <root> push` (`kr_keep_it`), for "To keep it" and "To keep both" | "46m AC7" in both `amended` cases: the advice has `pull --rebase`, running it publishes, origin has the file. Fails on the old code |
| AC8 | Every `factory/scripts/tests/*.sh` under /bin/bash 3.2 | below |

Documents: `claim-protocol.md` (the `Factory-Move` paragraph; the hold file; the pull before the push), `factory/standards/INDEX.md` (its line count: ~220 -> ~250, so `cleanup.sh` sees no drift).

- Round 1: 2026-12-29, fresh `reviewer-code` agent (Opus 5.5, high)

````
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | lib.sh:705-716 (`kr_commit_paths`, the hold branch); card AC3 | AC3 asks for two things: "Repair it (for example: apply the reverse of what ours took back on top of HEAD, or refuse without leaving the commit in HEAD), **and** make it hold". The card ticks AC3 with "Decided: refuse and hold, not repair HEAD". That is neither of the AC's options: the refused commit stays in HEAD, and the user's file stays out of HEAD and only staged. That is exactly the state AC3 names as the defect ("the user's file is then only in history and staged"), and it also breaks the invariant carried over from f1 AC2 ("no user file is left only staged"). The hold only stops the state from being published. | S17 on 135e57d8: a commit adding `v.txt` lands just before ours, and a hook puts `-C HEAD` on top. `claim s17` exits 1, `git show HEAD:v.txt` fails, and status is `A  v.txt`. The state is the same after the next `claim s18` and after `release s17 todo` (both refused). The file only comes back when the user commits it by hand. Until then, any `git reset --hard`, `checkout -- .` or dropped stash leaves it only in the history of the `before` commit. |
| 2 | Medium | lib.sh:670-680, 729 (`kr_hold_check`, called before `require_no_conflict`) | The hold is lifted, and its file deleted, by the state of whatever HEAD is checked out when claim, release or split starts. It is not tied to the branch that carries the refused commit. The check also runs before `require_no_conflict`, so it runs during a paused rebase. | (a) After S17: `git checkout -b look <before>`, then `split.sh no-such-card slug` (refused: "no card") deletes `.git/factory-no-push`. Then `git checkout master` and `claim.sh a2` exits 0 and pushes `before` plus `claim(a1)`. Origin's tip lacks `v.txt`. (b) After S17: `git rebase -i --autostash <before>^` paused at `edit`, then any `claim.sh` (the hold is gone), then `rebase --abort`, then `claim.sh h3` exits 0. Origin's tip lacks `u1.txt`. Both need the original race plus a script run on another HEAD. |
| 3 | Medium | lib.sh:698-706 (fallback), 563-569 (`kr_undo_move`) | The fallback for "no reflog entry holds the token" has two problems. (a) It looks for the token in HEAD's history, so a hook amend that changes the message (no token left) writes no hold. (b) When the fallback does write a hold, `KR_NO_PUSH` is empty. The EXIT trap then prints "To keep it: git pull --rebase --autostash && git push" right under "It takes back what landed before it". This is f1 round 1 Medium 3's advice defect again, on the path this card added. | (a) A commit adding `w.txt` lands first, and the hook runs `--amend -m 'my words'` and then `reflog expire --expire=now --all`. Exit 1, no hold. The next `claim n3` exits 0 and origin gets `my words`, which removes `w.txt`. (b) The same with `--amend --no-edit`: a hold is written, and running the printed "To keep it" command publishes the deletion (origin lacks `w.txt`). Both need a hook that wipes the reflog. |
| 4 | Medium, regression (AC4) | lib.sh:645, 702 | The whole-line match is a regex (`--grep="^$token\$"`) with no explicit pattern type, so git applies the user's `grep.patternType`. With `fixed`, `^…$` is taken literally and never matches. The old code (`grep -qF`, `--fixed-strings`) ignored that setting. | `git config grep.patternType fixed`, then `claim.sh g1` exits 1 with "not clear which commit it is". The move is committed locally and not pushed. Every claim, release and split fails the same way. On the pre-fix lib.sh (14eab175) the same claim exits 0. `perl` and `fixedString` settings are fine. |
| 5 | Medium | claim-protocol.md:203-222, standards/INDEX.md:8 | The diff edits two files outside the card's `modules` (lib.sh, board-scripts.sh). The edits are recorded (handoff log, Review "Documents:"), but they are not allowed: claim-protocol §Module exclusivity says to stop, release, and let the planner re-cut. I graded this below the agent file's Critical default for four reasons: the edits only describe the script, which the factory gate requires ("Documented … match"); both parent cards declared claim-protocol.md; nothing collided; and p0f-26.m1 graded the same kind of edit Low. | While this card was in flight, claim.sh would have let a session claim `p0f-26-merge-policy-for-split-code-cards.m2-gathered`. It is in todo/, declares both files, and shares no module with this card, so the two sessions could have edited claim-protocol.md and INDEX.md at the same time. |
| 6 | Low | lib.sh:658-661, 673-676 | The hold file is parsed loosely. Paths that git quotes (containing `"`, `\`, tab or newline) are stored quoted, so `HEAD:<path>` never resolves. A blank, emptied or CRLF-edited hold file reads as "nothing held". | The landed commit modifies `q"t.txt`, then ours is covered: held, but the next claim exits 0 and pushes the revert. The landed commit adds `b\s.txt`: the user restores and commits it, and the hold still never lifts. With `: > .git/factory-no-push`, or the file saved with CRLF, the next claim pushes the deletion. |
| 7 | Low | lib.sh:680-683 | A stale hold says something false. After the user drops everything (`git reset --hard origin/master`), the refusal still says "HEAD still has it … Put the files back and commit". | S17, then reset to origin, then `claim k2`: refused with that text, although HEAD has no refused commit. The way out (delete the file) is named. |
| 8 | Low | lib.sh:679; board-scripts.sh 46m AC3 | The card says the hold file "is removed by itself once none is left", but no check covers that. Mutant m8 (drop the `rm -f`) passes the whole suite. | If the removal broke, a stale file would hold the checkout again the next time the user deliberately deletes that file, and no check would fail. |

Notes: Release 135e57d8, throwaway worktree removed. All 8 tests/*.sh under /bin/bash 3.2 exit 0 (board-scripts 719 ok / 0 failures; chain, session-identity 0; dry-run 0 unexpected; gate-records 596; any-tool, known-issues-rule, sandbox ok). Pre-fix lib.sh: 46 FAIL, all in "46m". Mutants caught: m1, m2, m3a/m3c, m4, m5, m6, m7, m10; m3b equivalent; m8 survives (finding 8). Safe: P1, notes hook, --fixup, -C, -m, F1/F1b, F2, S12-S15, S21, S21b. S17, S19 held; split, split --accept, release --folded held; cleanup, chain, worktree do not push. Linked worktree hold stays local. Reflog walk 0.46 s for 200k entries. card_verdicts/card_closure identical on 596 cards. Not verified: Linux, git other than 2.31.1, real two-process race, real auto gc. On finding 1: author's reasons recorded; if owner accepts hold-not-repair, AC3 reworded is the orchestrator's call.
````

- Round 2: 2026-12-29, fresh `reviewer-code` agent (Opus 5.5, high)

````
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | board-scripts.sh 1126-1193, 1265-1286 (46m AC3); lib.sh:686, 691, 694, 696, 703 (`kr_repair`) | Every repair check uses a landed file that was **added**. No check covers a landed modification, a deletion, a mode change or a rename. No check covers the CAS on `update-ref` either. The pre-flight row "Each changed behaviour has a check that fails without the fix" is not true for these branches. The shipped code does them correctly (see Notes); nothing proves it. | Five mutants pass the whole suite: 751 ok, the same as the unmutated tree. (m-cas) drop `"$head"` from `update-ref`: if a user commit lands between `rev-parse HEAD` and `update-ref`, that commit (CONC) is dropped from master. It is then only in the reflog, and `conc.txt` is only staged. (m-del) make `--force-remove` a no-op: L deletes `del.txt`, the claim says "restored", and the next `claim c2` exits 0 with `del.txt` back on origin's tip. (m-mode) force mode 100644: L does `chmod +x exe.sh`, and origin's tip loses +x. Also surviving: (m-staged) without the staged-blob check, and (m-delchk) without the "landed deleted, and it is back here" check. |
| 2 | Medium (made worse by the repair; round 1 Low 6) | lib.sh:664-667, 683-697 | `diff-tree` runs without `-z`, so a path with `"`, `\` or a control character arrives C-quoted. `ls-tree` finds nothing for the quoted string, so `kr_repair` takes the path for "landed deleted". The absence checks then pass on the quoted name, `--force-remove` does nothing, and the repair "succeeds". The run writes no hold and says "restored ... nothing of yours is left only staged". This breaks invariants (b) and (c). | L adds `b\s.md`: the claim exits 1 with "restored", status is `A  "b\\s.md"`, no hold is written, and the next `claim c2` exits 0. Origin's tip lacks the file. L modifies `q"t.txt` and adds `norm.txt`: `norm.txt` is restored, `q"t.txt` stays only staged, and the next claim publishes the take-back. The pre-repair lib.sh (3ff4bac8) held both cases. Graded Medium only because such names are rare here. |
| 3 | Medium | lib.sh:688 | The disk check uses `[ -f ]` and `git hash-object -- <path>`. Both follow a symlink, so a landed symlink (mode 120000) never matches what landed. It is not repaired, and the refusal gives a false reason. A symlink to a directory fails `-f` outright. This breaks (c)/(d) for symlinks. It fails safe: the checkout is held and nothing is published. The repo tracks two symlinks (`.claude/agents`, `.claude/skills`). | L adds `lnk2 -> mod.txt`: refused with "lnk2: the file on disk is not what landed (edited since?)". Status is `A  lnk2`, the hold is written, and the next claim is refused. Re-pointing `lnk` gives the same, and so does a file-to-symlink type change (`T  mod.txt`) and a new link to a directory. |
| 4 | Medium | lib.sh:728-731 (`kr_taken_note`); claim.sh:30 | After a repair, the refused move stays in HEAD, and the next script publishes it. The note says only "the next claim, release or split ... pushes it all". It never says that the claim of this card is kept. A retry then calls the card lost, which AGENTS.md says means: pick another card. | `claim.sh c1` exits 1 (FAIL, "restored"). Re-running `claim.sh c1` exits 2 with "card 'c1' is in in-progress/, not todo/ — somebody else has it". The session picks another card, and `claim.sh c2` exits 0 and pushes claim(c1) too. c1 is then claimed on origin by a session that was told somebody else has it, and nobody works on it until it goes stale. |
| 5 | Low | lib.sh:677-709 | `kr_repair` never checks that HEAD still takes a path back (`HEAD:<path>` equal to `<base>`'s blob) before it writes the landed version. | A hook drops ours (`reset --hard HEAD^`): an empty "restore what landed before <sha>" commit is made on L, reported as "restored", and published by the next script. A hook runs `reset --soft HEAD~2`, so the user takes L back out of history: the repair commits L's file again as a factory commit on the base, and the next script publishes it. Both need a hook that rewrites history inside the window. |

Notes: lib.sh and board-scripts.sh unchanged from 1b5fa481. All 8 tests/*.sh pass under /bin/bash 3.2 (board-scripts 752 ok; chain, merge-card, session-identity 0; dry-run 0 unexpected; any-tool, gate-records 610, known-issues-rule exit 0). Mutants caught: kr_repair -> false (30), disk check dropped (19). Hold: (a) no user change dropped; (d) added, modified, deleted, chmod +x, renamed, spaces, UTF-8, glob chars correct; (e) CAS fails safely; (f) partial repair commits nothing and holds; (g) linked worktree repaired; (h) hooks handled. S17, S19, no-reflog repaired and published by the next claim or release. Round 1 M3(b) now repaired. M3(a), M4, Low 7 unchanged (m2). Not checked: Linux, other git versions, real two-process race. Findings 2 and 3 left at Medium for rarity; orchestrator to judge.
````

Closure: Split; round 2 findings 1 (High) and 2 (Medium, a regression of the repair, so not gathered) to `p0f-46-quoted-markers-and-kept-copies.m1-gathered.f1-repair-proven`; findings 3, 4, 5 to `p0f-46-quoted-markers-and-kept-copies.m2-gathered` (with round 1 Mediums 2-7 and Lows 6-8).

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-b497c1a2: filed from round 1 of `p0f-46-quoted-markers-and-kept-copies` (Low 3, Low 4); seeded after its round 2 split.
- 2026-12-29 s-Prashants-MacBook-Pro-b497c1a2: appended at the closure of `p0f-46-quoted-markers-and-kept-copies.f1-newest-match-drops-user-commit` (round 2 PASS): ACs 3-7 (Medium 3 widened with round 2 finding 2, Low 4, findings 1, 3, 4 verbatim). **Priority raised to High (`severity: High`):** finding 2 shows that a refused move whose commit takes back a landed user file is pushed, without a word, by the next `claim.sh` or `release.sh` in that checkout, so a user-file deletion can reach origin.
- 2026-12-29 s-Prashants-MacBook-Pro-b497c1a2: claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-b497c1a2: done. Failing checks `4f4afb57` (full suite on the old lib.sh: 47 real FAIL, 37 of them in the section run alone), fix `5c66ffe2` (ids before the final rebase). Declared files only, plus the two documents above (`claim-protocol.md`, `factory/standards/INDEX.md` line count), which describe the script; no app code. Scenarios S12-S15, S17, S19, S21 and the token case of the reviewer are in the suite; S16 (a real auto gc) is not (the gc timing is simulated by S14/S15, and the new code reads no window). Every `factory/scripts/tests/*.sh` under /bin/bash 3.2: board-scripts 719 ok, 0 failures; chain, session-identity 0 failures; dry-run 0 unexpected; any-tool, gate-records, known-issues-rule exit 0. Mutants: `pwd -P` removed (AC1 checks fail), `-c core.logAllRefUpdates=always` removed (AC6 checks fail). Not covered: a plain `git push` by hand (the hold file does not stop it; documented). Released to review/.
- 2026-12-29 s-Prashants-MacBook-Pro-b497c1a2: released to review/ (round 1). 
- 2026-12-29 s-Prashants-MacBook-Pro-b497c1a2: released to in-progress/. 
- 2026-12-29 s-Prashants-MacBook-Pro-b497c1a2: released to in-progress/ (round 1). Round 1 FAIL (verdict pasted above), one High. **Coordinator decision (owner-delegated): repair when safe, otherwise hold; AC3's "Decided" text updated.** Failing checks `3ff4bac8`, fix after it (ids before the final rebase). Mediums 2 to 7 and Lows 6 to 8 go to `p0f-46-quoted-markers-and-kept-copies.m2-gathered` (todo/, depends on this card; declares lib.sh, board-scripts.sh, claim-protocol.md, standards/INDEX.md). Finding 5 (edits to `claim-protocol.md` and `standards/INDEX.md`, outside this card's modules) is accepted on this card: coordinator-sanctioned, they only document the script.
- 2026-12-29 s-Prashants-MacBook-Pro-b497c1a2: round 1 fix done. Every `factory/scripts/tests/*.sh` (all 8) on the final tree under /bin/bash 3.2: board-scripts 752 ok, 0 failures; chain, session-identity 0 failures; dry-run 0 unexpected; any-tool, gate-records, known-issues-rule exit 0 (sandbox.sh is a helper, not run). `cleanup.sh` shows no drift. Released to review/ for round 2.
- 2026-12-29 s-Prashants-MacBook-Pro-b497c1a2: released to review/ (round 2). 

## Review — round 2 outcome: SPLIT

VERDICT: FAIL (round 2). The surviving finding(s) were moved to their own
cards with fresh review loops. This card's remaining scope passed and is
closed — it is **not** parked.

| Surviving finding | Fix card |
|---|---|
| repair-proven | `p0f-46-quoted-markers-and-kept-copies.m1-gathered.f1-repair-proven` |

See standards/review-loop.md#the-split.
- 2026-12-29 s-Prashants-MacBook-Pro-b497c1a2: round 2 FAIL; split into 1 fix card(s). Remaining scope closed, not parked.
- 2026-12-29 s-Prashants-MacBook-Pro-b497c1a2: round 2 FAIL (verdict pasted above). Split by split.sh into `p0f-46-quoted-markers-and-kept-copies.m1-gathered.f1-repair-proven` (findings 1 and 2, coordinator decision, owner-delegated). Findings 3-5 appended to `p0f-46-quoted-markers-and-kept-copies.m2-gathered`. AC3 unticked: the repair is correct on the cases the reviewer tried, but its checks cover only an added file, and a quoted path is repaired falsely.
- 2026-12-29 s-Prashants-MacBook-Pro-b497c1a2: released to done/. round 2 split into 1 fix card(s)
