---
id: p0f-54-cost-levers
title: Write the owner's cost levers into the factory standards
phase: 0
agent: spec-writer
reviewer: reviewer-spec
status: review
modules: [factory/standards/review-loop.md, factory/standards/claim-protocol.md, factory/templates/task-card.md, factory/agents/orchestrator.md, .claude/agents]
depends_on: []
repo: knowledge-repo
severity: Medium
source: owner decision 2026-12-27 (HANDOFF §Decisions made since KICKOFF, "Cost levers")
created: 2026-12-27
review_round: 1
review_lines: 1
claimed_by: s-Prashants-MacBook-Pro-312bee73
claimed_at: 2026-12-27T20:19:16+0530
branch: 
---

# p0f-54-cost-levers — Write the owner's cost levers into the factory standards

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

On 2026-12-27 the owner approved six cost levers. Measured that day: reviews were 34% of spend, the
coordinator 28%, first-pass work 27% and follow-ups 12%. Most of it was re-reading context. Levers 1
(batch follow-ups) and 5 (the model and effort table) are already recorded in HANDOFF. This card writes
levers 3, 4 and 6 into the standards, so any session and any tool follows them, and lever 2 into the
orchestrator's role.

## Acceptance criteria

- [x] AC1 — **Scoped follow-up reviews** (`review-loop.md`): the reviewer of a follow-up card (`.mN`, `.fN`)
  reads the card, its findings, the diff and the sections the diff touches, not whole documents. The
  INDEX and line-limit checks still run on each touched file. A first-pass card keeps the full review.
- [x] AC2 — **Tight briefs** (`task-card.md` template plus `claim-protocol.md` or `review-loop.md`): `Files to load`
  names sections (`file.md §Heading`) where a whole file is not needed. Agents keep command output short:
  `head`, `grep -n` or `sed -n` ranges, not whole-file dumps of files over 100 lines.
- [x] AC3 — **Stronger pre-flight** (`review-loop.md` §Pre-flight): before release, the author writes a short
  AC-to-evidence table (AC, file:line or command, met?) under the Pre-flight heading, beside the existing
  checklist line, and re-runs any number the README states.
- [x] AC4 — **Light coordination** (`factory/agents/orchestrator.md`): the coordinator starts a fresh session
  at each phase gate or at about 150k tokens of context, after updating HANDOFF. It runs no status
  watchers or polling unless the owner asks. It passes an explicit model and effort level to every
  agent, per HANDOFF's model and effort table.
- [x] AC6 — **Effort in every agent file** (`.claude/agents/*.md` frontmatter, beside `model:`): `effort: high` for
  the six reviewer-* agents, architect, planner, spec-writer, research-verifier and orchestrator; `effort: medium`
  for implementer, researcher, test-writer, ui-designer and e2e-tester; `effort: low` for janitor and monitor.
  The orchestrator's role (AC4) names the exceptions the coordinator passes itself: `xhigh` for reviews of
  design, payment and gate cards, and Sonnet 5.5 at `low` for wording follow-ups. One test run shows that an
  agent started without an effort override runs at its file's level.
- [x] AC5 — Every changed document stays at or under 300 lines with an exact INDEX.
  `factory/scripts/tests/any-tool.sh` and the board-script tests pass.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/spec-writer.md` | role |
| `factory/standards/review-loop.md` | §Pre-flight, §The rounds |
| `factory/templates/task-card.md` | Files to load |
| `factory/agents/orchestrator.md` | coordination |
| `.claude/agents/*.md` | frontmatter only |
| `projects/ebook-generator/board/HANDOFF.md` | §Decisions made since KICKOFF, the rows of 2026-12-27 |

## Out of scope

- Changing review rounds, severities or the rule that every card gets a review.
- Card-by-card model choices beyond pointing at HANDOFF's table.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-spec.md`'s checklist on 2026-12-28, 0 items fixed. Numbers re-run 2026-12-28: line counts and effort counts as below; `any-tool.sh` exit 0; `board-scripts.sh` 0 failure(s).

| AC | Evidence (file:line or command) | Met? |
|---|---|---|
| AC1 | `factory/standards/review-loop.md:101` scoped follow-up review; INDEX item 4 | yes |
| AC2 | `factory/templates/task-card.md:58`; `factory/standards/claim-protocol.md:43` | yes |
| AC3 | `factory/standards/review-loop.md:76-79` AC-to-evidence table, re-run numbers | yes |
| AC4 | `factory/agents/orchestrator.md:60-74` §Cost discipline | yes |
| AC5 | `wc -l`: review-loop 233, claim-protocol 219, task-card 124, orchestrator 87; `any-tool.sh` exit 0, `board-scripts.sh` 0 failure(s) | yes |
| AC6 | `grep -h '^effort:' factory/agents/*.md \| sort \| uniq -c` → 11 high, 5 medium, 2 low; test run 2026-12-28 from a session started in this repo: janitor with no override ran `"effort":"low"` on `claude-haiku-5-5` (6 of 6 requests in its transcript), its file's level | yes |

## Review

- Reviewer agent: `reviewer-spec`
- Round 1: pending

## Handoff log

- 2026-12-27 s-Prashants-MacBook-Pro-fad310b9: filed from the owner's approval of the cost levers.
  Run it first after the 2026-12-29 reset, on Sonnet 5.5 at medium effort; review with Opus 5.5 at high.
- 2026-12-27 s-Prashants-MacBook-Pro-fad310b9: AC6 added on the owner's yes: an effort line in each agent file, so the
  model and effort table holds in every session, not only one that read HANDOFF or memory.
- 2026-12-27 s-Prashants-MacBook-Pro-312bee73: claimed.
- 2026-12-27 s-bench-deepseek: claimed from the main checkout (the session started in the bench folder). Wrote AC1
  (`review-loop.md` §Reviewer constraints, scoped follow-up reviews), AC2 (`task-card.md` §Files to load note,
  `claim-protocol.md` §Claiming a card "read tight"), AC3 (`review-loop.md` §Pre-flight: AC-to-evidence table,
  re-run stated numbers), AC4 (`orchestrator.md` §Cost discipline) and AC6's effort lines (11 high, 5 medium, 2 low).
  `any-tool.sh` and `board-scripts.sh` pass (0 failures). AC6's test run is NOT done yet: a janitor started from this
  session ran at effort medium, because the session had loaded the bench copy of the agent files (no `effort:` lines);
  `claude -p` from the main repo has no API credit. Next: rerun the test from a session whose folder is this repo,
  then pre-flight (with the AC-to-evidence table) and release.
- 2026-12-27 s-bench-deepseek: AC6 test, after moving this session's folder to this repo: janitor with no override still
  ran `effort: medium` (Haiku); with an explicit `effort: low` it ran `low`. Inconclusive: the session may still hold the
  agent files it loaded at start. Proposed a fresh Haiku session in this repo to run the test (`effort-default-test`).
  If the file default is not honoured, AC4's rule (the coordinator passes an explicit effort to every agent) still holds.
  Pre-flight table drafted above; the checklist line stays unticked until AC6's test is settled.
- 2026-12-28 s-Prashants-MacBook-Pro-312bee73: AC6 test settled. From this session (started in this repo, so it loaded the
  current agent files) a janitor started with no effort override ran at `effort: low` on Haiku in all 6 of its requests:
  the file default is honoured. The earlier `medium` came from stale agent files. Pre-flight ticked; to review.
- 2026-12-28 s-Prashants-MacBook-Pro-312bee73: released to review/ (round 1). AC1-AC6 met; AC6 test: no-override janitor ran low on Haiku. Next: reviewer-spec, scoped.
