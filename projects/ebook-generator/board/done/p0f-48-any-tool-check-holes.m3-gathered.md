---
id: p0f-48-any-tool-check-holes.m3-gathered
title: "any-tool.sh name check m3: title-case Tool, emphasis on one word, whitespace/hyphen between the words, report the original line"
phase: 0
agent: implementer
reviewer: reviewer-code
status: done
modules: [factory/scripts/tests/any-tool.sh]
depends_on: [p0f-48-any-tool-check-holes.m2-gathered.f1-no-opening-exemption]
repo: knowledge-repo
severity: Medium
source: review of p0f-48-any-tool-check-holes.m2-gathered.f1-no-opening-exemption round 1, 2026-12-29 (findings 1-4)
claimed_by: s-Prashants-MacBook-Pro-29c28627
claimed_at: 2026-12-29T16:09:01+0530
branch: 
created: 2026-12-29
review_round: 1
review_lines: 1
---

# p0f-48-any-tool-check-holes.m3-gathered — any-tool.sh name check m3

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Gathered: findings 1-4 (3 Medium, 1 Low) of `p0f-48-any-tool-check-holes.m2-gathered.f1-no-opening-exemption` round 1
(PASS), verbatim on that card's §Review and as the criteria below. Implementer: Sonnet, high effort. Reviewer:
`reviewer-code`, Opus, high effort.

Loud over-matching preferred (coordinator decision 2026-12-29). Match "Agent tool" case-insensitively on "tool" when
"Agent" is capitalised; tolerate emphasis on either word; normalise whitespace/hyphen between the words; report the
original line.

## Acceptance criteria

- [x] AC1 — Finding 1 (Medium), verbatim: `factory/scripts/tests/any-tool.sh:30` (`NAMES_S`), header :10-16 — `NAMES_S` only matches a lowercase "tool". So a title-case or all-caps spelling of the tool name passes silently. The header says "Nothing is exempt" and does not list this case among the forms that are not matched. This came from the m1 card (`b3a5b1b0`/`5ff572d8`), not from the f1 card. The original `20502392` flagged both spellings. *Concrete failure:* In an agents file with no "Claude Code" on the line, "Use the Agent Tool here." and "## Agent Tool" print ok at `e036b664`. So does "Use the AGENT TOOL here.". `20502392` gives FAIL for "the Agent Tool" and "the AGENT TOOL".
- [x] AC2 — Finding 2 (Medium), verbatim: `factory/scripts/tests/any-tool.sh:30`, header :11 — Emphasis on "Agent" alone breaks the match. The header says the tool is matched "after bold", but that only holds when the bold covers both words ("**Agent tool**"). The same name in backticks ("`Agent` tool") is caught. This miss existed at every earlier version (`20502392`, `5ff572d8`). *Concrete failure:* "Use the **Agent** tool here.", "Use the *Agent* tool here." and "Use the _Agent_ tool here." all print ok. The factory's markdown uses bold a lot, so a rule written this way reaches Codex unflagged.
- [x] AC3 — Finding 3 (Medium), verbatim: `factory/scripts/tests/any-tool.sh:56-57`, self-test :128-129 — The defect report prints the copy with URLs removed, not the original line. AC3 of the f1 card asks for "the original line, not an altered copy", and the self-test is labelled "prints the original line". That holds only for lines without a URL or other change. This predates the f1 card (URL blanking came in at `5ff572d8`). *Concrete failure:* "Spawn with the Agent tool (https://code.claude.com/docs/en/sub-agents)." is reported as `y.md:1:Spawn with the Agent tool ().` and "See https://x.y/a\|AskUserQuestion\|" as `y.md:1:See \|AskUserQuestion\|`. A mutation that strips leading whitespace from the printed copy gives 0 FAIL, so the check only covers one plain line.
- [x] AC4 — Finding 4 (Low), verbatim: `factory/scripts/tests/any-tool.sh:30` — Whitespace and hyphen variants between the two words are not matched. All earlier versions miss them too. *Concrete failure:* "Use the Agent tool here." written with a non-breaking space (U+00A0), with two spaces, with a tab, or as "Agent-tool" prints ok. No such line exists in either repo today.
- [x] AC5 — Every file in `factory/scripts/tests/` passes under bash 3.2, and each of AC1-AC4 has a self-test case that
  failed before the change. Both real repos are run; a real line that now fails is neutral prose, so it is reworded
  and each edit is listed in the handoff log. Keep: no opening is exempt (the f1 decision); lowercase "the agent tool",
  "Agent tool-use" and "non-Agent tool" still pass (m1 AC4).

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `factory/scripts/tests/any-tool.sh` | the script |
| `board/done/p0f-48-any-tool-check-holes.m2-gathered.f1-no-opening-exemption.md` §Review | the findings |
| `factory/standards/definition-of-done.md` §Factory — a script card | the gate |

