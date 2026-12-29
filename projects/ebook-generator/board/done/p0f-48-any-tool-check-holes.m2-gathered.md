---
id: p0f-48-any-tool-check-holes.m2-gathered
title: "any-tool.sh name check m2: true commit record, dated record correction, bare Agent tool in prose, lowercase backticked name, URL blanking"
phase: 0
agent: implementer
reviewer: reviewer-code
status: done
modules: [factory/scripts/tests/any-tool.sh, projects/ebook-generator/board/done/p0f-48-any-tool-check-holes.m1-gathered.md, projects/ebook-generator/board/done/p0f-48-any-tool-check-holes.md]
depends_on: [p0f-48-any-tool-check-holes.m1-gathered]
repo: knowledge-repo
severity: Medium
source: review of p0f-48-any-tool-check-holes.m1-gathered round 1, 2026-12-29 (findings 1-5)
claimed_by: s-Prashants-MacBook-Pro-29c28627
claimed_at: 2026-12-29T14:23:11+0530
branch: 
created: 2026-12-29
review_round: 2
review_lines: 1
---

# p0f-48-any-tool-check-holes.m2-gathered — any-tool.sh name check m2

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Gathered: findings 1-5 (2 Medium, 3 Low) of `p0f-48-any-tool-check-holes.m1-gathered` round 1 (PASS), verbatim on
that card's §Review and as the criteria below. Implementer: Sonnet, high effort. Reviewer: `reviewer-code`, Opus,
high effort. Findings 1-2 correct board records, so the card is two kinds (`definition-of-done.md` §Which gate
applies): its pre-flight and review walk `reviewer-code`'s and `reviewer-spec`'s checklists. Line numbers refer to
`53fbc6c`; re-find each one first.

## Acceptance criteria

- [x] AC1 — Finding 1 (Medium), verbatim: `board/review/p0f-48-any-tool-check-holes.m1-gathered.md (Pre-flight AC2/AC4/AC5 rows; Handoff log)` — `b3a5b1b0` is labelled "failing check for a name that sits only inside a URL", but it also holds the AC2/AC4 fix: NAMES_I/NAMES_S, the two-grep line and the header text. `5ff572d8` only adds URL blanking (`sed`, :47-48). The card gives `5ff572d8` as the fix for AC2 and AC4 and lists `b3a5b1b0` as "tests first". Tests still came first (`63397d99`: 6 FAIL, then `b3a5b1b0`). *Concrete failure:* Someone who runs `b3a5b1b0` expecting the 7 tests-first failures gets 1 FAIL (the URL case). A check that "the fix" fails without it, done by reverting `5ff572d8`, leaves AC2/AC4 fixed, so it proves nothing for them. This is the kind of record error AC1/AC3 were filed to correct.
- [x] AC2 — Finding 2 (Medium), verbatim: `board/done/p0f-48-any-tool-check-holes.md:62; this card's Pre-flight` — AC3 corrects a board record, so per DoD §Which gate applies this card is two kinds. The "Factory — a document card" gate (reviewer-spec: "A corrected record is dated and shows what it said before") applies too. The corrected cell has no date and does not keep the old "first and third failed before". The parent's Handoff log has no entry. The pre-flight names only reviewer-code's checklist. *Concrete failure:* A reader of the closed card cannot tell when the Evidence row changed after closure, or what it said before. Only `git log` shows it. The missing checklist is the one DoD tells the reviewer to report.
- [ ] AC3 (not met: round 2 High 1; the opening exemption is dropped and the check is redone in `p0f-48-any-tool-check-holes.m2-gathered.f1-no-opening-exemption`) — Finding 3 (Low), verbatim: `factory/scripts/tests/any-tool.sh:22` — A bare capitalised "Agent tool(s)" now matches anywhere, including at the start of a sentence, in headings and in table cells of neutral prose. The old pattern needed "the " or a backtick. *Concrete failure:* These three probe lines are flagged: "Agent tools differ by product; read AGENTS.md first.", "## Agent tools", "\| Agent tool \| Notes \|". The failure is loud and AC2 makes it hard to avoid; neither repo has such a line today.
- [x] AC4 — Finding 4 (Low), verbatim: `factory/scripts/tests/any-tool.sh:22, :49` — NAMES_S is case-sensitive, so a lowercase backticked tool name now passes. The old pattern caught it. AC4 only asked that everyday lowercase wording pass. *Concrete failure:* "Dispatch with the `agent` tool." in an agent file passes (probed). Plain "Use the agent tool to dispatch a reviewer." also passes, but AC4 asked for that, so it is not a defect.
- [x] AC5 — Finding 5 (Low), verbatim: `factory/scripts/tests/any-tool.sh:48` — The URL-blanking pattern `https?://[^[:space:]),>]*` does not stop at `\|` or a backtick, so it can swallow a name written right after a URL. The URL exception is only in the inline comment at :47, not in the header (:6-12) that lists what is checked. *Concrete failure:* "\|https://x.y/a\|AskUserQuestion\|" and "See https://x.y/docs`AskUserQuestion`" both pass (probed). Neither repo has such a line.
- [x] AC6 — Every file in `factory/scripts/tests/` passes under bash 3.2, and each of AC3, AC4 and AC5 that
  changes the script has a self-test case that failed before the change.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `factory/scripts/tests/any-tool.sh` | the script |
