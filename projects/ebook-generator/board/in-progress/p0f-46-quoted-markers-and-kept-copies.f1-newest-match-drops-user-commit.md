---
id: p0f-46-quoted-markers-and-kept-copies.f1-newest-match-drops-user-commit
title: Fix surviving finding — newest-match-drops-user-commit
phase: 0
agent: implementer
status: in-progress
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

- [ ] AC1 — Given the reproduction, when it is run, then `claim s4` exits 0, both the claim and the notes commit are in HEAD and pushed, and `notes.txt` is committed, not only staged. The same for a user's `--fixup=HEAD` and `-C HEAD` commit made right after the script's own commit.
- [ ] AC2 — The **class** is addressed: the script's own commit is identified exactly, never by what a user's commit can share (message, paths, tree). Re-run every case of rounds 1 and 2: a sweeping commit before ours (refuses, file stays), an amend, a plain commit on top, a commit on top that quotes our message, `--fixup`, `-C`, two commits on top, and a hook that changes files. Invariant: no user commit is dropped from HEAD, and no user file is left only staged.
- [ ] AC3 — Each case has a regression check that fails without the fix.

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

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist (two kinds: name both) on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`
- Round 1: pending — **not** a reviewer who graded either round of `p0f-46-quoted-markers-and-kept-copies`
- Round 2: pending — fresh

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-b497c1a2: created by split.sh from p0f-46-quoted-markers-and-kept-copies round 2 (depth 1).
- 2026-12-29 s-Prashants-MacBook-Pro-b497c1a2: claimed.
