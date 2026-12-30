---
id: p0f-49-claude-lists-skills-in-app
title: See a Claude Code session in ebook-app list the six skills, and correct p0f-47's AC6 record
phase: 0
agent: e2e-tester
status: todo
modules: [projects/ebook-generator/board/any-tool-dry-run-report.md, projects/ebook-generator/board/done/p0f-47-any-agent-setup.md]
depends_on: []
milestone: side
repo: knowledge-repo
severity: Medium
source: review of p0f-47 round 1, 2026-12-21 (finding 3, Medium), and round 2 (finding 3, Low)
claimed_by: 
claimed_at: 
branch: 
created: 2026-12-22
---

# p0f-49 — See a Claude Code session in ebook-app list the six skills, and correct p0f-47's AC6 record

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

`p0f-47` AC6 asks that a Claude Code session in `ebook-app` still lists the 18 agents and 6 skills after `CLAUDE.md` became an import of `AGENTS.md`. `claude agents` listed the 18; the 6 skills were only shown to be reachable through `.claude/skills`, because a headless `claude -p` stopped at "Credit balance is too low". The card ticked AC6 anyway, and its report says PARTIAL.

## Acceptance criteria

- [ ] AC1 — A Claude Code session started in `ebook-app` (after `card/p0f-47-any-agent-setup` is merged) lists the six factory skills by name; the commands and output are added to `board/any-tool-dry-run-report.md`.
- [ ] AC2 — The same session shows it loaded `AGENTS.md` through the import, for example by quoting its first heading; recorded the same way.
- [ ] AC3 — `p0f-47`'s AC6 and the report's Result row say what was seen, dated, and what they said before.
- [ ] AC4 — (p0f-47 round 2, finding 3, Low) The report says `claude agents` ran "where `CLAUDE.md` now holds only
  `@AGENTS.md`"; then it was 6 lines (heading, paragraph, import), one line only since 7947fba. The report says which.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/e2e-tester.md` | role |
| `projects/ebook-generator/board/any-tool-dry-run-report.md` | the record to complete |
| `projects/ebook-generator/board/done/p0f-47-any-agent-setup.md` | the AC6 tick to correct |

## Out of scope

- Anything else in `p0f-47`'s review; each finding has its own card.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-spec.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-spec`
- Round 1: pending
- Round 2: pending (only after a round-1 FAIL; a fresh reviewer)

## Handoff log

- 2026-12-22 s-Prashants-MacBook-Pro-312bee73: filed from `p0f-47` round 1. No card waits for it.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: coordinator edit 2026-12-29 (p5-11 round 1, High 4): modules were `[]`; now `projects/ebook-generator/board/any-tool-dry-run-report.md`, `projects/ebook-generator/board/done/p0f-47-any-agent-setup.md`, because AC1-AC4 write the dry-run report and correct p0f-47's AC6 tick. No criterion changed.
- 2026-12-30 s-Prashants-MacBook-Pro-ab3cb2d4: claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-ab3cb2d4: held: AC1/AC2 need a real Claude Code session in ebook-app; `claude -p` fails with 'Credit balance is too low'. Do not run `claude -p` again (it spends paid API credit); take this card only when the owner opens an interactive session in ebook-app or tops up credit. Owner-delegated 2026-12-30: recommended option.
- 2026-12-30 s-Prashants-MacBook-Pro-ab3cb2d4: released to todo/. held: headless session needs API credit
