---
id: p6-f02-01-order-form.f1-no-word-outside-t
title: Fix surviving finding — no-word-outside-t
phase: 6
agent: implementer
status: todo
modules: [ebook-app/package.json, ebook-app/src/app, ebook-app/src/modules/ui-kit, ebook-app/src/modules/languages, ebook-app/src/modules/accounts, ebook-app/src/modules/orders]
depends_on: []
repo: ebook-app
severity: <Critical | High, as the reviewer graded it>
parent: p6-f02-01-order-form
depth: 1
source: review of p6-f02-01-order-form round 2, 2026-12-29
created: 2026-12-29
claimed_by:
claimed_at:
branch:
---

# p6-f02-01-order-form.f1-no-word-outside-t — fix surviving finding: no-word-outside-t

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

Paste the reviewer's row and its concrete failure from `p6-f02-01-order-form`'s round-2 verdict,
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
| `projects/ebook-generator/board/done/p6-f02-01-order-form.md` | the parent's round-2 verdict |

## Out of scope

- The parent card's other scope — it passed and is closed.

## Pre-flight

- [ ] Checked against `factory/agents/implementer.md`'s checklist (two kinds: name both) on <date>, <n> items fixed.

## Review

- Reviewer agent: `implementer`
- Round 1: pending — **not** a reviewer who graded either round of `p6-f02-01-order-form`
- Round 2: pending — fresh

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: created by split.sh from p6-f02-01-order-form round 2 (depth 1).
