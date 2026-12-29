---
id: p6-f08-11-library-e2e
title: "Check end to end: find a book in My Library, download it, the refusals, a remake and the admin's parts"
phase: 6
agent: e2e-tester
reviewer: reviewer-code
status: todo
modules: [ebook-app/tests/f08-e2e]
depends_on: [p6-f08-10-admin-files-not-made, p6-f08-08-rules-across-versions, p6-f05-10-every-type-e2e]
milestone: M4
repo: ebook-app
claimed_by:
claimed_at:
branch:
created: 2026-12-29
---

# p6-f08-11-library-e2e — End to end: order, list, download, expiry, refusals, remake, the admin; sizes and times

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

Walk the real app on this Mac, after the code exists: a paid order reaches My Library, its book page and its screen PDF through a link; the link expires; other people are refused; a missing file is made again; the admin downloads and sees files not made. It also records each tier's screen PDF size and remake time at the sizes sold, for the cost model (plan Risk 12).

## Why these dependencies

`p6-f08-10` and `p6-f08-08` are this plan's last cards; `p6-f05-10` walks every book type end to end first, so a picture book can be ordered.

## Acceptance criteria

- [ ] AC1 — Given a signed-in local user who orders and pays (fake provider) a 24-page English Course book and a Hindi one, when each is delivered, then My Library lists it with version 1 made by the order, its book page shows "Passed our quality checks", and its screen PDF downloads through a link: 24 to 26 pages, no app name, logo or "made with" line in its text, not encrypted (feature-08 AC1, AC7, AC9, AC15, AC21).
- [ ] AC2 — Given the run's accelerated clock, then the link at 15 minutes shows A13's expired page; another user asking for that version is refused; a visitor is sent to sign in; the admin downloads the version from the order's page (AC10-AC13).
- [ ] AC3 — Given the stored file removed from the local folder, then a new request shows it being made again, the in-app notice comes within 5 minutes, and the file downloads with N to N+2 pages; with the render made to fail four times, "not available yet" shows and the admin's list holds it, and a later request makes it (AC22, AC23).
- [ ] AC4 — Given 50-page Basic and 300-page Premium books of the Course and picture types made on the fakes with real Typst, when each file is removed and remade, then each remake ends within 5 minutes, and each screen PDF's size in bytes and each remake's time are in this card's handoff log (plan Risk 12).
- [ ] AC5 — Given the run, then the exact commands, the clock used and each step's outcome and time are in this card's handoff log, and it reads no key and makes no network call outside this Mac.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/e2e-tester.md` | role |
| `factory/standards/definition-of-done.md` §End-to-end card | the gate |
| `projects/ebook-generator/plans/feature-08-library.md` §Phase table, §Feature criteria covered, §Risks rows 12, 20 | what this run checks; sizes and times |
| `projects/ebook-generator/specs/features/feature-08-library.md` §Acceptance criteria | the behaviour |
| `projects/ebook-generator/specs/SPEC.md` §Non-functional requirements (N2, N3) | the bounds |
| `projects/ebook-generator/adr/0002-hosting-and-jobs.md` §The core-first slice, traced | the processes run |
| `projects/ebook-generator/specs/features/known-issues-f08.md` whole | by the rule; every entry is accounted in the plan; §4 (p5-06-plan-f08-library round 1, findings 1-14, this plan's review) added 2026-12-29 by the coordinator's loading edit |
| `projects/ebook-generator/specs/features/known-issues-f03.md` §p5-02-plan-f03-generation round 1, findings 4-9; §p5-02-plan-f03-generation round 2, findings 3-7; §p5-02-plan-f03-generation.f2-fence-decides-outcome round 1, findings 2, 4-6; §p5-02-plan-f03-generation.f2-fence-decides-outcome round 2, findings 1-5 | by the rule; each entry is accounted in the plan, none is this card's criterion |
| `projects/ebook-generator/specs/features/known-issues-f02.md` §p5-01-plan-f02-order round 1, findings 4-7 | by the rule; each entry is accounted in the plan, none is this card's criterion |
| `projects/ebook-generator/specs/features/known-issues-f04.md` §p5-03-plan-f04-validator round 1, findings 4-13 | by the rule; each entry is accounted in the plan, none is this card's criterion |

Known-issues lists by the rule for `library` (re-run 2026-12-29): the 4 above; no other list or section names them (re-checked 2026-12-29 after p5-06 round 1 finding 1; known-issues-f01 §6's `tests` is feature 01's test cards, not a module-map module, so it is not loaded). `specs/known-issues-spec.md` is read at planning cards, not build cards; `architecture/known-issues-architecture.md` §5 and §7 are tagged none.

## Out of scope

- Print files, EPUB, deleting a book, account deletion → later slices. G12's edge window → `p4-07` (plan Risk 20).

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high`. Author: `e2e-tester`, Sonnet 5.5 at `medium`.
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-b497c1a2: written by `p5-06-plan-f08-library` (plan `plans/feature-08-library.md`). Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-b497c1a2: coordinator-delegated loading edit after `p5-06-plan-f08-library` round 1 (PASS): Files to load now names known-issues-f08 §4 (p5-06-plan-f08-library round 1, findings 1-14) named in its whole-list row. Not claimed.
