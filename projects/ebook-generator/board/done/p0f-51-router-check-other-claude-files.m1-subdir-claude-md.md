---
id: p0f-51-router-check-other-claude-files.m1-subdir-claude-md
title: "The router check reads a CLAUDE.md in a subfolder, or the script header stops claiming every file Claude Code loads"
phase: 0
agent: implementer
reviewer: reviewer-code
status: done
modules: [factory/scripts/tests/any-tool.sh]
depends_on: [p0f-51-router-check-other-claude-files]
milestone: side
repo: knowledge-repo
severity: Medium
source: review of p0f-51-router-check-other-claude-files round 1, 2026-12-30 (finding 3, Medium)
claimed_by: s-Prashants-MacBook-Pro-7bb55926
claimed_at: 2026-12-31T00:33:12+0530
branch: 
created: 2026-12-30
review_round: 1
review_lines: 1
---

# p0f-51-router-check-other-claude-files.m1-subdir-claude-md — a subfolder CLAUDE.md

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)
8. [Round 1 finding](#round-1-finding-p0f-51-router-check-other-claude-files-2026-12-30-medium)

## Goal

Source: `p0f-51-router-check-other-claude-files` round 1, finding 3 (Medium), verbatim below. The check's
header and that card's title say it covers "the other files Claude Code loads", but a `CLAUDE.md` in a
subfolder (which Claude Code loads when it reads files in that folder) is not read. Runs after
`p0f-51-router-check-other-claude-files` closes (same file).

## Acceptance criteria

- [x] AC1 — A rule in a `CLAUDE.md` in any subfolder of a repo makes the check fail, shown by a self-test
  case (a subfolder at one level and one deeper, a symlinked one, and one under `node_modules/` or `.git/`
  that is left out, if the card decides to leave those out and says so in the script header). Every such
  file is held to the CLAUDE.md rule: only `@AGENTS.md`, blank lines aside.
  Or the card records, in the script header, why a subfolder `CLAUDE.md` is not read, and drops "every" /
  "the other files Claude Code loads" from the header and from `AGENTS.md` §Never wherever they claim a
  complete list.
- [x] AC2 — `AGENTS.md` §Never names the files the check reads, including this one if AC1 reads it.
- [x] AC3 — Every file in `factory/scripts/tests/` passes under bash 3.2, the new self-tests failing first.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `factory/scripts/tests/any-tool.sh` | the script, `other_claude_files` |
| `factory/standards/definition-of-done.md` §Factory — a script card | the gate |

## Out of scope

- Symlinks under `.claude/rules/` (fixed on `p0f-51-router-check-other-claude-files`, round 1 High 1).

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist on 2026-12-31, 1 item fixed (the self-test
  link loop first pointed at a missing path; the new checks were proved to fail without the fix: 7 FAIL).

`release.sh <id> review` refuses without this: see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-code`
- Round 1:

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Low | factory/scripts/tests/any-tool.sh:85-97 (`other_claude_files`) | `find -L` follows any symlink. A link that points out of the repo or to `node_modules` under another name gets walked, and the prune is by name only. | In a probe tree: `up -> ..` walked the parent folder and reported `up/outside/x/CLAUDE.md`. `nm -> node_modules` reported `nm/p/CLAUDE.md`. Neither link exists in the real repos, so nothing fails today. It finished in 0.01s with BSD find and gave no false result on the current repos. |

Notes:
- Full review of commit f495b53a (any-tool.sh plus AGENTS.md §Never).
- any-tool.sh under /bin/bash 3.2.57: 158 ok, 0 FAIL, in 24s; removing the new `find` lines fails exactly the 7 new self-tests.
- Other suites passed with 0 FAIL: board-scripts, chain, dry-run, fold-scope, gate-records, known-issues-rule, merge-card, pending-rule. Not run: pre-review, sandbox, session-identity, worktree-base (none refers to any-tool.sh).
- Link loops: BSD find stops without hanging; the new find takes 0.02s on ebook-app and 0.01s on knowledge-repo.
- Skips hide only package or git files; lowercase `claude.md` is a recorded accepted limitation.
- AGENTS.md stays a router (62 lines); the out-of-module edit is required by AC2 and is acceptable.
````

- Low 1 accepted (coordinator 2026-12-31: no such link exists; the header already records the prune limits). The header's ACCEPTED LIMITATION note now also says `find -L` walks any link, so a link out of the repo is read; `any-tool.sh` re-run under /bin/bash 3.2: 158 ok, 0 FAIL.
- Closure: Passed (round 1 `VERDICT: PASS`, one Low accepted), 2026-12-31.

## Handoff log

- 2026-12-30: filed from `p0f-51-router-check-other-claude-files` round 1, finding 3.

## Round 1 finding (p0f-51-router-check-other-claude-files, 2026-12-30, Medium)

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 3 | Medium | factory/scripts/tests/any-tool.sh:4-7 (header); card title | The title and header say the check covers "the other files Claude Code loads", but it misses one kind: a `CLAUDE.md` in a subdirectory. Claude Code loads those when it reads files in that folder. AC1 lists only three paths, so this is outside AC1, but the script header claims the list is complete. Not a defect in this card's ACs. It needs a follow-up card. | A scratch repo with `sub/CLAUDE.md` saying "Never ask Amit." passes the check. |
- 2026-12-31 s-Prashants-MacBook-Pro-7bb55926: claimed.
- 2026-12-31 s-Prashants-MacBook-Pro-7bb55926: AC1 by reading, not by dropping the claim: `other_claude_files`
  now also lists every `CLAUDE.md` and `CLAUDE.local.md` in a subfolder (`find -L`, so a linked folder is
  followed and a loop ends), pruning `node_modules/` and `.git/` (said in the header), and never the root
  files twice. 16 new self-tests (one level, three deep, a path with a space, under `.claude/agents/`, a
  subfolder `CLAUDE.local.md`, a linked folder, a link loop, `node_modules/` and `.git/` at root and one deep
  left out, `claude.md` not read, root files reported once); without the fix 7 of them FAIL. Header records
  the exact-name limit (a lowercase `claude.md` is not read). AC2: `AGENTS.md` §Never names the subfolder
  files. AC3: every file in `factory/scripts/tests/` passes under /bin/bash 3.2 (any-tool.sh 158 ok, 0 FAIL).
- 2026-12-31 s-Prashants-MacBook-Pro-7bb55926: released to review/ (round 1). subfolder CLAUDE.md / CLAUDE.local.md now checked; 16 new self-tests, all tests/*.sh 0 FAIL under bash 3.2
- 2026-12-31 s-Prashants-MacBook-Pro-7bb55926: released to done/. round 1 PASS
