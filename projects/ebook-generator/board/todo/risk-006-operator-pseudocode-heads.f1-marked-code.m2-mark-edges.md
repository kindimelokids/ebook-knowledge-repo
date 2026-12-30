---
id: risk-006-operator-pseudocode-heads.f1-marked-code.m2-mark-edges
title: "Follow-up from .f1-marked-code round 2: spaced, unbalanced and lone ⟦ ⟧ marks"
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

# risk-006-operator-pseudocode-heads.f1-marked-code.m2-mark-edges — spaced, unbalanced and lone marks

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Gathered from `risk-006-operator-pseudocode-heads.f1-marked-code` round 2 (PASS, 2026-12-30, `reviewer-code`): findings 1-3, each row word for word (the verdict is on that card's `## Review`). This card runs after it, on its `marked-code.ts`, `index.ts` and `checks.ts`.

## Acceptance criteria

- [ ] AC1 — Finding 1 (Low). Done when a spaced mark (`⟦ print(x) ⟧`) comes back without stray white space and the length check counts the same words as the returned part, with a test; or when the choice is kept and stated in the module's comment.
- [ ] AC2 — Finding 2 (Low). Done when unbalanced or nested marks get a re-ask that names the malformed marks, with a test; or when the choice is kept and stated in the module's comment.
- [ ] AC3 — Finding 3 (Low). Done when a lone mark in a title or heading leaves no stray white space, with a test; or when the choice is kept and stated in the module's comment.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Low | src/modules/writer/index.ts:115 (`lengthVerdict` counts the marked json), :117-118 | The length is judged on the marked text, but the words are counted on the unmarked one. A mark written with spaces inside it is also kept as stray white space. | Worksheet items `⟦ print(x) ⟧`, `⟦ len(y) ⟧` are accepted and come back as `" print(x) "` and `" len(y) "`. During the length check each spaced `⟦` and `⟧` counts as a word. This only happens if the model spaces its marks, which the prompt's examples do not do. |
| 2 | Low | src/modules/writer/marked-code.ts:11 (`MARKED`), checks.ts:122-129 | When marks are not balanced or are nested, everything they wrap is counted as English. The re-ask does not tell the model that the marks were malformed. | The items `⟦print(x)` and `print("नमस्ते")⟧` (a lone opener and a lone closer), or the nested `⟦if x ⟦and⟧ the light is red and the road is wet⟧`, take 3 calls and end in `WriterError` "the extras.worksheet is not in Hindi: put each piece of program code in ⟦ ⟧; …". The error goes in the safe direction: nothing English is accepted. It depends on the model writing broken marks. |
| 3 | Low | src/modules/writer/marked-code.ts:28 (`unmarked`) | A lone mark in a title or heading is removed and the white space next to it stays. | The title `अध्याय ⟦` comes back as `"अध्याय "`, and the heading `⟧ लूप` as `" लूप"`. Nothing reaches the reader beyond a space. |

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `board/done/risk-006-operator-pseudocode-heads.f1-marked-code.md` §Review | the verdict these rows come from |
| `ebook-app/src/modules/writer/marked-code.ts` | `MARKED`, `unmarked` |
| `ebook-app/src/modules/writer/index.ts` | the length check and the returned part |
| `ebook-app/src/modules/writer/checks.ts` | `placedLetters` |
| `ebook-app/test/writer.test.ts` | the tests to extend |

## Out of scope

- `risk-006-operator-pseudocode-heads.f1-marked-code.m1-prose-places` (round 1 Medium 3).

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist (code and tests) on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `medium`. Author: `implementer`, Sonnet 5.5 at `high`.
- Round 1: pending

## Handoff log

- 2026-12-30 s-Prashants-MacBook-Pro-865e0122: written from `risk-006-operator-pseudocode-heads.f1-marked-code` round 2 PASS, findings 1-3 (review-loop §Follow-up cards; coordinator direction, owner-delegated 2026-12-30: recommended option). Not claimed.
- 2026-12-31 planner: `depends_on` + `p6-f05-12-app-on-book-schema-2` (B), which shares `writer`/`book-model` with this card: the pair is ordered B first, not by a B card waiting on a later milestone (`plans/milestones.md` §Dependency conflicts). No criterion changed.
