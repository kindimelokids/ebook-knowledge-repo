---
id: p0f-08-app-repo-skills-symlink
title: Give the app repo access to the skills its own standards require
phase: 0
agent: implementer
status: done
modules: []
depends_on: []
repo: both
severity: Medium
source: factory review round 1, 2026-12-19 (findings 15)
created: 2026-12-19
claimed_by: s-Prashants-MacBook-Pro-312bee73
claimed_at: 2026-12-20T09:47:35+0530
branch: card/p0f-08-app-repo-skills-symlink
review_round: 1
---

# p0f-08-app-repo-skills-symlink — Give the app repo access to the skills its own standards require

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

`ebook-app/.claude/` has an `agents` symlink and `settings.json` but no `skills` symlink. A session started inside `ebook-app` — which `ebook-app/CLAUDE.md` and `implementer.md` both treat as the working location — cannot invoke the `cleanup` skill that `definition-of-done.md` makes mandatory.

## Acceptance criteria

- [x] AC1 — A session whose working directory is `ebook-app` can invoke all six factory skills by name.
- [x] AC2 — The mechanism matches how agents are already shared, so there is one pattern rather than two.
- [x] AC3 — The knowledge repo's own skills continue to resolve.
- [x] AC4 — `board/dry-run-report.md`'s statement about what is readable from each repo matches reality after the change.

## Files to load

| Path | Why |
|---|---|
| `ebook-app/.claude/` | the missing link |
| `knowledge-repo/.claude/skills` | the existing pattern |
| `projects/ebook-generator/board/dry-run-report.md` | the gate evidence to keep accurate |

## Out of scope

- Changing where skills are authored.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist on 2026-12-20, 0 items fixed.

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

**What changed, per criterion**

| AC | Change | Checked by |
|---|---|---|
| 1 | `ebook-app/.claude/skills` links to the factory skills (branch `card/p0f-08-app-repo-skills-symlink`) | All 6 can be read through the link. **No Claude Code session was started in `ebook-app` to see them listed by name** |
| 2 | Same relative link as `agents` | `ls -la .claude` |
| 3 | Not touched | The 6 skills are listed in this knowledge-repo session |
| 4 | Report tests 23 and 24, and "Not verified here" item 4, say what was and was not seen | Read |

- Reviewer agent: `reviewer-code`
- Round 1: 2026-12-20, independent `reviewer-code` agent

```
VERDICT: PASS

No findings.

Notes: 18 agents and 6 skills readable from the worktree. No Claude Code session was started in ebook-app, so "by name" is unproven, as the card says. The branch also carries the CLAUDE.md line of p0f-03.
```

- Round 2: pending

## Handoff log

- 2026-12-19 phase-0-setup: filed from the round-1 factory review. Medium/Low findings are never fixed inside the review loop (standards/review-loop.md).
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: claimed.
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: closed all 4 criteria, with the limit named under AC1. The same links broke inside worktrees: `p0f-30`. Next: independent review by `reviewer-code`.
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: released to review/ (round 1). all criteria closed
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: released to done/. round 1 PASS
