---
id: p6-f02-05a-order-draft-kept.f1-language-cas-proven
title: "The outcome write's language compare-and-set proven by a test, and the write limited to an open order"
phase: 6
agent: implementer
reviewer: reviewer-code
status: in-progress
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

- [ ] AC1 — Finding 1: a test where a slow English check returns after a Hindi draft wrote its refusal, on the same
  topic, leaves the row with the Hindi refusal and `checked_language: 'hi'`. The mutant that drops only the language
  condition of the outcome write fails it (run and recorded in Pre-flight).
- [ ] AC2 — Finding 2: the outcome write is limited to `state = 'open'`. A test with a hand-set `state = 'accepted'`
  shows a late outcome does not overwrite the accepted order's outcome. The mutant that removes the limit fails it
  (run and recorded in Pre-flight).
- [ ] AC3 — The class: every write of `topic_check` in `orders` keeps the pairing rule and the open-state limit; state
  where else the shape occurs and what was found. `test/orders-draft.test.ts` still has the topic-only test
  ("two topics submitted at once") and the mutant that drops only the topic condition still fails it.
- [ ] AC4 — No Postgres is killed with SIGKILL and no shared-memory segment is removed by hand: the mutants run on the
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

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high`. Author: `implementer`, Sonnet 5.5 at `high`.
- Round 1: pending — **not** a reviewer who graded either round of `p6-f02-05a-order-draft-kept`
- Round 2: pending — fresh

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-c8968afb: created by split.sh from p6-f02-05a-order-draft-kept round 2 (depth 1); filled in by the implementer (coordinator decision 2026-12-29: finding 1 and Low 2 here, finding 2 not to `.m1-gathered`).
- 2026-12-29 s-Prashants-MacBook-Pro-c8968afb: claimed.
