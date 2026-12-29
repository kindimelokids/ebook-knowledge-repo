---
id: p6-f04-11-characters-show
title: "Fail a part holding a character its book language cannot show, in English and Hindi"
phase: 6
agent: implementer
reviewer: reviewer-code
status: todo
modules: [ebook-app/src/modules/validator, ebook-app/src/modules/languages, ebook-app/package.json]
depends_on: [p6-f04-10-readability-calibration, p6-f04-07-version-validation-record, p6-f11-09-admin-billing-country]
repo: ebook-app
claimed_by:
claimed_at:
branch:
created: 2026-12-29
---

# p6-f04-11-characters-show — The characters check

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

The `characters` free check fails the part holding a character the book cannot show (feature-04 AC15, F12), so that part is regenerated like any failing part. What shows is decided by the fonts, not by a list of allowed characters: a character shows when a font file the book's `RenderInput` names (`layout.compose(content, 'screen')`, the theme's fonts, among which Typst falls back) has a glyph for it in its character map, so ₹, %, ×, °, ± and every other symbol those fonts draw pass. On top, `languages.badChars(text, lang)` names what never shows or is refused whatever the fonts draw: control and format characters other than the zero-width joiner and non-joiner, private-use and unassigned code points, emoji that never render as text (a character with `Emoji_Presentation` not followed by U+FE0E, a character followed by U+FE0F, and U+200D anywhere but between two letters or marks, which is an emoji ZWJ sequence), and letters of another of the nine languages' scripts than the book's own (Latin letters are allowed in every book, feature-12 AC22a; known-issues-f12 m5). No Unicode class that holds text symbols refuses on its own: ©, ™, ✔, ♥ and the like pass or fail by the fonts alone. English and Hindi here; the other seven with their launch (`p5-08`).

## Why these dependencies

`p6-f04-10` is the card before this one on `validator` and on `ebook-app/package.json` (a font-reading library may be added). `p6-f11-09` is the last open card on `languages`: it follows `p6-f09-10` and every other card that edits it (plan Risk 10). `layout.compose` and the theme's font files exist from `p6-f03-04` and `-05`, upstream through `p6-f04-09`. `p6-f04-07` is here so that every suite AC3 runs is upstream (`p6-f04-05` and `-02` come with it, through `p6-f04-09`).

## Acceptance criteria

