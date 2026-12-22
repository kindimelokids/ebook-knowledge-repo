---
id: p2-08-feature-07-editor.f1-rewrite-validates-user-text
title: "Fix surviving finding — a rewrite's validator and the user's own text"
phase: 2
agent: spec-writer
status: review
modules: []
depends_on: []
repo: knowledge-repo
severity: High
parent: p2-08-feature-07-editor
depth: 1
source: review of p2-08-feature-07-editor round 2, 2026-12-22
created: 2026-12-22
claimed_by: s-Prashants-MacBook-Pro-2e1539d7
claimed_at: 2026-12-22T11:08:28+0530
branch: 
review_round: 1
review_lines: 1
---

# p2-08-feature-07-editor.f1-rewrite-validates-user-text — fix surviving finding: rewrite-validates-user-text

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

Paste the reviewer's row and its concrete failure from `p2-08-feature-07-editor`'s round-2 verdict,
**unedited**. Rewriting it is how a finding becomes a different, easier problem.

> | 1 | High | specs/features/feature-07-editor.md:93-95, 99-101, 109-110 (with 80-84) | AC16, AC18 and AC21 contradict each other when V contains a part that fails a check. AC16: a rewrite leaves "every other part of the book as in V" (its only exceptions are AC17 and AC20). AC18: the rewritten version must pass the full validator, AI judge included. AC21: "the failing part is regenerated". AC13 and AC14 make that starting state reachable: a user's own edit gets only the free checks, never the AI judge, and the user may "save anyway" with warnings. N6 also requires every chapter of an AI-rewritten version to score 4 or more. Whether the validator judges the whole version or only the rewritten part has more than one real answer. It was neither asked nor delegated, and the file leaves it open. Round 1 did not raise this, and no carded item covers it. | A user retypes chapter 3 in dense prose and saves it. Only free checks run, or the user saves past a warning. The user then pays for a rewrite of chapter 5. The AI judge scores chapter 3 at 3/5. If the implementer follows AC21, chapter 3 is regenerated, so the user's own text is replaced (against AC16, AC10 and F7's "the app never replaces the user's text"). If the implementer follows AC16, chapter 3 cannot change: all 4 attempts fail, the credits come back, and no rewrite of any chapter of that book can ever succeed. A test-writer cannot write tests for AC16 and AC21 that are both satisfiable, and either build breaks one of them. |

## Reproduction

```sh
sed -n 80,90p projects/ebook-generator/specs/features/feature-07-editor.md    # AC13, AC14: own edits get free checks only, may save past warnings
sed -n 93,112p projects/ebook-generator/specs/features/feature-07-editor.md   # AC16, AC18, AC21
```

Then walk the scenario: V has chapter 3 typed by the user, saved past a readability warning; the user pays
to rewrite chapter 5; the AI judge, run on the whole new version (AC18, N6), scores chapter 3 at 3/5.

Observed 2026-12-22: AC21 regenerates chapter 3 (replacing the user's text, against AC10, AC16 and F7), while
AC16 keeps it as in V, so every attempt fails and no rewrite of that book can succeed. No criterion says
which part of a rewritten version the validator judges.

## Acceptance criteria

- [x] AC1 — Given the reproduction's scenario, when the feature file is read, then it says one behaviour:
      what a rewrite's validator judges (the whole version, or the rewritten part and what AC17 remakes) and
      what happens to a part the user wrote that fails it. It is the owner's choice (spec-interview), or
      "owner-delegated 2026-12-22: recommended option" if the owner's delegation still holds, recorded on this
      card for `p2-15`; AC16, AC18 and AC21 can then all be met at once.
- [x] AC2 — The **class** is addressed, not only this instance: say where else an AI step meets text the user
      wrote that only the free checks saw (a fix of a user-edited version, F10; a paid image swap, AC28; the
      disclaimer page added by AC20), and what was found.
- [x] AC3 — A regression check fails without the fix: a criterion, traced to the answer, whose test passes
      on the reproduction's scenario only under the chosen behaviour.

If the finding is disputed, AC1 becomes "determine whether the finding is real,
with evidence"; closing with "it was not, and here is why" is a valid outcome.

### What changed, per criterion

| AC | Change | Checked by |
|---|---|---|
| AC1 | `specs/features/feature-07-editor.md`: AC18 now says what a rewrite's validator judges (free checks on the whole version, AI judge on the rewritten part and what AC17 remakes); AC21 regenerates only the rewritten part; new AC38 says a part the user wrote is neither judged, regenerated nor changed, and its free-check failure is a warning that does not fail the attempt; AC36 points at AC38. Not a new choice: feature-04's AC2 and D1 ("owner-delegated 2026-12-22: recommended option", made in `p2-05`, on `master` at 158f6ba) already decided it, and this file follows it as Q13 | The reproduction's scenario now has one answer: chapter 3 stays as the user wrote it, the AI judge does not score it, a free readability failure there is a warning, and the chapter 5 rewrite succeeds or fails on chapter 5 and the page count; AC16, AC18, AC21 and AC38 all hold together |
| AC2 | The class, everywhere an AI step meets text only the free checks saw: (1) a fix of a user-edited version (F10): feature-10's answer 5 and D1 leave untouched parts unjudged and unchanged unless the request names them, the same rule; (2) a paid image swap (AC28): free checks only, no text is judged or regenerated; (3) a disclaimer page added by the AI judge (AC20): it adds a page and changes no user text; if it pushes the book past N+2, AC21 shortens only the rewritten part; (4) a chapter rewrite remakes that chapter's MCQs and checklist even if the user hand-edited them (Q1, Q2): the user asked for that chapter, so it is the rewritten part, not text the app replaces unasked; (5) check with AI: reports only (AC30). No other instance found | Read feature-04 AC2-AC4, feature-10's owner answers (shared notes, p2-11), feature-07 AC17, AC20, AC28, AC30 |
| AC3 | AC38 is the regression criterion: its test (the reproduction) fails on the round-2 file, where AC21 regenerated "the failing part" of any kind, and passes only under the chosen behaviour | Read AC38 against the round-2 text of AC21 (in the parent's verdict) |

## Files to load

| Path | Why |
|---|---|
| `projects/ebook-generator/specs/features/feature-07-editor.md` | the defect |
| `projects/ebook-generator/specs/SPEC.md` F4, F7, N6; `specs/TRACEABILITY.md` R28, R29, R49 | the rules it must agree with |
| `projects/ebook-generator/board/done/p2-08-feature-07-editor.md` | the parent's round-2 verdict |

## Out of scope

- The parent card's other scope — it passed and is closed.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-spec.md`'s checklist on 2026-12-22, 1 item fixed (AC36 still said "does not pass the validator" without AC38's limit).

## Review

- Reviewer agent: `reviewer-spec`
- Round 1: pending — **not** a reviewer who graded either round of `p2-08-feature-07-editor`
- Round 2: pending — fresh

## Handoff log

- 2026-12-22 s-Prashants-MacBook-Pro-2e1539d7: created by split.sh from p2-08-feature-07-editor round 2 (depth 1).
- 2026-12-22 s-Prashants-MacBook-Pro-2e1539d7: claimed.
- 2026-12-22 s-Prashants-MacBook-Pro-2e1539d7: claimed; fixed in feature-07 (AC18, AC21, AC36, new AC38, Q13). Next: review.
  **Owner answers for p2-15:**
  13. Q13 (delegated, not made here): in a rewrite, only the rewritten part (with what a chapter rewrite remakes)
     is judged by the AI judge and may be regenerated; a check failing only on another part, the user's own text
     included, is a warning and does not fail the attempt. "owner-delegated 2026-12-22: recommended option",
     decided in `p2-05` as feature-04's D1. Options weighed there (p2-05's handoff log, answer 5): (a) a warning,
     recommended; (b) regenerate that part too; (c) the rewrite fails. Why (a), as p2-05 gives it: (b) replaces
     the user's own text, which F7 forbids; (c) blocks every later rewrite of a book saved with a warning (R28
     allows that). feature-07 follows it; no new choice was made on this card.
  **Needs for p2-15 (not edited here):** SPEC N6's "on every generated or AI-rewritten version" reads as every
  chapter of a rewritten version; for a rewrite it should be the rewritten part (feature-04 AC2, D1). SPEC F7's
  "validated as in F4" likewise. No other feature file needs a change: feature-04 AC2 and feature-10's D1 agree.
  feature-04's D2 (disclaimer wording in force when the book was ordered) also answers card
  `p2-08-feature-07-editor.m6-disclaimer-wording-version`; feature-07's AC15 should then say so.
- 2026-12-22 s-Prashants-MacBook-Pro-2e1539d7: released to review/ (round 1). AC1 AC18/AC21/AC38 follow feature-04 D1; AC2 class walked (F10, swap, disclaimer, AC17, check); AC3 AC38 regression criterion
