---
id: p6-f05-12-app-on-book-schema-2.m1-extras-count-check.m1-counts-reason-words
title: "Name the counts check in words when an order's attempt fails on it, not as \"other\""
phase: 6
agent: implementer
reviewer: reviewer-code
status: done
modules: [ebook-app/src/modules/orders/order-words.ts, ebook-app/src/modules/languages/catalogue/f02/en.ts, ebook-app/src/modules/languages/catalogue/f02/hi.ts, ebook-app/test/orders-order-words.test.ts]
depends_on: [p6-f05-12-app-on-book-schema-2.m1-extras-count-check]
milestone: B
repo: ebook-app
claimed_by: s-Prashants-MacBook-Pro-f3ccb5d7
claimed_at: 2026-12-31T08:13:48+0530
branch: card/p6-f05-12-app-on-book-schema-2.m1-extras-count-check.m1-counts-reason-words
created: 2026-12-31
review_round: 1
review_lines: 1
---

# p6-f05-12-app-on-book-schema-2.m1-extras-count-check.m1-counts-reason-words — The counts check in the order's failure words

Implementer effort: Opus medium. Reviewer: reviewer-code, Opus medium.

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

`p6-f05-12-app-on-book-schema-2.m1-extras-count-check` added the `counts` free check to `validator.freeChecks`. `orders/order-words.ts`' `CHECKS` does not list it, so an
order whose attempt fails on `counts` tells the user the check was "other". This card names it, in English and Hindi.

Source: review of `p6-f05-12-app-on-book-schema-2.m1-extras-count-check` round 1, finding 1 (Medium), verbatim:

````
| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | src/modules/orders/order-words.ts:20 (`CHECKS`) | `counts` is not in `CHECKS`, so when an attempt fails on it the user is told the check was "other" (`order.check.other`). The file is in `orders`, which this card did not declare, so the fix belongs in a follow-up card: add `counts` to `CHECKS` and add the f02/f03 catalogue words. | No user sees this today. `writer/schemas.ts:74-75` still requires exactly 5 MCQs and 3 QnA, so a generated book never fails `counts`. Once edits or the put-back loosen the writer, an order that fails every attempt on `counts` shows "a check failed: other" rather than the check's real name. The fallback is graceful: nothing crashes and nothing is lost. |
````

## Acceptance criteria

- [x] AC1 — Given an attempt failure with `check: 'counts'`, when `failureWords` makes its lines in English or Hindi, then the
      check line carries `order.check.counts`' words (en: `the number of multiple-choice or open questions`; hi: `बहुविकल्पीय या खुले प्रश्नों की गिनती`), never
      `order.check.other`'s.
- [x] AC2 — `order.check.counts` is in the f02 catalogue in `en` and `hi`, and every other key of `CHECKS` still reads as before.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `ebook-app/src/modules/orders/order-words.ts` | `CHECKS`, `failureWords` |
| `ebook-app/src/modules/languages/catalogue/f02/en.ts`, `hi.ts` (the `order.check.*` keys, read with a line limit) | where the words go |
| `ebook-app/src/modules/validator/README.md` §free checks (the `counts` bullet) | what the check means |

## Out of scope

