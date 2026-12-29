---
id: p6-f02-16-form-refuses-what-a-cannot-make
title: "Refuse at the order form a sensitive topic, and any book type but the course book, until their milestones"
phase: 6
agent: implementer
reviewer: reviewer-code
status: done
modules: [ebook-app/src/app, ebook-app/src/modules/orders, ebook-app/src/modules/languages, ebook-app/test/orders-not-offered-yet.test.ts, ebook-app/test/orders-topic-refusal.test.ts, ebook-app/test/orders-form-complete.test.ts, ebook-app/test/orders-draft.test.ts, ebook-app/test/orders-form.test.ts, ebook-app/test/order-form-app.test.ts, ebook-app/test/languages.test.ts, ebook-app/test/helpers/conditionals.ts, ebook-app/test/helpers/explore.ts, ebook-app/test/helpers/rendered.ts, ebook-app/test/rendered-words.test.ts]
depends_on: [p6-f02-08-form-complete-and-pages, p6-f03-04-compose-course-book]
milestone: A
repo: ebook-app
claimed_by: s-Prashants-MacBook-Pro-94498ec3
claimed_at: 2026-12-30T02:43:36+0530
branch: card/p6-f02-16-form-refuses-what-a-cannot-make
created: 2026-12-30
review_round: 1
review_lines: 1
---

# p6-f02-16-form-refuses-what-a-cannot-make — Not offered yet: sensitive topics and other book types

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

Milestone A makes English course books only, with no disclaimer page and no sensitive tick. So that A never starts a
book it cannot make right, the order form refuses, with a plain reason, a topic the existing topic check calls sensitive
(medical, legal, money) and any book type but the course book. It reuses `content-policy`'s check (the `kind` that
`checkTopic` already answers) and changes nothing in `content-policy`. Milestone C lifts the first refusal
(`p6-f02-10`), milestone B the second (`p6-f05-11`).

## Why these dependencies

