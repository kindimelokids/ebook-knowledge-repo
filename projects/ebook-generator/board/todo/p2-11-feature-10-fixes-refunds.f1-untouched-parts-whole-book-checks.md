---
id: p2-11-feature-10-fixes-refunds.f1-untouched-parts-whole-book-checks
title: Fix surviving finding — untouched-parts-whole-book-checks
phase: 2
agent: spec-writer
status: todo
modules: []
depends_on: []
repo: knowledge-repo
severity: <Critical | High, as the reviewer graded it>
parent: p2-11-feature-10-fixes-refunds
depth: 1
source: review of p2-11-feature-10-fixes-refunds round 2, 2026-12-22
created: 2026-12-22
claimed_by:
claimed_at:
branch:
---

# p2-11-feature-10-fixes-refunds.f1-untouched-parts-whole-book-checks — fix surviving finding: untouched-parts-whole-book-checks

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

Paste the reviewer's row and its concrete failure from `p2-11-feature-10-fixes-refunds`'s round-2 verdict,
**unedited**. Rewriting it is how a finding becomes a different, easier problem.

> <finding, verbatim>

## Reproduction

```sh
<the exact command or steps that show the defect>
```

Observed 2026-12-22: <what happens>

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
| `projects/ebook-generator/board/done/p2-11-feature-10-fixes-refunds.md` | the parent's round-2 verdict |

## Out of scope

- The parent card's other scope — it passed and is closed.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-spec.md`'s checklist (two kinds: name both) on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-spec`
- Round 1: pending — **not** a reviewer who graded either round of `p2-11-feature-10-fixes-refunds`
- Round 2: pending — fresh

## Handoff log

- 2026-12-22 s-Prashants-MacBook-Pro-0f3aead8: created by split.sh from p2-11-feature-10-fixes-refunds round 2 (depth 1).
