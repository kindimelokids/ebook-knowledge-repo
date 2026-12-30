---
id: risk-006-operator-pseudocode-heads.m1-js-and-plain-lines
title: "Follow-up from risk-006 round 2: JS and Python lines that are not heads still count their keyword and name letters"
phase: 6
agent: implementer
reviewer: reviewer-code
status: todo
modules: [ebook-app/src/modules/writer, ebook-app/test/writer.test.ts]
depends_on: [risk-006-operator-pseudocode-heads.f1-marked-code, p6-f05-12-app-on-book-schema-2]
milestone: D
repo: ebook-app
created: 2026-12-30
claimed_by:
claimed_at:
branch:
---

# risk-006-operator-pseudocode-heads.m1-js-and-plain-lines — JS and plain Python lines in Hindi extras

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Gathered from `risk-006-operator-pseudocode-heads` round 2 (FAIL, 2026-12-30, `reviewer-code`): finding 3, the row word for word (the verdict is on that card's `## Review`). Highs 1-2 go to the split fix card `risk-006-operator-pseudocode-heads.f1-marked-code`.

**Likely closed by `.f1-marked-code`; check after it merges.** That card has the model wrap code in backticks and has the check drop only backtick spans. If the finding's lines, wrapped as a correct model would wrap them, are accepted there, this card closes with that evidence.

## Acceptance criteria

- [ ] AC1 — Round 2 finding 3 (Medium), word for word, below. Done when a Hindi worksheet and MCQ set made of the finding's JS and Python lines, as a correct model writes them, is accepted in 1 call, with a test; or when `.f1-marked-code` already does this, shown by a test on its head.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 3 | Medium | src/modules/writer/program-code.ts:199-216 (`withoutCodeIn`, outside heads) | Realistic JS and Python lines that are not Python heads still count their keyword and name letters. This was already the case at 9c37d57, so it is not a regression. The chain's AC1 ("Correct Hindi Python and JS worksheets and MCQs must pass") still fails on them, so the orchestrator may judge whether it should be higher. | `for (let i = 0; i < n; i++) {` keeps "for i", `for (let i = 0; i < arr.length; i++) {`, `if (a && b) {`, `} else if (marks >= 60) {`, `while (count < 10) {`, `for (const item of items) {` 19 letters, `switch (day) {`, `case 1:`, `default:`, `try {`, `} catch (error) {`. Others: `name.strip().lower().split()` keeps 10, `nums.map((n) => n * 2)` 9, `return a if a > b else b` 14, `async def fetch(url):` 8, `if any(n < 0 for n in nums):`, `if 0 in nums:`. A worksheet "जावास्क्रिप्ट लूप" of six JS block lines is refused at both commits. Follow-up card. |

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `board/done/risk-006-operator-pseudocode-heads.md` §Review | the verdict this row comes from |
| `ebook-app/src/modules/writer/checks.ts` | the language check |
| `ebook-app/src/modules/writer/program-code.ts` | `withoutCodeIn` |
| `ebook-app/test/writer.test.ts` | the tests to extend |

## Out of scope

- Highs 1-2 of the same round: `risk-006-operator-pseudocode-heads.f1-marked-code`.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist (code and tests) on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `medium`. Author: `implementer`, Sonnet 5.5 at `high`.
- Round 1: pending

## Handoff log

- 2026-12-30 s-Prashants-MacBook-Pro-865e0122: written from `risk-006-operator-pseudocode-heads` round 2 FAIL, finding 3 (review-loop §Follow-up cards; coordinator direction, owner-delegated 2026-12-30: recommended option). Not claimed. Likely closed by `.f1-marked-code`; check after it merges.
- 2026-12-30 s-Prashants-MacBook-Pro-865e0122: depends_on re-pointed from the closed `risk-006-operator-pseudocode-heads` to its fix card `risk-006-operator-pseudocode-heads.f1-marked-code` (split-code-cards.md §The held scope, step 2).
- 2026-12-30 s-Prashants-MacBook-Pro-865e0122: checked after `.f1-marked-code` merged (app master `20cd46d`). Closed in substance: the check no longer guesses, so each of the finding's JS and Python lines, marked `⟦ ⟧` as the prompt asks, is accepted alone (test `AC5 (marked code): every line of code from the reviews…`, `jsLines` and `pythonLines`), and the worksheet "जावास्क्रिप्ट लूप" of its six JS block lines is accepted in 1 call (test `AC5 (marked code): the reviews' Hindi worksheets…`). Not yet shown: a Hindi MCQ set made of exactly these lines. Whoever claims it can close it with one such test on master, or close it by the evidence above.
- 2026-12-31 planner: `depends_on` + `p6-f05-12-app-on-book-schema-2` (B), which shares `writer`/`book-model` with this card: the pair is ordered B first, not by a B card waiting on a later milestone (`plans/milestones.md` §Dependency conflicts). No criterion changed.
