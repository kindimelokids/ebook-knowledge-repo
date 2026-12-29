---
id: p0f-48-any-tool-check-holes.m4-gathered
title: "any-tool.sh name check m4 (last): normalise the line before matching: markup and quotes around a word, Unicode spaces, dashes and zero-width characters, UTF-8 locale"
phase: 0
agent: implementer
reviewer: reviewer-code
status: review
modules: [factory/scripts/tests/any-tool.sh]
depends_on: [p0f-48-any-tool-check-holes.m3-gathered]
repo: knowledge-repo
severity: Low
source: review of p0f-48-any-tool-check-holes.m3-gathered round 1, 2026-12-29 (findings 1-2)
claimed_by: s-Prashants-MacBook-Pro-29c28627
claimed_at: 2026-12-29T16:57:59+0530
branch: 
created: 2026-12-29
review_round: 1
review_lines: 1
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

- [x] AC1 — Finding 1 (Low), verbatim: `factory/scripts/tests/any-tool.sh:32` (`SEP`), header :12-19 — `SEP` lets emphasis marks (`*`, `_`, backtick) sit on one word, but not quotes or other markup on "Agent" alone. This is the same class as m2.f1 finding 2. The header says the tool is matched "after ... quotes" and "Nothing is exempt", and its "Not matched" list leaves these forms out. All earlier versions miss them too, and no such line is in either repo today. *Concrete failure:* In an agents file with no "Claude Code" on the line, each of these prints ok at `ff8fe2d2`: `Use the "Agent" tool here.`, `Use the 'Agent' tool here.`, `Use the “Agent” tool here.` (curly quotes), `Use the <b>Agent</b> tool here.`, `Use the [Agent](x) tool here.`, `Use the ~~Agent~~ tool here.` and `Use the (Agent) tool here.`.
- [x] AC2 — Finding 2 (Low), verbatim: `factory/scripts/tests/any-tool.sh:32` (`SEP`) — Separators other than ASCII whitespace, NBSP and hyphen are not matched. Thin space (U+2009) and narrow NBSP (U+202F) are matched only in a UTF-8 locale; this shell's default is C. No such line exists in either repo today. *Concrete failure:* Each of these prints ok: `Agent&nbsp;tool`, `Agent` + zero-width space (U+200B) + `tool`, with or without a following space, an en dash (`Agent–tool`), an em dash (`Agent — tool`) and a non-breaking hyphen (U+2011). Under `LC_ALL=C`, U+2009 and U+202F print ok as well; under en_US.UTF-8 they give FAIL.
- [x] AC3 — Every file in `factory/scripts/tests/` passes under bash 3.2, and each of AC1 and AC2 has self-test cases that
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

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist on 2026-12-29, 2 items fixed
  (the UTF-8 locale and the "could not be read as UTF-8" branch had no check that failed without them: added "... even
  when it holds no name", which fails when the locale loop is removed, run under `LC_ALL=C`; the header still listed
  the m3 forms only: rewritten with the normalisation and the accepted limitations). Walked, factory script card:
  every script in `factory/scripts/tests/` run once, cleanly, under `/bin/bash` 3.2.57 (all exit 0, 0 FAIL); each
  changed behaviour has a check that failed first (below); no refusal, flag or exit code changed; the one new
  behaviour, a file that is not valid UTF-8 is reported as a defect, names the file and what is wrong. The card
  changes only `factory/scripts/tests/any-tool.sh`.

AC-to-evidence (commits as pushed; checks are self-test cases in `factory/scripts/tests/any-tool.sh`; tests first `7411d288`: 26 FAIL, fix `f60e888c`: 0 FAIL, then `7cfca485` adds one more case):

| AC | Evidence |
|---|---|
| AC1 | Must-flag cases `Use the "Agent" tool here.`, `'Agent'`, curly “Agent” and ‘Agent’, `<b>Agent</b> tool`, `<em>Agent</em> <code>tool</code>`, `[Agent](x) tool`, `[Agent](../a/b.md) tool`, `~~Agent~~ tool`, `(Agent) tool`, `{Agent} tool`, `Agent<br>tool`, `"Agent tool"`, `<Agent tool name>` (a tag outside the inline list is not stripped) failed in `7411d288`, pass in `f60e888c`. Still pass: `"agent"` lowercase, `[Agent](x) and the tool`, `Agent (tool-use)`, `\| Agent \| Tool \|`. Mutations: drop the bracket/quote map: 5 FAIL; drop the link-target rule: 2; drop the tag list head: 1. |
| AC2 | Must-flag: `Agent&nbsp;tool`, `&#160;`, `&ndash;`; Agent + ZWSP (U+200B) + tool, with a space before or after it; en dash, em dash with spaces, non-breaking hyphen U+2011, thin space U+2009, narrow NBSP U+202F, ideographic space U+3000, BOM U+FEFF. All failed in `7411d288`, pass in `f60e888c`. They are mapped by UTF-8 byte alternation (`UNI`), so they work in any locale; the script also forces a UTF-8 locale (first of en_US.UTF-8, C.UTF-8 that `locale charmap` reports as UTF-8). `LC_ALL=C /bin/bash any-tool.sh` gives 0 FAIL. Mutations: drop `UNI`: 10 FAIL; shorten the dash range: 2; drop `&nbsp;`: 1. A file that is not valid UTF-8 is reported (`... even when it holds no name`, `7cfca485`). |
| AC3 | All 8 `factory/scripts/tests/*.sh` exit 0 under `/bin/bash` (3.2.57) at `f60e888c`, one clean run; `7cfca485` adds one case to `any-tool.sh` only, which was re-run alone (0 FAIL). Real repos: any-tool.sh 0 FAIL on this checkout (46 files read) and `../ebook-app` (2 files read), so no real line was reworded (none to list). Report prints lines as written: `the report prints a curly-quoted line as written` failed first, passes; the m3 cases still pass. Header lists the normalisation and the accepted limitations. |

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-code`
- Round 1: pending
- Round 2: pending (only after a round-1 FAIL; a fresh reviewer)

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-29c28627: seeded from `p0f-48-any-tool-check-holes.m3-gathered` round 1 findings 1-2 (coordinator's instruction).
- 2026-12-29 s-Prashants-MacBook-Pro-29c28627: claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-29c28627: claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-29c28627: done: tests first `7411d288` (26 FAIL), fix `f60e888c`, extra check `7cfca485`. Each line is normalised before matching (quotes, brackets, tags, link targets, entities, every Unicode space/dash/zero-width/curly quote become one space), the script forces a UTF-8 locale and reports a file that is not valid UTF-8, the report prints the original line. Both real repos 0 FAIL, nothing reworded. All 8 factory test scripts pass under bash 3.2.57. Accepted limitations are listed in the script header. Next: independent review.
- 2026-12-29 s-Prashants-MacBook-Pro-29c28627: released to review/ (round 1). 
