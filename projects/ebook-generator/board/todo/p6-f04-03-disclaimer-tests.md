---
id: p6-f04-03-disclaimer-tests
title: "Failing tests: which disclaimer page and wordings a version must carry, and when generation adds it"
phase: 6
agent: test-writer
reviewer: reviewer-code
status: todo
modules: [ebook-app/tests/f04-disclaimer]
depends_on: [p6-f04-01-dated-disclaimer-wording, p6-f03-12-attempts-to-the-callers-policy]
milestone: M3
repo: ebook-app
claimed_by:
claimed_at:
branch:
created: 2026-12-29
---

# p6-f04-03-disclaimer-tests — Failing tests for the disclaimer page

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

A suite in `ebook-app/tests/f04-disclaimer` that fails today and states the disclaimer rules as invariants, in two named groups: **G1** for `validator.freeChecks`' `disclaimer` check (`p6-f04-04` must pass it unchanged) and **G2** for the page `generation` puts in an order's book (`p6-f04-05` must pass it unchanged). The rules have cases that are easy to get half right: the tick, a confirmation, the topic check's kinds, the judge's kinds as delivered, all three wordings, and the wording in force at the order.

## Why these dependencies

`p6-f04-01` gives `content-policy.disclaimer`, which both groups call to build the expected wording, so a failure names the missing behaviour, not a missing function. `p6-f03-12` gives `generation.start` and its events on the fakes `p6-f03-08`'s suite uses; G2 drives an order through them.

## Acceptance criteria

- [ ] AC1 — Given G1, then it has one test per row of the plan's disclaimer rule (§Validator interface): ticked with no kind (all three, `tick`), ticked with a topic kind, unticked with judged kinds (`ai-judge`), confirmed not sensitive with a judged kind (no page), nothing found (no page); each also with the page missing, unwanted, with a kind too few or too many, and with a wording changed, each failing `partRef: 'disclaimerPage'` with the plan's `detail`.
- [ ] AC2 — Given G1's wording cases, then a wording changed after `profile.orderedAt` still passes with the old text and fails with the new (feature-04 D2), in English and in Hindi.
- [ ] AC3 — Given G2, driven through `generation.start` on the fakes with the judge fake set per chapter, then: a ticked order's book is delivered with its page and its page count in N to N+2; an unticked order whose judge finds a kind gets the page (`ai-judge`) before delivery; a confirmed order gets none and is delivered as written; and a kind found only in a chapter version that was later regenerated away adds nothing (feature-04 D7).
- [ ] AC4 — Given the suite run today, then every test fails with a message naming the missing behaviour (no page check, no page added), not an import error; fixtures include all three kinds, an empty kind list, a Hindi book and a 300-page order.
- [ ] AC5 — Given the handoff log, then it holds the command that runs each group and the expected failures.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/test-writer.md` | role |
| `factory/standards/definition-of-done.md` §Code — a test-first card | the gate |
| `projects/ebook-generator/plans/feature-04-validator.md` §Phase table, §Validator interface | the cards and the exact rule and payloads under test |
| `projects/ebook-generator/board/todo/p6-f04-04-disclaimer-check.md` §Acceptance criteria | G1 |
| `projects/ebook-generator/board/todo/p6-f04-05-disclaimer-page-added.md` §Acceptance criteria | G2 |
| `projects/ebook-generator/specs/features/feature-04-validator.md` §E. Disclaimer page, §Open questions (D2, D7) | the behaviour |
| `projects/ebook-generator/architecture/book-schema.json` `$defs` `Profile`, `DisclaimerPage`, `DisclaimerMatchesOrder` (read with a line limit) | what valid content holds |
| `projects/ebook-generator/plans/feature-03-generation.md` §Generation interface | `start`, `status`, `JobSucceeded`, `freeChecks`, `judge` |
| `projects/ebook-generator/board/done/p6-f03-08-attempt-policy-tests.md` §Acceptance criteria | the fakes and how a suite drives a job |
| `projects/ebook-generator/specs/features/known-issues-f04.md` whole | by the rule (its header names `validator`; §p5-03-plan-f04-validator rounds 1 and 2 included); accounted in the plan |
| `projects/ebook-generator/adr/known-issues-adr.md` §1, §2, §4, §6 | by the rule (tagged `validator`); accounted in the plan |
| `projects/ebook-generator/specs/features/known-issues-f03.md` §4, §6 | by the rule (tagged `validator`, `generation`); accounted in the plan |

Known-issues lists by the rule for the suite's subjects, `validator` and `generation` (re-run 2026-12-29): the three above; `generation`'s other sections are loaded by `p6-f04-05`.

## Out of scope

- Implementing either group → `p6-f04-04`, `p6-f04-05`.
- Drawing the page → `p6-f04-02`.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high` (not payment, refund or deletion code: HANDOFF §Decisions 2026-12-28). Author: `test-writer`, Sonnet 5.5 at `medium` (tests, HANDOFF §Decisions 2026-12-27).
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: written by `p5-03-plan-f04-validator` (plan `plans/feature-04-validator.md`). Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: coordinator edit 2026-12-29 (p5-11 round 1, High 2): Files to load names this upstream card in `board/done/`, not `board/todo/` (`p6-f03-08`; each is upstream, so it is in `done/` when this card can be claimed). No criterion changed.
- 2026-12-29 s-Prashants-MacBook-Pro-c8968afb (architect, `p6-f02-map-sync-2` round 1 High 1; coordinator decision 2026-12-29, owner-delegated: fail closed): every `validator.freeChecks` call this card makes or tests must pass `ctx.createdAt`, the `Version.createdAt` the version will carry (required; missing or malformed, the `schema` check fails, never `not-checked`) (map rows `validator`, `library`; choices A24; known-issues-architecture-part2.md open item 3). No criterion changed here; the coordinator brings the AC text level.