`p6-f02-08-form-complete-and-pages` builds the form's go-on and the complete-form refusals this card adds two to (same
modules: `src/app`, `orders`, `languages`). `p6-f03-04-compose-course-book` is the card before this one on `languages`
(A's path puts it first, as the longer chain).

## Acceptance criteria

- [ ] AC1 — Given a complete course-book form whose topic `content-policy.checkTopic` answers `{refused: false, kind}`
  with `kind` `medical`, `legal` or `financial` (locally: `LOCAL_WORDS.medical` in the topic, `src/app/local-ai.ts`),
  when the user goes on, then the order is refused naming the topic field, with the reason that books on medical, legal
  and money topics are not offered yet; no tick or confirmation is asked and nothing starts (the tick is `p6-f02-10`'s).
  A form whose "sensitive" box is ticked (`form.sensitive`, `order-form.tsx:124`) is refused likewise, naming that box,
  with the reason that sensitive books come later; the box stays on the form, unchanged for C, and a test shows the
  refusal for a topic the check calls `none`.
- [ ] AC2 — Given a complete form whose type is how-to, case or picture book, when the user goes on, then it is refused
  naming the type field, with the reason that only the course book is offered yet; given a book language other than
  English (`hi`, though `languages` offers it), it is refused naming the language field, with the reason that other
  languages come later; a test shows `hi` refused and `en` going on; a complete English course-book form with a topic
  of no sensitive kind goes on as before.
- [ ] AC3 — Given any of these refusals, then `orders` decides it in the draft's answer, not only the page: a crafted request
  with a sensitive topic or another type is refused the same way, and the draft is kept as entered, so the user can
  change the topic or the type and go on (as `p6-f02-08` AC5 keeps a draft).
- [ ] AC4 — Given a topic on the refused-topics list, or one the check cannot answer (`unavailable`), then the answer
  is the one `p6-f02-05` built; tests in `ebook-app/test/orders-topic-refusal.test.ts` that expect a sensitive topic to
  go on are changed to expect AC1's refusal, each change named in the handoff log, and every other test there passes
  unchanged.
- [ ] AC5 — Given English or Hindi as the page's language and a 360 px window, then both reasons come from `languages`
  in both languages, and the phone view has no sideways scroll, as `p6-f02-01` AC5.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `factory/standards/definition-of-done.md` §Code — an implementation card | the gate |
| `factory/standards/design-principles.md` §Tests first, §Module boundaries | rules the code is reviewed against |
| `projects/ebook-generator/plans/milestones.md` §A My first book, locally | why the refusals exist, and who lifts them |
| `projects/ebook-generator/specs/features/feature-02-order.md` §Topic check | the check and its sensitive kinds |
| `projects/ebook-generator/architecture/module-map.md` §Modules (rows `orders`, `content-policy`, `app`), §Files no module owns | interfaces; test files |
| `projects/ebook-generator/board/done/p6-f02-08-form-complete-and-pages.md` §Acceptance criteria | the go-on and the refusals this card extends |
| `projects/ebook-generator/board/done/p6-f02-05-topic-refusal-on-form.md` §Acceptance criteria | the refusal it keeps (AC4) |
| `projects/ebook-generator/architecture/known-issues-architecture-part2.md` §11, §14 | `orders`' map row is behind (`parseForm`, the `draft` refusals); this card's two refusals join that map sync, not done here |
| `projects/ebook-generator/specs/features/known-issues-f02.md` whole | the feature's list; m3 (the check cannot run) is AC4; the rest is C's (`plans/milestones.md` §Decisions and accounting) |
| `projects/ebook-generator/specs/features/known-issues-f05.md` §p5-04-plan-f05-book-types round 2, findings 2-5 | finding 5: whether the topic check runs before a type not offered is refused; either order passes AC2 if both reasons show |

## Out of scope

- The sensitive tick or confirmation and disclaimer pages → `p6-f02-10`, `p6-f04-*` (C); `p6-f02-10` removes AC1's refusal.
- Other book types → feature 05's cards (B); `p6-f05-11` removes AC2's refusal.
- The price → `p6-f02-09` (C). The map's `orders` row → the next card that holds `architecture/module-map.md`.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist on 2026-12-30, 0 items fixed. At `d781312`: full `npm test`
  572/572 pass; `tsc --noEmit` exit 0; `next build` exit 0 (one at a time); `git status` clean; branch pushed.
- Branch `card/p6-f02-16-form-refuses-what-a-cannot-make`, base `origin/master` `894c19f`. Tests first: `fb54375` (tests only; 13
  failed, 22 passed on the run before the code), code `d781312`.
- `pre-review.sh` final output:
  ```
  PASS (a) every changed file is under a declared module
  PASS (b) no relative new URL with import.meta.url under src/
  PASS (c) a test-only commit precedes the first commit that touches src/
  PASS (d) no .only, .skip, .todo, only/skip/todo option, TODO or FIXME added under src/, test/ or tests/
  PASS (e) the working tree is clean
  OK pre-review p6-f02-16-form-refuses-what-a-cannot-make: all checks passed
  ```

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high`. Author: `implementer`, Sonnet 5.5 at `high`.
- Round 1: PASS, 2026-12-30 (a fresh `reviewer-code`, Opus 5.5 high). Medium 1 into `p6-f02-17-local-order-makes-the-book` AC2 (as the reviewer routed it); Low 2 seeded into `p6-f02-16-form-refuses-what-a-cannot-make.m1-gathered` (side) (coordinator decision, owner-delegated).

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | `src/modules/orders/orders.ts:122` (kept-outcome reuse, from `p6-f02-05`) with `src/app/local-ai.ts` `localAdapter` | A topic outcome computed by the local fake AI is kept and reused after the owner switches to the real AI. The fake answers `none` for every topic that lacks the Devanagari word `चिकित्सा`. Neither this card nor `p6-f02-17` AC2 refuses an outcome the fake produced; `p6-f02-17` AC2 only refuses while `makeAi` still gives the fake. | The owner runs `npm run dev` without `AI_LIVE`, enters "Managing type 2 diabetes with insulin" (an English course book) and goes on. The fake answers `{refused:false}` and that is kept. The owner then sets `AI_LIVE=on`, restarts and reopens `/new?order=<id>`. The kept outcome is reused with no new check, the order goes on, and `p6-f02-17` makes a medical book with no disclaimer. Route: add to `p6-f02-17` AC2 (still in `todo/`): refuse, or re-check, an outcome the fake computed. Otherwise this becomes a new card. |
| 2 | Low | `src/modules/languages/catalogue/hi.ts` `form.notYet.note` | "कुछ भी तय, बनाया या चार्ज नहीं किया गया है" uses तय ("decided" or "fixed") where the English says "priced". | A Hindi reader is told that nothing was decided, not that nothing was priced. Wording only. |

Notes: Trial merge already up to date (894c19f). npm test 572, 571 pass, 0 fail, 1 skip (book-schema copy). tsc 0; build 0. At the tests-only commit, 12 of 34 tests failed for the right reasons. Bypass checks: a crafted request, a reopened refused draft and no contentPolicy are all refused inside orders.draft. The decision order is required by AC4. The three changed tests are strengthened or justified. The helpers are needed (removing the press fails AC15). The Hindi strings have no Latin letters. Mutants: 13 of 13 killed (M1-M13).
````

## Handoff log

- 2026-12-30 s-Prashants-MacBook-Pro-a20c58c3 (planner, `p5-replan-milestones-a-f`): seeded for milestone A (owner
  decision 2026-12-30: English, course book only, sensitive topics refused until C). Not claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-a20c58c3 (`p5-replan-milestones-a-f` round 1, findings 2, 4, 6; coordinator decision, owner-delegated: recommended option): AC1 also refuses a ticked "sensitive" box (refused, not hidden, so the form is unchanged for C); `modules:` adds `orders-form-complete.test.ts` (map §Files no module owns (c)); no migration or `setup()`, so not `start-up-database.test.ts` (d). Files to load add `known-issues-f02.md` whole and f05 §5. In local mode the topic check is the fake unless the owner sets `AI_LIVE=on` (`plans/milestones.md` §A); `p6-f02-17` refuses to make a book on the fake.
- 2026-12-30 s-Prashants-MacBook-Pro-a20c58c3 (planner, `p5-replan-milestones-a-f.f2-english-only-in-a`; coordinator decision, owner-delegated: recommended option): AC2 also refuses any book language but English in A (round 2, finding 2: A renders English only; `p6-f03-05a`, D, renders Hindi). Who lifts it is asked of `p5-reorder-milestones-b-to-e` (a D card on `orders`).
- 2026-12-30 s-Prashants-MacBook-Pro-94498ec3: claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-94498ec3: released to review/ (round 1). Built: `orders.draft` answers `{refused:
  'not-offered-yet', problems: [{field: 'topic' | 'sensitive' | 'type' | 'language', reason: 'not-offered-yet'}], orderId}`, every
  field at once in form order, the draft kept as entered; a new `Problem` variant; the form shows each reason at its field (a
  `FieldError` under the box, `data-error=sensitive`) and in one notice `data-notice=not-offered-yet`; six `form.notYet.*` keys in
  `en` and `hi`. Order: incomplete first (no check), then the topic check, then a refused or `unavailable` outcome answers as
  `p6-f02-05` built (AC4), then not-offered-yet. Why after the check: AC4 needs `orders-topic-refusal.test.ts`'s Hindi-book refusal
  tests to pass unchanged, so a refused topic must beat the language refusal; f05 finding 5 thus stands for A (a how-to or Hindi
  form spends one check; free locally). Without `contentPolicy`, the box, type and language are still refused. Map: `draft`'s
  row ("the check is `draft`'s last step") is now behind, with the new refusal: for the map sync this card's Goal names.
  Tests changed to expect AC1's refusal (AC4): `orders-topic-refusal.test.ts` "AC3: a clear topic … and a sensitive one" (the
  sensitive half now expects `data-notice=not-offered-yet`, its id read from the address, the outcome still kept);
  `orders-draft.test.ts` "AC2: a sensitive topic answers …" (now `not-offered-yet`, kept outcome, no second check);
  `order-form-app.test.ts` "AC4 + AC5: a draft is found as entered …" (its box/case/Hindi draft is refused, so the id is read from
  the address and asking again is refused on the same order). Helpers: `conditionals.ts` KNOWN gains the notice and the box error;
  `explore.ts` adds one press with every box ticked and every radio and select at its last choice, so the drive reaches the box,
  type and language reasons in Hindi. For `p6-f02-09` (C) to know: the pending `tests/f02-quote/price-held.test.ts:44,79` draft a
  Hindi book and expect a price; while A's language refusal stands they will be refused `not-offered-yet` (whoever lifts it, asked
  of `p5-reorder-milestones-b-to-e`).
- 2026-12-30 s-Prashants-MacBook-Pro-94498ec3: released to review/ (round 1). round 1: AC1-AC5 built; 572/572, tsc, build, pre-review pass; branch pushed
- Closure: Passed (round 1 `VERDICT: PASS`), 2026-12-30. Merged by `merge-card.sh` as `c61c7b8` on the app's master (suite 572: 571 pass, 1 skip, 0 fail).
- 2026-12-30 s-Prashants-MacBook-Pro-94498ec3: closed. Medium 1 merged into `p6-f02-17-local-order-makes-the-book` AC2; Low 2 seeded as `p6-f02-16-form-refuses-what-a-cannot-make.m1-gathered` (side).
- 2026-12-30 s-Prashants-MacBook-Pro-94498ec3: released to done/. Passed: round 1 VERDICT: PASS
