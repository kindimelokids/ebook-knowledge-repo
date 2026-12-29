---
id: p0f-48-any-tool-check-holes.m2-gathered
title: "any-tool.sh name check m2: true commit record, dated record correction, bare Agent tool in prose, lowercase backticked name, URL blanking"
phase: 0
agent: implementer
reviewer: reviewer-code
status: in-progress
modules: [factory/scripts/tests/any-tool.sh, projects/ebook-generator/board/done/p0f-48-any-tool-check-holes.m1-gathered.md, projects/ebook-generator/board/done/p0f-48-any-tool-check-holes.md]
depends_on: [p0f-48-any-tool-check-holes.m1-gathered]
repo: knowledge-repo
severity: Medium
source: review of p0f-48-any-tool-check-holes.m1-gathered round 1, 2026-12-29 (findings 1-5)
claimed_by: s-Prashants-MacBook-Pro-29c28627
claimed_at: 2026-12-29T14:23:11+0530
branch: 
created: 2026-12-29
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

- [ ] AC1 — Finding 1 (Medium), verbatim: `board/review/p0f-48-any-tool-check-holes.m1-gathered.md (Pre-flight AC2/AC4/AC5 rows; Handoff log)` — `b3a5b1b0` is labelled "failing check for a name that sits only inside a URL", but it also holds the AC2/AC4 fix: NAMES_I/NAMES_S, the two-grep line and the header text. `5ff572d8` only adds URL blanking (`sed`, :47-48). The card gives `5ff572d8` as the fix for AC2 and AC4 and lists `b3a5b1b0` as "tests first". Tests still came first (`63397d99`: 6 FAIL, then `b3a5b1b0`). *Concrete failure:* Someone who runs `b3a5b1b0` expecting the 7 tests-first failures gets 1 FAIL (the URL case). A check that "the fix" fails without it, done by reverting `5ff572d8`, leaves AC2/AC4 fixed, so it proves nothing for them. This is the kind of record error AC1/AC3 were filed to correct.
- [ ] AC2 — Finding 2 (Medium), verbatim: `board/done/p0f-48-any-tool-check-holes.md:62; this card's Pre-flight` — AC3 corrects a board record, so per DoD §Which gate applies this card is two kinds. The "Factory — a document card" gate (reviewer-spec: "A corrected record is dated and shows what it said before") applies too. The corrected cell has no date and does not keep the old "first and third failed before". The parent's Handoff log has no entry. The pre-flight names only reviewer-code's checklist. *Concrete failure:* A reader of the closed card cannot tell when the Evidence row changed after closure, or what it said before. Only `git log` shows it. The missing checklist is the one DoD tells the reviewer to report.
- [ ] AC3 — Finding 3 (Low), verbatim: `factory/scripts/tests/any-tool.sh:22` — A bare capitalised "Agent tool(s)" now matches anywhere, including at the start of a sentence, in headings and in table cells of neutral prose. The old pattern needed "the " or a backtick. *Concrete failure:* These three probe lines are flagged: "Agent tools differ by product; read AGENTS.md first.", "## Agent tools", "\| Agent tool \| Notes \|". The failure is loud and AC2 makes it hard to avoid; neither repo has such a line today.
- [ ] AC4 — Finding 4 (Low), verbatim: `factory/scripts/tests/any-tool.sh:22, :49` — NAMES_S is case-sensitive, so a lowercase backticked tool name now passes. The old pattern caught it. AC4 only asked that everyday lowercase wording pass. *Concrete failure:* "Dispatch with the `agent` tool." in an agent file passes (probed). Plain "Use the agent tool to dispatch a reviewer." also passes, but AC4 asked for that, so it is not a defect.
- [ ] AC5 — Finding 5 (Low), verbatim: `factory/scripts/tests/any-tool.sh:48` — The URL-blanking pattern `https?://[^[:space:]),>]*` does not stop at `\|` or a backtick, so it can swallow a name written right after a URL. The URL exception is only in the inline comment at :47, not in the header (:6-12) that lists what is checked. *Concrete failure:* "\|https://x.y/a\|AskUserQuestion\|" and "See https://x.y/docs`AskUserQuestion`" both pass (probed). Neither repo has such a line.
- [ ] AC6 — Every file in `factory/scripts/tests/` passes under bash 3.2, and each of AC3, AC4 and AC5 that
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

- [ ] Checked against `factory/agents/reviewer-code.md`'s and `factory/agents/reviewer-spec.md`'s checklists on <date>, <n> items fixed.

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-code`
- Round 1: pending
- Round 2: pending (only after a round-1 FAIL; a fresh reviewer)

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: seeded from `p0f-48-any-tool-check-holes.m1-gathered` round 1 findings 1-5 (coordinator's instruction).
- 2026-12-29 s-Prashants-MacBook-Pro-29c28627: claimed.
