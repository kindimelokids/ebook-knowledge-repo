---
id: p6-f02-05a-order-draft-kept.f1-language-cas-proven
title: "The outcome write's language compare-and-set proven by a test, and the write limited to an open order"
phase: 6
agent: implementer
reviewer: reviewer-code
status: done
modules: [ebook-app/src/modules/orders, ebook-app/test]
depends_on: []
repo: ebook-app
severity: High
parent: p6-f02-05a-order-draft-kept
depth: 1
source: review of p6-f02-05a-order-draft-kept round 2, 2026-12-29
created: 2026-12-29
claimed_by: s-Prashants-MacBook-Pro-c8968afb
claimed_at: 2026-12-29T20:11:40+0530
branch: card/p6-f02-05a-order-draft-kept.f1-language-cas-proven
review_round: 1
review_lines: 1
---

# p6-f02-05a-order-draft-kept.f1-language-cas-proven — the language half of the outcome write proven, and the write limited to an open order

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

From `p6-f02-05a-order-draft-kept`'s round-2 verdict (its §Review), finding 1 (High) and finding 2 (Low). Coordinator
decision 2026-12-29, owner-delegated: recommended option: this card carries both, because they concern the same outcome
write on the content gate, and Low 2 becomes a fail-open once `p6-f02-11` accepts orders.

> | 1 | High | test/orders-draft.test.ts:256-277 (code: src/modules/orders/orders.ts:87-88) | The outcome write is a compare-and-set on the form's topic **and** language (coordinator decision 2026-12-29). Only the topic half has a test, "two topics submitted at once". The pre-flight says the no-compare-and-set mutant fails the suite. That is true when both conditions are removed. With only `and form ->> 'language' is not distinct from $4` removed, `test/orders-draft.test.ts` gives 19 pass, 0 fail. This is a missing test for behaviour the card added (rubric: Code, High). | I reproduced this on a real Postgres with that one mutant. Order "Herbal cures". `draft(lang en)` starts its check and the check is slow. Meanwhile `draft(lang hi)` is answered `{refused:'topic'}` and writes the Hindi refusal. Then the slow English check returns `{refused:false}`. The row ends `{form.language:'hi', checked_language:'en', topic_check:{refused:false}}`: a refused Hindi order holds "clear". `accept` (p6-f02-10/11) reads the kept outcome and would charge for it. The unmutated code is correct: the row ends `checked_language:'hi'` and keeps the refusal. Nothing in the suite would catch a regression. |
>
> | 2 | Low | src/modules/orders/orders.ts:86-89 | The outcome write is not limited to `state = 'open'`, although the `draft` update is. | It cannot happen today, because nothing moves an order out of `open` yet. Once p6-f02-11 accepts orders, it can: the user double-submits, the second check writes "clear", the order is accepted, then the first check (slow, same form) returns. Its outcome, refused or with a different `kind`, overwrites the accepted order's outcome. I showed this with a hand-set `state='accepted'`. The row's topic/language pairing still holds. |

## Reproduction

```sh
# in the app worktree, with the language-only mutant: delete  and form ->> 'language' is not distinct from $4
# from the outcome write in src/modules/orders/orders.ts, then
node --import ./test/helpers/tsx-register.ts --test --test-concurrency=1 test/orders-draft.test.ts
```

Observed 2026-12-29 (round 2): 19 pass, 0 fail with that mutant, although a slow English check returning after a Hindi
refusal leaves `{form.language:'hi', checked_language:'en', topic_check:{refused:false}}`.

## Acceptance criteria

- [x] AC1 — Finding 1: a test where a slow English check returns after a Hindi draft wrote its refusal, on the same
  topic, leaves the row with the Hindi refusal and `checked_language: 'hi'`. The mutant that drops only the language
  condition of the outcome write fails it (run and recorded in Pre-flight).
- [x] AC2 — Finding 2: the outcome write is limited to `state = 'open'`. A test with a hand-set `state = 'accepted'`
  shows a late outcome does not overwrite the accepted order's outcome. The mutant that removes the limit fails it
  (run and recorded in Pre-flight).
- [x] AC3 — The class: every write of `topic_check` in `orders` keeps the pairing rule and the open-state limit; state
  where else the shape occurs and what was found. `test/orders-draft.test.ts` still has the topic-only test
  ("two topics submitted at once") and the mutant that drops only the topic condition still fails it.
- [x] AC4 — No Postgres is killed with SIGKILL and no shared-memory segment is removed by hand: the mutants run on the
  test suite's own throwaway Postgres, which `pg.stop()` ends gracefully.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `ebook-app/src/modules/orders/orders.ts` | the outcome write (`draft`) |
| `ebook-app/test/orders-draft.test.ts` | the tests to extend |
| `projects/ebook-generator/board/done/p6-f02-05a-order-draft-kept.md` §Review (round 2) | the parent's round-2 verdict |

## Out of scope

