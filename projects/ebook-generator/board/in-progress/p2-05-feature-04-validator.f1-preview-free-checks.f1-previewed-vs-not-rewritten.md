---
id: p2-05-feature-04-validator.f1-preview-free-checks.f1-previewed-vs-not-rewritten
title: "Fix surviving finding — previewed-vs-not-rewritten: AC7 vs AC2/D1/D4 for a previewed part not rewritten"
phase: 2
agent: spec-writer
status: in-progress
modules: []
depends_on: [p2-05-feature-04-validator.f1-preview-free-checks]
repo: knowledge-repo
severity: High
parent: p2-05-feature-04-validator.f1-preview-free-checks
depth: 2
source: review of p2-05-feature-04-validator.f1-preview-free-checks round 2, 2026-12-22
created: 2026-12-22
claimed_by: s-Prashants-MacBook-Pro-7e030123
claimed_at: 2026-12-22T12:34:16+0530
branch: 
---

# p2-05-feature-04-validator.f1-preview-free-checks.f1-previewed-vs-not-rewritten — fix surviving finding: previewed-vs-not-rewritten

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

Paste the reviewer's row and its concrete failure from `p2-05-feature-04-validator.f1-preview-free-checks`'s round-2 verdict,
**unedited**. Rewriting it is how a finding becomes a different, easier problem.

> | 1 | High | projects/ebook-generator/specs/features/feature-04-validator.md:57-62 (AC7) vs :40-45 (AC2), :209 (D1), :212 (D4) | The fix creates a new contradiction between AC7 and AC2/D1/D4. AC7 applies to "a paid book whose contents and chapter 1 were previewed, when it is validated". It is not limited to the order's first version: its "never regenerated" plainly covers every later version of the book. AC7 now runs AC8 to AC15 on the previewed parts and says "a failure on a previewed part's own content or pages fails the attempt". AC2/D1 say that a check failing only on a part that was not rewritten is a warning, and D4 (the round-1 fix) says the same for an AC14 difference on a page not rewritten. In a rewrite or a one-chapter fix of a previewed book, the previewed chapter 1 is both a previewed part and a part not rewritten. Neither criterion says which one wins, and AC18 lists AC2, AC3 and AC7 as exceptions with no order between them. The parent's AC7 ("the results of their preview checks stand") did not have this clash. The card's AC2 class search looked at AC2 alone, not at where AC2 and AC7 overlap. | A user previews a book, pays, then edits chapter 1 and saves it with a readability (AC11) or template-spacing (AC14) warning, which AC4 and R28 allow. Later they pay to rewrite chapter 5. A test written from AC2/D1/D4 delivers the rewrite with a warning. A test written from AC7 fails the attempt, and since chapter 1 is never regenerated, all 4 attempts fail and the credits come back. The same happens to every later rewrite and one-chapter fix of that book. This is round-1 finding 1's outcome again, now through AC7. |

## Reproduction

```sh
sed -n 40,62p projects/ebook-generator/specs/features/feature-04-validator.md   # AC2 and AC7
grep -n "^| D1 \|^| D4 \|AC18\*\*" projects/ebook-generator/specs/features/feature-04-validator.md
```

Observed 2026-12-22: AC7 covers every validation of a previewed paid book and fails the attempt on any free-check
failure of a previewed part; AC2, D1 and D4 make a failure on a part not rewritten a warning (AC11, AC14). In a rewrite
or one-chapter fix of a previewed book, chapter 1 is both, and nothing says which rule wins.

## Acceptance criteria

- [ ] AC1 — Given the input in the reproduction, when it is run, then the defect
      is gone — shown by that same reproduction now producing criteria that say, for a rewrite with AI or a
      one-chapter fix of a book whose contents and chapter 1 were previewed, which of AC7 and AC2/D1/D4 governs a
      failing check on a previewed part that was not rewritten, so that only one test can be written for it.
      A product choice takes the recommended option, recorded as "owner-delegated 2026-12-22: recommended option"
      and listed "(delegated)" on this card for `p2-15`.
- [ ] AC2 — The **class** is addressed, not only this instance: state where else
      this shape occurs and what was found (every pair of criteria that both apply to one part: AC2/AC3 with AC7,
      AC4 with AC7, AC7 with AC19 and AC20).
- [ ] AC3 — A regression check fails without the fix: on the parent's version of the file, the reproduction still
      shows AC7 and AC2/D1/D4 both applying, with no order.

If the finding is disputed, AC1 becomes "determine whether the finding is real,
with evidence"; closing with "it was not, and here is why" is a valid outcome.

## Files to load

| Path | Why |
|---|---|
| `projects/ebook-generator/specs/features/feature-04-validator.md` | the defect |
| `projects/ebook-generator/specs/SPEC.md` (F2, F4, F7, F10, glossary), `specs/TRACEABILITY.md` (R28, R45) | the rules |
| `factory/agents/spec-writer.md` | role |
| `projects/ebook-generator/board/done/p2-05-feature-04-validator.f1-preview-free-checks.md` | the parent's round-2 verdict |

## Out of scope

- The parent card's other scope — it passed and is closed.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-spec.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-spec`
- Round 1: pending — **not** a reviewer who graded either round of `p2-05-feature-04-validator.f1-preview-free-checks`
- Round 2: pending — fresh

## Handoff log

- 2026-12-22 s-Prashants-MacBook-Pro-7e030123: created by split.sh from p2-05-feature-04-validator.f1-preview-free-checks round 2 (depth 2).
- 2026-12-22 s-Prashants-MacBook-Pro-7e030123: claimed.
