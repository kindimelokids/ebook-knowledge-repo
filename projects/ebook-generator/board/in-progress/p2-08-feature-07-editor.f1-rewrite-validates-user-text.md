---
id: p2-08-feature-07-editor.f1-rewrite-validates-user-text
title: "Fix surviving finding — a rewrite's validator and the user's own text"
phase: 2
agent: spec-writer
status: in-progress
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

- [ ] AC1 — Given the reproduction's scenario, when the feature file is read, then it says one behaviour:
      what a rewrite's validator judges (the whole version, or the rewritten part and what AC17 remakes) and
      what happens to a part the user wrote that fails it. It is the owner's choice (spec-interview), or
      "owner-delegated 2026-12-22: recommended option" if the owner's delegation still holds, recorded on this
      card for `p2-15`; AC16, AC18 and AC21 can then all be met at once.
- [ ] AC2 — The **class** is addressed, not only this instance: say where else an AI step meets text the user
      wrote that only the free checks saw (a fix of a user-edited version, F10; a paid image swap, AC28; the
      disclaimer page added by AC20), and what was found.
- [ ] AC3 — A regression check fails without the fix: a criterion, traced to the answer, whose test passes
      on the reproduction's scenario only under the chosen behaviour.

If the finding is disputed, AC1 becomes "determine whether the finding is real,
with evidence"; closing with "it was not, and here is why" is a valid outcome.

## Files to load

| Path | Why |
|---|---|
| `projects/ebook-generator/specs/features/feature-07-editor.md` | the defect |
| `projects/ebook-generator/specs/SPEC.md` F4, F7, N6; `specs/TRACEABILITY.md` R28, R29, R49 | the rules it must agree with |
| `projects/ebook-generator/board/done/p2-08-feature-07-editor.md` | the parent's round-2 verdict |

## Out of scope

- The parent card's other scope — it passed and is closed.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-spec.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-spec`
- Round 1: pending — **not** a reviewer who graded either round of `p2-08-feature-07-editor`
- Round 2: pending — fresh

## Handoff log

- 2026-12-22 s-Prashants-MacBook-Pro-2e1539d7: created by split.sh from p2-08-feature-07-editor round 2 (depth 1).
- 2026-12-22 s-Prashants-MacBook-Pro-2e1539d7: claimed.
