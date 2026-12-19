---
id: zz-split-test
title: Throwaway card exercising split.sh (delete after)
phase: 0
agent: implementer
status: done
modules: []
depends_on: []
repo: knowledge-repo
depth: 0
created: 2026-12-19
claimed_by: sess-split-test
claimed_at: 2026-12-19T07:19:13+0530
branch: card/zz-split-test
---

# zz-split-test — throwaway

## INDEX
1. [Goal](#goal)
2. [Pre-flight](#pre-flight)
3. [Review](#review)
4. [Handoff log](#handoff-log)

## Goal

Exercise split.sh. Deleted when the test is recorded.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist on 2026-12-19, 0 items fixed.

## Review

- Reviewer agent: `reviewer-code`
- Round 1: FAIL
- Round 2: pending

## Handoff log

- 2026-12-19 test: created.
- 2026-12-19 sess-split-test: claimed.
- 2026-12-19 sess-split-test: released to review/. round 1 done

## Review — round 2

VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|---|---|---|---|
| 1 | High | a.sh:1 | boundary not checked | bad input accepted |
| 2 | High | b.sh:2 | error swallowed | failure invisible |

## Review — round 2 outcome: SPLIT

VERDICT: FAIL (round 2). The surviving finding(s) were moved to their own
cards with fresh review loops. This card's remaining scope passed and is
closed — it is **not** parked.

| Surviving finding | Fix card |
|---|---|
| boundary-check | `zz-split-test.f1-boundary-check` |
| swallowed-error | `zz-split-test.f2-swallowed-error` |

See standards/review-loop.md#the-split.
- 2026-12-19 sess-split-test: round 2 FAIL; split into 2 fix card(s). Remaining scope closed, not parked.
- 2026-12-19 sess-split-test: released to done/. round 2 split into 2 fix cards
