---
id: p0f-46-quoted-markers-and-kept-copies.m1-gathered
title: "p0f-46 leftovers: a check for the symlink half of finding 8, and where the SPLIT marker gate starts"
phase: 0
agent: implementer
reviewer: reviewer-code
status: review
severity: High
modules: [factory/scripts/lib.sh, factory/scripts/tests/board-scripts.sh]
depends_on: [p0f-46-quoted-markers-and-kept-copies, p0f-46-quoted-markers-and-kept-copies.f1-newest-match-drops-user-commit]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-b497c1a2
claimed_at: 2026-12-29T16:08:49+0530
branch: 
created: 2026-12-29
review_round: 1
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
- [x] AC3 — Round 1 Medium 3 and round 2 finding 2 of `p0f-46-quoted-markers-and-kept-copies.f1-newest-match-drops-user-commit` (High priority: it can publish the deletion of a user's file). When a commit lands before ours and ours is then amended or covered by a commit on top, HEAD keeps our commit, which was built from the old base and takes the landed file back; the user's file is then only in history and staged. Repair it (for example: apply the reverse of what ours took back on top of HEAD, or refuse without leaving the commit in HEAD), **and** make it hold across the next factory script run in that checkout: a later `claim.sh` or `release.sh` (S17: `claim s18`, S19: `release s19 todo`, after the refusal) must not push the refused commit. A check runs the second script and looks at origin's tip.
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

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist (factory script card) on 2026-12-29, 3 items fixed: the follow-up advice of `kr_undo_move` and `kr_take_back` ("To keep both") said a bare `git push` as well; the INDEX line count of `claim-protocol.md` drifted (`cleanup.sh` flagged it); a test of the card's own round used a commit subject that the second use of the helper could meet twice.

## Review

- Reviewer agent: `reviewer-code`
**What changed, per criterion** (failing checks first in `4f4afb57`, fix in `5c66ffe2`, ids before the final rebase)

| AC | Change | Checked by |
|---|---|---|
| AC1 | The check now makes a second worktree of the card's name, at a path that sorts after this checkout's own (git lists worktrees by path; the code takes the last match when `WT_ROOT` is not the resolved path), with the own one under a `FACTORY_WT_ROOT` that runs through a link | "46 AC4 ... its uncommitted file is found" / "... and named". Mutant `pwd -P` -> `pwd` on `WT_ROOT` (lib.sh:20): both fail (and "not stray as well"); on the fixed code they pass |
| AC2 | **Decided: the gate is the last `## Handoff log` heading outside a fence**, not any one above the marker. `card_verdicts` reads the card twice (first pass `log` finds that line); SPLIT/ACCEPTED count only below it. A card with no log heading counts none, as before | "46m AC2" (4 checks): a card whose review quotes `## Handoff log` and then `## Review — round 2 outcome: SPLIT`, unfenced: `done` is refused ("no closing record"), `split` is not refused, and the marker split.sh writes below the real log closes it. 3 of them fail on the old code |
| AC3 | **Decided: refuse and hold, not repair HEAD.** The refusal writes `.git/factory-no-push` (the git dir of the checkout): each path that landed first, with the blob the refused commit leaves it in. `require_clean_board` (first step of claim, release, split, before any pull or rebase) and `kr_push` die while HEAD still has any of those blobs; the file is removed by itself once none is left (files put back and committed, rebase, commit dropped), or by hand. Why this and not a repair: it never writes to the user's history or index, so no user commit can be dropped or rewritten; it does not depend on which commit is ours (it is effect-based: blobs, so a `pull --rebase` that rewrites ids, an amend that removed our token, or a lost reflog cannot lift it); a repair commit would have to apply a reverse patch that can conflict with later user edits, and would still publish the transient deletion. Cost: the user must act once | "46m AC3" for S17 (`claim` next, `-C HEAD` on top) and S19 (`release` next, amend with new words): the next script is refused, says why, origin's tip is unchanged; after the file is committed back the next claim runs and publishes it; after deleting the file by hand the next release runs and pushes. And with no reflog to prove which commit is ours (amend + `reflog expire --expire=now --all`): same hold. 14 checks fail on the old code |
| AC4 | `--grep="^<token>\$"` (a whole line), in `kr_own_commit` and in the fallback that now only finds what to hold | "46m AC4": a commit that holds our token plus a `7` lands first; the claim works, the file is in HEAD and on origin. Fails on the old code (file lost) |
| AC5 | `kr_own_commit <token>` reads the whole reflog of HEAD (`git log -g --grep`) and takes the oldest holder of the token; no count of entries before and after, so an empty or missing log, or entries that expire during the commit, cannot shift a window. If no entry holds it, nothing is ours: the script refuses ("not clear which commit"), drops nothing, and holds if that commit takes landed files back | "46m AC5": S12 (`logs/HEAD` missing), S13 (`reflog expire --expire=now`), S15 (one entry expires + amend), each with origin moving: refused, file in HEAD, nothing only staged, claim not on origin; S14 (expiry + `-C HEAD` on top): claim works, file in HEAD and on origin; every reflog wiped after an amend: refused, says not clear. All fail on the old code |
| AC6 | Nothing new in code; the check that fails without `-c core.logAllRefUpdates=always` | "46m AC6": `core.logAllRefUpdates=false` and no `.git/logs`: a plain claim works and is on origin (mutant m2, `-c` removed: both checks fail, because no entry is made and the script refuses); S21 (amend, origin moves): refused, file in HEAD, nothing only staged |
| AC7 | The refusals after a rejected push print `git -C <root> pull --rebase --autostash && git -C <root> push` (`kr_keep_it`), for "To keep it" and "To keep both" | "46m AC7" in both `amended` cases: the advice has `pull --rebase`, running it publishes, origin has the file. Fails on the old code |
| AC8 | Every `factory/scripts/tests/*.sh` under /bin/bash 3.2 | below |

Documents: `claim-protocol.md` (the `Factory-Move` paragraph; the hold file; the pull before the push), `factory/standards/INDEX.md` (its line count: ~220 -> ~250, so `cleanup.sh` sees no drift).

- Round 1: pending
- Round 2: pending (must be a **fresh** reviewer)

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-b497c1a2: filed from round 1 of `p0f-46-quoted-markers-and-kept-copies` (Low 3, Low 4); seeded after its round 2 split.
- 2026-12-29 s-Prashants-MacBook-Pro-b497c1a2: appended at the closure of `p0f-46-quoted-markers-and-kept-copies.f1-newest-match-drops-user-commit` (round 2 PASS): ACs 3-7 (Medium 3 widened with round 2 finding 2, Low 4, findings 1, 3, 4 verbatim). **Priority raised to High (`severity: High`):** finding 2 shows that a refused move whose commit takes back a landed user file is pushed, without a word, by the next `claim.sh` or `release.sh` in that checkout, so a user-file deletion can reach origin.
- 2026-12-29 s-Prashants-MacBook-Pro-b497c1a2: claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-b497c1a2: done. Failing checks `4f4afb57` (full suite on the old lib.sh: 47 real FAIL, 37 of them in the section run alone), fix `5c66ffe2` (ids before the final rebase). Declared files only, plus the two documents above (`claim-protocol.md`, `factory/standards/INDEX.md` line count), which describe the script; no app code. Scenarios S12-S15, S17, S19, S21 and the token case of the reviewer are in the suite; S16 (a real auto gc) is not (the gc timing is simulated by S14/S15, and the new code reads no window). Every `factory/scripts/tests/*.sh` under /bin/bash 3.2: board-scripts 719 ok, 0 failures; chain, session-identity 0 failures; dry-run 0 unexpected; any-tool, gate-records, known-issues-rule exit 0. Mutants: `pwd -P` removed (AC1 checks fail), `-c core.logAllRefUpdates=always` removed (AC6 checks fail). Not covered: a plain `git push` by hand (the hold file does not stop it; documented). Released to review/.
- 2026-12-29 s-Prashants-MacBook-Pro-b497c1a2: released to review/ (round 1). 
