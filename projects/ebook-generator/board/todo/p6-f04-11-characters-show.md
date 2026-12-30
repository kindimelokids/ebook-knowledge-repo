---
id: p6-f04-11-characters-show
title: "Fail a part holding a character its book language cannot show, in English and Hindi"
phase: 6
agent: implementer
reviewer: reviewer-code
status: todo
modules: [ebook-app/src/modules/validator, ebook-app/src/modules/languages/index.ts, ebook-app/src/modules/languages/catalogue/f04, ebook-app/package.json]
depends_on: [p6-f04-10-readability-calibration, p6-f04-07-version-validation-record, p6-f04-12-passed-and-disclaimer-shown, p6-languages-catalogue-per-feature]
milestone: D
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

The `characters` free check fails the part holding a character the book cannot show (feature-04 AC15, F12), so that part is regenerated like any failing part. One rule judges every code point, with no class of characters refused on its own (owner-delegated 2026-12-28: recommended option, plan Risk 4): (a) a code point with Unicode `Default_Ignorable_Code_Point` (U+200C, U+200D, U+FE00 to U+FE0F, the soft hyphen and the like) never fails and needs no glyph, because the shaper hides it; (b) every other code point fails only when no font file the book's `RenderInput` names (`layout.compose(content, 'screen')`, the theme's fonts, among which Typst falls back) maps it in its character map, and the failure names that code point. `languages.badChars(text, covers)` applies the rule, `covers` being the fonts' character maps; it holds no list of characters. So ₹ % × ° ± © ™ ✔ ♥ ♈ ⭐ ➕ ☕ pass when a theme font draws them, ♥ or ✔ followed by U+FE0F and क् followed by U+200D pass, and an emoji such as U+1F600 fails because the theme has no colour emoji font (ADR 0003 D3; feature-12 AC23's "an emoji" cannot show). English and Hindi here; the other seven with their launch (`p5-08`).

## Why these dependencies

`p6-f04-10` is the card before this one on `validator` and on `ebook-app/package.json` (a font-reading library may be added). `p6-f04-12-passed-and-disclaimer-shown` (C) is the card before this one on `catalogue/f04`, the words of feature 04 both add. `p6-f05-11` no longer comes first (README §Edge list, ADR 0013): it was here only as C's last card on `languages`, and now holds `catalogue/f05`, which this card does not. `layout.compose` and the theme's font files exist from `p6-f03-04` and `-05`, upstream through `p6-f04-09`. `p6-f04-07` is here so that every suite AC3 runs is upstream (`p6-f04-05` and `-02` come with it, through `p6-f04-09`). `p6-f12-04` now follows this card on `package.json` (`p5-reorder-milestones-b-to-e` round 2: B before C before D before E).

Re-moduled 2026-12-30 by `p5-a22-remodule-screens` (ADR 0011, ADR 0013): `languages` is now `index.ts`, `catalogue/f04`. Where a sentence above says `languages`, read these entries. The entry behind each edge it keeps, as it now stands: `p6-f04-10-readability-calibration` (`package.json`, `validator`); `p6-f04-07-version-validation-record` (no shared entry: the need above); `p6-f04-12-passed-and-disclaimer-shown` (`languages/catalogue/f04`); `p6-languages-catalogue-per-feature` (it moves the words into the catalogue folders named here, ADR 0011 Follow-ups).

## Acceptance criteria

