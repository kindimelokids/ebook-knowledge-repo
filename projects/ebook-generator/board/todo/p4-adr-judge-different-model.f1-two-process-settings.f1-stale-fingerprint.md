---
id: p4-adr-judge-different-model.f1-two-process-settings.f1-stale-fingerprint
title: Fix surviving finding — stale-fingerprint
phase: 4
agent: architect
status: todo
modules: [projects/ebook-generator/adr/0015-judge-different-model.md, projects/ebook-generator/adr/known-issues-adr.md]
depends_on: []
repo: knowledge-repo
severity: <Critical | High, as the reviewer graded it>
parent: p4-adr-judge-different-model.f1-two-process-settings
depth: 2
source: review of p4-adr-judge-different-model.f1-two-process-settings round 2, 2026-12-31
created: 2026-12-31
claimed_by:
claimed_at:
branch:
---

# p4-adr-judge-different-model.f1-two-process-settings.f1-stale-fingerprint — fix surviving finding: stale-fingerprint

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

Paste the reviewer's row and its concrete failure from `p4-adr-judge-different-model.f1-two-process-settings`'s round-2 verdict,
**unedited**. Rewriting it is how a finding becomes a different, easier problem.

> <finding, verbatim>

## Reproduction

```sh
<the exact command or steps that show the defect>
```

Observed 2026-12-31: <what happens>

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
| `projects/ebook-generator/board/done/p4-adr-judge-different-model.f1-two-process-settings.md` | the parent's round-2 verdict |

## Out of scope

- The parent card's other scope — it passed and is closed.

## Pre-flight

- [ ] Checked against `factory/agents/high.md`'s checklist (two kinds: name both) on <date>, <n> items fixed.

## Review

- Reviewer agent: `high`
- Round 1: pending — **not** a reviewer who graded either round of `p4-adr-judge-different-model.f1-two-process-settings`
- Round 2: pending — fresh

## Handoff log

- 2026-12-31 s-Prashants-MacBook-Pro-7bb55926: created by split.sh from p4-adr-judge-different-model.f1-two-process-settings round 2 (depth 2).
