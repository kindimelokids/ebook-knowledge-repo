---
id: p6-f03-17b-rewrite-a-failing-part
title: "A part that fails a check is written again, at most twice with its fit changes, before the attempt fails"
phase: 6
agent: implementer
reviewer: reviewer-code
status: done
modules: [ebook-app/src/modules/generation, ebook-app/test/generation-rewrite.test.ts]
depends_on: [p6-f03-17-one-attempt-in-the-worker]
milestone: A
repo: ebook-app
claimed_by: s-Prashants-MacBook-Pro-f266b915
claimed_at: 2026-12-30T12:22:57+0530
branch: card/p6-f03-17b-rewrite-a-failing-part
created: 2026-12-30
review_round: 1
review_lines: 1
---

# p6-f03-17b-rewrite-a-failing-part — A failing part is written again before the attempt fails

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

After `p6-f03-17`, one failing check ends the attempt. With this card, a part that fails a free check or the AI judge
is written again with the report's reason and checked again, within the 2 changes a chapter may have (feature-04 AC18,
AC19), so that one weak chapter does not cost the owner the whole book. The failing-check path of A's one attempt, cut
from `p6-f03-17` by data path (task-sizing §Splitting 2).

## Why these dependencies

`p6-f03-17-one-attempt-in-the-worker` runs the checks and the save this card puts a rewrite between (same module,
`generation`). `p6-f02-17` does not wait for this card: its tests run on fakes whose checks pass. `p6-f03-11` (C)
follows it on `generation`.

## Acceptance criteria

- [ ] AC1 — Given a part that fails a free check or the judge, when the attempt goes on, then that part is written again
  with the report's reason, rendered and checked again; the chapter's fit changes (`p6-f03-10` AC2) and these rewrites
  together are at most 2 (feature-04 AC18, AC19); once every check passes, the book is saved as `p6-f03-17` AC2.
- [ ] AC2 — Given a part still failing after its 2 changes, then the attempt fails as `p6-f03-17` AC3 (nothing in the
  library; the record names the check and the part); a judged sensitive kind (`p6-f03-17` AC5) and `unavailable`
  checks are never rewritten.
- [ ] AC3 — Given a rewrite, then `status` shows the stage `checking` with the counts unchanged, and every AI call and
  render of it is recorded by `metering` with the attempt's `costRef`; no step runs inside a `db.tx` (rule 9).

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `factory/standards/definition-of-done.md` §Code — an implementation card | the gate |
| `factory/standards/design-principles.md` §Tests first, §Module boundaries | rules the code is reviewed against |
| `projects/ebook-generator/specs/features/feature-04-validator.md` §D. Regeneration and attempts | AC1, AC2 |
| `projects/ebook-generator/plans/feature-03-generation.md` §Generation interface | `status` |
| `projects/ebook-generator/architecture/module-map.md` §Modules (rows `generation`, `writer`, `validator`), §Rules every module keeps | interfaces, rule 9 |
| `projects/ebook-generator/board/done/p6-f03-17-one-attempt-in-the-worker.md` §Acceptance criteria | the path this card extends |
| `projects/ebook-generator/specs/features/known-issues-f04.md` §p5-03-plan-f04-validator round 1, findings 4-13 | finding 12: a rebuild of the disclaimer page (C) is not a rewrite |

## Out of scope

- A second attempt after a failed one → `p6-f03-11` (C). The disclaimer page → `p6-f04-05` (C).

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist (Code — an implementation card) on 2026-12-30, 2 items fixed:
  a parameter of the back cover's write that shadowed the chapters' `revision`, and a non-null assertion on the check record
  (now an error naming the broken invariant), `395d5e6`.

Branch `card/p6-f03-17b-rewrite-a-failing-part`, head `395d5e6`, on origin/master `b75b469`. Tests first: `96856c6` (tests only,
failing: 14 of 21 in `test/generation-rewrite.test.ts`, every one for missing behaviour, no part written again; the 7 that pass
guard what must not be rewritten), then `0653566` (a test type correction for `tsc`), `674a8c7` (code), `395d5e6` (the two fixes
above). Test files are `test/…` in the app worktree; code in `src/modules/generation/`.