## Out of scope

- The router check (`p0f-51-router-check-other-claude-files`); it depends on this card because both edit `any-tool.sh`.
- A name split across two lines ("the Agent" / "tool"): a line-based check cannot see it.
- Lowercase "agent tool" in everyday prose (m1 AC4 decision).

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist on 2026-12-29, 1 item fixed
  (the header still said "capitalised ... tool(s)" and did not list the new forms; rewritten). Walked: factory script card
  (every script in `factory/scripts/tests/` run under `/bin/bash` 3.2.57, each changed behaviour has a check that failed
  first, no flags or exit codes changed). The card changes only `factory/scripts/tests/any-tool.sh`.

AC-to-evidence (commits as pushed; checks are self-test cases in `factory/scripts/tests/any-tool.sh`; tests first `119f1b3e`: 19 FAIL, fix `ff8fe2d2`: 0 FAIL):

| AC | Evidence |
|---|---|
| AC1 | "Use the Agent Tool here.", "## Agent Tool", "Use the AGENT TOOL here.", "Use the Agent TOOLS here." failed in `119f1b3e`, pass in `ff8fe2d2`. `NAMES_S` is `(^\|[^[:alnum:]-])A(gent\|GENT)SEP[Tt][Oo][Oo][Ll][Ss]?_*(...)`: "Agent" capitalised or in capitals, "tool" in any case. Lowercase "the agent tool", "Agent tool-use", "A non-Agent Tool reads it.", "The Agent Toolkit", "The Agent tool_use loop", "Agent \| Tool" still pass. |
| AC2 | "**Agent** tool", "*Agent* tool", "_Agent_ tool", "Agent **tool**", "_Agent tool_", "`agent` **tool**", "**AGENT TOOL**" failed first, pass now (`SEP` allows `*`, `_` and a backtick between the words; the trailing `_*` allows a closing underscore; `NAMES_I`'s backticked `agent` uses the same `SEP`). |
| AC3 | The report now prints line `n` of the file as read, not the URL-blanked copy: matches are found in the stripped copy (same line numbers), then each line is printed with `sed -n`. Self-tests "the report prints as written" for a URL line, a `\|`-after-URL line and an indented line with a URL: all three failed first (the third also holds leading blanks). Mutation: print the stripped copy again: 3 FAIL. |
| AC4 | "Agent" + NBSP (U+00A0) + "tool", two spaces, a tab, "Agent-tool", "Agent - Tool" failed first, pass now (`SEP` = NBSP, `[:space:]`, `-`, `*`, `_`, backtick, one or more). Mutations: drop `*_` from `SEP`: 5 FAIL; match "tool" in lowercase only: 7 FAIL; drop "AGENT": 2 FAIL. |
| AC5 | All 8 `factory/scripts/tests/*.sh` exit 0 under `/bin/bash` (3.2.57) at `10643f59` (rebased as `ff8fe2d2`; the only change since is the board). `any-tool.sh`: 0 FAIL on this checkout (46 files read) and `../ebook-app` (2 files read), so no real line was reworded (none to list). The 19 new cases failed first in `119f1b3e`. |

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-code`
- Round 1: **PASS**, 2026-12-29, independent `reviewer-code` agent (Opus 5.5, high)

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Low | factory/scripts/tests/any-tool.sh:32 (`SEP`), header :12-19 | `SEP` lets emphasis marks (`*`, `_`, backtick) sit on one word, but not quotes or other markup on "Agent" alone. This is the same class as m2.f1 finding 2. The header says the tool is matched "after ... quotes" and "Nothing is exempt", and its "Not matched" list leaves these forms out. All earlier versions miss them too, and no such line is in either repo today. | In an agents file with no "Claude Code" on the line, each of these prints ok at `ff8fe2d2`: `Use the "Agent" tool here.`, `Use the 'Agent' tool here.`, `Use the “Agent” tool here.` (curly quotes), `Use the <b>Agent</b> tool here.`, `Use the [Agent](x) tool here.`, `Use the ~~Agent~~ tool here.` and `Use the (Agent) tool here.`. |
| 2 | Low | factory/scripts/tests/any-tool.sh:32 (`SEP`) | Separators other than ASCII whitespace, NBSP and hyphen are not matched. Thin space (U+2009) and narrow NBSP (U+202F) are matched only in a UTF-8 locale; this shell's default is C. No such line exists in either repo today. | Each of these prints ok: `Agent&nbsp;tool`, `Agent` + zero-width space (U+200B) + `tool`, with or without a following space, an en dash (`Agent–tool`), an em dash (`Agent — tool`) and a non-breaking hyphen (U+2011). Under `LC_ALL=C`, U+2009 and U+202F print ok as well; under en_US.UTF-8 they give FAIL. |

Notes: Commits 119f1b3e (tests first) and ff8fe2d2 (fix) change only any-tool.sh; later commits only the card. All 4 ACs met. 119f1b3e gives exactly 19 FAIL; ff8fe2d2 0 FAIL in C, en_US.UTF-8 and C.UTF-8. 65 probe lines: all earlier must-flag forms still flagged. Agent/tool across lines out of scope. Deliberate passes sound; "non-**Agent** tool" flagged (loud, harmless). 7-line awkward file: every report line byte-exact with correct line number. Real repos 0 FAIL (46 and 2 files, independently counted). Mutations 24 of 26 caught; survivors not defects. Clean run of all 8 tests/*.sh under /bin/bash 3.2.57: all exit 0, 984 ok, no FAIL. Worktree and scratch removed.
````

Closure: Passed; findings 1-2 to `p0f-48-any-tool-check-holes.m4-gathered`.
- Round 2: pending (only after a round-1 FAIL; a fresh reviewer)

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-29c28627: seeded from `p0f-48-any-tool-check-holes.m2-gathered.f1-no-opening-exemption` round 1 findings 1-4 (coordinator's instruction). `p0f-51` depends on this card too: both edit `any-tool.sh`, and the m3 changes to `NAMES_S`, the report line and the URL blanking are the code `p0f-51` extends.
- 2026-12-29 s-Prashants-MacBook-Pro-29c28627: claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-29c28627: claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-29c28627: done: tests first `119f1b3e` (19 FAIL), fix `ff8fe2d2` (Agent tool matched with any-case Tool, emphasis on either word, any spaces/NBSP/hyphen between; report prints the original line). Both real repos 0 FAIL, nothing reworded. All 8 factory test scripts pass under bash 3.2.57. Next: independent review.
- 2026-12-29 s-Prashants-MacBook-Pro-29c28627: released to review/ (round 1). 
- 2026-12-29 s-Prashants-MacBook-Pro-29c28627: released to done/. Passed: round 1 VERDICT: PASS
