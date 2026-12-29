---
id: p5-replan-milestones-a-f.f1-render-in-worker.f1-hash-seam
title: Fix surviving finding — hash-seam
phase: 5
agent: planner
status: todo
modules: [projects/ebook-generator/plans/milestones.md, projects/ebook-generator/plans/INDEX.md, projects/ebook-generator/plans/known-issues-plans.md, projects/ebook-generator/board/HANDOFF.md, projects/ebook-generator/board/todo/p6-f03-17c-render-in-worker.md, projects/ebook-generator/board/in-progress/p6-f03-17a-worker-entry-and-dev.md, projects/ebook-generator/board/todo/p6-f03-17-one-attempt-in-the-worker.md, projects/ebook-generator/board/todo/p6-f03-05-render-screen-pdf.md, projects/ebook-generator/board/todo/p6-f03-worker-adapters.md, projects/ebook-generator/board/todo/p6-f02-11-pay-accepts-order.md, projects/ebook-generator/board/todo/p6-f03-12-attempts-to-the-callers-policy.md]
depends_on: []
repo: knowledge-repo
severity: <Critical | High, as the reviewer graded it>
parent: p5-replan-milestones-a-f.f1-render-in-worker
depth: 2
source: review of p5-replan-milestones-a-f.f1-render-in-worker round 2, 2026-12-30
created: 2026-12-30
claimed_by:
claimed_at:
branch:
---

# p5-replan-milestones-a-f.f1-render-in-worker.f1-hash-seam — fix surviving finding: hash-seam

## INDEX
1. [The finding, verbatim](#the-finding-verbatim) — the contract
2. [Reproduction](#reproduction)
3. [Acceptance criteria](#acceptance-criteria)
4. [Files to load](#files-to-load)
5. [Out of scope](#out-of-scope)
6. [Pre-flight](#pre-flight)
7. [Review](#review)
8. [Handoff log](#handoff-log)

## The finding, verbatim

Paste the reviewer's row and its concrete failure from `p5-replan-milestones-a-f.f1-render-in-worker`'s round-2 verdict,
**unedited**. Rewriting it is how a finding becomes a different, easier problem.

> <finding, verbatim>

## Reproduction

```sh
<the exact command or steps that show the defect>
```

Observed 2026-12-30: <what happens>

## Acceptance criteria

- [ ] AC1 — Given the input in the reproduction, when it is run, then the defect
      is gone — shown by that same reproduction now producing <what>.
- [ ] AC2 — The **class** is addressed, not only this instance: state where else
      this shape occurs and what was found.
- [ ] AC3 — A regression check fails without the fix.

If the finding is disputed, AC1 becomes "determine whether the finding is real,
with evidence"; closing with "it was not, and here is why" is a valid outcome.

## Files to load

| Path | Why |
|---|---|
| <the file the finding names> | the defect |
| `projects/ebook-generator/board/done/p5-replan-milestones-a-f.f1-render-in-worker.md` | the parent's round-2 verdict |

## Out of scope

- The parent card's other scope — it passed and is closed.

## Pre-flight

- [ ] Checked against `factory/agents/high.md`'s checklist (two kinds: name both) on <date>, <n> items fixed.

## Review

- Reviewer agent: `high`
- Round 1: pending — **not** a reviewer who graded either round of `p5-replan-milestones-a-f.f1-render-in-worker`
- Round 2: pending — fresh

## Handoff log

- 2026-12-30 s-Prashants-MacBook-Pro-a20c58c3: created by split.sh from p5-replan-milestones-a-f.f1-render-in-worker round 2 (depth 2).
