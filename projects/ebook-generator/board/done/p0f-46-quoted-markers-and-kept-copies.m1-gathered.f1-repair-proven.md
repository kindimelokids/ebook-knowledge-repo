---
id: p0f-46-quoted-markers-and-kept-copies.m1-gathered.f1-repair-proven
title: "Prove the repair: checks for modified, deleted, chmod, renamed and raced paths, and exact handling of quoted paths"
phase: 0
agent: implementer
status: done
modules: [factory/scripts/lib.sh, factory/scripts/tests/board-scripts.sh]
depends_on: []
repo: knowledge-repo
severity: High
parent: p0f-46-quoted-markers-and-kept-copies.m1-gathered
depth: 1
source: review of p0f-46-quoted-markers-and-kept-copies.m1-gathered round 2, 2026-12-29
created: 2026-12-29
claimed_by: s-Prashants-MacBook-Pro-b497c1a2
claimed_at: 2026-12-29T19:23:18+0530
branch: 
review_round: 2
review_lines: 1
---

# p0f-46-quoted-markers-and-kept-copies.m1-gathered.f1-repair-proven — fix surviving finding: repair-proven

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

Paste the reviewer's row and its concrete failure from `p0f-46-quoted-markers-and-kept-copies.m1-gathered`'s round-2 verdict,
**unedited**. Rewriting it is how a finding becomes a different, easier problem.

