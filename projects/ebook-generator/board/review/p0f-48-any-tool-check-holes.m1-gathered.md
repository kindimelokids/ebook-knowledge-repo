---
id: p0f-48-any-tool-check-holes.m1-gathered
title: "any-tool.sh name check: more spellings, fewer false hits, and a true evidence record"
phase: 0
agent: implementer
reviewer: reviewer-code
status: review
modules: [factory/scripts/tests/any-tool.sh]
depends_on: [p0f-48-any-tool-check-holes]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-29c28627
claimed_at: 2026-12-29T13:01:32+0530
branch: 
created: 2026-12-29
review_round: 1
review_lines: 1
---

# p0f-48-any-tool-check-holes.m1-gathered — any-tool.sh name check: more spellings, fewer false hits, and a true evidence record

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Gathered per speed-up (b). Source: `p0f-48-any-tool-check-holes` round 1 (PASS), findings 1-4, verbatim on its
done card. Implementer: Sonnet, high effort. Reviewer: `reviewer-code`, Opus, high effort.

## Acceptance criteria

- [x] AC1 — Finding 1 (Medium): the card gives `db308f23` and `47fb688b` as the tests-first and fix commits. Neither
  exists in the repo. The real commits are `8569360` and `2050239`; the hashes most likely changed when the push was
  rebased. (Corrected on `p0f-48-any-tool-check-holes` at its closure; verify, nothing more to do if it holds.)
- [x] AC2 — Finding 2 (Medium): some spellings of the names the script says it checks are still missed: "Agent tool"
  with no "the" and no backticks, "sub-agent" with a hyphen, and the plural "the Agent tools". An agent file with
  "Use Agent tool to dispatch." or "Spawn a sub-agent." and no Claude Code on the line passes the check.
- [x] AC3 — Finding 3 (Medium): the evidence says the first and third AC2 cases failed before the fix. On `8569360`
  the first, third and fourth failed ("Ask with askuserquestion." as well). Only "Dispatch a subagent." passed.
  Correct the Evidence row on `p0f-48-any-tool-check-holes`.
- [x] AC4 — Finding 4 (Low): the case-insensitive `(the |`)agent`? tool([^[:alnum:]]|$)` matches lowercase everyday
  wording ("the agent tool") and treats a following hyphen as a word end. "Whatever the agent tool is, read
  AGENTS.md first." in a neutral rule would be flagged. Neither repo has such a line today.
- [x] AC5 — Every file in `factory/scripts/tests/` passes under bash 3.2, and each of AC2 and AC4 has a self-test
  case that failed before the change.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `factory/scripts/tests/any-tool.sh` | the script |
| `board/done/p0f-48-any-tool-check-holes.md` | §Review: the four findings |
| `factory/standards/definition-of-done.md` §Factory — a script card | the gate |

## Out of scope

- The router check (`p0f-51-router-check-other-claude-files`); it depends on this card because both edit `any-tool.sh`.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist on 2026-12-29, 1 item fixed (the real
  knowledge-repo has two lines, `README.md:162` and `factory/INDEX.md:60`, whose only hit is the URL path
  `.../en/sub-agents`; the widened `sub-?agent` flagged them, so a URL's path is now blanked before matching).

AC-to-evidence (commits after the final rebase; checks are self-test cases in `factory/scripts/tests/any-tool.sh`):

| AC | Evidence |
|---|---|
| AC1 | No script change. `git show 8569360` and `git show 2050239` both resolve (tests-first "failing checks ... (space path, spellings, file count)" and the fix); `db308f23`/`47fb688b` appear on the closed card only inside the finding quoting them; its Handoff log and Evidence name `8569360` / `2050239`. Holds. |
| AC2 | Self-test cases "Use Agent tool to dispatch.", "Spawn a sub-agent.", "Use the Agent tools here.", "Spawn Sub-Agents." fail the check; "Call `Agent` tool now." too. Failed first in `63397d99` (4 of the 5 FAIL; the backticked one already passed), pass in `5ff572d8`. Fix: `NAMES_I='askuserquestion|todowrite|sub-?agent'`, `NAMES_S` for `Agent tool(s)`. |
| AC3 | Only a record. Re-ran `8569360`'s script: FAIL on the space path, "the Agent tool" (1st), "Use the Agent tool here." (3rd), "askuserquestion" (4th), and the two count cases; "Dispatch a subagent." passed. The closed card's Evidence row still said "first and third"; corrected there to "first, third and fourth" (`board/done/p0f-48-any-tool-check-holes.md`). |
| AC4 | Self-test cases "Whatever the agent tool is, read AGENTS.md first.", "The Agent tool-use loop is not meant.", "A non-Agent tool reads it." must pass: the first two FAILED in `63397d99`, all pass in `5ff572d8` (`NAMES_S` is case-sensitive and a hyphen on either side makes it another word). A bare "Agent tool" on a Claude Code line passes. |
| AC5 | All 8 `factory/scripts/tests/*.sh` exit 0 under `/bin/bash` (3.2.57) at `5ff572d8`; any-tool.sh: 0 FAIL on this checkout (46 files) and `../ebook-app` (2 files). AC2 and AC4 cases failed first in `63397d99`. Extra: URL-only name passes, name beside a URL fails (failed first in `b3a5b1b0`, pass in `5ff572d8`). |

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-code`
- Round 1: pending
- Round 2: pending (only after a round-1 FAIL; a fresh reviewer)

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-29c28627: filed from `p0f-48-any-tool-check-holes` round 1 findings 1-4.
- 2026-12-29 s-Prashants-MacBook-Pro-29c28627: claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: done: tests first `63397d99` (6 FAIL: AC2 x4, AC4 x2) and `b3a5b1b0` (URL case); fix `5ff572d8`. AC1 verified, no change; AC3 Evidence row corrected on the closed parent card. All 8 factory test scripts pass under bash 3.2.57. Next: independent review.
- 2026-12-29 s-Prashants-MacBook-Pro-29c28627: released to review/ (round 1). tests first 63397d99, b3a5b1b0; fix 5ff572d8; all factory tests pass; next: independent review