- The counts themselves (the validator's), and per-book counts (the practice validator card).

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist on 2026-12-31, 0 items fixed. CI: https://github.com/kindimelokids/ebook-app/actions/runs/52888687571 (Success, `a362d8b`).

<!-- pre-review.sh: begin. Written by pre-review.sh --write; fill every ? by hand -->
- pre-review p6-f05-12-app-on-book-schema-2.m1-extras-count-check.m1-counts-reason-words at `a362d8b` (base `e26bd7b`), 2026-12-31: OK, all checks passed. Review tier: full (effort xhigh): a module that holds money or deletion, always reviewed in full: src/modules/orders/order-words.ts.
  The card's tests (`pre-review.sh --tests`): 32 file(s), 32 pass, 0 fail: `test/accounts.test.ts` pass, `test/agents-md-untouched.test.ts` pass, `test/conditionals.test.ts` pass, `test/content-policy-disclaimer.test.ts` pass, `test/content-policy-refused-topics.test.ts` pass, `test/content-policy.test.ts` pass, `test/generation-one-attempt.test.ts` pass, `test/generation-rewrite.test.ts` pass, `test/generation.test.ts` pass, `test/instrumentation.test.ts` pass, `test/languages-catalogue.test.ts` pass, `test/languages.test.ts` pass, `test/layout.test.ts` pass, `test/library-download-local.test.ts` pass, `test/order-form-app.test.ts` pass, `test/orders-draft.test.ts` pass, `test/orders-form-complete.test.ts` pass, `test/orders-form.test.ts` pass, `test/orders-local-make.test.ts` pass, `test/orders-not-offered-yet.test.ts` pass, `test/orders-order-words.test.ts` pass, `test/orders-topic-refusal.test.ts` pass, `test/render.test.ts` pass, `test/rendered-words.test.ts` pass, `test/server-helper.test.ts` pass, `test/start-up-database-app.test.ts` pass, `test/start-up-database.test.ts` pass, `test/startup-refusal.test.ts` pass, `test/tsx-modules.test.ts` pass, `test/worker-concurrency.test.ts` pass, `test/worker-entry.test.ts` pass, `test/worker-render.test.ts` pass.

  | AC | Evidence (file:line or command) | Met? |
  |---|---|---|
  | AC1 | `test/orders-order-words.test.ts:11` AC1: a failure on counts is told with the counts words in English and Hindi, never the other words (pass, f457b50) | yes |
  | AC2 | `test/orders-order-words.test.ts:21` AC2: every other check still reads as before, and an unknown check is still "other" (pass, f457b50) | yes |

  ```
  pre-review p6-f05-12-app-on-book-schema-2.m1-extras-count-check.m1-counts-reason-words: origin/master...HEAD in /Users/prashantkumar/projects/ebook/ebook-app-wt/knowledge-repo-p4-30/p6-f05-12-app-on-book-schema-2.m1-extras-count-check.m1-counts-reason-words
  PASS (a) every changed file is under a declared module
  PASS (b) no relative new URL with import.meta.url under src/
  PASS (c) a test-only commit (f457b50) precedes the first commit that touches src/ (9dc4733)
  PASS (d) no .only, .skip, .todo, only/skip/todo option, TODO or FIXME added under src/, test/ or tests/
  PASS (e) the working tree is clean
  TESTS (t) 32 test file(s) are this card's: test/accounts.test.ts test/agents-md-untouched.test.ts test/conditionals.test.ts test/content-policy-disclaimer.test.ts test/content-policy-refused-topics.test.ts test/content-policy.test.ts test/generation-one-attempt.test.ts test/generation-rewrite.test.ts test/generation.test.ts test/instrumentation.test.ts test/languages-catalogue.test.ts test/languages.test.ts test/layout.test.ts test/library-download-local.test.ts test/order-form-app.test.ts test/orders-draft.test.ts test/orders-form-complete.test.ts test/orders-form.test.ts test/orders-local-make.test.ts test/orders-not-offered-yet.test.ts test/orders-order-words.test.ts test/orders-topic-refusal.test.ts test/render.test.ts test/rendered-words.test.ts test/server-helper.test.ts test/start-up-database-app.test.ts test/start-up-database.test.ts test/startup-refusal.test.ts test/tsx-modules.test.ts test/worker-concurrency.test.ts test/worker-entry.test.ts test/worker-render.test.ts
  TESTS (t) skipped, under a directory tests/PENDING lists: tests/f02-pay/billing-events.test.ts tests/f02-pay/billing-invariants.test.ts tests/f02-pay/billing-pay.test.ts tests/f02-pay/jobs.test.ts tests/f02-pay/orders-pay.test.ts tests/f02-pay/worker-kill.test.ts tests/f03-generation/startup.test.ts tests/f08-download/address.test.ts tests/f08-download/invariants.test.ts tests/f08-download/link.test.ts tests/f08-download/who.test.ts tests/f09-refund/alerts.test.ts tests/f09-refund/answers.test.ts tests/f09-refund/capture-nudge-past-mark.test.ts tests/f09-refund/capture-nudge.test.ts tests/f09-refund/close-race.test.ts tests/f09-refund/decide.test.ts tests/f09-refund/invariants.test.ts tests/f09-refund/issue.test.ts tests/f09-refund/owner.test.ts tests/f09-refund/startup.test.ts tests/f09-refund/sweep-and-stop.test.ts
  PASS (t) test/accounts.test.ts
  PASS (t) test/agents-md-untouched.test.ts
  PASS (t) test/conditionals.test.ts
  PASS (t) test/content-policy-disclaimer.test.ts
  PASS (t) test/content-policy-refused-topics.test.ts
  PASS (t) test/content-policy.test.ts
  PASS (t) test/generation-one-attempt.test.ts
  PASS (t) test/generation-rewrite.test.ts
  PASS (t) test/generation.test.ts
  PASS (t) test/instrumentation.test.ts
  PASS (t) test/languages-catalogue.test.ts
  PASS (t) test/languages.test.ts
  PASS (t) test/layout.test.ts
  PASS (t) test/library-download-local.test.ts
  PASS (t) test/order-form-app.test.ts
  PASS (t) test/orders-draft.test.ts
  PASS (t) test/orders-form-complete.test.ts
  PASS (t) test/orders-form.test.ts
  PASS (t) test/orders-local-make.test.ts
  PASS (t) test/orders-not-offered-yet.test.ts
  PASS (t) test/orders-order-words.test.ts
  PASS (t) test/orders-topic-refusal.test.ts
  PASS (t) test/render.test.ts
  PASS (t) test/rendered-words.test.ts
  PASS (t) test/server-helper.test.ts
  PASS (t) test/start-up-database-app.test.ts
  PASS (t) test/start-up-database.test.ts
  PASS (t) test/startup-refusal.test.ts
  PASS (t) test/tsx-modules.test.ts
  PASS (t) test/worker-concurrency.test.ts
  PASS (t) test/worker-entry.test.ts
  PASS (t) test/worker-render.test.ts
  REVIEW full (effort xhigh): a module that holds money or deletion, always reviewed in full: src/modules/orders/order-words.ts
  OK pre-review p6-f05-12-app-on-book-schema-2.m1-extras-count-check.m1-counts-reason-words: all checks passed
  ```
<!-- pre-review.sh: end -->

## Review

- Reviewer agent: `reviewer-code`
- Round 1:

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Low | test/orders-order-words.test.ts:18 | The AC1 test only checks that the English counts words name the questions (`/quiz\|question/`). Nothing checks what the Hindi words say. As a mutant, I set the Hindi counts words to the page-count words (`'पन्नों की गिनती'`). It survived the card's tests and `test/languages*.test.ts`. | Suppose a later edit gives the Hindi entry another check's words. A Hindi user whose order fails on `counts` is then told "पन्नों की गिनती" (the page count) and every test stays green. Today's Hindi is correct, so no user sees this now. |
| 2 | Low | test/orders-order-words.test.ts:22-24 | The AC2 test checks each check line against `t('order.check.<x>')` read at run time. It does not pin the earlier words, so it cannot show the other keys "still read as before". As a mutant, I rewrote `order.check.page-count` in English. It survived. | Today nothing fails. The diff adds exactly one line to each catalogue file, so the other words are unchanged. A future change to another check's words would still pass AC2's test. |
| 3 | Low | src/modules/languages/catalogue/f02/en.ts:121, hi.ts:123 | The new words use the book's section names: "quiz" / "questions and answers", and in Hindi प्रश्नोत्तरी / प्रश्न-उत्तर. The order form in the same f02 catalogue (`extra.mcq`, `extra.qna`, en.ts:44-45, hi.ts:46-47) calls these extras "Multiple-choice questions" / "Open questions with model answers (QnA)", and in Hindi बहुविकल्पीय प्रश्न / खुले प्रश्न. The English can also be read as "(the number of quiz questions) or (questions and answers)". | A Hindi reader may also find "प्रश्नोत्तरी या प्रश्न-उत्तर" close to repeating itself, since प्रश्नोत्तरी literally means question-answer. The user picked "बहुविकल्पीय प्रश्न" on the form, and the failure message uses different names for the same thing. The meaning can still be worked out, and the card's AC1 asks for these English words. |

Notes:
- pre-review full/xhigh, all checks OK; 32/32 test files; tsc clean; CI 52888687571 success; tests first at f457b50.
- Mutants 8 of 10 killed; survivors are findings 1 and 2.
- Everything that lists the checks agrees; only en and hi catalogues; hi typed against en.
- Money and refunds unaffected: CHECKS is private; its only reader is failureWords, called only by order-screen.tsx.
````

- Round 1 Lows folded test-first (coordinator exception to rule 6, 2026-12-31): L1 the Hindi counts words and L2 the other checks' en and hi words pinned as literals in `test/orders-order-words.test.ts`; both surviving mutants now fail. L3 wording changed to the order form's names (en `the number of multiple-choice or open questions`, hi `बहुविकल्पीय या खुले प्रश्नों की गिनती`), owner-delegated 2026-12-31: recommended option; AC1's English expectation updated to match.

- Closure: Passed (round 1 `VERDICT: PASS`, three Lows folded test-first, coordinator exception to rule 6, 2026-12-31; L3 owner-delegated 2026-12-31: recommended option). Merged by `merge-card.sh` (`FACTORY_MERGE_INSTALL='npm ci --offline'`) as `1bdfbe1` on the app's master, branch head `7f02802`. coordinator 2026-12-31: narrow merge suite; full suite green on GitHub run https://github.com/kindimelokids/ebook-app/actions/runs/52896193199 (merge commit; branch head: https://github.com/kindimelokids/ebook-app/actions/runs/52893387660).

## Handoff log

- 2026-12-31 s-Prashants-MacBook-Pro-f3ccb5d7: filed at the close of `p6-f05-12-app-on-book-schema-2.m1-extras-count-check` (round 1, finding 1, Medium), on the
  coordinator's brief. The `order.check.*` words are in f02's catalogue only; f03 holds none of them.
- 2026-12-31 s-Prashants-MacBook-Pro-f3ccb5d7: claimed.
- 2026-12-31 s-Prashants-MacBook-Pro-f3ccb5d7: pre-review at `a362d8b`: OK, all checks passed; the card's tests 32 pass, 0 fail; review tier full (effort xhigh).
- 2026-12-31 s-Prashants-MacBook-Pro-f3ccb5d7: released to review/ (round 1). 
- 2026-12-31 s-Prashants-MacBook-Pro-f3ccb5d7: released to done/. round 1 PASS; Lows folded
