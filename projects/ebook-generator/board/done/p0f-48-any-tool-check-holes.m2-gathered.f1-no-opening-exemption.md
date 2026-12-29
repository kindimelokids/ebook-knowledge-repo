---
id: p0f-48-any-tool-check-holes.m2-gathered.f1-no-opening-exemption
title: Fix surviving finding — no-opening-exemption
phase: 0
agent: implementer
status: done
modules: [factory/scripts/tests/any-tool.sh]
depends_on: []
repo: knowledge-repo
severity: High
parent: p0f-48-any-tool-check-holes.m2-gathered
depth: 1
source: review of p0f-48-any-tool-check-holes.m2-gathered round 2, 2026-12-29
created: 2026-12-29
claimed_by: s-Prashants-MacBook-Pro-29c28627
claimed_at: 2026-12-29T15:23:16+0530
branch: 
review_round: 1
review_lines: 1
---

# p0f-48-any-tool-check-holes.m2-gathered.f1-no-opening-exemption — fix surviving finding: no-opening-exemption

## INDEX
1. [The finding, verbatim](#the-finding-verbatim) — the contract
2. [Reproduction](#reproduction)
3. [Acceptance criteria](#acceptance-criteria)
4. [Files to load](#files-to-load)
5. [Out of scope](#out-of-scope)
6. [Pre-flight](#pre-flight)
7. [Review](#review)
8. [Handoff log](#handoff-log)

## Goal

**Coordinator decision 2026-12-29, owner-delegated: recommended option.** The AC3 exemption of the parent card is
dropped. Two rounds show that any "opening" exemption makes silent misses (wrapped lines, indented continuations,
abbreviations), while the problem it solved was a Low, a loud false positive. So: a capitalised "Agent tool(s)" is
flagged everywhere, as `p0f-48-any-tool-check-holes.m1-gathered` did (`5ff572d8`); neutral prose that trips it gets
reworded; loud over-matching is preferred to silent misses. The parent's two Lows (2: "e.g. Agent tool" is exempt;
3: no check that the original line is printed) are folded into this card by the same decision. Implementer: Sonnet,
high effort. Reviewer: `reviewer-code`, Opus, high effort. Kept from the parent: a backticked `agent` tool in any
case, and URL blanking that stops at `|` and a backtick. A real line that now fails is reworded and listed in the
handoff log (at 2026-12-29 `5ff572d8`'s rule gives 0 FAIL on both real repos, so none is expected).

## The finding, verbatim

Paste the reviewer's row and its concrete failure from `p0f-48-any-tool-check-holes.m2-gathered`'s round-2 verdict,
**unedited**. Rewriting it is how a finding becomes a different, easier problem.

> | 1 | High | factory/scripts/tests/any-tool.sh:31 (OPEN `^[[:space:]]*`), header :13 | The rule exempts any "Agent tool" at the start of a line, indented or not, and treats it as a sentence opening. The factory's markdown is hard-wrapped, so a mid-sentence use often lands at a line start: a wrapped sentence, or the indented continuation of a list item. No test covers a wrapped line. The self-test at :128 treats an indented line ("  Agent tools differ...") as an opening. This is the same silent miss as round-1 High 1, and this card introduced it: `5ff572d8` (before the card) flags both lines below. `2da2d535` and `e80bff54` pass them. Rule files already wrap mid-sentence before a capitalised word after "the"/"a"/"with" (e.g. factory/standards/review-loop.md:48, factory/agents/researcher.md:42). | An agents file holding `1. For each card in review, spawn one fresh reviewer with the` / `   Agent tool, and wait for its verdict before the next card.` and `Spawn one reviewer per card with the` / `Agent tool and wait for its verdict.` prints "ok no Claude-only name ..." at the release commit. At `5ff572d8` it prints FAIL for :9 and :12. The rule reaches Codex and the check says ok. |
>
> Folded in by the decision above, the parent's Lows: 2 (`[[:alpha:]][.] `): "e.g. Agent tool" and "i.e. Agent tool" mid-sentence are exempt, so "Spawn one, e.g. Agent tool, per card." and "Use the tool, i.e. Agent tool." pass silently. 3: no test checks that the original line is printed and not a blanked copy.

## Reproduction

```sh
d=$(mktemp -d); mkdir -p "$d/factory/agents"; printf '# A\n## INDEX\n' > "$d/AGENTS.md"; printf '@AGENTS.md\n' > "$d/CLAUDE.md"
printf 'Spawn one reviewer per card with the\nAgent tool and wait for its verdict.\n' > "$d/factory/agents/y.md"
/bin/bash factory/scripts/tests/any-tool.sh "$d"
```

Observed 2026-12-29 (round-2 reviewer, release commit `4fef0580`): prints "ok no Claude-only name ..." for the wrapped line; at `5ff572d8` it prints FAIL for it.

## Acceptance criteria

- [x] AC1 — The reproduction now prints a FAIL line naming the wrapped line, and so do the reviewer's two wrapped
      probes ("1. For each card in review, spawn one fresh reviewer with the" / "   Agent tool, and wait ..." and
      "Spawn one reviewer per card with the" / "Agent tool and wait ..."). The probes are self-tests that must be
      flagged; they pass on the current script, so they fail first.
- [x] AC2 — The class: a capitalised "Agent tool(s)" is flagged at every position, with no exemption. Self-tests that
      must be flagged: "e.g. Agent tool", "i.e. Agent tool" (as in "Spawn one, e.g. Agent tool, per card."), and the
      four opening probes of the parent's AC3 ("Agent tools differ by product; read AGENTS.md first.",
      "## Agent tools", "| Agent tool | Notes |", "Read it. Agent tools differ."). The opening exemption
      (`OPEN`) and the `agent_tool_uses` blanking are removed. Kept: a backticked `agent` tool in any case; URL
      blanking that stops at `|` and a backtick; the m1 cases (`The Agent tool-use loop`, `A non-Agent tool`, lowercase
      "the agent tool" still pass). The header lists what is matched and that nothing is exempt. Both real repos
      are run; any line that now fails is reworded, and each edit is listed in the handoff log.
- [x] AC3 — A regression check fails without the fix: the AC1 and AC2 cases fail on the current script (first run
      shown). A check that the defect report prints the original line, not an altered copy (parent Low 3), e.g.
      "Read it. Agent tools differ. Use the Agent tool." reports that text.
- [x] AC4 — Every file in `factory/scripts/tests/` passes under `/bin/bash` 3.2.

If the finding is disputed, AC1 becomes "determine whether the finding is real,
with evidence"; closing with "it was not, and here is why" is a valid outcome.

## Files to load

| Path | Why |
|---|---|
| `factory/scripts/tests/any-tool.sh` | the defect |
| `projects/ebook-generator/board/done/p0f-48-any-tool-check-holes.m2-gathered.md` | the parent's round-2 verdict |
| `factory/agents/implementer.md` | role |
| `factory/standards/definition-of-done.md` §Factory — a script card | the gate |

## Out of scope

- The parent card's other scope — it passed and is closed.
- A name split across two lines ("the Agent\ntool"): missed before the parent card too; a line-based check cannot see it.
- The router check (`p0f-51-router-check-other-claude-files`).

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist on 2026-12-29, 1 item fixed
  (the script's header still described the exemption; it now says nothing is exempt). Walked: factory script card (every
  script in `factory/scripts/tests/` run under `/bin/bash` 3.2.57, the changed behaviour has checks that failed first, no
  flags or exit codes changed). The card changes only `factory/scripts/tests/any-tool.sh`.

AC-to-evidence (commits as pushed; checks are self-test cases in `factory/scripts/tests/any-tool.sh`; tests first `f6ef07a3`: 9 FAIL, fix `e036b664`: 0 FAIL):

| AC | Evidence |
|---|---|
| AC1 | The reproduction (wrapped "Spawn one reviewer per card with the" / "Agent tool and wait for its verdict.") now prints `FAIL no Claude-only name outside a Claude Code line` naming `y.md:2`. Self-tests "an Agent tool wrapped onto an indented list line" and "... onto a line start" failed in `f6ef07a3`, pass in `e036b664`. |
| AC2 | Must-flag cases "Agent tools differ by product; read AGENTS.md first.", "## Agent tools", "\| Agent tool \| Notes \|", "Read it. Agent tools differ.", "  Agent tools differ by product.", "Spawn one, e.g. Agent tool, per card.", "Use the tool, i.e. Agent tool." failed in `f6ef07a3`, pass in `e036b664`. `OPEN` and `agent_tool_uses` are removed; `NAMES_S` is `(^\|[^[:alnum:]-])Agent tools?...`; the backticked `agent` in `NAMES_I` and the URL stop at `\|` and a backtick stay; the m1 pass cases (`Agent tool-use`, `non-Agent tool`, lowercase) still pass. Header rewritten. Real repos: any-tool.sh 0 FAIL on this checkout (46 files read) and `../ebook-app` (2); `5ff572d8`'s rule also gave 0 FAIL on both, so no line needed rewording. |
| AC3 | The 9 cases above failed first (`f6ef07a3`). "the report prints the original line, numbered" ("Fine.\nRead it. Agent tools differ. Use the Agent tool." reports `y.md:2:` with the text) passes in both runs: it is the guard for parent Low 3, not a first-failing case. |
| AC4 | All 8 `factory/scripts/tests/*.sh` exit 0 under `/bin/bash` (3.2.57) at `e036b664`. |

## Review

- Reviewer agent: `reviewer-code`
- Round 1: **PASS**, 2026-12-29, independent `reviewer-code` agent (Opus 5.5, high)

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | factory/scripts/tests/any-tool.sh:30 (`NAMES_S`), header :10-16 | `NAMES_S` only matches a lowercase "tool". So a title-case or all-caps spelling of the tool name passes silently. The header says "Nothing is exempt" and does not list this case among the forms that are not matched. This came from the m1 card (`b3a5b1b0`/`5ff572d8`), not from this card. The original `20502392` flagged both spellings. | In an agents file with no "Claude Code" on the line, "Use the Agent Tool here." and "## Agent Tool" print ok at `e036b664`. So does "Use the AGENT TOOL here.". `20502392` gives FAIL for "the Agent Tool" and "the AGENT TOOL". |
| 2 | Medium | factory/scripts/tests/any-tool.sh:30, header :11 | Emphasis on "Agent" alone breaks the match. The header says the tool is matched "after bold", but that only holds when the bold covers both words ("**Agent tool**"). The same name in backticks ("`Agent` tool") is caught. This miss existed at every earlier version (`20502392`, `5ff572d8`). | "Use the **Agent** tool here.", "Use the *Agent* tool here." and "Use the _Agent_ tool here." all print ok. The factory's markdown uses bold a lot, so a rule written this way reaches Codex unflagged. |
| 3 | Medium | factory/scripts/tests/any-tool.sh:56-57, self-test :128-129 | The defect report prints the copy with URLs removed, not the original line. AC3 asks for "the original line, not an altered copy", and the self-test is labelled "prints the original line". That holds only for lines without a URL or other change. This predates the card (URL blanking came in at `5ff572d8`). | "Spawn with the Agent tool (https://code.claude.com/docs/en/sub-agents)." is reported as `y.md:1:Spawn with the Agent tool ().` and "See https://x.y/a\|AskUserQuestion\|" as `y.md:1:See \|AskUserQuestion\|`. A mutation that strips leading whitespace from the printed copy gives 0 FAIL, so the check only covers one plain line. |
| 4 | Low | factory/scripts/tests/any-tool.sh:30 | Whitespace and hyphen variants between the two words are not matched. All earlier versions miss them too. | "Use the Agent tool here." written with a non-breaking space (U+00A0), with two spaces, with a tab, or as "Agent-tool" prints ok. No such line exists in either repo today. |

Notes: Commits f6ef07a3 (tests first, exactly 9 FAIL), e036b664 (fix, 0), a85964ff (evidence); diff only any-tool.sh plus the card. All earlier misses now flagged (wrapped/indented/blockquote/tab lines; e.g./i.e. forms; headings; table cells; bold whole-name). m2 gains kept (backticked agent any case; URL stops at | and backtick). Not findings: lowercase "agent tool" (m1 AC4 decision); "the Agent\ntool" across lines (out of scope). #3 rated Medium (line number right; requirement from a folded-in Low). Mutations: 12 of 13 caught; leading-whitespace strip in printed copy 0 FAIL (see #3). Real repos 0 FAIL (knowledge-repo 46 files, independently counted; ebook-app 2). All 8 tests/*.sh exit 0 under /bin/bash 3.2.57. Worktree removed.
````

Closure: Passed; findings 1-4 to `p0f-48-any-tool-check-holes.m3-gathered`.
- Round 2: pending — fresh

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-29c28627: created by split.sh from p0f-48-any-tool-check-holes.m2-gathered round 2 (depth 1).
- 2026-12-29 s-Prashants-MacBook-Pro-29c28627: claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-29c28627: claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-29c28627: done: tests first `f6ef07a3` (9 FAIL), fix `e036b664` (opening exemption and `agent_tool_uses` removed; a capitalised Agent tool is flagged at every position; header updated; backticked `agent` and the `|`/backtick URL stop kept). No real line failed, so no line was reworded (none to list). All 8 factory test scripts pass under bash 3.2.57. Next: independent review (fresh reviewer-code).
- 2026-12-29 s-Prashants-MacBook-Pro-29c28627: released to review/ (round 1). 
- 2026-12-29 s-Prashants-MacBook-Pro-29c28627: released to done/. Passed: round 1 VERDICT: PASS
