---
id: p5-03-plan-f04-validator.f2-never-shown-not-pictographic
title: Fix surviving finding — never-shown-not-pictographic
phase: 5
agent: planner
reviewer: reviewer-plan
status: in-progress
modules: [projects/ebook-generator/plans/feature-04-validator.md, projects/ebook-generator/board/todo/p6-f04-11-characters-show.md]
depends_on: [p5-03-plan-f04-validator.f1-suite-walk-upstream-only]
repo: knowledge-repo
severity: High
parent: p5-03-plan-f04-validator
depth: 1
source: review of p5-03-plan-f04-validator round 2, 2026-12-29
created: 2026-12-29
claimed_by: s-Prashants-MacBook-Pro-94498ec3
claimed_at: 2026-12-29T08:32:52+0530
branch: 
---

# p5-03-plan-f04-validator.f2-never-shown-not-pictographic — fix surviving finding: never-shown-not-pictographic

## INDEX
1. [The finding, verbatim](#the-finding-verbatim) — the contract
2. [Reproduction](#reproduction)
3. [Acceptance criteria](#acceptance-criteria)
4. [Files to load](#files-to-load)
5. [Out of scope](#out-of-scope)
6. [Pre-flight](#pre-flight)
7. [Review](#review)
8. [Handoff log](#handoff-log)

## The finding, verbatim

Paste the reviewer's row and its concrete failure from `p5-03-plan-f04-validator`'s round-2 verdict,
**unedited**. Rewriting it is how a finding becomes a different, easier problem.

Finding 2 of round 2 (2026-12-29, a fresh `reviewer-plan`, Opus 5.5 high, at `52eab11`):

> | # | Severity | File:line | Finding | Concrete failure |
> |---|----------|-----------|---------|------------------|
> | 2 | High | plans/feature-04-validator.md:58 (`badChars`: "emoji (`Extended_Pictographic`)" listed among "what never shows or is refused whatever the fonts draw"); board/todo/p6-f04-11-characters-show.md:31 (Goal), :39 (AC1) | The fix's new never-shown class is broader than emoji. `\p{Extended_Pictographic}` matches ordinary text symbols that text fonts draw. Checked with node: © U+00A9, ® U+00AE, ™ U+2122, ↔ U+2194, ✔ U+2714, ▶ U+25B6, ♥ U+2665 and ☎ U+260E all match (`Emoji_Presentation` matches none of them). So the fix brings back round 1 High 3's defect, refusing characters that show, for a different set of symbols. That breaks AC15 ("every character shows"; fail only what does not). | A user orders an English or Hindi legal Course book (legal is a named kind) on registering a trademark. The writer writes "™" and "®", the subject of the chapter. `characters` fails the part. f03-11 regenerates it with the reason as feedback. Either the writer drops the marks, and a book about trademark symbols is delivered without being able to show them, or it keeps them because they are the topic. In that case the part fails 3 times, the attempt fails, all 4 attempts fail, and the order is refunded with its AI spend lost. A how-to's "✔" checklists and a picture book's "♥" also spend regenerations for no reason. |

## Reproduction

```sh
node -e 'for (const c of ["\u00A9","\u00AE","\u2122","\u2194","\u2714","\u25B6","\u2665","\u260E"]) console.log(c, /\p{Extended_Pictographic}/u.test(c), /\p{Emoji_Presentation}/u.test(c))'
grep -n 'Extended_Pictographic' projects/ebook-generator/plans/feature-04-validator.md projects/ebook-generator/board/todo/p6-f04-11-characters-show.md
```

Observed 2026-12-29: each of © ® ™ ↔ ✔ ▶ ♥ ☎ prints `true false`: `Extended_Pictographic` matches all eight, `Emoji_Presentation` none; the plan's `badChars` row and card 11's Goal list `Extended_Pictographic` as never shown, so a text font's ™ fails `characters`.

## Acceptance criteria

- [ ] AC1 — Given the plan's `badChars` row and card 11, when read after the fix, then no Unicode class that holds text symbols decides on its own that a character never shows: `Extended_Pictographic` is gone, and what `badChars` refuses beyond control, format, private-use and unassigned code points and other-of-the-nine-script letters is only emoji that never render as text (characters with `Emoji_Presentation` and no text variation selector U+FE0E after them, and sequences joined by U+200D or ending in U+FE0F); every other symbol passes or fails by the font-glyph test alone.
- [ ] AC2 — Given card 11's criteria, then one tests © ® ™ ↔ ✔ ▶ ♥ ☎ in an English and a Hindi Course book: each passes when a font of the book's `RenderInput` has its glyph, and fails `characters` when none has (a fixture font without it), and an emoji such as U+1F600 or a ZWJ sequence fails whatever the fonts hold; card 11 keeps 5 criteria.
- [ ] AC3 — Given the node command of §Reproduction run on the class the fix names, then none of the eight symbols matches it, and U+1F600 does; that output is in this card's Pre-flight, a check that would have failed on the old class.

If the finding is disputed, AC1 becomes "determine whether the finding is real,
with evidence"; closing with "it was not, and here is why" is a valid outcome.

## Files to load

| Path | Why |
|---|---|
| `projects/ebook-generator/plans/feature-04-validator.md` §Validator interface (rows `languages.badChars`, `characters`), §Risks (row 4) | the defect: the class |
| `projects/ebook-generator/board/todo/p6-f04-11-characters-show.md` | the defect: Goal, AC1, AC2 |
| `projects/ebook-generator/specs/features/feature-04-validator.md` §B. Free checks (AC15) | "every character shows" |
| `projects/ebook-generator/specs/features/known-issues-f12.md` §m5-showable-set | the other-script letter rule kept |
| `projects/ebook-generator/board/done/p5-03-plan-f04-validator.md` | the parent's round-2 verdict |

## Out of scope

- The parent card's other scope — it passed and is closed.
- Suite-walk criteria and `depends_on` → `p5-03-plan-f04-validator.f1-suite-walk-upstream-only`, before this card.
- Which fonts the theme ships (Phase 4, ADR 0003 E24) and whether they draw ₹ → plan Risk 4, unchanged.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-plan.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-plan`, Opus 5.5 at `high` (a plan is paper, as the parent; HANDOFF §Decisions 2026-12-28). Author: `planner`, Opus 5.5 at `high`.
- Round 1: pending — **not** a reviewer who graded either round of `p5-03-plan-f04-validator`
- Round 2: pending — fresh

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: created by split.sh from p5-03-plan-f04-validator round 2 (depth 1).
- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: filled in; reproduction run (node: © ® ™ ↔ ✔ ▶ ♥ ☎ `Extended_Pictographic` true, `Emoji_Presentation` false; U+1F600 both true). Claimable once `.f1-suite-walk-upstream-only` is in done/ (`depends_on`; both edit card 11 and the plan). Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: claimed.