| `board/done/p0f-48-any-tool-check-holes.m1-gathered.md` §Review, §Pre-flight | the findings; the record AC1-AC2 correct |
| `board/done/p0f-48-any-tool-check-holes.md` Evidence, Handoff log | AC2 |
| `factory/standards/definition-of-done.md` §Factory — a script card, a document card | the gates |

## Out of scope

- The router check (`p0f-51-router-check-other-claude-files`); it depends on this card because both edit `any-tool.sh`.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s and `factory/agents/reviewer-spec.md`'s checklists on 2026-12-29, 2 items fixed before round 1 and 4 after its FAIL
  (before round 1: the script's header did not list the URL blanking, so AC5 and the new Agent-tool rule are now in it; the m1 card's Pre-flight
  rows and Handoff log named the wrong commit, corrected with the old text kept; after the FAIL, round 2 walk of 2026-12-29: High 1, and Lows 2-4 below). Walked: factory script card (every script in
  `factory/scripts/tests/` run under `/bin/bash` 3.2.57, each changed behaviour has a check that failed first, no flags or
  exit codes changed) and factory document card for the two record corrections (dated, old wording shown, `grep -rn 5ff572d8`
  finds no other file citing the wrong commit, both done cards stay under 300 lines, checked by reading the files).

Round-1 fixes (FAIL, `reviewer-code`), per `review-loop.md` §What the author may fix. Commits as pushed: tests first `f2a94cb8`, fix `e80bff54`.

| Finding | Reproduced? | Change | Verified by |
|---|---|---|---|
| 1 (High) | Yes: the 8 probe lines (bold, italics, brackets, quotes, after a comma, "Agent tool:" label, list label, numbered list) plus "## Agent tool: spawn" and "\| Agent tool: spawn \| x \|" passed the check at `2da2d535`; run as self-tests in `f2a94cb8`: 10 FAIL | `NAMES_S` is `(^\|[^[:alnum:]-])Agent tools?...` again, so a capitalised Agent tool matches anywhere. `agent_tool_uses` first blanks, in a copy, only an Agent tool that opens a sentence (line start or after a word and ". "), a heading (after `#` signs) or a table cell (after "\| "), when no ":" follows; the original line is printed. Header lists exactly these | `any-tool.sh` at `e80bff54`: 0 FAIL, including AC3's four probes (still pass), the four "still caught" lines (`Use the Agent tool`, `via Agent tool`, `with the `Agent` tool`, `Use the Agent tool:`) and a mixed-line case; mutation (heading exemption removed): 1 FAIL |
| 2 (Low) | Yes, by reading: the pipe already stops every `\|` URL case, and `NAMES_I` already holds a backticked agent | Dropped both redundant parts (the backslash from the URL stop set, the backtick branch from `NAMES_S`); the header and the comment above `NAMES_I` say so | `any-tool.sh` 0 FAIL at `e80bff54`; the URL cases still pass |
| 3 (Low) | Yes: `b3a5b1b0` run in a scratch worktree prints 2 FAIL lines (the URL self-test and the real-repo check), `63397d99` 6, `5ff572d8` 0 | m1 card's Correction table now says "1 self-test FAIL; 2 FAIL lines in all", dated, old cell quoted | read the file |
| 4 (Low) | Yes: the m1 handoff entry "released to review/ ... fix 5ff572d8" had no correction | New dated entry on the m1 card quotes it and gives the right commits | read the file |