| AC | Evidence (file:line or command) | Met? |
|---|---|---|
| AC1 | `test/generation-rewrite.test.ts:201` (the judge fails chapter 2 once: written again, rendered, free checks and judge again in that order; kept with the passing check record), `:215` (the rewrite's feedback is `{targetWords}` only, its last target), `:222` (a free check fails chapter 1: written again before the judge is asked), `:230` (the back cover), `:237` (two failing chapters in one round, one render), `:247` (two rewrites, kept at the third write), `:254` (a chapter fitted once has one rewrite left; with two failing judge rounds it is not written a third time and the attempt fails), `:272` (a rewrite leaving N to N+2 is fitted again before it is checked). Code `src/modules/generation/attempt.ts:181` (`rewrite`, shared `left` with the fit), `:200-228` (check each fitting book; a rewrite starts a new fit pass), `run.ts:80` (`check` by round), `:96` | Met |
| AC2 | `test/generation-rewrite.test.ts:283` (judge still failing after 2 rewrites: ended `attempts-failed`, `check` `judge`, the part, the last report's reason, "no regeneration left", no version, no file), `:293` (free check: `check` `overflow`, the part, the report's `failures`), `:302` (×3 sensitive kinds: no rewrite), `:310` (a sensitive kind beside a failing chapter), `:316` (judge unavailable), `:323` (free checks that cannot run), `:330` (a failure on `cover`, which no writer call makes), `:337` (one failing part spent: fails naming it, the other not written again). Code `attempt.ts:181-185`, `run.ts:34` (`freeVerdict`), `:56` (`judgeVerdict`) | Met |
| AC3 | `test/generation-rewrite.test.ts:350` (status read from inside the rewrite's writer call: `running`, stage `checking`, chapters 2/2, images 3/3), `:367` (outline, every part write, picture, render, free check and judge call carry `{bookId, jobId, attempt: 1}`; none in a `db.tx`), `:376` (a crash at the re-render resumes: the rewrite, the first checks and the first render not run again). Each check round is a step (`run.ts:84`, `:88`; round 0 keeps the names `free-checks` and `judge`) | Met |

Runs at `395d5e6`: `npm test` 853 tests, 750 pass, 0 fail, 103 skipped (the real-engine tests with no Typst set), exit 0;
`test/generation-one-attempt.test.ts` and `test/generation.test.ts` unchanged and green. Real Typst 0.15.1 (the verified binary and
fonts in the session scratchpad): `RENDER_TYPST_PATH=… RENDER_FONT_DIR=… node --test test/generation.test.ts` 138 of 138 pass, none
skipped. `npx tsc --noEmit -p .` exit 0; `npm run build` exit 0 (only the 4 known edge-runtime warnings of `instrumentation.ts`).

`pre-review.sh` at `395d5e6`:

```
PASS (a) every changed file is under a declared module
PASS (b) no relative new URL with import.meta.url under src/
PASS (c) a test-only commit precedes the first commit that touches src/
PASS (d) no .only, .skip, .todo, only/skip/todo option, TODO or FIXME added under src/, test/ or tests/
PASS (e) the working tree is clean
OK pre-review p6-f03-17b-rewrite-a-failing-part: all checks passed
```

Choices the reviewer should know:
- AC1's "with the report's reason": per the coordinator's decision in the handoff log, the writer gets only its existing `Feedback`
  (`{targetWords}`, the part's last target, corrected by the attempt's writer bias as the fit does); the reason is in the failure
  record, not the prompt. Carrying it is `p6-f03-11` (C).
- The attempt runs the checks: `run.ts` hands `attempt` a `verify` (`types.ts` `Verify`, `Verdict`, `Rewrite`), so the rewrite shares
  the fit's per-part budget (`left`) and steps. The public `generation.attempt(job)` stays unchecked, as `p6-f03-10`'s tests use it.
- The judge judges the whole book again each round (`parts` undefined), not only the rewritten parts: a fit change after a rewrite can
  change other chapters, and judging only a rewritten part is F7's (map §Core-first slice). Up to 3 judge passes a book.
- Each rewritten book gets the fit's `MAX_RENDERS` afresh; the per-part budget bounds the rounds (at most 2 × (n + 1)).
- A free-check report with any failure on a part no writer call makes (`cover`, `copyrightPage`, `createdAt`, `book`), or with no
  failures, is final. All failing parts must have a regeneration left, or none is written again.
- A check failure is now recorded on the attempt by the attempt itself (`fail`) before `end`, so `giveUp` after `end` crashes names
  the check (bears on `p6-f03-17` round 1, Low 2).
- Not this card: the disclaimer page's rebuild (`known-issues-f04.md` finding 12) is C's (`p6-f04-05`); A makes no page.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high`. Author: `implementer`, Sonnet 5.5 at `high`.
- Round 1: PASS, 2026-12-30

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Low | src/modules/generation/attempt.ts:203 | The comment "Only the render that fits is read back, so only its PDF is kept" is no longer true. Each render that fits is stored as a step with its PDF bytes in `generation_steps`, and that now includes renders whose book then fails a check and is written again. | A book the judge fails twice keeps 3 screen PDFs in `generation_steps` for one attempt, not 1. The next reader of the comment will think only one is kept. This is storage growth only: no wrong output and no lost work. |
| 2 | Low | src/modules/generation/attempt.ts:183 | The "no regeneration left" check is `leftOf(partRef) === 0`, not `<= 0`. The loop only stops because no verdict names the same part twice. | No failure scenario found. `validator.judge` reports each chapter once, and `freeVerdict` removes repeated parts. Only a verdict that named one chapter twice in a round could take `left` below 0, and the bound would then be lost. |

Notes:
- Scope: I reviewed the 4 commits on `card/p6-f03-17b-rewrite-a-failing-part`, from `96856c6` to `395d5e6`, against origin/master `b75b469`. origin/master had not moved. The trial merge with `--no-commit` reported "Already up to date" and was aborted. I graded the 3 acceptance criteria and the coordinator's handoff-log decision: the writer gets only `{targetWords}`, and the judge's reason is not passed to it. The writer is unchanged, as decided.
- Full suite (`npm test`) at `395d5e6`: 853 tests, 749 pass, 0 fail, 104 skipped, exit 0. That is one more skip than the author's 103. The extra one is the book-schema copy test, which needs a knowledge repo next to the checkout and so skips in a scratch worktree. It is not a regression. `npx tsc --noEmit -p .` exit 0.
- Real Typst 0.15.1 (the verified binary and fonts): `test/generation.test.ts`, `test/generation-one-attempt.test.ts` and `test/generation-rewrite.test.ts` together ran 183 of 183, none skipped. `generation-one-attempt.test.ts` and `generation.test.ts` are unchanged by the diff and pass.
- Tests first: `96856c6` and `0653566` change only the test file. Running `generation-rewrite.test.ts` at `0653566` gave 14 fail and 7 pass, as the card says. Every failure is a missing rewrite, not an import error. The 7 that pass are the cases that must never be rewritten.
- Termination: every rewrite round lowers at least one part's budget or ends the attempt, and the fit shares that budget (2 per part). Each round has its own `MAX_RENDERS`. So both write rounds and render loops are bounded.
- Boundaries: only `src/modules/generation/*` and the new test file change, which matches `modules:`.
- Crash retry and db.tx: step names are unique per round and per revision (`free-checks:N`, `judge:N`, `render:N`, `chapter:c:rev`, `back-cover:N`), and a replay rebuilds the same run from the stored steps. No AI call or render runs inside a db.tx.
- What I could not check: real metering rows. The tests prove only that the fakes receive the attempt's `costRef`.
- Cleanup: both scratch worktrees under `/private/tmp/claude-501/s/911132847170/scratchpad/p317br1/` and the folder itself are removed, and `git worktree prune` was run. I made no edits or commits in either repo.
````

- Follow-up: Lows 1-2 appended, verbatim, as AC7 and AC8 of `p6-f03-17-one-attempt-in-the-worker.m1-gathered` (`todo/`, holds `generation`, depends on this card).
- Closure: Passed (round 1 `VERDICT: PASS`), 2026-12-30. Merged by `merge-card.sh` (`FACTORY_MERGE_INSTALL='npm ci --offline'`) as `91c8f4d` on the app's master, base `b75b469` (suite 853: 749 pass, 104 skip, 0 fail). Lows 1-2 filed as AC7, AC8 of `p6-f03-17-one-attempt-in-the-worker.m1-gathered`.

## Handoff log

- 2026-12-30 s-Prashants-MacBook-Pro-a20c58c3 (planner, `p5-replan-milestones-a-f` round 1, finding 3): split out of
  `p6-f03-17` so that neither exceeds a day. Not claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-747442ec (test-writer, `p6-f03-08-attempt-policy-tests` round 2, reviewer note "outside this card"): master's writer `Feedback` is `{targetWords?}` only, but `p6-f03-11` AC2 (and `tests/f03-generation/save.test.ts:34`) pass the judge's reason as feedback, and `p6-f03-11` declares only `generation`. This card (A) rewrites a failing part, so it hits the same gap first; its `modules:` lacks `ebook-app/src/modules/writer`. Not edited here; the planner or coordinator decides. No criterion changed.
- 2026-12-30 coordinator decision (owner-delegated: recommended option): in milestone A the writer stays unchanged. A part that fails the judge or a free check is written again with only the writer's existing `Feedback` (`{targetWords?}`, its fit changes); the judge's reason is not passed to the writer. Carrying that reason into the writer's `Feedback` is `p6-f03-11` (C), which now holds `ebook-app/src/modules/writer`. Reason: `writer` is held by the open `p6-f03-01…m1-gathered` chain (D), and A must not wait on it.
- 2026-12-30 s-Prashants-MacBook-Pro-f266b915: claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-f266b915: released to review/ (round 1). done: a part failing a free check or the judge is written again within its 2 regenerations (fit changes among them), refitted and checked again; branch card/p6-f03-17b-rewrite-a-failing-part at 395d5e6; npm test 853, 750 pass, 0 fail, 103 skipped; real-Typst generation tests 138/138; tsc and build green; next: reviewer-code round 1
- 2026-12-30 s-Prashants-MacBook-Pro-f266b915: released to done/. Passed round 1; merged 91c8f4d; Lows 1-2 to .m1-gathered AC7, AC8
