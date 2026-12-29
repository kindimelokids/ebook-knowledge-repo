---
id: p0f-46-quoted-markers-and-kept-copies.m1-gathered.f1-repair-proven
title: "Prove the repair: checks for modified, deleted, chmod, renamed and raced paths, and exact handling of quoted paths"
phase: 0
agent: implementer
status: in-progress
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

- [ ] AC1 — Finding 1: the repair has a check for each kind of landed change, each with the S17 setup (a landed commit L, then a `-C HEAD` on top of ours; refused; the file is in HEAD; `git status --porcelain` for it is empty; the next claim exits 0 and origin's tip has it exactly as L made it): **a modification** (content), **a deletion** (the file is gone from HEAD and from origin's tip, and not in the index), **chmod +x** (mode 100755 on origin's tip), **a rename** (old gone, new present with its content), and **the `update-ref` CAS**: a commit that lands between `kr_repair`'s `rev-parse HEAD` and its `update-ref` (a wrapper of git, as the "46" checks use) is not dropped; nothing is repaired over it, the hold is written, and its file is not left only staged.
- [ ] AC2 — Each of the reviewer's five surviving mutants fails a check: (m-cas) drop `"$head"` from `update-ref`; (m-del) make `--force-remove` a no-op; (m-mode) force mode 100644; (m-staged) drop the staged-blob check (`have = want 0`); (m-delchk) drop the "landed deleted, and it is back here" check. The handoff log names, for each, the check that fails.
- [ ] AC3 — Finding 2: paths are read exactly. `diff-tree` and `ls-tree` run with `-z` (NUL separated) and the hold file stores and reads paths without quoting, or any other way that handles `"`, `\`, tab, newline and non-ASCII exactly. A check for `b\s.md` (added) and for `q"t.txt` (modified) next to `norm.txt`: each is either repaired correctly (in HEAD, not only staged, the next claim publishes it) or held; **never** "restored" while the file is only staged; and a hold that has such a path lifts once it is put back and committed.
- [ ] AC4 — The **class** is addressed: every place that reads a file name from git output or writes one to the hold file (`kr_refuse_taken`, `kr_repair`, `kr_hold_check`) is listed in the handoff log with what was found. (The symlink, the retry message and the "HEAD still takes it back" check are findings 3 to 5 and are on `p0f-46-quoted-markers-and-kept-copies.m2-gathered`, not here.)
- [ ] AC5 — Every `factory/scripts/tests/*.sh` passes under /bin/bash 3.2.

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

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist (factory script card) on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`
- Round 1: pending — **not** a reviewer who graded either round of `p0f-46-quoted-markers-and-kept-copies.m1-gathered`
- Round 2: pending — fresh

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-b497c1a2: created by split.sh from p0f-46-quoted-markers-and-kept-copies.m1-gathered round 2 (depth 1).
- 2026-12-29 s-Prashants-MacBook-Pro-b497c1a2: claimed.
