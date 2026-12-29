---
id: p6-f12-09-hindi-end-to-end
title: "End to end in Hindi on the stand-ins: visitor to signed-in buyer to delivered Hindi PDF; language switch; earlier e2e suites unchanged"
phase: 6
agent: e2e-tester
reviewer: reviewer-code
status: todo
modules: [ebook-app/tests/f12-e2e]
depends_on: [p6-f12-08-every-word-in-english-and-hindi, p6-f12-02-book-text-in-its-language, p6-f12-03-writer-keeps-the-book-language, p6-f08-11-library-e2e, p6-f09-11-pay-and-refund-e2e]
milestone: M4
repo: ebook-app
claimed_by:
claimed_at:
branch:
created: 2026-12-29
---

# p6-f12-09-hindi-end-to-end — Feature 12's core, end to end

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

On this Mac, in local development (web and worker processes, `p6-f01-06` AC5's stand-in user off), with the text-AI
fake, placeholder pictures, the fake payment provider, email to the local log and the pinned real Typst: a Hindi
visitor becomes a buyer of a Hindi book and gets its screen PDF in Hindi, the `language` check regenerates what it must,
a language switch changes the app and not the book, and every earlier end-to-end suite still passes. Its run (the
commands, the emails in the local log, the PDFs) is what the Hindi native speaker's Phase 7 step reads beside
`p6-f12-08`'s sheet (plan Risk 14).

## Why these dependencies

`p6-f12-08` closes the `src/app` and `languages` chain (after `p6-f12-04`, `-05`, `-06`, `-07`); `p6-f12-02` and `-03` are the
plan's other two cards. `p6-f08-11-library-e2e` and `p6-f09-11-pay-and-refund-e2e` are in no other card's closure;
they, `p6-f12-02`'s `p6-f04-13` and `p6-f12-08`'s `p6-f03-16` and `p6-f11-10` make every suite AC5 names upstream.

## Acceptance criteria

- [ ] AC1 — Given a visitor whose browser lists `hi`, when they open A01, sign up by the email link in the local log
  (Hindi already selected), order and pay for a 24-page Hindi Course book whose topic they type in English, and the
  book is delivered, then A01, A02, the order form, the summary, the progress page and My Library are in Hindi, the ready
  email is in Hindi, and the screen PDF has 24 to 26 pages, `/Lang` `hi`, the template's fixed words in Hindi, page and
  chapter numbers in 0-9 and no Devanagari digit (feature-12 AC1-AC3, AC6, AC9, AC13, AC14, AC20).
- [ ] AC2 — Given the writer fake made to give one Hindi chapter a whole English sentence on its first answer, then the
  chapter is regenerated and the book delivered with `language` `passed` in its record; made to give it on every answer,
  that attempt fails naming `language`, and the order follows F3's path (feature-12 AC22, AC21).
- [ ] AC3 — Given the same user, when they switch the app language to English on A05, then the next notice and email
  are in English, My Library shows the Hindi title in Devanagari in the `--font-hindi` faces, the book page offers no
  way to change the book's language, the book's PDF and `profile.language` are unchanged, and prices stay in the
  currency of the billing country (feature-12 AC4, AC7, AC10, AC16).
- [ ] AC4 — Given an English user ordering the same order in Hindi and in English, then the summary's per-book price is
  the same for both (feature-12 AC12), and the Hindi book's chapter text is Devanagari running text (feature-12 AC13).
- [ ] AC5 — Given the earlier suites, then `tests/f03-e2e` (`p6-f03-16`) but its AC2 (the paid real-clock DeepSeek run,
  left out: known-issues-f08 §4 finding 14), `tests/f04-e2e` (`p6-f04-13`), `tests/f05-e2e` (`p6-f05-10`), `tests/f08-e2e`
  (`p6-f08-11`), `tests/f09-e2e` (`p6-f09-11`) and `tests/f11-e2e` (`p6-f11-10`) pass with no edit after every f12 card;
  the commands, the fakes' settings, each step's outcome and the emails' paths are in the handoff log; nothing reads a
  key or calls outside this Mac.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/e2e-tester.md` | role |
| `factory/standards/definition-of-done.md` §End-to-end card | the gate |
| `projects/ebook-generator/plans/feature-12-languages.md` §Phase table, §Feature criteria covered, §Risks (rows 14, 19, 20) | what each card built, the native reader's step |
| `projects/ebook-generator/specs/features/feature-12-languages.md` §Acceptance criteria | the behaviours walked |
| `projects/ebook-generator/specs/SPEC.md` §F12, §Non-functional requirements (N3) | the flow and the page count |
| `projects/ebook-generator/board/done/p6-f12-05-public-pages-in-my-language.md` §Acceptance criteria | visitor language, switcher |
| `projects/ebook-generator/board/done/p6-f12-06-change-app-language.md` §Acceptance criteria | the switch |
| `projects/ebook-generator/board/done/p6-f12-02-book-text-in-its-language.md` §Acceptance criteria (AC4) | the regeneration path |
| `projects/ebook-generator/board/done/p6-f08-11-library-e2e.md` §Acceptance criteria | how an earlier e2e runs local development and real Typst |
| `projects/ebook-generator/board/done/p6-f01-06-sign-in-screens.md` §Acceptance criteria (AC5) | the stand-in off in local development |
| `projects/ebook-generator/specs/features/known-issues-f12.md` whole | by the rule (the feature planned); accounted in the plan |
| `projects/ebook-generator/specs/features/known-issues-f01.md` §p5-07-plan-f01-accounts.f1-resend-not-counted-yet round 2, findings 1-3 | by the rule (tagged `tests`); accounted in the plan |
| `projects/ebook-generator/specs/features/known-issues-f08.md` §p5-06-plan-f08-library round 1, findings 1-14 | by the rule (tagged `tests`); finding 14 is AC5's left-out run |

Known-issues lists by the rule for `tests/f12-e2e` (re-run 2026-12-29): the three above.

## Out of scope

- The native speaker's reading → Phase 7. A paid DeepSeek run, and AC28's cost per language → the owner's spend before launch (plan Risk 15).
- Print files, EPUB, Urdu, the other seven languages → later slices.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high` (not payment, refund or deletion code: HANDOFF §Decisions 2026-12-28). Author: `e2e-tester`, Sonnet 5.5 at `medium` (tests, HANDOFF §Decisions 2026-12-27).
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-29c28627: written by `p5-08-plan-f12-languages` (plan `plans/feature-12-languages.md`). Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: coordinator edit 2026-12-29 (p5-11 round 1, High 2): Files to load names these 5 upstream cards in `board/done/`, not `board/todo/` (`p6-f01-06`, `p6-f08-11`, `p6-f12-02`, `p6-f12-05`, `p6-f12-06`; each is upstream, so it is in `done/` when this card can be claimed). No criterion changed.
