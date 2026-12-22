---
id: p2-08-feature-07-editor.f1-rewrite-validates-user-text.f1-template-check-not-rewritten
title: Fix surviving finding — template-check-not-rewritten
phase: 2
agent: spec-writer
status: review
modules: []
depends_on: []
repo: knowledge-repo
severity: High
parent: p2-08-feature-07-editor.f1-rewrite-validates-user-text
depth: 2
source: review of p2-08-feature-07-editor.f1-rewrite-validates-user-text round 2, 2026-12-22
created: 2026-12-22
claimed_by: s-Prashants-MacBook-Pro-2e1539d7
claimed_at: 2026-12-22T12:32:04+0530
branch: 
review_round: 1
review_lines: 1
---

# p2-08-feature-07-editor.f1-rewrite-validates-user-text.f1-template-check-not-rewritten — fix surviving finding: template-check-not-rewritten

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

Paste the reviewer's row and its concrete failure from `p2-08-feature-07-editor.f1-rewrite-validates-user-text`'s round-2 verdict,
**unedited**. Rewriting it is how a finding becomes a different, easier problem.

> | 1 | High | specs/features/feature-07-editor.md:110-114 (AC21), 117-121 (AC38), 266, 283 (traces); against specs/features/feature-04-validator.md:40-45 (AC2), 159 (A9), 209 (D1), 212 (D4) | The round-1 fix made a template difference (feature-04 AC14) on any page decide a rewrite. AC21 adds "a page failing a page or file check on any page (its template, or a character it cannot show)", and AC38 says the rewrite "succeeds or fails on ... the page and file checks on every page (AC21), as feature-04 AC2 and A9 say". feature-04 in this copy no longer says that. A9 is withdrawn ("it was a choice, now D4"). AC2 now says "an AC14 difference on a page not rewritten is a warning (D1, D4)", and the delegated choice D4 keeps only the page count and unshowable characters as deciding. So feature-07 contradicts a delegated owner decision and cites a withdrawn assumption. It also takes D4's rejected option (b), "all three decide", credited to no one. AC38 also contradicts itself: its first sentence makes a free check that fails only on the user's part a warning that "does not fail the attempt". AC14 is a free check, yet its last sentence makes template checks on every page decide. Round-1 finding 1 is fixed for AC13 and AC15 (page count, characters), and AC21 agrees with feature-12 AC21. For AC14 it was over-corrected. | (a) The user rewrites chapter 5. In the new files, a page of chapter 7 (not rewritten) differs in spacing from the template. Under feature-04 AC2/D4 this is a warning and the rewrite is delivered. Under feature-07 AC21/AC38 chapter 5 is regenerated twice, the attempt fails, all 4 attempts fail and the credits come back. A test-writer gets opposite expected results for one input. (b) This is the original finding again, in the template check. The user saves chapter 3 past an AC14 warning (feature-07 AC13 allows saving past "any other free check"; R28 does too; D4's rationale names exactly this). Then they pay to rewrite chapter 5. AC21 cannot fix chapter 3's page by regenerating chapter 5, and AC16/AC38 forbid changing chapter 3. So every attempt fails, and no rewrite of that book can ever succeed. The card's AC2 (class walk) does not list this case. |

## Reproduction

```sh
sed -n 108,122p projects/ebook-generator/specs/features/feature-07-editor.md   # AC21, AC38
grep -n "^| D4" projects/ebook-generator/specs/features/feature-04-validator.md
```

Observed 2026-12-22: AC21/AC38 make a template difference on a page not rewritten fail the rewrite; feature-04 AC2 and D4 make it a warning.

## Acceptance criteria

- [x] AC1 — Given the input in the reproduction, when it is run, then the defect
      is gone — shown by AC21 and AC38 saying what feature-04 D4 says: page count and unshowable characters decide on any page; a template difference on a page not rewritten is a warning. Q13 names the D4 limit (round 2 finding 2, Medium).
- [x] AC2 — The **class** is addressed, not only this instance: state where else
      this shape occurs and what was found.
- [x] AC3 — A regression check fails without the fix.

If the finding is disputed, AC1 becomes "determine whether the finding is real,
with evidence"; closing with "it was not, and here is why" is a valid outcome.

### What changed, per criterion

| AC | Change | Checked by |
|---|---|---|
| AC1 | feature-07 AC21: a template difference decides only on the rewritten part's own pages; the page count and a character that cannot be shown decide on any page. AC38: a template difference on a page not rewritten is a warning, like any free check failing only there; the result rests on the rewritten part, the page count and unshowable characters, "as feature-04 AC2, D1 and D4 say". Q13 states D4's limit (round 2 finding 2 of the parent, Medium). Traces cite D4, not the withdrawn A9. No new choice: D4 is feature-04's delegated decision (`p2-05-…f1`) | Read feature-04 AC2 and D4 on `master` (2026-12-22) against AC21, AC38 and Q13: same three deciding causes |
| AC2 | The class: the finding's scenario (b), chapter 3 saved past a template warning, then a chapter 5 rewrite: chapter 3's page is now a warning, so the rewrite can succeed. The same shape in a one-chapter fix is feature-10's (AC13, D1), carried to p2-15 below, not edited here | Walked scenarios (a) and (b) of the finding |
| AC3 | AC38's test "a chapter 7 page off the template after a chapter 5 rewrite: delivered with a warning" fails on the parent's text and passes now | Read the parent's round-2 text of AC21/AC38 (in its verdict) |

## Files to load

| Path | Why |
|---|---|
| `projects/ebook-generator/specs/features/feature-07-editor.md` | the defect |
| `projects/ebook-generator/specs/features/feature-04-validator.md` AC2, D1, D4 | what it must agree with |
| `projects/ebook-generator/board/done/p2-08-feature-07-editor.f1-rewrite-validates-user-text.md` | the parent's round-2 verdict |

## Out of scope

- The parent card's other scope — it passed and is closed.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-spec.md`'s checklist on 2026-12-22, 1 item fixed (AC38's trace still named N5 and A9).

## Review

- Reviewer agent: `reviewer-spec`
- Round 1: pending — **not** a reviewer who graded either round of `p2-08-feature-07-editor.f1-rewrite-validates-user-text`
- Round 2: pending — fresh

## Handoff log

- 2026-12-22 s-Prashants-MacBook-Pro-2e1539d7: created by split.sh from p2-08-feature-07-editor.f1-rewrite-validates-user-text round 2 (depth 2).
- 2026-12-22 s-Prashants-MacBook-Pro-2e1539d7: claimed.
- 2026-12-22 s-Prashants-MacBook-Pro-2e1539d7: claimed; AC21, AC38, Q13 now follow feature-04 D4. No delegated choice of mine.
  **For p2-15:** Q13 (delegated, p2-05's D1 narrowed by D4) as feature-07 now words it. feature-10 AC13 and its D1 still let
  "every page matching the type's template" decide a one-chapter fix, against feature-04 AC3/D4 (the parent's round-2
  reviewer's note); feature-10 is another session's file, not edited here.
- 2026-12-22 s-Prashants-MacBook-Pro-2e1539d7: released to review/ (round 1). AC1 AC21/AC38/Q13 = feature-04 D4; AC2 scenarios a and b; AC3 AC38 test