AC-to-evidence (original round; commits after the final rebase; checks are self-test cases in `factory/scripts/tests/any-tool.sh`; tests first in `5eb90f16`: 10 FAIL, then the fix `2da2d535`: 0 FAIL. AC3 and AC5 were changed again by the round-1 fixes above):

| AC | Evidence |
|---|---|
| AC1 | Record only. Ran each m1 commit's script under bash 3.2.57: `63397d99` 6 FAIL (AC2 x4, AC4 x2), `b3a5b1b0` 1 self-test FAIL (URL-only name) and 2 FAIL lines in all (the real-repo check flagged the `.../en/sub-agents` URL lines; corrected in round 1, it first said "1 FAIL"), `5ff572d8` 0 FAIL. `git show --stat` and the diff show `b3a5b1b0` holds NAMES_I/NAMES_S, the two-grep line and the header text; `5ff572d8` only the `sed`. The m1 card's Pre-flight AC2/AC4 rows now name `b3a5b1b0` (marked "corrected 2026-12-29: this said `5ff572d8`"), the AC5 row says `5ff572d8` adds only URL blanking, a dated Correction note keeps the old text and tabulates the three commits, and the Handoff log has a correction entry (`cbf4b97d`). |
| AC2 | Record only. `board/done/p0f-48-any-tool-check-holes.md` Evidence AC2 cell now reads "first, third and fourth failed before ... (corrected 2026-12-29 by `p0f-48-any-tool-check-holes.m1-gathered`; it said \"first and third failed before\")", and its Handoff log has a dated entry. Pre-flight above names both checklists (reviewer-code and reviewer-spec). |
| AC3 | Cases "... but this passes: Agent tools differ by product; read AGENTS.md first." / "## Agent tools" / "\| Agent tool \| Notes \|" / "Read it. Agent tools differ." failed in `5eb90f16`, pass in `2da2d535`. The first rule (`NAMES_S` needing a word or backtick before it) was too narrow and was replaced in round 1: now the capitalised name matches anywhere except the three openings, and not as a label (see the Round-1 fixes table). "Use Agent tool to dispatch." and "Use the Agent tools here." still fail the check (m1 AC2 cases unchanged). |
| AC4 | Cases "Dispatch with the `agent` tool." / "... `agent` tools." / "`agent tool`" must fail the check; they wrongly passed in `5eb90f16` (3 FAIL; "`Agent tool`" already failed), and are caught in `2da2d535`. `NAMES_I` gained a backticked `agent`, any case. "Use the agent tool to dispatch a reviewer." still passes. |
| AC5 | Cases "\|https://x.y/a\|AskUserQuestion\|", "See https://x.y/docs`AskUserQuestion`", "\| https://x.y/a\|TodoWrite \|" failed in `5eb90f16`, pass in `2da2d535`. URL blanking stops at `|` and a backtick (the backslash stop was redundant and dropped in round 1); the header lists the URL exception. |
| AC6 | All 8 `factory/scripts/tests/*.sh` exit 0 under `/bin/bash` (3.2.57) at the fix commit; any-tool.sh 0 FAIL on this checkout (46 files read) and `../ebook-app` (2 files). Self-test cases for AC3, AC4 and AC5 failed first (10 FAIL in `5eb90f16`). |

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-code`
- Round 1: **FAIL**, 2026-12-29, independent `reviewer-code` agent (Opus 5.5, high)

````
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | factory/scripts/tests/any-tool.sh:27 (header :9-13) | `NAMES_S='([[:alpha:]] \|`)Agent`? tools?...'` only matches a bare "Agent tool" that comes right after a letter and a space. AC3 only asked that "Agent tool(s)" pass when it opens a sentence, heading or table cell. The fix goes further: it also drops every mid-sentence use after punctuation (bold, italics, brackets, quotes, a comma), and it drops label lines. The header says only sentence, heading and cell openings are exempt. No self-test covers any of these forms, so the narrowing has no check. | Each of these probe lines is flagged at `5ff572d8` and passes at `2da2d535`, on a line without "Claude Code" in an agents file: "Spawn the reviewer with the **Agent tool**.", "Spawn the reviewer with the *Agent tool*.", "Dispatch reviewers (Agent tool).", `Spawn it with "Agent tool".`, "Reviewers run in parallel, Agent tool or not.", "Agent tool: spawn one reviewer per card.", "- Agent tool: spawn one reviewer per card.", "1. Agent tool to spawn the reviewer.". So a rule written in the factory's usual bold markdown reaches Codex, which has no such tool, and the check prints ok. The old over-match (AC3, Low) was loud. This miss is silent. Still caught: "Use the Agent tool", "via Agent tool", "with the `Agent` tool", "Use the Agent tool:". |
| 2 | Low | factory/scripts/tests/any-tool.sh:53, :27 | Two parts of the fix have no check that fails without them. I took the backslash out of the URL stop set (mutation M6): 0 FAIL, because a pipe already stops every `\|` case. I removed the backtick branch from `NAMES_S` (M7): 0 FAIL, because `NAMES_I` already matches backticked agent in any case. The header (:13-14) still claims the backslash stop. | No realistic input found. A later edit could drop the backslash stop and no test would notice. |
| 3 | Low | board/done/p0f-48-any-tool-check-holes.m1-gathered.md:89; this card's AC1 evidence | The record says `b3a5b1b0` gives "1 FAIL". In its own checkout it prints 2 FAIL lines: the URL-only self-test, and the real-repo check flagging the `.../en/sub-agents` URL lines (README.md:162, factory/INDEX.md:60). The table column says "Self-test result", so the table itself is accurate. The card's evidence line just says "1 FAIL". | Anyone who reruns `b3a5b1b0`, which is what the original finding described, sees 2 FAIL lines, not 1. |
| 4 | Low | board/done/p0f-48-any-tool-check-holes.m1-gathered.md:124, :126 | The handoff line "released to review/ (round 1). tests first 63397d99, b3a5b1b0; fix 5ff572d8" is wrong in the same way. The correction entry at :126 only points at the "done:" entry at :123. | A reader of :124 still sees "fix 5ff572d8", with no correction pointing at that line. |

Notes: Diffs 5eb90f16, 2da2d535, cbf4b97d; /bin/bash 3.2.57 worktree at f0787d6a (removed). All 8 tests/*.sh exit 0, 0 FAIL; any-tool.sh 0 FAIL on knowledge-repo (46 files) and ebook-app (2); old and new patterns give the same results on both real repos (14 hits / 0). Tests first: 5eb90f16 10 FAIL, 2da2d535 0. Mutations: old NAMES_S 4 FAIL; NAMES_I backtick removed 3 FAIL; old URL stop set 3 FAIL; pipe removed 1; backtick removed 1. Record corrections dated, show old wording; no other file cites the wrong commit. AC1, AC2, AC4, AC5, AC6 met; AC3's own probes pass but see finding 1. URL blanking hides nothing realistic. "Every Agent tool works." and "An Agent tool reads AGENTS.md." still flagged (loud, not raised).
````
- Round 2: **FAIL**, 2026-12-29, independent `reviewer-code` agent (Opus 5.5, high)

````
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | factory/scripts/tests/any-tool.sh:31 (OPEN `^[[:space:]]*`), header :13 | The rule exempts any "Agent tool" at the start of a line, indented or not, and treats it as a sentence opening. The factory's markdown is hard-wrapped, so a mid-sentence use often lands at a line start: a wrapped sentence, or the indented continuation of a list item. No test covers a wrapped line. The self-test at :128 treats an indented line ("  Agent tools differ...") as an opening. This is the same silent miss as round-1 High 1, and this card introduced it: `5ff572d8` (before the card) flags both lines below. `2da2d535` and `e80bff54` pass them. Rule files already wrap mid-sentence before a capitalised word after "the"/"a"/"with" (e.g. factory/standards/review-loop.md:48, factory/agents/researcher.md:42). | An agents file holding `1. For each card in review, spawn one fresh reviewer with the` / `   Agent tool, and wait for its verdict before the next card.` and `Spawn one reviewer per card with the` / `Agent tool and wait for its verdict.` prints "ok no Claude-only name ..." at the release commit. At `5ff572d8` it prints FAIL for :9 and :12. The rule reaches Codex and the check says ok. |
| 2 | Low | factory/scripts/tests/any-tool.sh:31 (`[[:alpha:]][.] `) | "After a word and '. '" also matches an abbreviation's dot, so "e.g. Agent tool" and "i.e. Agent tool" mid-sentence are exempt. `5ff572d8` flags them. | "Spawn one, e.g. Agent tool, per card." and "Use the tool, i.e. Agent tool." both pass silently. The rule files have 4 uses of "e.g."/"i.e." and none is followed by a capital, so this is not likely today. |
| 3 | Low | factory/scripts/tests/any-tool.sh:53, :49-50 | No test checks that the original line is printed and not the blanked copy. A mutation that drops `-e x` (M9) gives 0 FAIL. | No realistic input found. A later edit could print "Xgent tools differ. Use the Agent tool." in the defect report and no test would notice. |

Notes: Diff 2da2d535..e80bff54 plus 6b32a2c5; /bin/bash 3.2.57 at release 4fef0580. All 8 tests/*.sh exit 0; any-tool.sh ok on both repos. Tests first: f2a94cb8 exactly 10 FAIL. High 1 (round 1) closed: all 8 probes flagged, AC3's 4 openings pass. Step 3 attacks all flagged. Mutations of loop, ":" exclusion, "#+ ", "[|] ", ". " opening, indent each 1-4 FAIL. Low 2 parts confirmed redundant. Lows 3-4 corrections accurate, dated, quote old wording. Not raised: real uses opening a sentence/heading/cell or a dash label pass silently (AC3's accepted exemption); "the Agent\ntool" split across lines was missed before this card too.
````

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: seeded from `p0f-48-any-tool-check-holes.m1-gathered` round 1 findings 1-5 (coordinator's instruction).
- 2026-12-29 s-Prashants-MacBook-Pro-29c28627: claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-29c28627: done: tests first `5eb90f16` (10 FAIL: AC3 x4, AC4 x3, AC5 x3), fix `2da2d535`, record corrections `cbf4b97d` (m1 and parent done cards, dated, old text kept). All 8 factory test scripts pass under bash 3.2.57. Did not touch lib.sh, split.sh, release.sh, claim.sh. Next: independent review (reviewer-code; walk reviewer-spec's document-card rows too).
- 2026-12-29 s-Prashants-MacBook-Pro-29c28627: released to review/ (round 1). 
- 2026-12-29 s-Prashants-MacBook-Pro-29c28627: released to in-progress/. round-1 FAIL: fixing High 1 and Lows 2-4
- 2026-12-29 s-Prashants-MacBook-Pro-29c28627: round 1 FAIL (High 1: the bare-"Agent tool" rule dropped every use after punctuation or as a label; Lows 2-4). Fixed: tests first `f2a94cb8` (10 FAIL), fix `e80bff54` (the opposite rule: match anywhere, exempt only the three openings, never "Agent tool:"), dated corrections on the m1 done card. All 8 factory test scripts pass under bash 3.2.57; any-tool.sh 0 FAIL on this checkout (46 files) and `../ebook-app` (2). Next: round 2, fresh reviewer.
- 2026-12-29 s-Prashants-MacBook-Pro-29c28627: released to review/ (round 2). 

## Review — round 2 outcome: SPLIT

VERDICT: FAIL (round 2). The surviving finding(s) were moved to their own
cards with fresh review loops. This card's remaining scope passed and is
closed — it is **not** parked.

| Surviving finding | Fix card |
|---|---|
| no-opening-exemption | `p0f-48-any-tool-check-holes.m2-gathered.f1-no-opening-exemption` |

See standards/review-loop.md#the-split.
- 2026-12-29 s-Prashants-MacBook-Pro-29c28627: round 2 FAIL; split into 1 fix card(s). Remaining scope closed, not parked.
- 2026-12-29 s-Prashants-MacBook-Pro-29c28627: round 2 FAIL (High 1: an Agent tool at the start of a wrapped or indented line is exempt, so a mid-sentence use passes silently; Lows 2-3 folded into the fix card). Split into `p0f-48-any-tool-check-holes.m2-gathered.f1-no-opening-exemption` (coordinator decision 2026-12-29, owner-delegated: recommended option: no opening exemption, loud over-matching preferred; recorded in HANDOFF.md §Decisions). AC3 unticked; AC1, AC2, AC4-AC6 stand.
- 2026-12-29 s-Prashants-MacBook-Pro-29c28627: released to done/. round 2 split into 1 fix card(s)
