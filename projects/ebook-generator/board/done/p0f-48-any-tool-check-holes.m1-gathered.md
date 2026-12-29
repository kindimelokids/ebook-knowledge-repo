---
id: p0f-48-any-tool-check-holes.m1-gathered
title: "any-tool.sh name check: more spellings, fewer false hits, and a true evidence record"
phase: 0
agent: implementer
reviewer: reviewer-code
status: done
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
| AC2 | Self-test cases "Use Agent tool to dispatch.", "Spawn a sub-agent.", "Use the Agent tools here.", "Spawn Sub-Agents." fail the check; "Call `Agent` tool now." too. Failed first in `63397d99` (4 of the 5 FAIL; the backticked one already passed), pass in `b3a5b1b0` (corrected 2026-12-29: this said `5ff572d8`). Fix, in `b3a5b1b0`: `NAMES_I='askuserquestion|todowrite|sub-?agent'`, `NAMES_S` for `Agent tool(s)`. |
| AC3 | Only a record. Re-ran `8569360`'s script: FAIL on the space path, "the Agent tool" (1st), "Use the Agent tool here." (3rd), "askuserquestion" (4th), and the two count cases; "Dispatch a subagent." passed. The closed card's Evidence row still said "first and third"; corrected there to "first, third and fourth" (`board/done/p0f-48-any-tool-check-holes.md`). |
| AC4 | Self-test cases "Whatever the agent tool is, read AGENTS.md first.", "The Agent tool-use loop is not meant.", "A non-Agent tool reads it." must pass: the first two FAILED in `63397d99`, all pass in `b3a5b1b0` (corrected 2026-12-29: this said `5ff572d8`; `NAMES_S` is case-sensitive and a hyphen on either side makes it another word). A bare "Agent tool" on a Claude Code line passes. |
| AC5 | All 8 `factory/scripts/tests/*.sh` exit 0 under `/bin/bash` (3.2.57) at `5ff572d8`; any-tool.sh: 0 FAIL on this checkout (46 files) and `../ebook-app` (2 files). AC2 and AC4 cases failed first in `63397d99`. Extra: URL-only name passes, name beside a URL fails (failed first in `b3a5b1b0`, pass in `5ff572d8`, which adds only the URL blanking). |

Correction 2026-12-29 (`p0f-48-any-tool-check-holes.m2-gathered` AC1). Before, the AC2 and AC4 rows named
`5ff572d8` as the commit where their cases pass, and the handoff log below said "fix `5ff572d8`" and "tests first
`63397d99` ... and `b3a5b1b0` (URL case)". The commits did this (checked by running each commit's script under
bash 3.2.57):

| Commit | What it changes | Self-test result |
|---|---|---|
| `63397d99` | tests first for AC2 and AC4 | 6 FAIL (AC2 x4, AC4 x2) |
| `b3a5b1b0` | the AC2/AC4 fix (`NAMES_I`, `NAMES_S`, the two-grep line, the header text) and the URL test | 1 self-test FAIL (name only inside a URL); 2 FAIL lines in all, the second being the real-repo check flagging the `.../en/sub-agents` URL lines (`README.md:162`, `factory/INDEX.md:60`) (corrected 2026-12-29 by `m2-gathered` round 1: this cell said "1 FAIL (name only inside a URL)") |
| `5ff572d8` | URL blanking only (`sed`) | 0 FAIL |