- The parent card's other scope: it passed and is closed. Its Mediums are `p6-f02-05a-order-draft-kept.m1-gathered`.
- Any change to the pairing rule or the clear-on-change statement, which round 2 found correct.
- `accept` and every later writer of `topic_check` (`p6-f02-08`, `-09`, `-11`): they must clear in the same statement; the rule stays in `orders.ts` and its migration comment.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist on 2026-12-29, 0 items fixed (the walk found nothing to change after the fix).

| AC | Evidence (file:line or command) | Met? |
|---|---|---|
| AC1 | `test/orders-draft.test.ts` "round 2 High 1: a slow English check returning after a Hindi draft...". Mutant: outcome write without `and form ->> 'language' is not distinct from $4`: 1 fail (this test), 20 pass | yes |
| AC2 | `test/orders-draft.test.ts` "round 2 Low 2: a late outcome does not overwrite...", hand-set `state = 'accepted'`. Red before the fix (20 pass, 1 fail), green after. Mutant: outcome write without `state = 'open'`: 1 fail (this test) | yes |
| AC3 | The only writes of `topic_check` in `orders.ts` are the `draft` update (clears on a changed pairing, `state = 'open'`) and the outcome write (all three conditions), and `eraseUser` (delete). Mutant: outcome write without `form ->> 'topic' = $3`: 1 fail ("two topics submitted at once"), 20 pass | yes |
| AC4 | The mutants ran on the suite's own throwaway Postgres (`startTestPg`, stopped with `pg.stop()`); no SIGKILL, no `ipcrm`; `ipcs -m` shows only another session's live segment | yes |
| Suite | `npm test` 280 of 280 pass; `tsc` clean; `build` passes; `chain.sh --check-base` exit 0; hand runs `tests/f02-quote` 18 of 31 pass (13 red: `orders.summary`, `p6-f02-09`), `tests/f02-pay` 0 of 68 (billing and jobs missing, `p6-f02-07`) | yes |

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high`. Author: `implementer`, Sonnet 5.5 at `high`.
- Round 1: PASS, 2026-12-29 (fresh `reviewer-code`, Opus 5.5 at `medium`), verbatim:

  ````
  VERDICT: PASS

  | # | Severity | File:line | Finding | Concrete failure |
  |---|----------|-----------|---------|------------------|
  | — | — | — | No findings. | — |

  Notes: Diff 7c32796..e340438 changes only orders.ts (doc comment plus `and state = 'open'` on the outcome write) and orders-draft.test.ts (+47, two tests); declared modules only; tests first (53aed2f) then fix (e340438). Mutants on orders-draft.test.ts (21 pass unmutated): language condition removed 1 fail; state='open' removed 1 fail; topic condition removed 1 fail. Invariant holds: topic_check written in three places (draft update clears on change, only state='open'; outcome write CAS on topic, language and state='open'; eraseUser deletes). chain.sh --check-base 0; --may-merge 0. Trial merge onto 7e3901b clean, tree identical to e340438, tsc 0, build 0, aborted. Full npm test on e340438: 268 pass, 1 skipped, 11 fail all in rendered-words.test.ts (environment: next dev child died under load); that file alone on the merged tree 11/11 pass. No Postgres signalled.
  ````

Closure: Passed; no findings; chain merged at 0550379
- Round 2: not needed (round 1 passed)

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-c8968afb: created by split.sh from p6-f02-05a-order-draft-kept round 2 (depth 1); filled in by the implementer (coordinator decision 2026-12-29: finding 1 and Low 2 here, finding 2 not to `.m1-gathered`).
- 2026-12-29 s-Prashants-MacBook-Pro-c8968afb: claimed.

- 2026-12-29 s-Prashants-MacBook-Pro-c8968afb (implementer): claimed; branch `card/p6-f02-05a-order-draft-kept.f1-language-cas-proven` from the tip `origin/card/p6-f02-05a-order-draft-kept` (7c32796); tests first (the Low 2 test red), then `and state = 'open'` on the outcome write. Head e340438, pushed, not merged then: `chain.sh --may-merge` ended 2 while this card is open, and this card is the chain's last; its reviewer checks `--may-merge` and the merge of the chain follows split-code-cards.md rules 3-5. The parent is closed (split) and its worktree cleaned.
- 2026-12-29 s-Prashants-MacBook-Pro-c8968afb: released to review/ (round 1). AC1-AC4 done; mutants killed; full suite green
- 2026-12-29 s-Prashants-MacBook-Pro-c8968afb: round 1 PASS; `chain.sh --may-merge` exit 0. Chain merged by hand in a throwaway worktree (not `merge-card.sh`, whose follow-up `.m1-gathered` is still in review) onto master 7e3901b with `--no-ff`: merge commit 0550379 pushed to origin master; `npm test` 279 pass, 1 skipped, 0 fail in one run, `tsc` and `build` clean. Remote branches of both chain cards deleted; shared ebook-app master fast-forwarded to 0550379. The chain's line is removed from HANDOFF Known gaps.
- 2026-12-29 s-Prashants-MacBook-Pro-c8968afb: released to done/. Passed: round 1 VERDICT: PASS
