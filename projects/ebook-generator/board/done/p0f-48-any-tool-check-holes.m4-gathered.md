---
id: p0f-48-any-tool-check-holes.m4-gathered
title: "any-tool.sh name check m4 (last): normalise the line before matching: markup and quotes around a word, Unicode spaces, dashes and zero-width characters, UTF-8 locale"
phase: 0
agent: implementer
reviewer: reviewer-code
status: done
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
- Round 1: **PASS**, 2026-12-29, independent `reviewer-code` agent (Opus 5.5, medium)

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Low | factory/scripts/tests/any-tool.sh:93-96, header :16-26 | Some spellings still get through. Under the coordinator's ruling these are accepted limitations, and none of them is a common spelling. The header's catch-all ("any other variant not listed above") covers them. But the one tag limitation it names is "upper-case HTML tags outside the list", while lowercase and mixed-case tags outside the list are missed too. | Each prints ok in an agents file: `Use the <q>Agent</q> tool here.`, `<ins>Agent</ins> tool`, `<Em>Agent</Em> tool`, `[Agent][1] tool` (reference link), `[Agent](x "title") tool`, `\*Agent\* tool`, `Agent<!-- -->tool`, `Agent&#8209;tool`, `Agent&#8239;tool`, `Agent&#32;tool`, `Ａgent tool` (fullwidth). |
| 2 | Low | factory/scripts/tests/any-tool.sh:20-21, :36-40, :96-97 | The header says without condition that the script "runs in a UTF-8 locale" and that a file that is not valid UTF-8 "is reported, not skipped". Both are true only where `locale charmap` finds one of the four listed locales and `sed` exits non-zero on an illegal byte. Without a UTF-8 locale, :37 notes the byte patterns still work, but does not say that non-UTF-8 files then go unreported. UNVERIFIED: no GNU sed here to test. GNU sed is not known to reject invalid UTF-8, so on Linux the check would likely fail. | Likely: under GNU sed (a Linux session), the self-test `... even when it holds no name` (:217-218) fails, and a Latin-1 rule file passes unreported. Seen here: on macOS with the locale loop (:38-40) removed, that self-test FAILs, so the behaviour depends on the platform. |
| 3 | Low | factory/scripts/tests/any-tool.sh:96 | New over-matching on neutral prose, as the rule allows ("loud over-matching beats a silent miss"). The m3 version passed these lines. | `Spawn it (Agent) - tools differ by product.` and `The {Agent} {tool}.` are now FAIL. No such line is in either repo. |

Notes: The commits touch only any-tool.sh. Test-first commit 7411d288 gives exactly 26 FAIL, f60e888c gives 0, and 7cfca485's case fails when the locale loop is removed. Mutations: 14 of 15 caught. Survivor: dropping `continue` after the UTF-8 report, which is harmless. Real repos: 0 FAIL in knowledge-repo (46 files) and ebook-app (2 files), under the default locale and LC_ALL=C. All 48 files are valid UTF-8 (iconv), and the 9 real "agent…tool" lines are judged correctly. A 32-line probe file: report lines are byte-exact (NBSP and U+2060 kept) with correct line numbers. All 8 factory/scripts/tests/*.sh exit 0 under /bin/bash 3.2.57 on the final tree (167cb270). Worktree and scratch removed. Not verified: GNU/Linux behaviour (finding 2).
````

Closure: Passed; findings 1-3 recorded in the script header as accepted limitations (coordinator ruling: last card of the chain).
- Round 2: pending (only after a round-1 FAIL; a fresh reviewer)

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-29c28627: seeded from `p0f-48-any-tool-check-holes.m3-gathered` round 1 findings 1-2 (coordinator's instruction).
- 2026-12-29 s-Prashants-MacBook-Pro-29c28627: claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-29c28627: claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-29c28627: done: tests first `7411d288` (26 FAIL), fix `f60e888c`, extra check `7cfca485`. Each line is normalised before matching (quotes, brackets, tags, link targets, entities, every Unicode space/dash/zero-width/curly quote become one space), the script forces a UTF-8 locale and reports a file that is not valid UTF-8, the report prints the original line. Both real repos 0 FAIL, nothing reworded. All 8 factory test scripts pass under bash 3.2.57. Accepted limitations are listed in the script header. Next: independent review.
- 2026-12-29 s-Prashants-MacBook-Pro-29c28627: released to review/ (round 1). 
- 2026-12-29 s-Prashants-MacBook-Pro-29c28627: closing: round 1 PASS; findings 1-3 (Low) recorded in the `any-tool.sh` header as accepted limitations, comment-only (coordinator ruling, owner-delegated: last card of the chain, no follow-up card).
- 2026-12-29 s-Prashants-MacBook-Pro-29c28627: released to done/. Passed: round 1 VERDICT: PASS