So reverting `5ff572d8` undoes only the URL blanking; the AC2/AC4 fix is `b3a5b1b0`.

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-code`
- Round 1: **PASS**, 2026-12-29, independent `reviewer-code` agent (Opus 5.5, high)

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | board/review/p0f-48-any-tool-check-holes.m1-gathered.md (Pre-flight AC2/AC4/AC5 rows; Handoff log) | `b3a5b1b0` is labelled "failing check for a name that sits only inside a URL", but it also holds the AC2/AC4 fix: NAMES_I/NAMES_S, the two-grep line and the header text. `5ff572d8` only adds URL blanking (`sed`, :47-48). The card gives `5ff572d8` as the fix for AC2 and AC4 and lists `b3a5b1b0` as "tests first". Tests still came first (`63397d99`: 6 FAIL, then `b3a5b1b0`). | Someone who runs `b3a5b1b0` expecting the 7 tests-first failures gets 1 FAIL (the URL case). A check that "the fix" fails without it, done by reverting `5ff572d8`, leaves AC2/AC4 fixed, so it proves nothing for them. This is the kind of record error AC1/AC3 were filed to correct. |
| 2 | Medium | board/done/p0f-48-any-tool-check-holes.md:62; this card's Pre-flight | AC3 corrects a board record, so per DoD §Which gate applies this card is two kinds. The "Factory — a document card" gate (reviewer-spec: "A corrected record is dated and shows what it said before") applies too. The corrected cell has no date and does not keep the old "first and third failed before". The parent's Handoff log has no entry. The pre-flight names only reviewer-code's checklist. | A reader of the closed card cannot tell when the Evidence row changed after closure, or what it said before. Only `git log` shows it. The missing checklist is the one DoD tells the reviewer to report. |
| 3 | Low | factory/scripts/tests/any-tool.sh:22 | A bare capitalised "Agent tool(s)" now matches anywhere, including at the start of a sentence, in headings and in table cells of neutral prose. The old pattern needed "the " or a backtick. | These three probe lines are flagged: "Agent tools differ by product; read AGENTS.md first.", "## Agent tools", "\| Agent tool \| Notes \|". The failure is loud and AC2 makes it hard to avoid; neither repo has such a line today. |
| 4 | Low | factory/scripts/tests/any-tool.sh:22, :49 | NAMES_S is case-sensitive, so a lowercase backticked tool name now passes. The old pattern caught it. AC4 only asked that everyday lowercase wording pass. | "Dispatch with the `agent` tool." in an agent file passes (probed). Plain "Use the agent tool to dispatch a reviewer." also passes, but AC4 asked for that, so it is not a defect. |
| 5 | Low | factory/scripts/tests/any-tool.sh:48 | The URL-blanking pattern `https?://[^[:space:]),>]*` does not stop at `\|` or a backtick, so it can swallow a name written right after a URL. The URL exception is only in the inline comment at :47, not in the header (:6-12) that lists what is checked. | "\|https://x.y/a\|AskUserQuestion\|" and "See https://x.y/docs`AskUserQuestion`" both pass (probed). Neither repo has such a line. |

Notes: Scope: diffs 63397d9, b3a5b1b, 5ff572d, 226a588, 53fbc6c; script at 53fbc6c; parent done card; DoD script and document gates; factory/INDEX.md:92, AGENTS.md:60. All /bin/bash 3.2.57 in a throwaway worktree at 53fbc6c (removed): 8569360 FAIL on the space path, 1st/3rd/4th AC2 cases and both count cases, "Dispatch a subagent." ok, so the AC3 correction is accurate. 63397d9: 6 FAIL. b3a5b1b: 1 FAIL (URL). 5ff572d: 0 FAIL. All 8 factory/scripts/tests/*.sh exit 0. any-tool.sh against the live knowledge-repo (46 files) and ../ebook-app (2 files): 32/32 ok. AC1 ids resolve. Mutants all killed. URL blanking hides nothing realistic. The done/ edit is legitimate as a record correction; its form is finding 2.
````

Closure: Passed. Findings 1-5 to `p0f-48-any-tool-check-holes.m2-gathered`.
- Round 2: pending (only after a round-1 FAIL; a fresh reviewer)

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-29c28627: filed from `p0f-48-any-tool-check-holes` round 1 findings 1-4.
- 2026-12-29 s-Prashants-MacBook-Pro-29c28627: claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: done: tests first `63397d99` (6 FAIL: AC2 x4, AC4 x2) and `b3a5b1b0` (URL case); fix `5ff572d8`. AC1 verified, no change; AC3 Evidence row corrected on the closed parent card. All 8 factory test scripts pass under bash 3.2.57. Next: independent review.
- 2026-12-29 s-Prashants-MacBook-Pro-29c28627: released to review/ (round 1). tests first 63397d99, b3a5b1b0; fix 5ff572d8; all factory tests pass; next: independent review
- 2026-12-29 s-Prashants-MacBook-Pro-29c28627: released to done/. Passed: round 1 VERDICT: PASS
- 2026-12-29 s-Prashants-MacBook-Pro-29c28627: correction (m2 AC1): the entry above "done: tests first `63397d99` ... and `b3a5b1b0` (URL case); fix `5ff572d8`" is wrong on two points. `b3a5b1b0` holds the AC2/AC4 fix plus the URL test (1 FAIL there), and `5ff572d8` only adds URL blanking. The Pre-flight AC2/AC4 rows now say so, with the old text kept in the Correction note.
- 2026-12-29 s-Prashants-MacBook-Pro-29c28627: correction (m2 round 1, Low 4): the entry "released to review/ (round 1). tests first 63397d99, b3a5b1b0; fix 5ff572d8; all factory tests pass" is wrong the same way as the "done:" entry. The AC2/AC4 fix is `b3a5b1b0` (it also holds the URL test); `5ff572d8` is only the URL blanking. See the Correction note under Pre-flight.
