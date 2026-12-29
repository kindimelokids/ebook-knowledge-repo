---
id: p4-a22-app-route-split.f1-upstream-closure-proven
title: Fix surviving finding — upstream-closure-proven
phase: 4
agent: architect
status: todo
modules: [projects/ebook-generator/adr/0011-app-route-split.md, projects/ebook-generator/adr/INDEX.md, projects/ebook-generator/adr/known-issues-adr.md, projects/ebook-generator/architecture/module-map.md, projects/ebook-generator/architecture/module-map-choices.md, projects/ebook-generator/architecture/known-issues-architecture.md, projects/ebook-generator/prototypes/app-route-split, projects/ebook-generator/prototypes/INDEX.md, projects/ebook-generator/architecture/known-issues-architecture-part2.md, projects/ebook-generator/architecture/INDEX.md]
depends_on: []
repo: knowledge-repo
severity: <Critical | High, as the reviewer graded it>
parent: p4-a22-app-route-split
depth: 1
source: review of p4-a22-app-route-split round 2, 2026-12-29
created: 2026-12-29
claimed_by:
claimed_at:
branch:
---

# p4-a22-app-route-split.f1-upstream-closure-proven — fix surviving finding: upstream-closure-proven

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

Paste the reviewer's row and its concrete failure from `p4-a22-app-route-split`'s round-2 verdict,
**unedited**. Rewriting it is how a finding becomes a different, easier problem.

> <finding, verbatim>

## Reproduction

```sh
<the exact command or steps that show the defect>
```

Observed 2026-12-29: <what happens>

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
| `projects/ebook-generator/board/done/p4-a22-app-route-split.md` | the parent's round-2 verdict |

## Out of scope

- The parent card's other scope — it passed and is closed.

## Pre-flight

- [ ] Checked against `factory/agents/high.md`'s checklist (two kinds: name both) on <date>, <n> items fixed.

## Review

- Reviewer agent: `high`
- Round 1: pending — **not** a reviewer who graded either round of `p4-a22-app-route-split`
- Round 2: pending — fresh

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-29c28627: created by split.sh from p4-a22-app-route-split round 2 (depth 1).