- [ ] AC1 — Given a part with an emoji that never renders as text (U+1F600; a ZWJ sequence such as U+1F469 U+200D U+1F4BB; ♥ followed by U+FE0F), a control character, Tamil letters in a Hindi book, Devanagari letters in an English book, or a symbol no font of the book's `RenderInput` has a glyph for (the test picks one from the fonts' character maps), when `freeChecks` runs, then it fails `characters` naming the part and each character with its index (feature-04 AC15).
- [ ] AC2 — Given "₹10,000", "25%", "3 × 4", "37°C", "±2" and each of © ® ™ ↔ ✔ ▶ ♥ ☎ alone in the running text of an English and of a Hindi Course book, then `characters` passes for each when a font of the book's `RenderInput` has its glyph, and fails it when run on a fixture font set without that glyph; `languages.badChars` holds no list of allowed symbols, digits or punctuation and no `Extended_Pictographic` test, only the classes the goal names, each named in `languages` (known-issues-f12 m5). That today's theme fonts draw these is `UNVERIFIED` (macOS fonts until Phase 4, ADR 0003 E24): a symbol they lack is tested for its pass on the theme's fonts plus a fixture font in the test folder (the theme folder is `layout`'s, not edited), and the gap goes to the handoff log for `layout`'s font test (plan Risk 4).
- [ ] AC3 — Given English and Hindi fixtures from `p6-f03-01`, then every check passes; and `p6-f03-08`'s suite, `p6-f04-03`'s G1 and G2 and the tests of `p6-f04-02` and `p6-f04-04` to `-10` (every one upstream of this card) pass unchanged when this card ends.
- [ ] AC4 — Given the check's answer, then the failing `partRef` is the part as `book-model` names it, so `p6-f03-11`'s loop regenerates that part (feature-04 AC18).
- [ ] AC5 — Given the tests, then they include text at the edges (the first and last Devanagari code points, a zero-width joiner in a conjunct, a combining mark on a Latin letter), and a font file that cannot be read makes the call `{passed: false, unavailable: true, reason}`, never a pass (feature-04 AC21).

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `factory/standards/definition-of-done.md` §Code — an implementation card | the gate |
| `factory/standards/design-principles.md` §Tests first, §Module boundaries, §Determinism over cleverness | rules the code is reviewed against |
| `projects/ebook-generator/plans/feature-04-validator.md` §Validator interface (rows `freeChecks`, `languages.badChars`), §Risks (row 4) | the calls, the font rule, the split with `p5-08` |
| `projects/ebook-generator/specs/features/feature-04-validator.md` §B. Free checks (AC15) | the behaviour |
| `projects/ebook-generator/adr/0003-render-engine.md` §Decision (2, 3) | `RenderInput` names the font files; fonts only from the theme |
| `projects/ebook-generator/board/todo/p6-f03-08-attempt-policy-tests.md` §Acceptance criteria | the suite AC3 keeps passing |
| `projects/ebook-generator/architecture/module-map.md` §Modules (rows `validator`, `languages`, `layout`), §Allowed calls (row `validator`) | interfaces |
| `projects/ebook-generator/specs/features/known-issues-f04.md` whole | by the rule (its header names `validator`; §p5-03-plan-f04-validator rounds 1 and 2 included); accounted in the plan |
| `projects/ebook-generator/adr/known-issues-adr.md` §1, §2, §4, §6 | by the rule (tagged `validator`); accounted in the plan |
| `projects/ebook-generator/specs/features/known-issues-f03.md` §4, §6 | by the rule (tagged `validator`); accounted in the plan |
| `projects/ebook-generator/specs/features/known-issues-f12.md` whole | by the rule (its header names `languages`); AC2 is m5 |
| `projects/ebook-generator/specs/features/known-issues-f02.md` §p5-01-plan-f02-order round 1, findings 4-7 | by the rule (tagged `languages`); accounted in the plan |
| `projects/ebook-generator/specs/features/known-issues-f09.md` §p5-05-plan-f09-payments round 2, findings 11-15 | by the rule (tagged `languages`); accounted in the plan |

Known-issues lists by the rule for `validator`, `languages` (re-run 2026-12-29): the six above.

## Out of scope

- Wrongly joined letters (shaping), AI-written native digits, characters an edit may hold → feature 12 (`p5-08`).
- The other seven languages → feature 12's launches. Choosing or licensing production fonts → Phase 4 (ADR 0003 §Consequences, E24).

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high` (not payment, refund or deletion code: HANDOFF §Decisions 2026-12-28). Author: `implementer`, Sonnet 5.5 at `medium` (app code, HANDOFF §Decisions 2026-12-27, 2026-12-28).
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: written by `p5-03-plan-f04-validator` (plan `plans/feature-04-validator.md`). Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: re-cut by `p5-03`'s round 1 fix (High 3): what shows comes from the theme fonts' character maps, not a whitelist; `badChars` names only never-shown classes and letters of another of the nine scripts; adds `ebook-app/package.json`. Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: `p5-03-plan-f04-validator.f1-suite-walk-upstream-only`: depends on `p6-f04-07` too, so every suite AC3 names is upstream. Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: `p5-03-plan-f04-validator.f2-never-shown-not-pictographic`: `badChars` refuses only emoji that never render as text (`Emoji_Presentation` unless U+FE0E follows, U+FE0F sequences, ZWJ outside letters), no `Extended_Pictographic`; AC2 tests © ® ™ ↔ ✔ ▶ ♥ ☎ in English and Hindi. Not claimed.
