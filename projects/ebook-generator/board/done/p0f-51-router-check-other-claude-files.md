---
id: p0f-51-router-check-other-claude-files
title: The router check reads every file Claude Code loads, and tolerates CRLF
phase: 0
agent: implementer
status: done
modules: [factory/scripts/tests/any-tool.sh, AGENTS.md]
depends_on: [p0f-48-any-tool-check-holes, p0f-48-any-tool-check-holes.m1-gathered, p0f-48-any-tool-check-holes.m2-gathered, p0f-48-any-tool-check-holes.m3-gathered, p0f-48-any-tool-check-holes.m4-gathered]
milestone: side
repo: knowledge-repo
severity: Medium
source: review of p0f-47 round 2, 2026-12-22 (finding 1, Medium; finding 2, Low)
claimed_by: s-Prashants-MacBook-Pro-b97dc851
claimed_at: 2026-12-30T16:17:33+0530
branch: 
created: 2026-12-22
review_round: 2
review_lines: 1
---

# p0f-51 — The router check reads every file Claude Code loads, and tolerates CRLF

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

`factory/scripts/tests/any-tool.sh` makes sure `CLAUDE.md` holds only `@AGENTS.md`, so that Claude Code
and other tools follow one router. But Claude Code also loads `.claude/CLAUDE.md`, `CLAUDE.local.md` and
`.claude/rules/*.md` (https://code.claude.com/docs/en/memory), and both repos have a committed `.claude/`.
Reproduced by the reviewer: each of those three saying "Never ask Amit." passes the check. And a CRLF
`CLAUDE.md` (`@AGENTS.md\r\n`, as a Windows checkout with `core.autocrlf=true` writes) fails it falsely.

## Acceptance criteria

- [ ] AC1 — A rule in `.claude/CLAUDE.md`, `CLAUDE.local.md` or any `.claude/rules/*.md` makes the check
  fail, each shown by a self-test case; the source URL for the list of files is in the script.
- [ ] AC2 — A `CLAUDE.md` of `@AGENTS.md` with CRLF line ends passes; a self-test case shows it.
- [ ] AC3 — `AGENTS.md` §Never names every file the check reads.
- [ ] AC4 — Every file in `factory/scripts/tests/` passes, under bash 3.2.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `factory/scripts/tests/any-tool.sh` | the script |
| `factory/standards/definition-of-done.md` §Factory — a script card | the gate |

## Out of scope

- Anything else in `p0f-47`'s review; each finding has its own card.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist and definition-of-done §Factory — a script card on 2026-12-30, 0 items fixed. Owner-delegated 2026-12-30: recommended option, for what an extra file may hold: the CLAUDE.md rule (only `@AGENTS.md`, blank lines aside), and each of the three may be absent. `.claude/rules/` is read recursively, since Claude Code loads rules from subfolders. Tests were committed first (6ff58bd8: 7 self-tests FAIL), then the fix (c4eebc0f); both ids are on origin/master (round 1 Medium 2 corrected them, a coordinator exception to rule 6). Round 1 fix, High 1 (symlinked rules): tests first (ea8cc52e: 4 self-tests FAIL, exit 1), then the fix (f4865d16: `find -L`, stderr dropped so a link loop ends; exit 0). Round 1 Medium 3 is filed as `p0f-51-router-check-other-claude-files.m1-subdir-claude-md` (8bc2cd38).

| AC | Evidence | Met? |
|---|---|---|
| AC1 | Self-tests "a rule in a linked .claude/rules folder / a linked .md file under .claude/rules / a linked subfolder of .claude/rules fails", "a linked file of only @AGENTS.md passes" and "a link loop under .claude/rules ends, and the rule beside it still fails" (round 1 High 1; the first three FAIL before the fix, pass after). Self-tests "a rule in .claude/CLAUDE.md / CLAUDE.local.md / .claude/rules/style.md / .claude/rules/sub/deep.md fails" (each fails before the fix, passes after); "an @AGENTS.md import in it passes"; "a non-.md file under .claude/rules is not read". The source URL (https://code.claude.com/docs/en/memory) is in the script header and above `other_claude_files`. | yes |
| AC2 | Self-tests "a CRLF CLAUDE.md of @AGENTS.md passes", "a CRLF .claude/CLAUDE.md of @AGENTS.md passes", and "a CRLF CLAUDE.md with a rule still fails". | yes |
| AC3 | `AGENTS.md` §Never names `CLAUDE.md`, `.claude/CLAUDE.md`, `CLAUDE.local.md` and `.claude/rules/*.md`. | yes |
| AC4 | `/bin/bash` 3.2.57, AI keys emptied, each of the 13 files in `factory/scripts/tests/` exits 0 at f4865d16 (round 1 re-run): any-tool (142 ok, 0 FAIL, both real repos agree), board-scripts (910 ok), chain (151), dry-run, fold-scope (34), gate-records, known-issues-rule (24), merge-card (154), pending-rule (27), pre-review (110), sandbox, session-identity, worktree-base (26). | yes |

`pre-review.sh` does not apply: no app worktree, no app code.

## Review

- Reviewer agent: `reviewer-code`
- Round 1:

````
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | factory/scripts/tests/any-tool.sh:86 (`other_claude_files`, the `find "$r/.claude/rules" -name '*.md' -type f` line) | AC1 says any `.claude/rules/*.md` fails the check, but symlinked rules are never read. `find` without `-L` does not follow a symlinked `.claude/rules` directory or a symlinked subfolder, and `-type f` drops symlinked `.md` files. Claude Code's memory docs say symlinks in `.claude/rules/` are resolved and loaded normally. Both repos already symlink their `.claude/` entries: ebook-app `.claude/agents` points to `../../knowledge-repo/factory/agents`, and the same goes for skills. So a symlink is the likely way this project would add rules, and there is no self-test for it. | I tried three layouts in a scratch repo, each holding "Never ask Amit." in a linked `.md`: (a) `.claude/rules -> ../shared`, (b) `.claude/rules/linked.md -> ../../shared/x.md`, (c) `.claude/rules/team -> ../../shared`. Running the head `any-tool.sh <scratch>` printed `ok routers agree` and exited 0 every time. |
| 2 | Medium | projects/ebook-generator/board/review/p0f-51-router-check-other-claude-files.md (Pre-flight paragraph) | The pre-flight names its evidence commits as `0626bf61` (tests first) and `92eece5f` (fix). Neither is on origin/master. They exist only in the diverged knowledge-repo-p4-36 checkout. The same changes landed on origin as `6ff58bd8` and `c4eebc0f`, with the same `git patch-id`. | Anyone checking the "tests committed first" evidence, at round 2 or later, gets `fatal: Not a valid object name 0626bf61` from any clone except p4-36. |
| 3 | Medium | factory/scripts/tests/any-tool.sh:4-7 (header); card title | The title and header say the check covers "the other files Claude Code loads", but it misses one kind: a `CLAUDE.md` in a subdirectory. Claude Code loads those when it reads files in that folder. AC1 lists only three paths, so this is outside AC1, but the script header claims the list is complete. Not a defect in this card's ACs. It needs a follow-up card. | A scratch repo with `sub/CLAUDE.md` saying "Never ask Amit." passes the check. |

Notes:
- Card commits on origin/master: e763150a (claim), 6ff58bd8 (tests), c4eebc0f (fix), d1ff1490, 7153faff, 724dd9ea (release to review/).
- At 6ff58bd8 `any-tool.sh` exits 1 with 7 self-test FAILs; at c4eebc0f and at head it exits 0.
- AC2-AC4 met; AC1 met for regular files only (finding 1). All 13 files in `factory/scripts/tests/` exit 0 under /bin/bash 3.2.
- `CLAUDE.md` is exactly `@AGENTS.md\n`. Diff touches only `factory/scripts/tests/any-tool.sh` and `AGENTS.md`.
- Not verified: that Claude Code follows symlinks under `.claude/rules/` (https://code.claude.com/docs/en/memory, not fetched).
````

- Round 2:

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| (none) | - | - | No Critical or High remains. Round 1 High 1 is fixed in the file (`factory/scripts/tests/any-tool.sh`, `other_claude_files`: `find -L ... 2>/dev/null`). | - |

Notes:
- At ea8cc52e, /bin/bash 3.2.57: exit 1 with 4 FAILs (linked rules folder, linked `.md`, linked subfolder, link loop). At head: exit 0, 142 ok.
- Reviewer's own scratch repos: every linked layout and link chain holding a rule fails the check, naming the file; a linked `@AGENTS.md` file passes; every link-loop shape terminates in seconds and still reports the real rule beside it; dangling links exit 0 cleanly. Both real repos pass.
- Silently ignoring a link loop hides no rule file: find drops only paths back into a directory it is already inside, and a never-resolving loop holds no file.
- Medium, no card needed: `2>/dev/null` also drops other find errors (an unreadable subfolder), but Claude Code could not read such a rule either.
- Not verified: Claude Code following symlinks under `.claude/rules/` (following them is the safe direction); other test files not re-run (diff touches only `any-tool.sh`).
````

Closure: Passed. No new findings; round 1 High 1 (symlinked rules) fixed, Medium 2 folded in (commit ids), Medium 3 filed as `p0f-51-router-check-other-claude-files.m1-subdir-claude-md`.

## Handoff log

- 2026-12-22 s-Prashants-MacBook-Pro-312bee73: filed from `p0f-47` round 2. No card waits for it.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: coordinator edit 2026-12-29 (p5-11 round 1, High 4): modules were `[]`; now `factory/scripts/tests/any-tool.sh`, `AGENTS.md`, because AC1-AC2 change any-tool.sh, AC3 edits AGENTS.md §Never; `depends_on` gains `p0f-48-any-tool-check-holes` (they share a module). No criterion changed.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: `depends_on` gains `p0f-48-any-tool-check-holes.m2-gathered` (both edit `any-tool.sh`; coordinator's ordering).
- 2026-12-29 s-Prashants-MacBook-Pro-29c28627: depends_on gained `p0f-48-any-tool-check-holes.m3-gathered` (was: `...m2-gathered` as the last). m3 edits `any-tool.sh`'s name check, the file this card edits too, so running them apart would conflict; coordinator's call, recorded here.
- 2026-12-29 s-Prashants-MacBook-Pro-29c28627: depends_on gained `p0f-48-any-tool-check-holes.m4-gathered`. m4 rewrites how `names_in` matches (it normalises each line first) in `any-tool.sh`, the file this card edits, and this card's new file list feeds `names_in`; the two cards would conflict if run apart. Kept `m3-gathered` in the list (m4 depends on it). Choice: re-point by adding, not replacing.
- 2026-12-30 s-Prashants-MacBook-Pro-b97dc851: claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-b97dc851: released to review/ (round 1). 
- 2026-12-30: round 1 FAIL (High 1 symlinked rules, Medium 2 commit ids, Medium 3 subfolder CLAUDE.md). High 1 fixed, tests first (ea8cc52e, f4865d16). Medium 2 folded in as a coordinator exception to rule 6 (Pre-flight ids now the ones on origin). Medium 3 filed as `p0f-51-router-check-other-claude-files.m1-subdir-claude-md`.
- 2026-12-30 s-Prashants-MacBook-Pro-b97dc851: released to in-progress/. round 1 FAIL
- 2026-12-30 s-Prashants-MacBook-Pro-b97dc851: released to review/ (round 2). 
- 2026-12-30: round 2 PASS. Closed.
- 2026-12-30 s-Prashants-MacBook-Pro-b97dc851: released to done/. round 2 PASS
