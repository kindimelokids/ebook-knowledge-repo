---
id: p6-f12-03-writer-keeps-the-book-language
title: "Write the book in its book language whatever the topic's, with terms in its script and digits 0-9"
phase: 6
agent: implementer
reviewer: reviewer-code
status: in-progress
modules: [ebook-app/src/modules/writer, ebook-app/test/writer-language.test.ts]
depends_on: [p6-f05-05-write-picture-book, p6-f05-12-app-on-book-schema-2]
milestone: D
repo: ebook-app
claimed_by: s-Prashants-MacBook-Pro-b97dc851
claimed_at: 2026-12-31T11:23:26+0530
branch: card/p6-f12-03-writer-keeps-the-book-language
created: 2026-12-29
---

# p6-f12-03-writer-keeps-the-book-language — The writer's language rules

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

A user who types the topic in English and orders a Hindi book gets a Hindi book (feature-12 AC13): every prompt of
`writer` names the book language, never the topic's. A Hindi book writes each technical term in Devanagari with its
English form after it in brackets (AC15), and puts code, formulas, titles and English shown as its subject inside “ ”
or a table, which `p6-f12-02`'s check counts as set apart (AC22a). Digits the AI writes in a script's own form become 0-9 before any
check sees them (AC9, as `p5-08` edited it), so no part is regenerated for them. The rules are
`plans/feature-12-languages.md` §Languages interface row "writer rules", for all four types.

## Why these dependencies

`p6-f05-05-write-picture-book` is the last open card on `writer` (`p6-f03-01` → `p6-f05-01` → `-03` → `-05`); after it all
four types' prompts exist, and every suite AC5 names is upstream.

## Acceptance criteria

- [ ] AC1 — Given a profile with `language` `hi` and a topic typed in English (and one typed in Devanagari with
  `language` `en`), when `outline` and `writePart` run on `ai-text`'s fake for each of the four types, then every prompt
  the fake receives names the book language (code and English name) as the language to write in, and none asks for
  the topic's language.
- [ ] AC2 — Given a Hindi profile, then each part prompt states that a technical term is written in Devanagari with
  its English form after it in brackets in English letters, and that code, commands, formulas, titles and English shown
  as the subject go inside “ ” (U+201C, U+201D), never straight quotes, or in a table; given an English profile,
  neither line is in any prompt (plan Risk 21).
- [ ] AC3 — Given the fake answering a part with "अध्याय ३", "२०२६" and "٣" (Arabic-Indic) in its Texts, when the
  answer passes the schema check, then the content holds "अध्याय 3", "2026" and "3"; an answer holding only 0-9 comes
  back unchanged byte for byte, and `profile` is never changed (known-issues-f12 m4, plan Risk 3).
- [ ] AC4 — Given an English and a Hindi Course book on the fake whose answers all pass, then `metering` records one
  `outline` call and one `write` call per part, as `p6-f03-01`'s tests count them: the rules and the digit step add no
  `ai-text` call (plan Risk 15).
- [ ] AC5 — Given the earlier suites, then the tests `p6-f03-01`, `p6-f05-01`, `p6-f05-03` and `p6-f05-05` wrote pass
  with no edit; each is in this card's `depends_on` closure.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `factory/standards/definition-of-done.md` §Code — an implementation card | the gate |
| `factory/standards/design-principles.md` §Tests first, §Module boundaries | rules the code is reviewed against |
| `projects/ebook-generator/plans/feature-12-languages.md` §Languages interface (rows writer rules, `language`), §Risks (rows 2, 3, 15, 21) | the rules and the options weighed |
| `projects/ebook-generator/specs/features/feature-12-languages.md` §Acceptance criteria (AC9, AC13, AC15, AC22a) | the behaviour |
| `projects/ebook-generator/adr/0004-text-ai.md` §Decision | prompts, the schema check, the routing |
| `projects/ebook-generator/board/done/p6-f03-01-write-course-book.md` §Acceptance criteria | `outline`, `writePart`, the fake |
| `projects/ebook-generator/board/done/p6-f05-05-write-picture-book.md` §Acceptance criteria | the last type's prompts |
| `projects/ebook-generator/architecture/module-map.md` §Modules (row `writer`), §Allowed calls (row `writer`) | interfaces |
| `projects/ebook-generator/specs/features/known-issues-f12.md` whole | by the rule (the feature planned); m4 is AC3; its §p5-08-plan-f12-languages round 1, findings 3, 6-9, 12-13 included, finding 3 (`writer`): open, accounted in the plan; its §p5-08-plan-f12-languages round 2, findings 1-7 (tagged `writer`) added 2026-12-29 by the coordinator's loading edit |
| `projects/ebook-generator/adr/known-issues-adr.md` §4 | by the rule (tagged `writer`); accounted in the plan |
| `projects/ebook-generator/specs/features/known-issues-f03.md` §7 | by the rule (tagged `writer`); accounted in the plan |
| `projects/ebook-generator/specs/features/known-issues-f05.md` §4 | by the rule (tagged `writer`); accounted in the plan |

Known-issues lists by the rule for `writer` (re-run 2026-12-29): the four above.

## Out of scope

- Judging what the AI wrote → `p6-f12-02` (`language`), `p6-f04-11` (characters), `p6-f03-07` (simplicity in the book's language).
- Rewrites and fixes (F7, F10) → their plans, which reuse these prompts. The other seven languages → their launches.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high` (not payment, refund or deletion code: HANDOFF §Decisions 2026-12-28). Author: `implementer`, Sonnet 5.5 at `medium` (app code, HANDOFF §Decisions 2026-12-27, 2026-12-28).
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-29c28627: written by `p5-08-plan-f12-languages` (plan `plans/feature-12-languages.md`). Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-29c28627: coordinator-delegated loading edit after `p5-08-plan-f12-languages` round 2 (PASS): Files to load now names known-issues-f12 §p5-08-plan-f12-languages round 2, findings 1-7 in its whole-list row.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: coordinator edit 2026-12-29 (p5-11 round 1, High 2): Files to load names these 2 upstream cards in `board/done/`, not `board/todo/` (`p6-f03-01`, `p6-f05-05`; each is upstream, so it is in `done/` when this card can be claimed). No criterion changed.
- 2026-12-31 planner: `depends_on` + `p6-f05-12-app-on-book-schema-2` (B), which shares `writer`/`book-model` with this card: the pair is ordered B first, not by a B card waiting on a later milestone (`plans/milestones.md` §Dependency conflicts). No criterion changed.
- 2026-12-31 s-Prashants-MacBook-Pro-b97dc851: claimed.
- 2026-12-31 s-Prashants-MacBook-Pro-b97dc851: `modules:` gains `ebook-app/test/writer-language.test.ts`, the one test file this card creates (module-map §Files no module owns, ADR 0010 Decision 9; as `p6-f05-01`, `-03` and `-05` did). A new file: no card in `in-progress/` or `review/` holds it or `ebook-app/test` whole (checked). No existing test file is edited. Owner-delegated 2026-12-30: recommended option.
