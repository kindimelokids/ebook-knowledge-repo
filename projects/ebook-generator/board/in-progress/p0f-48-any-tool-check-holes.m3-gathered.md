---
id: p0f-48-any-tool-check-holes.m3-gathered
title: "any-tool.sh name check m3: title-case Tool, emphasis on one word, whitespace/hyphen between the words, report the original line"
phase: 0
agent: implementer
reviewer: reviewer-code
status: in-progress
modules: [factory/scripts/tests/any-tool.sh]
depends_on: [p0f-48-any-tool-check-holes.m2-gathered.f1-no-opening-exemption]
repo: knowledge-repo
severity: Medium
source: review of p0f-48-any-tool-check-holes.m2-gathered.f1-no-opening-exemption round 1, 2026-12-29 (findings 1-4)
claimed_by: s-Prashants-MacBook-Pro-29c28627
claimed_at: 2026-12-29T16:09:01+0530
branch: 
created: 2026-12-29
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

- [ ] AC1 — Finding 1 (Medium), verbatim: `factory/scripts/tests/any-tool.sh:30` (`NAMES_S`), header :10-16 — `NAMES_S` only matches a lowercase "tool". So a title-case or all-caps spelling of the tool name passes silently. The header says "Nothing is exempt" and does not list this case among the forms that are not matched. This came from the m1 card (`b3a5b1b0`/`5ff572d8`), not from the f1 card. The original `20502392` flagged both spellings. *Concrete failure:* In an agents file with no "Claude Code" on the line, "Use the Agent Tool here." and "## Agent Tool" print ok at `e036b664`. So does "Use the AGENT TOOL here.". `20502392` gives FAIL for "the Agent Tool" and "the AGENT TOOL".
- [ ] AC2 — Finding 2 (Medium), verbatim: `factory/scripts/tests/any-tool.sh:30`, header :11 — Emphasis on "Agent" alone breaks the match. The header says the tool is matched "after bold", but that only holds when the bold covers both words ("**Agent tool**"). The same name in backticks ("`Agent` tool") is caught. This miss existed at every earlier version (`20502392`, `5ff572d8`). *Concrete failure:* "Use the **Agent** tool here.", "Use the *Agent* tool here." and "Use the _Agent_ tool here." all print ok. The factory's markdown uses bold a lot, so a rule written this way reaches Codex unflagged.
- [ ] AC3 — Finding 3 (Medium), verbatim: `factory/scripts/tests/any-tool.sh:56-57`, self-test :128-129 — The defect report prints the copy with URLs removed, not the original line. AC3 of the f1 card asks for "the original line, not an altered copy", and the self-test is labelled "prints the original line". That holds only for lines without a URL or other change. This predates the f1 card (URL blanking came in at `5ff572d8`). *Concrete failure:* "Spawn with the Agent tool (https://code.claude.com/docs/en/sub-agents)." is reported as `y.md:1:Spawn with the Agent tool ().` and "See https://x.y/a\|AskUserQuestion\|" as `y.md:1:See \|AskUserQuestion\|`. A mutation that strips leading whitespace from the printed copy gives 0 FAIL, so the check only covers one plain line.
- [ ] AC4 — Finding 4 (Low), verbatim: `factory/scripts/tests/any-tool.sh:30` — Whitespace and hyphen variants between the two words are not matched. All earlier versions miss them too. *Concrete failure:* "Use the Agent tool here." written with a non-breaking space (U+00A0), with two spaces, with a tab, or as "Agent-tool" prints ok. No such line exists in either repo today.
- [ ] AC5 — Every file in `factory/scripts/tests/` passes under bash 3.2, and each of AC1-AC4 has a self-test case that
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

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-code`
- Round 1: pending
- Round 2: pending (only after a round-1 FAIL; a fresh reviewer)

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-29c28627: seeded from `p0f-48-any-tool-check-holes.m2-gathered.f1-no-opening-exemption` round 1 findings 1-4 (coordinator's instruction). `p0f-51` depends on this card too: both edit `any-tool.sh`, and the m3 changes to `NAMES_S`, the report line and the URL blanking are the code `p0f-51` extends.
- 2026-12-29 s-Prashants-MacBook-Pro-29c28627: claimed.
