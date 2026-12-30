---
id: p6-f03-01-write-course-book.m1-gathered.f3-masking-test
title: "The per-text masking test passes under the joined-masking mutant"
phase: 6
agent: implementer
status: in-progress
modules: [ebook-app/src/modules/writer, ebook-app/test/writer.test.ts]
depends_on: [p6-f03-01-write-course-book.m1-gathered.f1-all-caps-english]
reviewer: reviewer-code
milestone: D
repo: ebook-app
severity: High
parent: p6-f03-01-write-course-book.m1-gathered
depth: 1
source: review of p6-f03-01-write-course-book.m1-gathered round 2, 2026-12-30
created: 2026-12-30
claimed_by: s-Prashants-MacBook-Pro-865e0122
claimed_at: 2026-12-30T17:44:40+0530
branch: card/p6-f03-01-write-course-book.m1-gathered.f3-masking-test
---

# p6-f03-01-write-course-book.m1-gathered.f3-masking-test — fix surviving finding: masking-test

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

From `p6-f03-01-write-course-book.m1-gathered`'s round-2 verdict, unedited:

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 3 | High | test/writer.test.ts (test `AC1: each text is masked alone: a “ in one chapter title and a ” in a later one…`) | The test named for per-text masking passes without asserting it. The round 1 Medium 2 fix therefore has no regression protection, although the handoff log says joined masking is killed. (This is in the Critical-by-default class. I graded it High because the code under test is correct.) | Mutant `[texts.join(' ')].flatMap((text) => [...counted(text)]…)` passes all 58 writer tests. The test's three titles join into one text that is quoted from end to end, and the new fallback counts that whole. Under the mutant, chapter titles `['किताब “Getting Started', 'Formulas and Functions', 'Charts” किताब']` are accepted; the real code refuses them (checked). |

## Reproduction

From the app worktree, in `src/modules/writer/checks.ts` replace `texts.flatMap((text) => [...counted(text)]` by `[texts.join(' ')].flatMap((text) => [...counted(text)]` and run the writer tests:

```sh
node --import ./test/helpers/tsx-register.ts --test test/writer.test.ts
```

Observed 2026-12-30: all 58 writer tests pass under the mutant (the review reproduced it); with `['किताब “Getting Started', 'Formulas and Functions', 'Charts” किताब']` as chapter titles the real code refuses and the mutant accepts.

## Acceptance criteria

- [ ] AC1 — Given the mutant in the reproduction, when the writer tests run, then at least one fails. Guidance: a test that the joined-masking mutant fails, with chapter titles `['किताब “Getting Started', 'Formulas and Functions', 'Charts” किताब']` refused and asked again.
- [ ] AC2 — The class: the same check for the other places that group several texts (section headings, running text, an extra's items), by the same kind of test, or a note in the handoff log of why one is not needed.
- [ ] AC3 — The new test passes on the current code and fails under the mutant (checked by applying it).

If the finding is disputed, AC1 becomes "determine whether the finding is real,
with evidence"; closing with "it was not, and here is why" is a valid outcome.

## Files to load

| Path | Why |
|---|---|
| `ebook-app/src/modules/writer/checks.ts` | the defect |
| `ebook-app/test/writer.test.ts` | the tests to extend |
| `projects/ebook-generator/board/done/p6-f03-01-write-course-book.m1-gathered.md` | the parent's round-2 verdict |

## Out of scope

- The parent card's other scope — it passed and is closed.
- The sibling fix cards' findings: `.f1-all-caps-english`, `.f2-code-in-extras`, `.f3-masking-test`; and the follow-up `p6-f03-01-write-course-book.m1-gathered.m2-gathered` (Mediums 4 to 6).

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist (code and tests) on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high`. Author: `implementer`, Sonnet 5.5 at `high`.
- Round 1: pending — **not** a reviewer who graded either round of `p6-f03-01-write-course-book.m1-gathered`
- Round 2: pending — fresh

## Handoff log

- 2026-12-30 s-Prashants-MacBook-Pro-dedd060d: created by split.sh from p6-f03-01-write-course-book.m1-gathered round 2 (depth 1).
- 2026-12-30 s-Prashants-MacBook-Pro-dedd060d: filled in. Chain order f1, then f3, then f2: every card edits `checks.ts` and `writer.test.ts`. Start from `factory/scripts/chain.sh --tip p6-f03-01-write-course-book.m1-gathered.f3-masking-test` (`split-code-cards.md` §Starting a chain card); implementer Sonnet 5.5 at `high`; milestone M2. Guidance: A test that the joined-masking mutant fails.
- 2026-12-30 s-Prashants-MacBook-Pro-865e0122: claimed.
