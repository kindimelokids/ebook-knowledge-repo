---
id: p6-f05-08-type-attempt-tests.f1-fit-direction-follows-askfor
title: Fix surviving finding — the how-to fit's direction check fails f03-10's askFor loop
phase: 6
agent: test-writer
reviewer: reviewer-code
status: in-progress
modules: [ebook-app/tests/f05-types, ebook-app/tests/PENDING]
depends_on: []
repo: ebook-app
severity: High
parent: p6-f05-08-type-attempt-tests
depth: 1
source: review of p6-f05-08-type-attempt-tests round 2, 2027-01-02
created: 2027-01-02
claimed_by: s-Prashants-MacBook-Pro-54179e75
claimed_at: 2027-01-02T05:12:43+0530
branch: card/p6-f05-08-type-attempt-tests.f1-fit-direction-follows-askfor
---

# p6-f05-08-type-attempt-tests.f1-fit-direction-follows-askfor — fix surviving finding: fit-direction-follows-askfor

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

Paste the reviewer's row and its concrete failure from `p6-f05-08-type-attempt-tests`'s round-2 verdict,
**unedited**. Rewriting it is how a finding becomes a different, easier problem.

> | 1 | High | tests/f05-types/how-to-fit.test.ts:49 (also :50), as used by the "under N" tests at :88-90 | The check "when the book is over, a regenerated chapter's `feedback.targetWords` must be below the words it last wrote" (and the reverse when under) goes further than 09 AC4 and f03-10 AC2. f03-10's own loop (attempt.ts:206) sends `askFor(aim, asked)`, which corrects each target for the writer's bias. With a writer that writes short, a cut's corrected ask is larger than the words the chapter last wrote whenever the cut is under about 29%. | I ran a simulation with the real `wordTargets`, `wordsPerPage` and `askFor` from src/modules/generation/fit.ts on the suite's own page model (`HOWTO_WORDS_PER_PAGE` 250, the outline targets 851/854), for the English "under N" test (delta −2, writer ×0.71 on every write). Pages went 44, then 58 (over), then 51, which is inside N to N+2, so the book is valid. In the 58-page step, chapter 1 had written 1764 words and was asked for 1793. `checkWordFit` then fails with "a cut asks for fewer", even though the book landed and 09 AC4 ("uses f03-10 AC2's loop") is met word for word. 09 AC1 says the suite must pass unchanged, so a 09 that reuses f03-10's loop cannot pass. The simulation runs one chapter at a time. The real `writeAgain` groups chapters in runs of `k`, but the same `askFor` correction applies, so the inflated ask remains. |
>
> (From the same verdict's Notes, folded here by the coordinator's direction)
> - The `notEqual(target, lastAsked)` check would also fail f03-10's "ask once more for LEAST_CHAPTER_WORDS" branch; these fixtures cannot reach it (Low).

## Reproduction

```sh
# A throwaway sketch of p6-f05-09 whose how-to fit reuses the real wordTargets and askFor (src/modules/generation/fit.ts)
# on the suite's page model; then, in the card's worktree with the sketch in place:
node --import ./test/helpers/tsx-register.ts --test --test-concurrency=1 tests/f05-types/how-to-fit.test.ts
```

Observed 2027-01-02 (reviewer's simulation): the English under-N book goes 44 → 58 → 51 pages and lands, yet `checkWordFit` fails at `how-to-fit.test.ts:49` "a cut asks for fewer" (chapter 1 wrote 1764 words, asked 1793).

## Acceptance criteria

- [ ] AC1 — Given a sketch whose how-to fit reuses the real `wordTargets` and `askFor`, when `how-to-fit.test.ts` runs on the
      reviewer's under-N case (44 → 58 → 51), then it passes: no check compares a chapter's new target with the words it last wrote,
      and a re-ask with the same target (f03-10's LEAST_CHAPTER_WORDS branch) is allowed.
- [ ] AC2 — The **class** is addressed: every check of the how-to fit's words (`how-to-fit.test.ts`, `how-to-bias.test.ts`) is
      read against f03-10's loop (`askFor`, `wordTargets`, the LEAST_CHAPTER_WORDS re-ask); the suite keeps only what that loop
      always does: regeneration of named chapters with word targets, at most 2 each, 2 to 6 fit renders, the book landed or page-fit;
      a direction check only if that loop cannot break it (the sum of the regenerated chapters' targets against their last asks).
- [ ] AC3 — The round 1 wrong sketches (a) render once and fail, (b) re-render the same book 6 times, still fail, recorded as
      `- Mutant:` lines.

If the finding is disputed, AC1 becomes "determine whether the finding is real,
with evidence"; closing with "it was not, and here is why" is a valid outcome.

## Files to load

| Path | Why |
|---|---|
| `ebook-app/tests/f05-types/how-to-fit.test.ts`, `support.ts`, `VERIFY.md` | the defect |
| `ebook-app/src/modules/generation/fit.ts`, `attempt.ts` (read only) | f03-10's loop: `askFor`, `wordTargets`, `writeAgain` |
| `projects/ebook-generator/board/done/p6-f05-08-type-attempt-tests.md` | the parent's round-2 verdict |

## Out of scope

- The parent card's other scope — it passed and is closed.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist (two kinds: name both) on <date>, <n> items fixed.

| AC | Evidence (file:line or command) | Met? |
|---|---|---|
| AC1 | <file:line, or the command and its result> | <yes/no> |

## Review

- Reviewer agent: `reviewer-code`
- Round 1: pending — **not** a reviewer who graded either round of `p6-f05-08-type-attempt-tests`
- Round 2: pending — fresh

## Handoff log

- 2027-01-02 s-Prashants-MacBook-Pro-54179e75: created by split.sh from p6-f05-08-type-attempt-tests round 2 (depth 1).
- 2027-01-02 s-Prashants-MacBook-Pro-54179e75: claimed.
