---
id: p0f-22-gate-naming-drift
title: Every reference to a gate names a section that exists
phase: 0
agent: janitor
status: done
modules: []
depends_on: []
repo: knowledge-repo
severity: Low
source: review of p0h-02 round 2, 2026-12-19 (findings 4 and 5)
created: 2026-12-19
claimed_by: s-Prashants-MacBook-Pro-312bee73
claimed_at: 2026-12-20T09:48:40+0530
branch: 
review_round: 1
---

# p0f-22 — Every reference to a gate names a section that exists

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Naming drift after the gate split. `implementer.md` and `ui-designer.md` still cite `definition-of-done.md` "§Code" and "§Design", but no section carries either name any more — the gates are `Code — a test-first card` / `Code — an implementation card` and `Design — an app screen card` / `Design — a themed document card`. Separately, the standard's INDEX and its Research note say "read **the gate rule** first" and "see the gate rule above", but the file defines Rule 1, Rule 2 and Rule 3 and nothing named "the gate rule"; the section is still headed "Per-**artifact** gates" while its first line says grade by card kind; and `review/SKILL.md` still says "Check the artifact's gate".

## Acceptance criteria

- [x] AC1 — Every cross-reference to a definition-of-done section names a section that exists; verified by grepping every `§` reference against the headings.
- [x] AC2 — "The gate rule" either names a defined thing or is replaced by the rule numbers.
- [x] AC3 — The section heading and its own first line agree on whether gates are per artifact or per card kind.
- [x] AC4 — A `ui-designer` loading the gate for `design/book-themes/` is told which of the two Design gates governs.

## Files to load

| Path | Why |
|---|---|
| `factory/standards/definition-of-done.md` | the headings and rule names |
| `factory/agents/implementer.md`, `ui-designer.md` | the stale §references |
| `factory/skills/review/SKILL.md` | "the artifact's gate" |

## Out of scope

- Renaming the gates themselves.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-spec.md`'s checklist on 2026-12-20, 0 items fixed.

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

**What changed, per criterion**

| AC | Change | Checked by |
|---|---|---|
| 1 | `implementer.md` and `ui-designer.md` name gates that exist | Script over every link and § reference in `factory/`, `CLAUDE.md`, `README.md` and the board documents: 334 checked; the only misses are two samples and one template anchor, which are placeholders |
| 2 | Replaced by "rule 1"; the rules have their own section | Search for "gate rule" in `factory/`: only the section itself |
| 3 | "Per-card-kind gates", and "go by what the card delivers" | Read |
| 4 | `ui-designer.md` maps each of its two directories to its gate | Read |

- Reviewer agent: `reviewer-spec`
- Round 1: 2026-12-20, independent `reviewer-spec` agent

```
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|---|---|---|---|
| 1 | Low | agents/implementer.md:58-61 | Lists "branch and worktree cleaned up" as part of the gate; the gate has no such item and cleanup comes after done/ | An implementer removes the worktree before review |

Notes: all four criteria met; every reference names a heading that exists.
```

- Round 2: pending

Medium and Low findings are carried by `p0f-34-gates-and-reviewers-leftovers`.

## Handoff log

- 2026-12-19 sess-p0h02: filed from a review. Medium/Low findings are never fixed inside the review loop (standards/review-loop.md).
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: repaired the card. Each field had been written one place too late, so the title held the agent and the Goal held the criteria. No wording changed except the title.
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: claimed.
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: closed all 4 criteria. Next: independent review by `reviewer-spec`.
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: released to review/ (round 1). all criteria closed
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: released to done/. round 1 PASS