- [ ] AC1 — Given a part with U+1F600, a ZWJ emoji sequence (U+1F469 U+200D U+1F4BB), the control character U+0007, or the keycap "1" U+FE0F U+20E3, when `freeChecks` runs on the theme's real fonts, then it fails `characters` naming the part and, for each code point no theme font maps, its `U+XXXX`, the character and its index in code points: U+1F600; U+1F469 and U+1F4BB but not U+200D; U+20E3 and not the digit (feature-04 AC15; feature-12 AC23). Another script in running text (Tamil letters in a Hindi book, Devanagari in an English book) is not this check's: it is `p6-f12-02`'s `language` check (`plans/feature-12-languages.md` Risk 1). Should a theme font map one of them, the test reports it in the handoff log instead of asserting it.
- [ ] AC2 — Given "₹10,000", "25%", "3 × 4", "37°C", "±2" and each of © ® ™ ↔ ✔ ▶ ♥ ☎ ♈ ⭐ ➕ ☕ alone in the running text of an English and of a Hindi Course book, then `characters` passes for each when a theme font maps it; and with `covers` set to the theme fonts' character maps less that one code point (no fixture font file: the rule takes `covers`, so no font tool is needed), the failure names exactly that code point and its index, nothing else. That today's theme fonts map all of them is `UNVERIFIED` (macOS fonts until Phase 4, ADR 0003 E24): one they lack is listed in the handoff log for `layout`'s font test (plan Risk 4), and its pass half is asserted on `covers` with it added.
- [ ] AC3 — Given English and Hindi fixtures from `p6-f03-01`, then every check passes; and `p6-f03-08`'s suite, `p6-f04-03`'s G1 and G2 and the tests of `p6-f04-02` and `p6-f04-04` to `-10` (every one upstream of this card) pass unchanged when this card ends.
- [ ] AC4 — Given the check's answer, then the failing `partRef` is the part as `book-model` names it, so `p6-f03-11`'s loop regenerates that part (feature-04 AC18).
- [ ] AC5 — Given ♥ U+FE0F, ✔ U+FE0F, U+2648 U+FE0E, क् U+200D before a space and before ष, क् U+200C ष, and U+200D in an English line, then none fails, whether or not a font maps U+200C, U+200D, U+FE0E or U+FE0F, and a unit test over rule (a)'s list (U+200C, U+200D, U+FE00-U+FE0F, U+00AD, U+2060) finds none named; that the shaper hides them on a real render is proved by `p6-f12-04` AC2-AC3, not here (`plans/feature-12-languages.md` Risk 5); a font file that cannot be read makes the call `{passed: false, unavailable: true, reason}` (feature-04 AC21).

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `factory/standards/definition-of-done.md` §Code — an implementation card | the gate |
| `factory/standards/design-principles.md` §Tests first, §Module boundaries, §Determinism over cleverness | rules the code is reviewed against |
| `projects/ebook-generator/plans/feature-04-validator.md` §Validator interface (rows `freeChecks`, `languages.badChars`, `characters`), §Risks (row 4) | the one rule, the options weighed, the split with `p5-08` |
| `projects/ebook-generator/specs/features/feature-04-validator.md` §B. Free checks (AC15) | the behaviour |
| `projects/ebook-generator/adr/0003-render-engine.md` §Decision (2, 3) | `RenderInput` names the font files; fonts only from the theme, no emoji font |
| `projects/ebook-generator/board/done/p6-f03-05-render-screen-pdf.md` §Acceptance criteria (AC2) | the Typst binary and font flags AC5's render uses |
| `projects/ebook-generator/board/done/p6-f03-08-attempt-policy-tests.md` §Acceptance criteria | the suite AC3 keeps passing |
| `projects/ebook-generator/architecture/module-map.md` §Modules (rows `validator`, `languages`, `layout`), §Allowed calls (row `validator`) | interfaces |
| `projects/ebook-generator/specs/features/known-issues-f04.md` whole | by the rule (its header names `validator`; §p5-03-plan-f04-validator rounds 1 and 2 included); accounted in the plan |
| `projects/ebook-generator/adr/known-issues-adr.md` §1, §2, §4, §6 | by the rule (tagged `validator`); accounted in the plan |
| `projects/ebook-generator/specs/features/known-issues-f03.md` §4, §6 | by the rule (tagged `validator`); accounted in the plan |
| `projects/ebook-generator/specs/features/known-issues-f12.md` whole | by the rule (its header names `languages`); m5 for generated text is AC1 (a script the book's fonts do not draw fails) |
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
- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: `.f2-never-shown-not-pictographic` round 1 fix: one rule for every code point (default-ignorables never fail; any other fails only when no theme font maps it, named by its code point); no class refuses; AC5 checks with one real Typst render that the shaper hides U+FE0F and the joiners. Not claimed.
- 2026-12-29 p5-10-pre-build-coordinator-edits: AC1's other-script cases (Tamil in a Hindi book, Devanagari in an English book) moved out to `p6-f12-02`'s `language` check, and AC5 narrowed to what this card's code proves (rule (a)'s list as a unit test; the real render is `p6-f12-04` AC2-AC3's), as `plans/feature-12-languages.md` Risk 17 and Risk 5 ask (known-issues-f12 round 1 finding 11). No other criterion changed; the f04 plan's lines :58, :59, :166 and Risk 4 point the same way.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: coordinator edit 2026-12-29 (p5-11 round 1, High 2): Files to load names these 2 upstream cards in `board/done/`, not `board/todo/` (`p6-f03-05`, `p6-f03-08`; each is upstream, so it is in `done/` when this card can be claimed). No criterion changed.
- 2026-12-29 s-Prashants-MacBook-Pro-c8968afb (architect, `p6-f02-map-sync-2` round 1 High 1; coordinator decision 2026-12-29, owner-delegated: fail closed): every `validator.freeChecks` call this card makes or tests must pass `ctx.createdAt`, the `Version.createdAt` the version will carry (required; missing or malformed, the `schema` check fails, never `not-checked`) (map rows `validator`, `library`; choices A24; known-issues-architecture-part2.md open item 3). No criterion changed here; the coordinator brings the AC text level.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3 (planner, `p5-speedup-milestones` AC4): `milestone: M3`, but `depends_on` holds `p6-f11-09-admin-billing-country` (M4), a shared-module serialisation edge; `p5-milestone-reorder` re-orders it (`plans/milestones.md` §Dependency conflicts). No criterion changed.
- 2026-12-30 s-Prashants-MacBook-Pro-312bee73 (planner, `p5-reorder-milestones-b-to-e`): depends_on `p6-f11-09` (E) → `p6-f04-12` (C's last card on `languages`) and `p6-f12-04` (the card before it on `package.json`). Why rewritten; no criterion changed.
- 2026-12-30 s-Prashants-MacBook-Pro-312bee73 (planner, `p5-reorder-milestones-b-to-e` round 2): depends_on: `p6-f04-12`, `p6-f12-04` → `p6-f05-11` (C's last card on `languages`); `p6-f12-04` follows this card (its AC5 names this card's suite). Why rewritten; no criterion changed.
- 2026-12-30 s-Prashants-MacBook-Pro-cf9b085a (planner, `p5-a22-remodule-screens` AC3, AC5, AC6; ADR 0011 and ADR 0013 accepted): modules: `languages` → `index.ts`, `catalogue/f04`. depends_on: − `p6-f05-11-case-and-picture-off-sale`, + `p6-f04-12-passed-and-disclaimer-shown` (README §Edge list, ADR 0013); + `p6-languages-catalogue-per-feature`. Why gains the entry behind each edge. No criterion changed.
