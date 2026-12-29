---
id: p0f-48-any-tool-check-holes
title: Close the holes in any-tool.sh's Claude-name check
phase: 0
agent: implementer
status: done
modules: [factory/scripts/tests/any-tool.sh]
depends_on: []
repo: knowledge-repo
severity: Medium
source: review of p0f-47 round 1, 2026-12-21 (finding 2, Medium)
claimed_by: s-Prashants-MacBook-Pro-29c28627
claimed_at: 2026-12-29T12:27:23+0530
branch: 
created: 2026-12-22
review_round: 1
review_lines: 1
---

# p0f-48 — Close the holes in any-tool.sh's Claude-name check

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Evidence](#evidence) — which check proves which criterion
6. [Pre-flight](#pre-flight)
7. [Review](#review)
8. [Handoff log](#handoff-log)

## Goal

`factory/scripts/tests/any-tool.sh` checks that no rule names a Claude-only tool except as Claude Code's way to do it. It can pass without checking anything: it splits file paths on spaces and skips the pieces in silence, and its pattern is case-sensitive and needs backticks around `Agent`. Reproduced by the reviewer: a checkout at a path with a space, with ``Ask with `AskUserQuestion`.`` planted in an agent file, passes; so does "Dispatch a Subagent with the Agent tool." in an agent file.

## Acceptance criteria

- [ ] AC1 — In a checkout whose path holds a space, a Claude-only name planted off a Claude Code line makes the check fail. A self-test case shows it.
- [ ] AC2 — "Subagent", "subagent" and "the Agent tool" without backticks are found as well; ordinary words such as an "Agent" column heading are not. Self-test cases show both.
- [ ] AC3 — The check says how many files it read, and fails when it read none.
- [ ] AC4 — Every file in `factory/scripts/tests/` passes, under bash 3.2.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `factory/scripts/tests/any-tool.sh` | the script |
| `factory/standards/definition-of-done.md` §Factory — a script card | the gate |

## Out of scope

- Anything else in `p0f-47`'s review; each finding has its own card.

## Evidence

All checks are self-test cases in `factory/scripts/tests/any-tool.sh`. They failed in `8569360` (tests first) and pass in `2050239`.

| AC | Check (label in the script) | Result |
|---|---|---|
| AC1 | "a Claude name in a checkout with a space in its path fails" | failed before, passes now |
| AC2 | "... and so does: Dispatch a Subagent with the Agent tool." / "Use the Agent tool here." / "Ask with askuserquestion." fail the check; "an Agent column heading passes" | first, third and fourth failed before (`8569360`; "Dispatch a subagent." passed); all pass now (corrected 2026-12-29 by `p0f-48-any-tool-check-holes.m1-gathered`; it said "first and third failed before") |
| AC3 | "a repo with files reports a count of 3"; "a repo with no files read fails"; the real-repo label ends "(46 files read)" | failed before (no `count_files`, `names_in`), pass now |
| AC4 | every `factory/scripts/tests/*.sh` run under `/bin/bash` (3.2.57): any-tool, board-scripts, chain, dry-run, gate-records, known-issues-rule, sandbox, session-identity | all exit 0, no FAIL line |

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist (factory script card) on 2026-12-29, 1 item fixed
      (a `-i` match on `agent tool` is anchored to `the`/backtick so "agentic tool" and column headings do not trip it).

## Review

- Reviewer agent: `reviewer-code`
- Round 1: **PASS**, 2026-12-29, independent `reviewer-code` agent (Opus 5.5, high)

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | projects/ebook-generator/board/review/p0f-48-any-tool-check-holes.md (Evidence; handoff log) | The card gives `db308f23` and `47fb688b` as the tests-first and fix commits. Neither exists in the repo. The real commits are `8569360` and `2050239`; the hashes most likely changed when the push was rebased. | A round-2 reviewer or auditor running `git show db308f23` gets "Not a valid object name", so the tests-first evidence cannot be found from the card. |
| 2 | Medium | factory/scripts/tests/any-tool.sh:17 | Some spellings of the names the script says it checks are still missed: "Agent tool" with no "the" and no backticks, "sub-agent" with a hyphen, and the plural "the Agent tools". The card's AC2 only requires "the Agent tool", so this does not fail AC2. | An agent file with "Use Agent tool to dispatch." or "Spawn a sub-agent." and no Claude Code on the line passes the check (probed on a scratch repo). |
| 3 | Medium | projects/ebook-generator/board/review/p0f-48-any-tool-check-holes.md (Evidence, AC2 row) | The evidence says the first and third AC2 cases failed before the fix. On `8569360` the first, third and fourth failed ("Ask with askuserquestion." as well). Only "Dispatch a subagent." passed. | A reader comparing the card with the tests-first run sees a different result from the one recorded. |
| 4 | Low | factory/scripts/tests/any-tool.sh:17 | The case-insensitive `(the |`)agent`? tool([^[:alnum:]]|$)` matches lowercase everyday wording ("the agent tool") and treats a following hyphen as a word end. Neither repo has such a line today. | "Whatever the agent tool is, read AGENTS.md first." in a neutral rule would be flagged. |

Notes: Scope: diffs of 8569360 and 2050239, the script at 4872e0d, factory/INDEX.md:92, AGENTS.md:59 and the card; the diff touches only the declared module (plus the card). Tests-first run (8569360, /bin/bash 3.2.57): 6 FAIL, exit 1. Release run (4872e0d): any-tool.sh 21/21 against itself and ../ebook-app, and against the live knowledge-repo; all 8 test scripts exit 0. AC1 end to end on a spaced path. Mutations each caught (word-split paths, drop -i, drop "the ", remove zero-file line, wrong count_files, widen to bare "agent"). False positives: none in either repo. Zero files cannot break a correct run.
````

Closure: Passed. Findings 1-4 to `p0f-48-any-tool-check-holes.m1-gathered`.
- Round 2: pending (only after a round-1 FAIL; a fresh reviewer)

## Handoff log

- 2026-12-22 s-Prashants-MacBook-Pro-312bee73: filed from `p0f-47` round 1. No card waits for it.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: coordinator edit 2026-12-29 (p5-11 round 1, High 4): modules were `[]`; now `factory/scripts/tests/any-tool.sh`, because AC1-AC3 change any-tool.sh. No criterion changed.
- 2026-12-29 s-Prashants-MacBook-Pro-29c28627: claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-29c28627: done: `names`/`files_of` replaced by `files_of`, `count_files`, `names_in` (reads paths line by line, so spaces are kept; case-insensitive; `the Agent tool` with or without backticks; fails on zero files; the real-repo label says how many were read). Tests first in `8569360`, fix in `2050239`. All 8 scripts in `factory/scripts/tests/` pass under bash 3.2.57. Next: independent review.
- 2026-12-29 s-Prashants-MacBook-Pro-29c28627: released to review/ (round 1). done: tests first 8569360, fix 2050239; all factory tests pass; next: independent review
- 2026-12-29 s-Prashants-MacBook-Pro-29c28627: released to done/. Passed: round 1 VERDICT: PASS
- 2026-12-29 s-Prashants-MacBook-Pro-29c28627: record correction after closure (`p0f-48-any-tool-check-holes.m2-gathered` AC2, from `m1-gathered`'s AC3): the Evidence AC2 cell said "first and third failed before"; on `8569360` the first, third and fourth failed ("Ask with askuserquestion." too) and only "Dispatch a subagent." passed. The cell now says so, dated, with the old wording quoted.
