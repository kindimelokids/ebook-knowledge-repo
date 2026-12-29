---
id: p0f-46-quoted-markers-and-kept-copies.f1-newest-match-drops-user-commit
title: Fix surviving finding — newest-match-drops-user-commit
phase: 0
agent: implementer
status: done
modules: [factory/scripts/lib.sh, factory/scripts/split.sh, factory/scripts/release.sh, factory/scripts/worktree.sh, factory/scripts/cleanup.sh, factory/scripts/tests/board-scripts.sh, factory/standards/claim-protocol.md]
depends_on: []
repo: knowledge-repo
severity: High
parent: p0f-46-quoted-markers-and-kept-copies
depth: 1
source: review of p0f-46-quoted-markers-and-kept-copies round 2, 2026-12-29
created: 2026-12-29
claimed_by: s-Prashants-MacBook-Pro-b497c1a2
claimed_at: 2026-12-29T14:20:25+0530
branch: 
review_round: 2
review_lines: 1
---

# p0f-46-quoted-markers-and-kept-copies.f1-newest-match-drops-user-commit — fix surviving finding: newest-match-drops-user-commit

## INDEX
1. [The finding, verbatim](#the-finding-verbatim) — the contract
2. [Reproduction](#reproduction)
3. [Acceptance criteria](#acceptance-criteria)
4. [Files to load](#files-to-load)
5. [Out of scope](#out-of-scope)
6. [Pre-flight](#pre-flight)
7. [Review](#review)
8. [Handoff log](#handoff-log)

## The finding, verbatim

Paste the reviewer's row and its concrete failure from `p0f-46-quoted-markers-and-kept-copies`'s round-2 verdict,
**unedited**. Rewriting it is how a finding becomes a different, easier problem.

> | 1 | High, regression (introduced by the round 1 fix `83cac374`) | lib.sh:619-623, 644-650 | `kr_move_commit` returns the **newest** commit whose message contains the script's message and whose move paths match. A user's commit made **on top of** the script's commit, with a message that quotes the script's message, matches both tests. Because it is newer, it is chosen before the script's own commit. Its parent is the script's commit, not `base`, so `kr_commit_paths` treats it as its own stale commit and runs `update-ref HEAD "$head^"`, which drops the user's commit from HEAD. The next loop then has nothing to commit and dies. Round 1's code (the lowest commit of the newest run) and the pre-card code (388edc6, whole tree plus "theirs stands on ours") both keep that commit. | **Deterministic case, no race:** a post-commit hook that records notes with `git commit -qm "notes for: $(git log -1 --format=%s)" -- notes.txt`. On ecded54, `claim s4` exits 1 with a misleading "git refused the commit ... pathspec '.../todo/s4.md' did not match any files". HEAD is `claim(s4)` on `seed`, and the hook's commit has gone from HEAD (it survives only in the reflog). `notes.txt` is missing from HEAD and origin and is only staged (`A notes.txt`). The printed advice "To keep it: push" would publish the claim without the notes commit. Every claim, release and split fails the same way while that hook is installed. On 694d4c9 and on 388edc6 the same run exits 0 with "claimed s4", and both commits are pushed. **Race cases:** a user's `git commit --fixup=HEAD` or `git commit -C HEAD`, with no pathspec, made just after the script's own-index commit. Same result: the user's commit is dropped from HEAD and `u1.txt` is left only staged. Control: the same race with `-m user` is safe (exit 0, both commits pushed). This breaks AC1 ("No commit of the user is undone when a hook changes files") and the brief's rule that a user's file must never be lost from HEAD. |

## Reproduction

```sh
# in a sandbox checkout of origin, with a card s4 in todo/:
printf '#!/bin/sh\n[ -e notes.txt ] && exit 0\nunset GIT_INDEX_FILE\necho n > notes.txt; git add notes.txt\ngit commit -qm "notes for: $(git log -1 --format=%s)" -- notes.txt\n' > .git/hooks/post-commit; chmod +x .git/hooks/post-commit
factory/scripts/claim.sh s4
# and the race: right after the script's own-index commit, a user runs
#   git add u1.txt && git commit --fixup=HEAD        (or: git commit -C HEAD)
```

Observed 2026-12-29 (round 2, on `ecded54`): `claim s4` exits 1 with "git refused the commit ... pathspec ... did not match";
the hook's commit is gone from HEAD, `notes.txt` is only staged. The fixup and `-C` races do the same to `u1.txt`.

## Acceptance criteria

- [x] AC1 — Given the reproduction, when it is run, then `claim s4` exits 0, both the claim and the notes commit are in HEAD and pushed, and `notes.txt` is committed, not only staged. The same for a user's `--fixup=HEAD` and `-C HEAD` commit made right after the script's own commit.
- [x] AC2 — The **class** is addressed: the script's own commit is identified exactly, never by what a user's commit can share (message, paths, tree). Re-run every case of rounds 1 and 2: a sweeping commit before ours (refuses, file stays), an amend, a plain commit on top, a commit on top that quotes our message, `--fixup`, `-C`, two commits on top, and a hook that changes files. Invariant: no user commit is dropped from HEAD, and no user file is left only staged.
- [x] AC3 — Each case has a regression check that fails without the fix.

If the finding is disputed, AC1 becomes "determine whether the finding is real,
with evidence"; closing with "it was not, and here is why" is a valid outcome.

## Files to load

| Path | Why |
|---|---|
| `factory/scripts/lib.sh` | `kr_move_commit`, `kr_commit_paths`, `kr_take_back` |
| `factory/scripts/tests/board-scripts.sh` | the p0f-46 section, to extend |
| `projects/ebook-generator/board/done/p0f-46-quoted-markers-and-kept-copies.md` | the parent's round-2 verdict |

## Out of scope

- The parent card's other scope — it passed and is closed.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist (factory script card; the only kind) on 2026-12-29, 0 items fixed; again after round 1 on 2026-12-29, 1 item fixed (High 1: the amend), 1 check added (Medium 2), the message of Medium 3 fixed.

## Review

**What changed, per criterion** (failing first in `ce61edd0`, fix in `95a5ccd9`, both after the final rebase)

| AC | Change | Checked by |
|---|---|---|
| AC1 | `kr_commit_paths` puts a line `Factory-Move: <pid>-<try>-<random>` in each commit it makes, a new one per try; `kr_move_commit <token>` returns the **oldest** of the newest 30 commits whose message holds it. A commit on top that copies or quotes the message (`-C`, `--fixup`, a note) is newer, so ours is found first; nothing that landed before ours can hold a token that did not exist yet | "46 AC1 a commit on top, ..." for the note hook (`-m "notes for: $(git log -1 --format=%s)" -- notes-46.txt`), `--fixup=HEAD` and `-C HEAD`: claim exits 0, the file is in HEAD and on origin, the claim is in-progress/, nothing only staged. 12 checks failed on the unfixed code |
| AC2 | The class: what the script's own commit is told by can no longer be shared. The tree (round 1 original: a hook changes it), the paths (a sweeping commit has them) and the message (a quote has it) are all unused; the token is the only test. The round 1 and 2 cases stay green in the same section: sweeping commit before ours (refused, file stays, no give-up command), amend, plain commit on top, two commits on top, a hook that changes files, a commit landing before ours | the whole "46 AC1" to "46 AC3" and "44 AC2/AC8" checks, all ok |
| AC3 | Each case above has its check; none passes on `83cac374` | `ce61edd0` run on the old code: 12 FAIL |

Round 1 (High 1, Medium 2, 3): failing checks `b8b71dec` (their post-commit hooks first guarded on `GIT_INDEX_FILE` being set, which git also sets for the user's own commits; the guard was corrected to `*factory-index*` in `a0c6520c`, and the corrected checks fail 12 times on `7666e504`'s predecessor lib.sh), fix `a0c6520c`.

| Finding | Change | Checked by |
|---|---|---|
| High 1 | `kr_commit_paths` takes the exact id of its own commit from the reflog of HEAD (`kr_own_commit`: of the entries made since before the commit, the oldest whose commit holds the made-up token; the commit runs with `core.logAllRefUpdates=always`; without a reflog, the oldest holder of the token). It breaks only if that commit's parent is the base it was built on; it drops a commit only if it is exactly that id and still HEAD. `kr_take_back` refuses, naming the commit and dropping nothing, if that id is no longer in HEAD's history (amended or replaced) | "46 AC2 a hook amends our commit (--no-edit / -m \"my words\"), origin moves": refused, file in HEAD, nothing only staged, message says "replaced" |
| Medium 2 | Nothing new in code; a check that fails if the search goes back to the message | "46 AC2 a user's commit with our message lands first": a commit with exactly our message lands before ours; the claim is built on it and both are on origin. Mutant `kr_own_commit "$msg"` fails it |
| Medium 3 | Only the advice: a move that was built without a landed commit, and then amended or covered, refuses with "Do NOT push", names the commit, and no longer says "To keep it: push" (`KR_NO_PUSH`). The user's file is still taken back by that commit in HEAD; it is in the history. Not repaired | "46 AC2 a commit lands first, then ours changes" for `-C HEAD` on top (18b) and an amend with new words (19b) |
| Low 5 | `claim-protocol.md`: the real format of the line and what the script does | read |

The trailer is described in `claim-protocol.md` §One checkout per session. A hook that strips the line makes the script refuse ("not clear which one is it"); it never drops a commit.

- Reviewer agent: `reviewer-code`
- Round 1: 2026-12-29, fresh `reviewer-code` agent — **not** a reviewer who graded either round of `p0f-46-quoted-markers-and-kept-copies`

````
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High (existed before this card, on 388edc6 and 83cac374; the card's AC2 lists "an amend") | lib.sh:641-642, 653; lib.sh:516 (`kr_take_back`) | The token is only read on the race path. When `HEAD^ == base`, line 642 breaks and makes `KR_MOVE_COMMIT` whatever HEAD is. An amend of the script's commit has the same parent, and with `--no-edit` the same token as well. So the amended commit is taken for the script's own. AC2 asks for "identified exactly, never by what a user's commit can share", and that is not met here. `kr_take_back` then runs `update-ref HEAD base <amended>`, which succeeds and drops the amended commit together with the user's file. | **Hook case, no race needed:** a post-commit hook that only fires on `claim*` subjects runs `echo x > a34.txt; git add a34.txt; git commit -q --amend --no-edit -- a34.txt`. Then origin moves before the push, which happens whenever any session pushes. `claim s34` exits 0 with "origin moved ... (attempt 1/4)" and then "claimed s34". `a34.txt` is missing from HEAD and from origin and is only staged (`A  a34.txt`). Nothing in the output mentions it. With `--amend -m 'my words'` (no token) the result is the same. With a push that succeeds, `a34.txt` is kept. A user who runs `git commit --amend` inside that window gets the same result. This breaks the card's invariant "no user file is left only staged" for its "amend" case. It also contradicts `kr_take_back`'s own comment ("Only these paths are touched") and the new claim-protocol.md:205 sentence "the script keeps every commit of yours". |
| 2 | Medium | board-scripts.sh:1069-1086 (no check); lib.sh:643 | No check fails if the search goes back to the script's message instead of the token. Mutant m8, `kr_move_commit "$msg"` with oldest-holder kept, leaves the whole suite green. The fix changed two things, newest to oldest and message to token, and only the first has a guard (m1 is caught). | Message clashes happen on the real board: the parent card was released "-> review" twice by the same session (b497c1a2), so both commits had the same message. Sandbox: with the notes post-commit hook installed, `claim s1` a second time by the same session exits 0 on the release, and the file is pushed. On m8 it exits 1 ("built without commits that landed before it, and other commits stand on it") and pushes nothing. If someone later "simplifies" back to the message, this would come back and no check would fail. |
| 3 | Medium (existed before; 388edc6 and 83cac374 even pushed the deletion, this release refuses) | lib.sh:646-647; lib.sh:543-546 | A commit lands before the script's own, and either a `-C HEAD` commit sits on top of ours or ours is amended with a new message. The script refuses with "Nothing is pushed, and nothing is dropped". But HEAD now holds our commit, which was built from `base` and so takes back the user's file. The printed advice "To keep it: git push" would publish that deletion. | Sandbox case 18b: a shim lands `git commit -qm before -- u32.txt` just before ours, and a post-commit hook adds `git commit -q -C HEAD -- v32.txt` on top. Exit 1. `u32.txt` is missing from HEAD (deleted by `claim(s32)`) and only staged (`A  u32.txt`). Following "To keep it: push" leaves origin without `u32.txt`. Case 19b, the same with ours amended to "my words": the same result for `u33.txt`. This only happens in a race, but it breaks the invariant "no user file is left only staged". |
| 4 | Low | lib.sh:623 | `--fixed-strings --grep="$token"` matches a substring, not the whole line. So `Factory-Move: P-0-1872427112` also matches a commit holding `Factory-Move: P-0-18724271127`. | Forced with a shim that copies our token plus "7" into a commit landing just before ours (case 36). `claim s36` exits 0, and the pushed claim commit deletes the user's `u36.txt` from HEAD and origin. Reaching this for real needs the same PID and the same try in an older copied message, which is practically never. |
| 5 | Low | claim-protocol.md:203-206 | The doc says the line is `Factory-Move: <number>`. The script writes `<pid>-<try>-<random>`. "The script keeps every commit of yours" is not true in finding 1. | A reader who writes a hook or a filter that expects a single number gets the format wrong. |

Notes: Release 483755e9, every tests/*.sh under /bin/bash 3.2 exit 0 (board-scripts 642 ok 0 failures; chain 0; session-identity 0; dry-run 0 unexpected; gate-records 578 agree; any-tool ok; known-issues-rule ok). ce61edd0 vs 83cac374 lib.sh: exactly 12 FAIL. Mutants m1, m2, m4, m5 caught; m8 survives (finding 2). Diff touches only declared files. Safe on 483755e9: notes hook, --fixup, -C, -c, --squash, two -C, plain commit, commit-msg hook copying, amend with new message when push succeeds, merge from pull --no-rebase; -C copy of an older factory commit before ours; local commit plus merge. Refused with file kept: sweeping commit before ours; token-stripping hook plus notes commit. Push rejected with a commit on top: give-up commands always point at the token commit. --fixup=amend: unsupported in git 2.31. Tokens new on every try. No factory script reads commit messages. Not checked: Linux, other git, a real two-process race. Scenario scripts and logs in /private/tmp/claude-501/s/911132847170/scratchpad/p046f1r/bin and /logs.
````
- Round 2: 2026-12-29, fresh `reviewer-code` agent

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | lib.sh:628-633 (`kr_own_commit`), 646 (`before`); claim-protocol.md:203-208 | The code finds "the entries made since" by subtracting two line counts of `git reflog show HEAD`. That is the wrong window in two cases. (a) HEAD's reflog is empty or missing at `before`: git then lists the branch's reflog, so `before` counts a different log, n ≤ 0, and the token fallback runs. The code's own comment says the fallback "takes an amended one for ours". (b) Entries expire during the script's commit: `git commit`'s auto gc runs `reflog expire` before the post-commit hook, so n comes out short and the window can leave our entry out. In both cases a user's commit is taken for ours, the problem this card was meant to fix. The new claim-protocol sentence "It drops only a commit it can prove is its own" is then untrue. | **S13:** `git reflog expire --expire=now HEAD`, a post-commit hook running `git commit --amend --no-edit -- n13.txt`, then origin moves before the push. `claim s13` exits 0 with "claimed s13". `n13.txt` is missing from HEAD and from origin and is only staged (`A`). This is exactly round 1's High 1. S12 (`.git/logs/HEAD` deleted) gives the same result. **S15:** a gc-style `git reflog expire HEAD` runs at the moment auto gc runs and expires one old entry, then the amend and the origin move happen: same result. **S14:** one entry expires and the hook runs `git commit -C HEAD -- n14.txt`, with no origin move. The window holds only the hook's commit, which carries the token, so it is taken for ours and dropped. The run exits 1 with "git refused the commit ... pathspec did not match", and `n14.txt` is only staged: this card's original finding. Graded Medium because every case needs an amending or copying hook plus an unusual reflog event in that same run (a), (b). Case (a) is close to the "without a reflog" limitation in the code comment. |
| 2 | Medium (existed before; round 1's Medium 3, already routed to `.m1-gathered`) | lib.sh:657-662, 548-549 | The "Do NOT push" refusal holds only until the next factory script runs in that checkout. Every script pushes, so the next one publishes the commit that takes the landed file back, without a word. | **S17:** a commit `before` (adds `u17.txt`) lands just before ours, and a hook adds a `-C HEAD` commit on top. The claim is refused with "Do NOT push". The user then runs `claim.sh s18`: it exits 0 with "claimed s18" and pushes `before`, our `claim(s17)` (which deletes `u17.txt`), and both later commits. `u17.txt` is gone from origin's tip and is still only staged locally. **S19:** `release.sh s19 todo` after the same refusal does the same. Judgement on item 3: Medium is acceptable, not High. It needs another commit landing in the milliseconds between our read of HEAD and our commit, in the same checkout, which claim-protocol already calls unsafe. The user's commit stays in history and in the index. The fix 388edc6/83cac374 pushed the deletion immediately; this one at least refuses. The `.m1-gathered` AC must cover the next script run, not only the message. |
| 3 | Medium | board-scripts.sh, p0f-46 section | No check covers the `-c core.logAllRefUpdates=always` override, which is part of the fix. | Mutant m2 removes the `-c`, and board-scripts shows no p0f-46 failure. **S21:** `core.logAllRefUpdates=false` with no `.git/logs`, a hook running `--amend --no-edit`, and origin moving. On m2, claim exits 0 with the file only staged (High 1 is back). The shipped code refuses correctly. This is the same kind of gap as round 1's Medium 2. |
| 4 | Low | lib.sh:516-520 | The "replaced" refusal says "To keep it: git push", but it is printed right after a push that origin rejected because it had moved. | S4: following that advice, `git push` is rejected again ("non-fast-forward"). A `pull --rebase` must come first. |

Notes: Release e1a8ac41 in a throwaway worktree (removed). All tests/*.sh under /bin/bash 3.2: board-scripts 661 ok, 0 failures; chain, session-identity 0; dry-run 0 unexpected; gate-records 584 agree; any-tool, known-issues-rule ok. b8b71dec's lib.sh gives exactly 12 p0f-46 FAILs. "27 AC2" fails in every scratch copy only because it reads the real done/. Mutants caught: m1, m3, m4, m5, m6, m9 (Medium 2 closed). m2 survives (finding 3). m7, m8 survive but are equivalent or safer. Safe on e1a8ac41 with the invariant checked on HEAD, origin and the index: notes hook, --fixup, -C; amend --no-edit and -m with origin moving (refused, file in HEAD, no give-up command); sweeping commit before ours; plain or two -C commits on top with origin moving; amend then -C; logAllRefUpdates=false with and without reflogs; detached HEAD. Not checked: a full linked-worktree run, Linux, git other than 2.31.1, a real two-process race, a real auto gc inside the commit (S14/S15 simulate its timing).
````

Closure: Passed; findings 1, 3, 4 and the round-1 Medium 3 / Low 4 remainders to `p0f-46-quoted-markers-and-kept-copies.m1-gathered`

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-b497c1a2: created by split.sh from p0f-46-quoted-markers-and-kept-copies round 2 (depth 1).
- 2026-12-29 s-Prashants-MacBook-Pro-b497c1a2: claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-b497c1a2: done. Failing checks `ce61edd0` (12 FAIL on the old code), fix `95a5ccd9` (ids after the final rebase). Every `factory/scripts/tests/*.sh` under /bin/bash 3.2: board-scripts, chain, session-identity 0 failures; dry-run 0 unexpected; any-tool, gate-records, known-issues-rule exit 0. Files: `lib.sh`, `tests/board-scripts.sh`, `claim-protocol.md` (one paragraph). The parent's Low 3 and Low 4 are on `p0f-46-quoted-markers-and-kept-copies.m1-gathered`, which depends on this card. Released to review/.
- 2026-12-29 s-Prashants-MacBook-Pro-b497c1a2: released to review/ (round 1). 
- 2026-12-29 s-Prashants-MacBook-Pro-b497c1a2: released to in-progress/. 
- 2026-12-29 s-Prashants-MacBook-Pro-b497c1a2: round 1 FAIL (verdict pasted above), back to in-progress/. High 1 fixed test-first: failing `b8b71dec`, fix `a0c6520c` (ids after the final rebase). Every scenario of the three reviews is in the suite and passes: sweeping commit before ours, amend (hook, with a rejected push first), plain commit on top, two commits on top, notes hook, `--fixup`, `-C`, a hook that changes files, a commit with our message landing first, a commit landing first then ours amended or covered. Every `factory/scripts/tests/*.sh` under /bin/bash 3.2: board-scripts, chain, session-identity 0 failures; dry-run 0 unexpected; any-tool, gate-records, known-issues-rule exit 0.
- Not fixed here, to be appended as ACs to `p0f-46-quoted-markers-and-kept-copies.m1-gathered` at closure: Medium 3's remainder (when a commit lands before ours and then ours is amended or covered, HEAD keeps our commit, which takes the landed file back; it is only in the history. A repair would apply the reverse of what ours took back on top); Low 4 (`--grep` matches the token as a substring; match the whole line); and the round 1 Lows of the parent (3, 4) already there. Medium 2 is done here.
- 2026-12-29 s-Prashants-MacBook-Pro-b497c1a2: released to review/ (round 2). 
- 2026-12-29 s-Prashants-MacBook-Pro-b497c1a2: released to done/. Passed: round 2 VERDICT: PASS
