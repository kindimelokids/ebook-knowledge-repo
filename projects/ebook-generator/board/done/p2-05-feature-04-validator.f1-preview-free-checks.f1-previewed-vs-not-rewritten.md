---
id: p2-05-feature-04-validator.f1-preview-free-checks.f1-previewed-vs-not-rewritten
title: "Fix surviving finding — previewed-vs-not-rewritten: AC7 vs AC2/D1/D4 for a previewed part not rewritten"
phase: 2
agent: spec-writer
status: done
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
review_round: 1
review_lines: 1
---

# p2-05-feature-04-validator.f1-preview-free-checks.f1-previewed-vs-not-rewritten — fix surviving finding: previewed-vs-not-rewritten

## INDEX
1. [The finding, verbatim](#the-finding-verbatim) — the contract
2. [Reproduction](#reproduction)
3. [Acceptance criteria](#acceptance-criteria)
4. [What changed, per criterion](#what-changed-per-criterion)
5. [Files to load](#files-to-load)
6. [Out of scope](#out-of-scope)
7. [Pre-flight](#pre-flight)
8. [Review](#review)
9. [Handoff log](#handoff-log)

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

- [x] AC1 — Given the input in the reproduction, when it is run, then the defect
      is gone — shown by that same reproduction now producing criteria that say, for a rewrite with AI or a
      one-chapter fix of a book whose contents and chapter 1 were previewed, which of AC7 and AC2/D1/D4 governs a
      failing check on a previewed part that was not rewritten, so that only one test can be written for it.
      A product choice takes the recommended option, recorded as "owner-delegated 2026-12-22: recommended option"
      and listed "(delegated)" on this card for `p2-15`.
- [x] AC2 — The **class** is addressed, not only this instance: state where else
      this shape occurs and what was found (every pair of criteria that both apply to one part: AC2/AC3 with AC7,
      AC4 with AC7, AC7 with AC19 and AC20).
- [x] AC3 — A regression check fails without the fix: on the parent's version of the file, the reproduction still
      shows AC7 and AC2/D1/D4 both applying, with no order.

If the finding is disputed, AC1 becomes "determine whether the finding is real,
with evidence"; closing with "it was not, and here is why" is a valid outcome.

## What changed, per criterion

File: `specs/features/feature-04-validator.md` (252 lines).

| AC | Change | Checked by |
|---|---|---|
| AC1 | AC7 now governs only the version made for a paid order (all its attempts); every later version (rewrite, fix, the user's edit) treats previewed parts like any other part, under AC2 to AC4. So in a rewrite or one-chapter fix, a previewed part not rewritten is a part not rewritten: D1 and D4 decide, one test. A product choice (a whole-book fix may regenerate a previewed part): delegated D5, recommended option | Feature file AC7, AC3, §Open questions D5 |
| AC2 | Class: AC2/AC3 with AC7 — settled by D5 (AC7 order-only; AC3's whole-book fix includes previewed parts). AC4 with AC7 — a user's edit is a later version, AC4 governs. AC7 with AC19 — AC19 now says it never lengthens or shortens an order's previewed parts, nor any part but the rewritten one in a rewrite. AC7 with AC20 — AC7 already sends its failure to AC20; no clash. AC18 lists AC2, AC3, AC7 as exceptions; with D5 no part falls under two of them | Feature file AC7, AC19, AC18 |
| AC3 | On the parent's version (`git show f17f223:…/feature-04-validator.md`), AC7 starts "Given a paid book whose contents and chapter 1 were previewed, when it is validated" with no limit to the order, and AC2 governs parts not rewritten: both apply. The fixed AC7 starts "Given the version made for a paid order" and hands later versions to AC2 to AC4 | `git show` vs the file |

feature-07 (as on `master` now): its AC21 and AC38 stay true. They regenerate only the rewritten part and make a
failure elsewhere a warning except the page count and characters (D1, D4), which D5 now applies to a previewed part
not rewritten. A user may rewrite chapter 1 itself with AI, as F7 allows; D5 permits it. Nothing in feature-07 must change.
For `p2-15`: feature-02 (preview) should say the preview is kept as previewed in the version made for the order;
feature-10 (fixes) should say a whole-book fix may regenerate the previewed parts.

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

- [x] Checked against `factory/agents/reviewer-spec.md`'s checklist on 2026-12-22, 1 item fixed (AC3's whole-book fix
      pointed to AC1, whose note sends previewed parts to AC7; it now says previewed parts are included, D5).

## Review

- Reviewer agent: `reviewer-spec`
- Round 1:

```
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | projects/ebook-generator/specs/features/feature-04-validator.md:203 (Q2 row), :215 (D3 row), :162 (A8) | D5 now limits Q2 and D3 to the version made for the order, but three records still say "in the paid book" or "the paid version" with no limit, and carry no note that D5 narrows them (D1's and D3's rows carry such notes elsewhere). A paid rewrite also produces a paid version. The criteria (AC3, AC7's last sentence) settle the case, so Medium. | p2-15 copies Q2 and D3 into SPEC F2/R45 next to D5; one test-writer working from Q2 or D3 expects a whole-book fix to leave chapter 1 unchanged, another, from AC3 or D5, lets it be regenerated. |
| 2 | Low | projects/ebook-generator/specs/features/feature-04-validator.md:107-109 (AC19) | AC19's new parenthetical gives limits for an order's version and a rewrite, and leaves out the one-chapter fix, reachable only through AC3's "as in AC2". | A test-writer reading AC19 alone lengthens a chapter that was not fixed in a one-chapter fix outside N to N+2 pages, which AC3 and AC2 forbid. |

Notes: The verbatim finding is gone: AC7 applies only to the version made for the order, in all its attempts; in a rewrite or
one-chapter fix a previewed part not rewritten falls under AC2/D1/D4 alone. Class pairs checked: AC2/AC3 and AC4 with AC7
apply to different versions; AC18's exceptions no longer overlap; AC19 aligned; AC20 unchanged. feature-07 AC16-AC22 and
AC36-AC38 stay consistent. AC3 regression confirmed against the saved parent file (git not runnable from the copy). D5
labelled delegated with 3 options, apart from Q1-Q4 and A1-A9. Checklist met: 252 lines, INDEX, no TBD, no implementation.
```
- Round 2: pending — fresh

## Handoff log

- 2026-12-22 s-Prashants-MacBook-Pro-7e030123: created by split.sh from p2-05-feature-04-validator.f1-preview-free-checks round 2 (depth 2).
- 2026-12-22 s-Prashants-MacBook-Pro-7e030123: claimed.
- 2026-12-22 s-Prashants-MacBook-Pro-7e030123: fixed. **Owner answers for p2-15 — (delegated)**, for the owner's review
  at the Phase 2 sign-off:
  9. (delegated) D5 — the owner's Q2 ("the paid book keeps the previewed parts; never regenerated") governs only the
     version made for the order, in all its attempts. Every later version treats the previewed parts like any other
     part: in a rewrite or one-chapter fix they are parts not rewritten (D1, D4); a whole-book fix may regenerate
     them; the user may rewrite or edit them. Weighed: (a) order-only, recommended; (b) AC7 governs every version,
     previewed parts never change; (c) AC7 governs the order and whole-book fixes, not rewrites or edits. Why (a):
     (b) would forbid the user rewriting chapter 1 with AI, which F7 allows, and would fail every later rewrite on a
     warning the user saved past (R28); (c) would stop a free fix (R12) from fixing chapter 1 when that is what the
     user says is wrong. Touches F2, F10, R45. (feature-04 AC3, AC7, AC19)
- 2026-12-22 s-Prashants-MacBook-Pro-7e030123: released to review/ (round 1). AC1: AC7 order-only, D5 delegated; AC2: class pairs checked, AC19 and AC3 aligned; AC3: parent AC7 unlimited
- 2026-12-22 s-Prashants-MacBook-Pro-7e030123: round 1 PASS (1 Medium, 1 Low filed as `p2-05-feature-04-validator.f1-preview-free-checks.f1-previewed-vs-not-rewritten.m1-d5-narrows-q2-d3` and `.m2-ac19-one-chapter-fix`).
- 2026-12-22 s-Prashants-MacBook-Pro-7e030123: released to done/. round 1 PASS
