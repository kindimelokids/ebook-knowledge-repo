---
id: p0f-48-any-tool-check-holes.m4-gathered
title: "any-tool.sh name check m4 (last): normalise the line before matching: markup and quotes around a word, Unicode spaces, dashes and zero-width characters, UTF-8 locale"
phase: 0
agent: implementer
reviewer: reviewer-code
status: in-progress
modules: [factory/scripts/tests/any-tool.sh]
depends_on: [p0f-48-any-tool-check-holes.m3-gathered]
repo: knowledge-repo
severity: Low
source: review of p0f-48-any-tool-check-holes.m3-gathered round 1, 2026-12-29 (findings 1-2)
claimed_by: s-Prashants-MacBook-Pro-29c28627
claimed_at: 2026-12-29T16:57:59+0530
branch: 
created: 2026-12-29
---

# p0f-48-any-tool-check-holes.m4-gathered — any-tool.sh name check m4

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Gathered: findings 1-2 (both Low) of `p0f-48-any-tool-check-holes.m3-gathered` round 1 (PASS), verbatim on that
card's §Review and as the criteria below. Implementer: Sonnet, medium effort. Reviewer: `reviewer-code`, Opus,
medium effort. Severity Low.

Coordinator decision 2026-12-29, owner-delegated: recommended option. Last card in this chain. Normalise the line
before matching: strip markup and quote characters around single words, map every Unicode space, dash and
zero-width character to one space, and run in a UTF-8 locale. After this, any new variant the reviewer finds is
recorded as an accepted limitation in the script header, not a new card.

## Acceptance criteria

- [ ] AC1 — Finding 1 (Low), verbatim: `factory/scripts/tests/any-tool.sh:32` (`SEP`), header :12-19 — `SEP` lets emphasis marks (`*`, `_`, backtick) sit on one word, but not quotes or other markup on "Agent" alone. This is the same class as m2.f1 finding 2. The header says the tool is matched "after ... quotes" and "Nothing is exempt", and its "Not matched" list leaves these forms out. All earlier versions miss them too, and no such line is in either repo today. *Concrete failure:* In an agents file with no "Claude Code" on the line, each of these prints ok at `ff8fe2d2`: `Use the "Agent" tool here.`, `Use the 'Agent' tool here.`, `Use the “Agent” tool here.` (curly quotes), `Use the <b>Agent</b> tool here.`, `Use the [Agent](x) tool here.`, `Use the ~~Agent~~ tool here.` and `Use the (Agent) tool here.`.
- [ ] AC2 — Finding 2 (Low), verbatim: `factory/scripts/tests/any-tool.sh:32` (`SEP`) — Separators other than ASCII whitespace, NBSP and hyphen are not matched. Thin space (U+2009) and narrow NBSP (U+202F) are matched only in a UTF-8 locale; this shell's default is C. No such line exists in either repo today. *Concrete failure:* Each of these prints ok: `Agent&nbsp;tool`, `Agent` + zero-width space (U+200B) + `tool`, with or without a following space, an en dash (`Agent–tool`), an em dash (`Agent — tool`) and a non-breaking hyphen (U+2011). Under `LC_ALL=C`, U+2009 and U+202F print ok as well; under en_US.UTF-8 they give FAIL.
- [ ] AC3 — Every file in `factory/scripts/tests/` passes under bash 3.2, and each of AC1 and AC2 has self-test cases that
  failed before the change (the listed probe lines are must-flag cases, the m1-m3 pass cases still pass, and the
  report still prints each line as written). Both real repos are run; a real line that now fails is neutral prose, so
  it is reworded and each edit is listed in the handoff log. The script's header lists what is normalised and the
  forms accepted as limitations (a name split across two lines; lowercase "the agent tool").

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `factory/scripts/tests/any-tool.sh` | the script |
| `board/done/p0f-48-any-tool-check-holes.m3-gathered.md` §Review | the findings |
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

- 2026-12-29 s-Prashants-MacBook-Pro-29c28627: seeded from `p0f-48-any-tool-check-holes.m3-gathered` round 1 findings 1-2 (coordinator's instruction).
- 2026-12-29 s-Prashants-MacBook-Pro-29c28627: claimed.
