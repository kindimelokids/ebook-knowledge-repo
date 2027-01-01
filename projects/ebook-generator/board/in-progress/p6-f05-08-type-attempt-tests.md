---
id: p6-f05-08-type-attempt-tests
title: "Failing tests: each type's pictures, the whole-page fit of case and picture books, and the how-to fit beyond ±25% writer bias"
phase: 6
agent: test-writer
reviewer: reviewer-code
status: in-progress
modules: [ebook-app/tests/f05-types]
depends_on: [p6-f05-07-lay-out-picture-book.f1-worksheet-item-text, p6-f03-10-attempt-makes-book.f1-fit-on-the-real-theme]
milestone: B
repo: ebook-app
claimed_by: s-Prashants-MacBook-Pro-54179e75
claimed_at: 2027-01-02T03:54:11+0530
branch: card/p6-f05-08-type-attempt-tests
created: 2026-12-29
---

# p6-f05-08-type-attempt-tests — Failing tests for an attempt that makes every type

## INDEX
1. [Goal](#goal)
2. [Why these dependencies](#why-these-dependencies)
3. [Acceptance criteria](#acceptance-criteria)
4. [Files to load](#files-to-load)
5. [Out of scope](#out-of-scope)
6. [Pre-flight](#pre-flight)
7. [Review](#review)
8. [Handoff log](#handoff-log)

## Goal

A failing suite, `ebook-app/tests/f05-types`, for `p6-f05-09`: the invariants an attempt must keep when it makes a case,
how-to or picture book. m = max(T, R) with R per type; required places first; case and picture books fitted by whole
pages before their pictures are made, so m is fixed; at most 6 fit renders; a how-to book fitted by words that lands
in N to N+2 or fails, also with a writer biased beyond the ±25% page-fit tested. A test-first card: its deliverable is
a suite that fails for the missing behaviour, not an import error.

## Why these dependencies

`p6-f03-10-attempt-makes-book` gives the attempt these tests call, on fakes. `p6-f05-07` is the last of the type cards,
so `writer`'s outlines, `layout.imagePlaces` and the real Typst templates of every type exist for the fixtures; the
suite needs no code from any card after `p6-f05-09`.

## Acceptance criteria

- [ ] AC1 — Given fake `writer`, `images` and `render` and an order job's spec (f03 plan §Generation interface), when the
  suite runs, then its tests assert m = max(T, R) per type with R from plan §Type interface: Basic (T 5) how-to 5 (cover and the first 4 step
  figures in book order), a 30-case Basic case book 31, a Premium (T 10) picture book of 19 story pages 20, a 7-chapter
  Basic Course 8 (unchanged, f03-10); each picture at its place's size from `layout.imagePlaces(type, 'screen')`.
- [ ] AC2 — Given the suite, when it runs, then its tests assert that a case or picture book whose first render is outside N to N+2 gets whole cases or story
  pages added (through `writePart` for one more) or removed (the last), each change one fit render, at most 6, on a
  render whose frames are empty; that the images stage starts only after the fit, with `status().images.total` = m
  fixed from then; and that a book still outside after 6 renders fails the attempt and never reaches the save.
- [ ] AC3 — Given the suite, when it runs, then its tests run the how-to fit on the real Typst templates (`p6-f05-06`) with a fake writer biased +75% and −29%
  on every chapter (`p4-08`'s measured extremes; `known-issues-architecture.md` §p4-12-architecture-gate round 2,
  finding 1), at 24, 50 and 300 pages: each lands in N to N+2 within 6 fit renders or the attempt fails; no saved
  version is outside N to N+2; the renders each book took are written to the test report.
- [ ] AC4 — Given the suite, when its fixtures are read, then they include N = 24 with every extra, N = 300 with none, a Hindi book of each type, a case part longer
  than its box and a picture-book page of 4 sentences; each test is named after the 09 criterion it checks.
- [ ] AC5 — Given the suite run now, then every test fails with a message naming the missing behaviour (not an import
  error), uses only the shapes of plan §Type interface and the f03 plan's §Generation interface, and the exact command
  and the expected failures are in this card's handoff log.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/test-writer.md` | role |
| `factory/standards/definition-of-done.md` §Code — a test-first card | the gate |
| `factory/standards/design-principles.md` §Tests first, §Determinism over cleverness | fakes, injected clock |
| `projects/ebook-generator/plans/feature-05-book-types.md` §Type interface, §Risks rows 2, 4, 5, 6 | m, R, the fit order, the bias runs |
| `projects/ebook-generator/plans/feature-03-generation.md` §Generation interface, §Risks row 18 | `jobSpec`, `status`, Course's m |
| `projects/ebook-generator/specs/features/feature-05-book-types.md` §G. Image places, §I. Fit, and what happens when it fails, §Assumptions (A5) | what the tests hold |
| `projects/ebook-generator/specs/features/feature-04-validator.md` §D. Regeneration and attempts (AC18, AC19) | fit changes as regenerations |
| `projects/ebook-generator/prototypes/page-fit/README.md` §A writer biased one way, §AC2: the fit loop | the loop, the stop rule, the bias |
| `projects/ebook-generator/architecture/cost-model.md` §Text per book, per tier and type | the measured biases (column b) |
| `projects/ebook-generator/architecture/known-issues-architecture.md` §p4-12-architecture-gate round 2, findings 1-2 | AC3 |
| `projects/ebook-generator/specs/features/known-issues-f03.md` §p5-02-plan-f03-generation.f1-image-count-per-chapter round 1, findings 2-4; round 2, findings 1-3 | m and K, accounted in the plan |
| `projects/ebook-generator/specs/features/known-issues-f05.md` §p5-04-plan-f05-book-types round 1, findings 3-10 | by the rule (tagged `generation`; finding 5 is this card); not fixed by the plan |
| `projects/ebook-generator/specs/features/known-issues-f05.md` §p5-04-plan-f05-book-types round 2, findings 2-5 | by the rule (tagged `generation`, the module it tests); not fixed by the plan |

Known-issues lists by the rule: the suite is no module; the lists for `generation`, the module it tests, are the two
above, and `p6-f05-09` loads the rest.

## Out of scope

- Making the tests pass → `p6-f05-09`. Course's attempt tests → `p6-f03-08`. Real AI calls → none (plan Risk 11).

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high`. Author: `test-writer`, Sonnet 5.5 at `high` (page fit, HANDOFF §Decisions 2026-12-27).
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-b497c1a2: written by `p5-04-plan-f05-book-types` (plan `plans/feature-05-book-types.md`). Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3 (`p5-11-planning-gate`, coordinator edit for its AC3): AC1-AC4 put in Given/when/then form only (AC1 gains "when the suite runs, then its"; AC2-AC3 "Given the suite, when it runs, then its"; AC4 "Given the suite, when its fixtures are read, then they"). Every assertion, number, fixture and reference is unchanged; no criterion's meaning changed.
- 2027-01-02 s-Prashants-MacBook-Pro-54179e75: claimed.
