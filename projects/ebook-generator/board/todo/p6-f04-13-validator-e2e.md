---
id: p6-f04-13-validator-e2e
title: "End to end on fakes: ticked, judged sensitive and confirmed books; a failing check regenerated; the record kept"
phase: 6
agent: e2e-tester
reviewer: reviewer-code
status: todo
modules: [ebook-app/tests/f04-e2e]
depends_on: [p6-f04-11-characters-show, p6-f03-05a-render-hindi]
milestone: E
repo: ebook-app
claimed_by:
claimed_at:
branch:
created: 2026-12-29
---

# p6-f04-13-validator-e2e — Validator end to end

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

Walk the app on this Mac, on the text-AI fake and placeholder pictures (no paid call), from accepted order to delivered book, through every free check and the AI judge, and show that no book is delivered unchecked: SPEC N7's sample (an unticked medical topic, an unflagged topic with a medical chapter), a confirmed book, and parts made to fail a check and be regenerated.

## Why these dependencies

`p6-f04-11` follows `p6-f04-12`, this plan's last card in the new order, and so reaches every other one; AC4's chapter with U+1F600 is its check. `p6-f03-05a-render-hindi`: AC1's Hindi order needs Hindi book PDFs.

## Acceptance criteria

- [ ] AC1 — Given an English and a Hindi order on the fake, when each is delivered, then the version's record shows every check of plan §Validator interface with a result (`readability` `not-checked`, as no limits are set), the four scores per chapter, and "Passed our quality checks" on the progress page (feature-04 AC1, AC28).
- [ ] AC2 — Given a medical topic ticked at order time, and an unflagged topic whose judge fake finds a medical chapter, then both books carry the page with the medical wording of their order time, within N to N+2 pages, and only the second sends the `disclaimer-added` notice (N7; AC23, AC24, AC26).
- [ ] AC3 — Given a topic confirmed not sensitive whose judge finds a legal chapter, then no page, no notice, and the record lists the kind (AC25).
- [ ] AC4 — Given the writer fake made to give an MCQ with no answer, a Hindi chapter with U+1F600 (a character no theme font maps; the fonts may draw Tamil, `plans/feature-12-languages.md` Risk 16), and a chapter over seeded readability limits, then each part is regenerated and the book delivered; made to fail 3 times, the attempt fails and the record names the check (AC18, AC20, AC22).
- [ ] AC5 — Given the run, then the commands, the fakes' settings and each order's outcome are in this card's handoff log.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/e2e-tester.md` | role |
| `factory/standards/definition-of-done.md` §End-to-end card | the gate |
| `projects/ebook-generator/plans/feature-04-validator.md` §Phase table, §Validator interface, §Feature criteria covered | what each card built |
| `projects/ebook-generator/specs/features/feature-04-validator.md` §Acceptance criteria | the behaviour walked |
| `projects/ebook-generator/specs/SPEC.md` §Non-functional requirements (N3, N5, N6, N7) | the targets |
| `projects/ebook-generator/board/done/p6-f03-16-every-order-ends-e2e.md` §Acceptance criteria | how an order is driven on this Mac |
| `projects/ebook-generator/specs/features/known-issues-f04.md` INDEX only | the feature's list; every entry is accounted in the plan |
| `projects/ebook-generator/specs/features/known-issues-f04.md` §p5-03-plan-f04-validator.f2-never-shown-not-pictographic round 2, findings 1-5 | finding 2: AC4's Tamil letter fails only while no theme font maps Tamil |

Known-issues lists by the rule: the suite edits no module; the feature's list above.

## Out of scope

- Real DeepSeek calls and the calibration run → the owner's spend (plan Risk 5).
- Print files and EPUBs → feature 08's later slice.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high` (not payment, refund or deletion code: HANDOFF §Decisions 2026-12-28). Author: `e2e-tester`, Sonnet 5.5 at `medium` (HANDOFF §Decisions 2026-12-27).
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: written by `p5-03-plan-f04-validator` (plan `plans/feature-04-validator.md`). Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: Files to load gains known-issues-f04 §p5-03-plan-f04-validator.f2-never-shown-not-pictographic round 2 (tagged `validator`, `languages`): a loading edit the coordinator delegated; no criterion changed. Not claimed.
- 2026-12-29 p5-10-pre-build-coordinator-edits: AC4's test letter: "a Tamil letter" → U+1F600 (`plans/feature-12-languages.md` Risk 16). No other criterion changed.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: coordinator edit 2026-12-29 (p5-11 round 1, High 2): Files to load names this upstream card in `board/done/`, not `board/todo/` (`p6-f03-16`; each is upstream, so it is in `done/` when this card can be claimed). No criterion changed.
- 2026-12-30 s-Prashants-MacBook-Pro-312bee73 (planner, `p5-reorder-milestones-b-to-e`): milestone E → D (`p6-f12-02`, D, needs this suite: a real test need); depends_on `p6-f04-12` → `p6-f04-11` (AC4) and `p6-f03-05a` (AC1's Hindi order; it was missing). Why rewritten; no criterion changed.
- 2026-12-30 s-Prashants-MacBook-Pro-312bee73 (planner, `p5-reorder-milestones-b-to-e` round 2): milestone back to E (round 2: `p6-f12-02`, which needs this suite, moves to E instead); depends_on unchanged. AC1's Hindi order also needs the uncarded lift of `p6-f02-16`'s English-only refusal (`known-issues-plans.md`).
