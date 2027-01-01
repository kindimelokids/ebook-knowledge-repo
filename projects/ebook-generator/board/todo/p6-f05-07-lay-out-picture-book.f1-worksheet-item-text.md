---
id: p6-f05-07-lay-out-picture-book.f1-worksheet-item-text
title: Fix surviving finding — worksheet-item-text
phase: 6
agent: implementer
reviewer: reviewer-code
status: todo
modules: [ebook-app/src/modules/layout, ebook-app/src/modules/render, ebook-app/src/modules/languages/catalogue/f05, ebook-app/test/layout-picture.test.ts, ebook-app/test/render-picture.test.ts, ebook-app/test/helpers/picture-book.ts, ebook-app/test/layout-case.test.ts, ebook-app/test/layout.test.ts]
depends_on: []
repo: ebook-app
severity: <Critical | High, as the reviewer graded it>
parent: p6-f05-07-lay-out-picture-book
depth: 1
source: review of p6-f05-07-lay-out-picture-book round 2, 2027-01-02
created: 2027-01-02
claimed_by:
claimed_at:
branch:
---

# p6-f05-07-lay-out-picture-book.f1-worksheet-item-text — fix surviving finding: worksheet-item-text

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

Paste the reviewer's row and its concrete failure from `p6-f05-07-lay-out-picture-book`'s round-2 verdict,
**unedited**. Rewriting it is how a finding becomes a different, easier problem.

> <finding, verbatim>

## Reproduction

```sh
<the exact command or steps that show the defect>
```

Observed 2027-01-02: <what happens>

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
| `projects/ebook-generator/board/done/p6-f05-07-lay-out-picture-book.md` | the parent's round-2 verdict |

## Out of scope

- The parent card's other scope — it passed and is closed.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist (two kinds: name both) on <date>, <n> items fixed.

| AC | Evidence (file:line or command) | Met? |
|---|---|---|
| AC1 | <file:line, or the command and its result> | <yes/no> |

## Review

- Reviewer agent: `reviewer-code`
- Round 1: pending — **not** a reviewer who graded either round of `p6-f05-07-lay-out-picture-book`
- Round 2: pending — fresh

## Handoff log

- 2027-01-02 s-Prashants-MacBook-Pro-54179e75: created by split.sh from p6-f05-07-lay-out-picture-book round 2 (depth 1).
