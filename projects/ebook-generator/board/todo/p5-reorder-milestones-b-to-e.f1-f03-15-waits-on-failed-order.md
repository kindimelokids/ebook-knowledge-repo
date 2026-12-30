---
id: p5-reorder-milestones-b-to-e.f1-f03-15-waits-on-failed-order
title: Fix surviving finding — f03-15-waits-on-failed-order
phase: 5
agent: planner
status: todo
modules: [projects/ebook-generator/plans/milestones.md, projects/ebook-generator/plans/INDEX.md, projects/ebook-generator/plans/known-issues-plans.md, projects/ebook-generator/plans/feature-01-accounts.md, projects/ebook-generator/plans/feature-03-generation.md, projects/ebook-generator/plans/feature-04-validator.md, projects/ebook-generator/plans/feature-05-book-types.md, projects/ebook-generator/plans/feature-08-library.md, projects/ebook-generator/plans/feature-11-admin.md, projects/ebook-generator/plans/feature-12-languages.md, projects/ebook-generator/board/todo/p6-f08-01-download-link-tests.md, projects/ebook-generator/board/todo/p6-f05-09-attempt-makes-every-type.md, projects/ebook-generator/board/todo/p6-f04-11-characters-show.md, projects/ebook-generator/board/todo/p6-f03-15-library-being-made.md, projects/ebook-generator/board/todo/p6-f08-03-version-rules-tests.md, projects/ebook-generator/board/todo/p6-f04-12-passed-and-disclaimer-shown.md, projects/ebook-generator/board/todo/p6-f05-11-case-and-picture-off-sale.md, projects/ebook-generator/board/todo/p6-f05-02-shared-front-pages.md, projects/ebook-generator/board/todo/p6-f12-02-book-text-in-its-language.md, projects/ebook-generator/board/todo/p6-f01-06-sign-in-screens.md, projects/ebook-generator/board/todo/p6-f12-05-public-pages-in-my-language.md, projects/ebook-generator/board/todo/p6-f05-04-lay-out-case-book.md, projects/ebook-generator/board/todo/p6-f12-08-every-word-in-english-and-hindi.md, projects/ebook-generator/board/todo/p5-a22-remodule-screens.md, projects/ebook-generator/board/todo/p6-f04-02-disclaimer-page-drawn.md, projects/ebook-generator/board/todo/p6-f04-07-version-validation-record.md, projects/ebook-generator/board/todo/p6-f03-14-ready-notice.md, projects/ebook-generator/board/todo/p6-f11-01-admin-gate.md, projects/ebook-generator/board/todo/p6-f03-16-every-order-ends-e2e.md, projects/ebook-generator/board/todo/p6-f11-09-admin-billing-country.md, projects/ebook-generator/board/todo/p6-f04-13-validator-e2e.md, projects/ebook-generator/board/todo/p6-f08-10-admin-files-not-made.md, projects/ebook-generator/plans/feature-02-order.md, projects/ebook-generator/board/todo/p6-f02-09-price-shown-and-held.md, projects/ebook-generator/board/todo/p6-f12-04-theme-fonts-draw-every-character.md, projects/ebook-generator/board/todo/p6-f03-11-save-only-a-passing-book.md, projects/ebook-generator/board/todo/p6-f08-04-download-a-version.md, projects/ebook-generator/board/todo/p6-f01-04-email-link-sign-in.md, projects/ebook-generator/board/todo/p6-f08-08-rules-across-versions.md]
depends_on: []
repo: knowledge-repo
severity: <Critical | High, as the reviewer graded it>
parent: p5-reorder-milestones-b-to-e
depth: 1
source: review of p5-reorder-milestones-b-to-e round 2, 2026-12-30
created: 2026-12-30
claimed_by:
claimed_at:
branch:
---

# p5-reorder-milestones-b-to-e.f1-f03-15-waits-on-failed-order — fix surviving finding: f03-15-waits-on-failed-order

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

Paste the reviewer's row and its concrete failure from `p5-reorder-milestones-b-to-e`'s round-2 verdict,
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
| `projects/ebook-generator/board/done/p5-reorder-milestones-b-to-e.md` | the parent's round-2 verdict |

## Out of scope

- The parent card's other scope — it passed and is closed.

## Pre-flight

- [ ] Checked against `factory/agents/high.md`'s checklist (two kinds: name both) on <date>, <n> items fixed.

## Review

- Reviewer agent: `high`
- Round 1: pending — **not** a reviewer who graded either round of `p5-reorder-milestones-b-to-e`
- Round 2: pending — fresh

## Handoff log

- 2026-12-30 s-Prashants-MacBook-Pro-312bee73: created by split.sh from p5-reorder-milestones-b-to-e round 2 (depth 1).