> | # | Severity | File:line | Finding | Concrete failure |
> |---|----------|-----------|---------|------------------|
> | 1 | High | board-scripts.sh 1126-1193, 1265-1286 (46m AC3); lib.sh:686, 691, 694, 696, 703 (`kr_repair`) | Every repair check uses a landed file that was **added**. No check covers a landed modification, a deletion, a mode change or a rename. No check covers the CAS on `update-ref` either. The pre-flight row "Each changed behaviour has a check that fails without the fix" is not true for these branches. The shipped code does them correctly (see Notes); nothing proves it. | Five mutants pass the whole suite: 751 ok, the same as the unmutated tree. (m-cas) drop `"$head"` from `update-ref`: if a user commit lands between `rev-parse HEAD` and `update-ref`, that commit (CONC) is dropped from master. It is then only in the reflog, and `conc.txt` is only staged. (m-del) make `--force-remove` a no-op: L deletes `del.txt`, the claim says "restored", and the next `claim c2` exits 0 with `del.txt` back on origin's tip. (m-mode) force mode 100644: L does `chmod +x exe.sh`, and origin's tip loses +x. Also surviving: (m-staged) without the staged-blob check, and (m-delchk) without the "landed deleted, and it is back here" check. |
>
> **Finding 2** (Medium; the coordinator, owner-delegated, 2026-12-29, carries it here with finding 1: it is a regression this card family introduced, since the pre-repair code held these paths and the repair now publishes a take-back):
>
> | # | Severity | File:line | Finding | Concrete failure |
> |---|----------|-----------|---------|------------------|
> | 2 | Medium (made worse by the repair; round 1 Low 6) | lib.sh:664-667, 683-697 | `diff-tree` runs without `-z`, so a path with `"`, `\` or a control character arrives C-quoted. `ls-tree` finds nothing for the quoted string, so `kr_repair` takes the path for "landed deleted". The absence checks then pass on the quoted name, `--force-remove` does nothing, and the repair "succeeds". The run writes no hold and says "restored ... nothing of yours is left only staged". This breaks invariants (b) and (c). | L adds `b\s.md`: the claim exits 1 with "restored", status is `A  "b\\s.md"`, no hold is written, and the next `claim c2` exits 0. Origin's tip lacks the file. L modifies `q"t.txt` and adds `norm.txt`: `norm.txt` is restored, `q"t.txt` stays only staged, and the next claim publishes the take-back. The pre-repair lib.sh (3ff4bac8) held both cases. Graded Medium only because such names are rare here. |

## Reproduction

```sh
# in a sandbox checkout of origin (as board-scripts.sh builds), the "landed first, then a -C HEAD on top" setup of
# "46 AC2" (S17), with the landed commit L changing something other than adding a plain file:
#   L modifies mod.txt / deletes del.txt / chmod +x exe.sh / renames old.txt to new.txt
#   L adds   b\s.md   or   modifies q"t.txt (and adds norm.txt)
# and, for the CAS: a wrapper of git that lands a user commit CONC between kr_repair's `rev-parse HEAD` and its `update-ref`.
factory/scripts/claim.sh c1; factory/scripts/claim.sh c2
```

Observed 2026-12-29 (round 2, on `1b5fa481`): the shipped code does the four kinds of change right, but five mutants of
`kr_repair` pass the whole suite (751 ok, as the unmutated tree): (m-cas) `"$head"` dropped from `update-ref`, so a commit
landing in the window is dropped from master and only staged; (m-del) `--force-remove` made a no-op; (m-mode) mode forced to
100644; (m-staged) no staged-blob check; (m-delchk) no "landed deleted, and it is back here" check. For `b\s.md` the claim
exits 1 with "restored", status is `A  "b\\s.md"`, no hold is written, and the next claim publishes the take-back; the
pre-repair `lib.sh` (`3ff4bac8`) held both cases.

## Acceptance criteria

- [x] AC1 — Finding 1: the repair has a check for each kind of landed change, each with the S17 setup (a landed commit L, then a `-C HEAD` on top of ours; refused; the file is in HEAD; `git status --porcelain` for it is empty; the next claim exits 0 and origin's tip has it exactly as L made it): **a modification** (content), **a deletion** (the file is gone from HEAD and from origin's tip, and not in the index), **chmod +x** (mode 100755 on origin's tip), **a rename** (old gone, new present with its content), and **the `update-ref` CAS**: a commit that lands between `kr_repair`'s `rev-parse HEAD` and its `update-ref` (a wrapper of git, as the "46" checks use) is not dropped; nothing is repaired over it, the hold is written, and its file is not left only staged.
- [x] AC2 — Each of the reviewer's five surviving mutants fails a check: (m-cas) drop `"$head"` from `update-ref`; (m-del) make `--force-remove` a no-op; (m-mode) force mode 100644; (m-staged) drop the staged-blob check (`have = want 0`); (m-delchk) drop the "landed deleted, and it is back here" check. The handoff log names, for each, the check that fails.
- [x] AC3 — Finding 2: paths are read exactly. `diff-tree` and `ls-tree` run with `-z` (NUL separated) and the hold file stores and reads paths without quoting, or any other way that handles `"`, `\`, tab, newline and non-ASCII exactly. A check for `b\s.md` (added) and for `q"t.txt` (modified) next to `norm.txt`: each is either repaired correctly (in HEAD, not only staged, the next claim publishes it) or held; **never** "restored" while the file is only staged; and a hold that has such a path lifts once it is put back and committed.
- [x] AC4 — The **class** is addressed: every place that reads a file name from git output or writes one to the hold file (`kr_refuse_taken`, `kr_repair`, `kr_hold_check`) is listed in the handoff log with what was found. (The symlink, the retry message and the "HEAD still takes it back" check are findings 3 to 5 and are on `p0f-46-quoted-markers-and-kept-copies.m2-gathered`, not here.)
- [x] AC5 — Every `factory/scripts/tests/*.sh` passes under /bin/bash 3.2.

If the finding is disputed, AC1 becomes "determine whether the finding is real,
with evidence"; closing with "it was not, and here is why" is a valid outcome.

## Files to load

| Path | Why |
|---|---|
| `factory/scripts/lib.sh` | `kr_refuse_taken`, `kr_repair`, `kr_hold_check` |
| `factory/scripts/tests/board-scripts.sh` | the "46m AC3" checks, to extend |
| `projects/ebook-generator/board/done/p0f-46-quoted-markers-and-kept-copies.m1-gathered.md` | the parent's round-2 verdict |

## Out of scope

- The parent card's other scope — it passed and is closed.
- Findings 3 to 5 of round 2 (symlinks, the retry message, "HEAD still takes it back") and round 1's Mediums 2-7 and Lows 6-8: `p0f-46-quoted-markers-and-kept-copies.m2-gathered`.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist (factory script card) on 2026-12-29, 0 items fixed (the checks below were written first and the code fixed to them; one slip of the checks themselves was fixed: a case reused a file an earlier case had already changed on origin).

| Checklist item | Evidence |
|---|---|
| Run every script in `factory/scripts/tests/` | all 8 under /bin/bash 3.2 on the final tree: see the handoff log |
| Each changed behaviour has a check that fails without the fix | failing first in `2a9c4580`: 11 "46f1" checks FAIL on the old `lib.sh` (r46-5, 6, 7: the quoted paths); green after `de25980c`. The five round 2 mutants (below) each fail a check |
| Refusals change nothing and name the way out | held cases say "not repaired" with the file and why, and name the hold file |
| Round 1 High 1 (the hold file read as "nothing held", then deleted) | `kr_hold_check` reads strictly. It reads the current format (records end in NUL, header first) and the one before this card (a line a record, `<blob><TAB><path>`; a path git had quoted is not read and stays held). A file that is empty, cut short (also with two records, the last one cut), has no header, has a record that is none, or has no record: kept, the refusal says "cannot be read" and how to look at it, and only the user deletes it. It is deleted by the script only after a clean read that finds nothing held. Failing first in `dd953c4b` (19 FAIL); green after. Mutants: the unreadable branch made "nothing held" (`rm -f; return 0`): 18 FAIL; old format not read: 3 FAIL; the last-byte check of the NUL format dropped: 1 FAIL (the two-record cut) |
| Round 1 Medium 2, Low 3 | not fixed here (`review-loop.md` Follow-up cards): appended verbatim to `p0f-46-quoted-markers-and-kept-copies.m2-gathered` as AC11, AC12 |
| Documented behaviour matches the script | `claim-protocol.md` describes repair and hold; it says nothing about how paths are stored, so no change |


## Review

- Reviewer agent: `reviewer-code`
- Round 1: 2026-12-29, fresh `reviewer-code` agent (Opus 5.5, high) — **not** a reviewer who graded either round of `p0f-46-quoted-markers-and-kept-copies.m1-gathered`

````
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High (regression: this card changed the hold file's format) | lib.sh:720-733 (`kr_hold_check`, the `while IFS= read -r -d '' rec` loop and the `rm -f "$f"` after it) | The loop runs only on a record that ends in NUL. A hold file with no NUL is read as "nothing held", and then it is deleted. That covers a hold written by the code before this card (line-based: `<blob><TAB><path>\n`), which is the upgrade path. It also covers a file cut short before its last NUL. This breaks invariant (b). Nothing checks the old format. | The pre-card lib.sh (`88f51441^`) holds: L adds `held.txt`, a hook puts `-C HEAD` on top of ours, and the user edits `held.txt`. The claim exits 1 with "not repaired", and `.git/factory-no-push` holds `0000…0<TAB>held.txt`. Then lib.sh is updated to `dd486cbe` (a pull brings it in; the refused commit survives a rebase). The next `claim.sh u2` exits 0 and prints "claimed u2", and the hold file is gone. Origin's tip lacks `held.txt`: the take-back is published. A probe of `kr_hold_check` gave the same result for a file whose last NUL is missing and for a file holding only the header ("LIFTED / file deleted"). |
| 2 | Medium | board-scripts.sh "46f1" r46-5..7; lib.sh:690, 725 (`path="${rec#*"$tab"}"`) | AC3 requires exact handling of a tab and a newline in a path, but no check uses either. Mutant m-tabhold (`#` changed to `##` at :725) and mutant m-tabrep (the same change at :690) both pass the whole suite: 816 ok, and the one failure is the environmental "27 AC2" described in Notes. The code is correct today. The checks AC3 lists (`b\s.md`, `q"t.txt`) are present. | Under m-tabhold, L modifies `mt<TAB>b.txt` and the user edits it again: held, "not repaired". The next `claim.sh w2` exits 0, and origin's tip has `mt<TAB>b.txt` = `base`, so L's change is taken back. On the shipped tree the same next claim exits 1. |
| 3 | Low | lib.sh:692 (`--literal-pathspecs`) | No check covers `--literal-pathspecs`. Mutant m-lit drops it and passes the whole suite. Without it the code fails safe: a false hold, nothing published. | Under m-lit, L modifies `z?.txt` next to `z1.txt`. The claim reports "z?.txt: what is staged is not what landed", holds the checkout, and leaves `z?.txt` only staged. The shipped tree repairs the same case ("restored", status clean). |

Notes: Reviewed dd486cbe (fix 88f51441, tests b99754a7). All 8 tests/*.sh pass (board-scripts 817 ok; chain, merge-card, session-identity 0; dry-run 0 unexpected; gate-records 613; any-tool, known-issues-rule exit 0). Failing first confirmed (11 "46f1" FAILs on pre-fix). Reviewer's 5 mutants caught (m-cas 4, m-del 6, m-mode 3, m-staged 2, m-delchk 2); m-tabhold, m-tabrep, m-lit survive (findings 2, 3). Probes on shipped tree exact for newline, tab, trailing newline, leading -, #, space, :, x^{tree}, globs; deleted-then-recreated held; 500 paths correct (93 s repair, 21 s hold check, under load); CRLF record and header-last still hold. S12-S15, S17, S19, S21 and 46/46m checks pass. Not checked: Linux, other git, real two-process race.
````

- Round 2: 2026-12-29, fresh `reviewer-code` agent (Opus 5.5, high)

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | lib.sh:737 (`[ "$last" = 0a ] \|\| bad=...`); board-scripts.sh:1424 | The check that an old-format file ends in a newline can be deleted, and the whole hold suite still passes. Mutant M4 replaces the test with `true`. The only check for this case is "an old record cut before its newline", which has one record, so the `n=0` "no record" guard catches it anyway. The NUL format has a check for two records with the last one cut short; the old format does not. The shipped code is correct. | Under M4, an old-format hold of `# h\n<base>\tmod.txt\n<blob>\tkeep.t` (two records, the held one cut short) gives LIFTED, and the file is deleted, so the take-back is published. On the shipped tree the same file is refused with "cannot be read" and kept. |
| 2 | Medium (pre-existing: the blob-only compare dates from eb485636; fails safe) | lib.sh:748-750 (`ob="${info%% *}"`, `[ "$cur" != "$ob" ]`) | `kr_hold_check` compares only the blob. The record now carries the mode that landed, but the check ignores it. When the landed change is only a mode change, the hold can never lift. Its message also stays false after the user has done exactly what it asks. | On the final code, L runs `chmod +x keep.txt` and edits `mod.txt`, and the user then edits `mod.txt` again, so both paths are held. The user checks out both files from L and commits; `git diff L HEAD` for them is empty and keep.txt is 100755. The next `claim.sh u2` still exits 1 with "it takes these files back: keep.txt". It runs only after the file is deleted by hand. |
| 3 | Low | lib.sh:746 | Mutants M8 (the `[[ "$info" =~ $rx ]]` test dropped) and M9 (`[ -z "$path" ]` dropped) both pass every hold check. Only a hand-corrupted file triggers them. The shipped code is correct. | Under M8, the old record `df96...aXX<TAB>keep.txt` gives LIFTED and the file is deleted. The shipped tree gives "cannot be read" and keeps the file. |
| 4 | Low | lib.sh:731 (`last="$(tail -c 1 "$f" \| ...)"` under `set -euo pipefail`) | An unreadable hold file stops the script through `set -e`, not through the "cannot be read" refusal. That refusal is the one that names the way out. | After `chmod 000 .git/factory-no-push`, the claim exits 1 and prints only `tail: …/factory-no-push: Permission denied`. The hold is kept and nothing is pushed, but the user is not told what the file is or how to go on. |
| 5 | Low | lib.sh:728 (`[ -f "$f" ] \|\| return 0`) | A hold path that is not a regular file is taken as "nothing held", without being parsed. No script ever writes one, so a user would have to make it. | A dangling symlink, a directory, a FIFO, or a symlink to `/dev/null` or to a directory at `.git/factory-no-push` gives rc=0: the push goes on, and the entry is left where it is. A symlink to a regular file is handled correctly: it holds, and lifting removes only the link. |

Notes: Reviewed a3ed37da (fix 64385680, checks 0f0f0eb4). Genuine upgrade: the pre-card lib.sh (eb485636) wrote a real old-format hold via S17; after upgrade the next claim was refused, stayed refused until both files were restored, then ran and the hold went. Quoted old path stays "cannot be read". Malformed files (binary junk, NUL in old format, trailing NUL, mid header, single NUL/LF, no header) all kept; duplicates hold; missing path holds; 2001 records correct. CRLF not graded (m2 AC5): an old-format CRLF hold lifts and is deleted when the landed change modified a file — m2 AC5 needs a check for that case. Deletion only in the lift after a clean read. Mutants: M1 20 FAIL, PRE-FIX 20 FAIL (failing-first confirmed), M6 4, M7 4, M2 3, M3 1, M5 1, M10 1; M4, M8, M9 survive. Final tree bash 3.2: any-tool 120, board-scripts 856/0, chain 151, merge-card 154, session-identity 67, known-issues-rule 18, gate-records 1, dry-run 0 unexpected. Not checked: Linux, other git versions.
````

Closure: Passed round 2; findings 1-5 to `p0f-46-quoted-markers-and-kept-copies.m2-gathered`

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-b497c1a2: created by split.sh from p0f-46-quoted-markers-and-kept-copies.m1-gathered round 2 (depth 1).
- 2026-12-29 s-Prashants-MacBook-Pro-b497c1a2: claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-b497c1a2: claimed; done. Failing checks `2a9c4580`, fix `de25980c` (ids before the final rebase). **AC1:** "46f1" cases r46-1 (modification), r46-2 (deletion), r46-3 (chmod +x), r46-4 (rename), each with the S17 setup (L lands, a `-C HEAD` goes on top of ours): refused, in HEAD, nothing staged, no hold, the next claim runs, origin's tip has it (mode 100755, old name gone). r46-8: a commit lands between the repair's `rev-parse HEAD` and its `update-ref` (a wrapper of git on `commit-tree`): it is in HEAD, nothing repaired, "not repaired" and a hold. r46-9 (staged is not what landed, the disk is) and r46-10 (landed deleted, the user made it again) are held. **AC2, the mutants and the check that fails for each:** m-cas (no `"$head"` on `update-ref`): r46-8 (4 checks: the raced commit is dropped from HEAD, no hold); m-del (`--force-remove` a no-op): r46-2 and r46-4 (6); m-mode (mode forced 100644): r46-3 (3); m-staged (no staged-blob check): r46-9 (2: repaired over the staged edit); m-delchk (no "back here" check): r46-10 (2). **AC3:** `kr_refuse_taken` reads `diff-tree -r -z`, writes a NUL-terminated record `<base blob> <mode> <blob><TAB><path>` per path to a list file; `kr_repair` reads the list and uses the landed mode and blob from it (no `ls-tree`, so no second quoting), `ls-files -s -z` with `--literal-pathspecs` for the index, `update-index --cacheinfo <mode> <blob> <path>` (three arguments, so a comma is no problem); the hold file is the same records after a `#` header record, read with `read -d ''`. Checks r46-5 (`b\s.md` and `é.txt` added) and r46-6 (`q"t.txt` modified, `norm.txt` added): repaired, in HEAD and on origin, nothing staged; r46-7 (`q"u.txt`, edited since): held, "not repaired", the next claim refused, then the staged file is committed and the next claim runs. **AC4, every place that handles a name from git:** `kr_refuse_taken` (`diff-tree`: was quoted, now `-z`), `kr_repair` (`ls-tree`: removed; `ls-files -s`: now `-z` and literal; `hash-object`, `update-index`: take the path as one argument, fine), `kr_hold_check` (hold file: was line-based, now NUL records; `rev-parse HEAD:<path>`: one argument, fine), `moved` list (the card's own paths, `grep -xF`, fine). **AC5:** every `factory/scripts/tests/*.sh` (all 8) under /bin/bash 3.2 on the final tree: board-scripts 817 ok, 0 failures; chain, merge-card, session-identity 0 failures; dry-run 0 unexpected; any-tool, gate-records, known-issues-rule exit 0. Not done here (m2): symlinks, the retry message, "HEAD still takes it back", round 1's Mediums 2-7 and Lows 6-8. Released to review/.
- 2026-12-29 s-Prashants-MacBook-Pro-b497c1a2: released to review/ (round 1). 
- 2026-12-29 s-Prashants-MacBook-Pro-b497c1a2: released to in-progress/. 
- 2026-12-29 s-Prashants-MacBook-Pro-b497c1a2: released to in-progress/ (round 1). Round 1 FAIL (verdict pasted above), one High. **Coordinator decision (owner-delegated): a hold file is never read as "nothing held" and never deleted unless it parses cleanly; the old line format is read.** Failing checks `dd953c4b`, fix after it (ids before the final rebase). Checks ("46f1 hold"): an old-format hold (header lines, then `<blob><TAB><path>` a line, as the code before this card wrote it) refuses the next claim, and lifts when HEAD no longer takes the file back, and the file goes; an old record with a quoted path and one cut before its newline are unreadable; a file cut before its last NUL, a header-only file, an empty file, a file with no header, a record that is none, and two records with the last cut: each keeps the hold, says "cannot be read", keeps the file; the good file put back holds as before; deleting it by hand lifts it. The old-format file the checks write is the printf of the code before this card (`kr_refuse_taken` / `kr_hold_write` at `eb485636`), read from its source, not produced by running it (the sandbox has no history). Mediums 2 and Low 3 of the round went to `p0f-46-quoted-markers-and-kept-copies.m2-gathered` (AC11, AC12; the old AC11 is AC13). Every `factory/scripts/tests/*.sh` (all 8) on the final tree under /bin/bash 3.2: board-scripts 856 ok, 0 failures; chain, merge-card, session-identity 0 failures; dry-run 0 unexpected; any-tool, gate-records, known-issues-rule exit 0. Released to review/ for round 2.
- 2026-12-29 s-Prashants-MacBook-Pro-b497c1a2: released to review/ (round 2). 
- 2026-12-29 s-Prashants-MacBook-Pro-b497c1a2: round 2 PASS (verdict pasted above). Findings 1 to 5 (Medium and Low) appended verbatim to `p0f-46-quoted-markers-and-kept-copies.m2-gathered` as AC13 to AC17. Factory script card: nothing to merge into ebook-app; the parent `p0f-46-quoted-markers-and-kept-copies.m1-gathered` was closed as a split earlier and records this card as its fix card. Released to done/.
- 2026-12-29 s-Prashants-MacBook-Pro-b497c1a2: released to done/. Passed: round 2 VERDICT: PASS
