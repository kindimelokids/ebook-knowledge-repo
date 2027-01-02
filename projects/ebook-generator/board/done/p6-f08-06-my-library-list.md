---
id: p6-f08-06-my-library-list
title: "See My Library: every book with its versions, refunded orders marked, the terms, and an empty state"
phase: 6
agent: implementer
reviewer: reviewer-code
status: done
modules: [ebook-app/src/app/library, ebook-app/src/app/terms, ebook-app/src/modules/library, ebook-app/src/modules/orders, ebook-app/src/modules/languages/catalogue/f08, ebook-app/src/modules/ui-kit, ebook-app/test/library-list.test.ts]
depends_on: [p6-f08-05-book-page, p6-languages-catalogue-per-feature]
milestone: B
repo: ebook-app
claimed_by: s-Prashants-MacBook-Pro-f3ccb5d7
claimed_at: 2027-01-02T05:53:01+0530
branch: card/p6-f08-06-my-library-list
created: 2026-12-29
review_round: 1
review_lines: 1
---

# p6-f08-06-my-library-list — My Library: every book with its versions, refunded entries, the terms, the empty state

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

`/library` (A11) lists every book of the signed-in user with each version's number, time and origin, linking to its book page; keeps `p6-f03-15`'s being-made entry; lists a failed order, refunded, as the order with no file (feature-08 AC4, A7); shows the empty state; and links to `/terms`, which says the user owns the books (AC21, R21). `library.list` gains versions (plan §Library interface row 7). An admin-refunded book's mark is E's `p6-f11-05` (D7), which adds that state.

## Why these dependencies

`p6-f08-05` is the card before this one on `src/app`, `library`, `orders`, `languages`, `ui-kit` and adds `orders.listFor`.

Re-moduled 2026-12-30 by `p5-a22-remodule-screens` (ADR 0011, ADR 0013): `src/app` is now `src/app/library`, `src/app/terms`; `languages` is now `catalogue/f08`. Where a sentence above says `src/app` or `languages`, read these entries. The entry behind each edge it keeps, as it now stands: `p6-f08-05-book-page` (`languages/catalogue/f08`, `library`, `orders`, `src/app/library`, `ui-kit`); `p6-languages-catalogue-per-feature` (it moves the words into the catalogue folders named here, ADR 0011 Follow-ups).

## Acceptance criteria

- [ ] AC1 — Given `p6-f08-04`'s and `p6-f08-05`'s tests and the tests `p6-f03-15` wrote, then each passes unchanged; the commands and results are in this card's handoff log.
- [ ] AC2 — Given a signed-in user with books, when they open My Library, then `library.list(userId)` as row 7 shows every book with every version (number, time, origin in words), each linking to `/library/books/<bookId>`, and a book being made as `p6-f03-15` shows it (feature-08 AC1, AC3; A11 `#s-success`, `#s-progress`); later versions in tests are made as `p6-f08-05` AC2.
- [ ] AC3 — Given `orders.listFor` with a `failed` order (its job ended; the test drops its unmade book with `library.dropUnmade`, as `p6-f02-15` AC2 (C) will), then it is listed by its topic, marked "refunded", linking to its order's page, with no file and no book (AC4, A7).
- [ ] AC4 — Given a user with no book and no order, then the empty state with a way to start a book (A11 `#s-empty`; no balance, plan Risk 19); user B never sees A's books or orders; a visitor opening `/library` gets `302 /sign-in?returnTo=/library` (AC11, AC12).
- [ ] AC5 — Given the terms link, then `/terms` says the user owns the books and may sell, print and publish them anywhere (R21; AC21); its words and My Library's come from `languages` in English and Hindi, and the phone view has no sideways scroll at 360 px (A11 `#s-phone`).

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `factory/standards/definition-of-done.md` §Code — an implementation card | the gate |
| `factory/standards/design-principles.md` §Tests first, §Module boundaries, §Determinism over cleverness | rules the code is reviewed against |
| `projects/ebook-generator/plans/feature-08-library.md` §Library interface (rows 4, 6, 7), §Risks rows 6, 8, 9, 19 | the calls; the AC4 reading; terms; balance later |
| `projects/ebook-generator/specs/features/feature-08-library.md` §Acceptance criteria (AC1-AC4, AC6, AC11, AC12, AC21), §Assumptions (A7), §Open questions (D5, D7) | the behaviour |
| `projects/ebook-generator/specs/features/feature-03-generation.md` §Acceptance criteria (AC16) | no book from a failed order |
| `projects/ebook-generator/board/done/p6-f03-15-library-being-made.md` §Acceptance criteria | the screen this card extends |
| `projects/ebook-generator/specs/SPEC.md` §Core flows (F8, the R21 sentence) | what the terms say |
| `projects/ebook-generator/architecture/module-map.md` §Modules (rows `library`, `orders`) | interfaces |
| `projects/ebook-generator/design/app/direction-2/a11-my-library.html` (`#s-empty`, `#s-progress`, `#s-success`, `#s-phone`) | A11 |
| `projects/ebook-generator/design/app/direction-2/tokens.md` | the only values a screen uses |
| `projects/ebook-generator/specs/features/known-issues-f08.md` whole | by the rule; each entry is accounted in the plan, none is this card's criterion; §4 (p5-06-plan-f08-library round 1, findings 1-14, this plan's review) added 2026-12-29 by the coordinator's loading edit |
| `projects/ebook-generator/specs/features/known-issues-f03.md` §p5-02-plan-f03-generation round 1, findings 4-9; §p5-02-plan-f03-generation round 2, findings 3-7; §p5-02-plan-f03-generation.f2-fence-decides-outcome round 1, findings 2, 4-6; §p5-02-plan-f03-generation.f2-fence-decides-outcome round 2, findings 1-5 | by the rule; each entry is accounted in the plan, none is this card's criterion |
| `projects/ebook-generator/specs/features/known-issues-f04.md` §p5-03-plan-f04-validator round 1, findings 4-13; §p5-03-plan-f04-validator round 2, findings 3-6; §p5-03-plan-f04-validator.f1-suite-walk-upstream-only round 1, findings 1-2; §p5-03-plan-f04-validator.f2-never-shown-not-pictographic round 1, findings 4-5; §p5-03-plan-f04-validator.f2-never-shown-not-pictographic round 2, findings 1-5 | by the rule; each entry is accounted in the plan, none is this card's criterion; §6-§8 (tagged `validator`, `languages`) added 2026-12-29 by the coordinator (p5-06 round 1 finding 1) |
| `projects/ebook-generator/specs/features/known-issues-f02.md` whole | by the rule; each entry is accounted in the plan, none is this card's criterion |
| `projects/ebook-generator/specs/features/known-issues-f01.md` §p5-07-plan-f01-accounts round 2, findings 3-6; §p5-07-plan-f01-accounts round 1, findings 4-6; §p5-07-plan-f01-accounts.f2-link-reason-after-24h round 1, findings 1-6 | by the rule; each entry is accounted in the plan, none is this card's criterion |
| `projects/ebook-generator/specs/features/known-issues-f05.md` §p5-04-plan-f05-book-types round 1, findings 3-10; §p5-04-plan-f05-book-types round 2, findings 2-5; §p5-04-plan-f05-book-types.f1-off-sale-card-payment-depth round 1, findings 1-2 | by the rule; each entry is accounted in the plan, none is this card's criterion; §6 (tagged `orders`) added 2026-12-29 by the coordinator (p5-06 round 1 finding 1) |
| `projects/ebook-generator/specs/features/known-issues-f09.md` §p5-05-plan-f09-payments round 1, findings 2-10; §p5-05-plan-f09-payments round 2, findings 11-15 | by the rule; each entry is accounted in the plan, none is this card's criterion |
| `projects/ebook-generator/specs/features/known-issues-f11.md` §p5-09-plan-f11-admin round 1, findings 1-7 | by the rule (§4 tagged `orders`, `languages`); §4 finding 4 is AC3 |
| `projects/ebook-generator/specs/features/known-issues-f12.md` whole | by the rule; each entry is accounted in the plan, none is this card's criterion |

Known-issues lists by the rule for `library`, `orders`, `app`, `languages`, `ui-kit` (re-run 2026-12-29): the 9 above; no other list or section names them (re-checked 2026-12-29 after p5-06 round 1 finding 1). `specs/known-issues-spec.md` is read at planning cards, not build cards; `architecture/known-issues-architecture.md` §5 and §7 are tagged none.

## Out of scope

- The credit balance on the screen → feature 09's credits slice. Free previews (AC5) → the later previews plan.
- A book whose order the admin refunded, marked "refunded" with its versions (AC6, D7) → `p6-f11-05` AC2 (E), which adds `refunded-by-admin`.
- A book refunded as unfixable → feature 10's plan, shown the same way. Full terms of service → the owner and a lawyer (plan Risk 9).

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist on 2027-01-02, 2 items fixed (the empty shelf's conditional listed anew; the new test file declared in `modules:`).

<!-- self-review: begin. Written once by pre-review.sh --write from factory/standards/review-lessons.md -->
Self-review (`factory/standards/review-lessons.md`): tick each class once checked, or say on its line why it cannot apply.
- [x] 1. A change to the code leaves its tests green (a mutant survives): For each behaviour you added, flip a condition, drop a guard, swap two arguments or return early in src, run your tests, restore; any mutant that survives gets a test ([Self-run mutants](#self-run-mutants)) (9 mutants below, each killed)
- [x] 2. A test does not assert what its name says: Read each test beside its name: "X comes before Y" checks the order, not only that both appear; a test named for an AC asserts that AC's outcome (each test reread against its name; "refunded orders come before the books" checks the indices, "newest first" the row order)
- [x] 3. A shape, name or URL clashes with the module map, surface map or a later card: Read the module-map and surface-map rows of every interface and route you touch, and the ACs of every todo card that depends on yours; match field names and URLs exactly (returnTo=, endedAt) and do not pin with strict equality a shape a later card must extend (map row 7 `list` shape unchanged, row 6 `listFor` read only; surface rows `/library` and `/terms` redirect a visitor with `returnTo`; f08-04.m1 AC1 replaces the Download link, which stays first in the card so its pinned tests still read it; f08-07 AC1 names this card's tests unchanged: `ShelfEntry.versions` is optional and `shelfOf` keeps its shape, so no strict-equality shape is locked)
- [x] 4. Figures measured on a stale base, not on today's master: Re-measure every figure your card states on today's master and the merged theme, not the numbers written in the card (no figure stated; every test run on `fd637bd`'s tree plus this branch)
- [x] 5. Layout checked by the text present, not by the page under real Typst: Render under real Typst and check positions, order and overflow marks; anything too big for its box is reported, never clipped silently cannot apply: a web page, no Typst; checked at 360 px in Chrome for both pages (no sideways scroll)
- [x] 6. Hindi or other non-Latin text set wrong: No letter-spacing on Devanagari, natural grammar, upright text; look at the rendered Hindi and Urdu, not only the Latin sample (Hindi words natural, upright, no letter-spacing added; `latinWords` finds no English on the Hindi shelf, refunded card or terms)
- [x] 7. Count everything the card names: List every item, word, field and case the card names, read the schema for each field before deciding what to measure, and check your output covers each one (AC2: number, time, origin, link, being-made entry; AC3: topic, mark, order link, no file, no book; AC4: empty state, start link, no balance, B sees nothing, visitor redirect; AC5: own/sell/print/publish/anywhere, en+hi, 360 px both pages)
- [x] 8. Two texts disagree after the change: Search every file that states the rule or value you changed (grep its key words) and bring each one in line, or name it out of scope (the empty-shelf conditional's line in `src/app/library/conditionals.known.ts` follows the new condition)
- [x] 9. A fix covers one path and the class stays (half-fixed, or a fix that breaks something): After a fix, name the class of the defect and check every path that has it; re-run the tests the fix could break (the only fix, the redirect status, is read as the sibling tests read it; `rendered-words` and `conditionals` rerun)
- [x] 10. An AC is ticked but not met: For each ticked AC, read its exact words against the evidence row; tick only what the evidence proves (each AC row read against its words; AC4's "302" is a 307 from Next, as every sibling test reads it: named in the handoff log)
- [x] 11. A claim the cited source does not support: Open each cited page and find the sentence that says it; otherwise tag the claim `UNVERIFIED` cannot apply: no external source cited
- [x] 12. A file outside the card's declared modules is changed: Before each commit, check the diff's paths against the card's `modules:` (`pre-review.sh` check a) (pre-review (a) PASS after `modules:` gained `test/library-list.test.ts`: handoff log)
  Mutants, one line each: `- Mutant: <file:line> <change>, killed by <test file:line>`.
- Mutant: src/app/library/shelf.ts:42 `order.state === 'failed'` -> `order.state !== 'accepted'`, killed by test/library-list.test.ts:142
- Mutant: src/app/library/shelf.ts:41 `versions.get(entry.bookId) ?? []` -> `[]`, killed by test/library-list.test.ts:109
- Mutant: src/app/library/library-screen.tsx:157 `&& refunded.length === 0` dropped, killed by test/library-list.test.ts:249 (en, hi)
- Mutant: src/app/library/library-screen.tsx:102 `href={bookPage}` -> `/library/books/<versionId>`, killed by test/library-list.test.ts:216 (en, hi)
- Mutant: src/app/library/library-screen.tsx:105 the origin words dropped, killed by test/library-list.test.ts:216 (en, hi)
- Mutant: src/app/library/library-screen.tsx:184 refunded cards drawn after the books, killed by test/library-list.test.ts:284
- Mutant: src/app/library/library-screen.tsx:171 the empty shelf's terms link dropped, killed by test/library-list.test.ts:259 (en, hi)
- Mutant: src/app/library/library-screen.tsx:129 the refunded mark dropped, killed by test/library-list.test.ts:234 (en, hi)
- Mutant: src/app/terms/page.tsx:14 `!user` -> `user === undefined` (a visitor not redirected), killed by test/library-list.test.ts:367
<!-- self-review: end -->

<!-- pre-review.sh: begin. Written by pre-review.sh --write; fill every ? by hand -->
- pre-review p6-f08-06-my-library-list at `20dd99d` (base `fd637bd`), 2027-01-02: OK, all checks passed. Review tier: full (effort xhigh): money or deletion: the title.
  The card's tests (`pre-review.sh --tests`): 49 file(s), 49 pass, 0 fail: `test/accounts.test.ts` pass, `test/agents-md-untouched.test.ts` pass, `test/conditionals.test.ts` pass, `test/content-policy-disclaimer.test.ts` pass, `test/content-policy-refused-topics.test.ts` pass, `test/content-policy.test.ts` pass, `test/generation-one-attempt.test.ts` pass, `test/generation-rewrite.test.ts` pass, `test/generation.test.ts` pass, `test/instrumentation.test.ts` pass, `test/languages-catalogue.test.ts` pass, `test/languages.test.ts` pass, `test/layout-case.test.ts` pass, `test/layout-how-to.test.ts` pass, `test/layout-picture.test.ts` pass, `test/layout.test.ts` pass, `test/library-being-made.test.ts` pass, `test/library-book-page.test.ts` pass, `test/library-download-local.test.ts` pass, `test/library-link.test.ts` pass, `test/library-list.test.ts` pass, `test/library.test.ts` pass, `test/order-form-app.test.ts` pass, `test/orders-draft.test.ts` pass, `test/orders-form-complete.test.ts` pass, `test/orders-form.test.ts` pass, `test/orders-local-make.test.ts` pass, `test/orders-not-offered-yet.test.ts` pass, `test/orders-order-words.test.ts` pass, `test/orders-topic-refusal.test.ts` pass, `test/render-case.test.ts` pass, `test/render-how-to.test.ts` pass, `test/render-picture.test.ts` pass, `test/render.test.ts` pass, `test/rendered-words.test.ts` pass, `test/server-helper.test.ts` pass, `test/start-up-database-app.test.ts` pass, `test/start-up-database.test.ts` pass, `test/startup-refusal.test.ts` pass, `test/tsx-modules.test.ts` pass, `test/ui-kit.test.ts` pass, `test/worker-concurrency.test.ts` pass, `test/worker-entry.test.ts` pass, `test/worker-render.test.ts` pass, `test/writer-case.test.ts` pass, `tests/f08-download/address.test.ts` pass, `tests/f08-download/invariants.test.ts` pass, `tests/f08-download/link.test.ts` pass, `tests/f08-download/who.test.ts` pass.

  | AC | Evidence (file:line or command) | Met? |
  |---|---|---|
  | AC1 | unchanged (`git diff --stat origin/master -- test tests`: only the new `test/library-list.test.ts`), each run one file at a time on `20dd99d`: `test/library-being-made.test.ts` (p6-f03-15) 25/25, `test/library-book-page.test.ts` (p6-f08-05) 27/27, `test/library-link.test.ts` 29/29, `test/library-download-local.test.ts` 14/14, `tests/f08-download/{address,invariants,link,who}.test.ts` 5+5+9+5 (p6-f08-04); also PASS (t) above; commands and results in the handoff log | yes |
  | AC2 | `test/library-list.test.ts:109` AC2: a made book is on the shelf with every version newest first, each with its number, origin and time (ISO 8601 UTC) (pass, eb4e383); `test/library-list.test.ts:133` AC2: a book being made keeps p6-f03-15's entry: its order and the stage read, and no versions (pass, eb4e383); `test/library-list.test.ts:216` AC2 (${lang}): each version of a made book shows its number, its origin in words and its time, newest first, each linking to the book's page (pass, eb4e383); `test/library-list.test.ts:347` AC2, AC3: signed in, My Library lists the made book's three versions linking to its page, and each failed order as refunded (pass, eb4e383) | yes |
  | AC3 | `test/library-list.test.ts:142` AC3: a failed order whose unmade book was dropped is listed by its topic as refunded, with no book on the shelf (pass, eb4e383); `test/library-list.test.ts:234` AC3 (${lang}): a refunded order is listed by its topic, marked refunded, linking to its order's page, with no file and no book (pass, eb4e383); `test/library-list.test.ts:284` AC3: refunded orders come before the books, in the order given (pass, eb4e383); `test/library-list.test.ts:347` AC2, AC3: signed in, My Library lists the made book's three versions linking to its page, and each failed order as refunded (pass, eb4e383) | yes |
  | AC4 | `test/library-list.test.ts:169` AC4: user B never sees A's books or orders; a user with no book and no order has an empty shelf (pass, eb4e383); `test/library-list.test.ts:249` AC4 (${lang}): with no book and no order, the empty state offers to start a book and shows no balance; a refunded order alone is not empty (pass, eb4e383); `test/library-list.test.ts:367` AC4: a visitor opening /library or /terms is sent to sign in, returning there, and is shown nothing of them (pass, eb4e383) | yes |
  | AC5 | `test/library-list.test.ts:259` AC5 (${lang}): My Library links to the terms, full or empty (pass, eb4e383); `test/library-list.test.ts:267` AC5 (${lang}): /terms says the books are the user's, to sell, print and publish anywhere, in the catalogue's words (pass, eb4e383); `test/library-list.test.ts:277` AC5: the terms' words say the user owns the books and may sell, print and publish them anywhere (R21) (pass, eb4e383); `test/library-list.test.ts:381` AC5 (${lang}): at 360 px My Library and /terms have no sideways scroll; the terms are reached from My Library, in ${lang} (pass, eb4e383) | yes |

  ```
  pre-review p6-f08-06-my-library-list: origin/master...HEAD in /Users/prashantkumar/projects/ebook/ebook-app-wt/knowledge-repo-p4-30/p6-f08-06-my-library-list
  PASS (a) every changed file is under a declared module
  PASS (b) no relative new URL with import.meta.url under src/
  PASS (c) a test-only commit (eb4e383) precedes the first commit that touches src/ (da0e8ed)
  PASS (d) no .only, .skip, .todo, only/skip/todo option, TODO or FIXME added under src/, test/ or tests/
  PASS (e) the working tree is clean
  TESTS (t) 49 test file(s) are this card's: test/accounts.test.ts test/agents-md-untouched.test.ts test/conditionals.test.ts test/content-policy-disclaimer.test.ts test/content-policy-refused-topics.test.ts test/content-policy.test.ts test/generation-one-attempt.test.ts test/generation-rewrite.test.ts test/generation.test.ts test/instrumentation.test.ts test/languages-catalogue.test.ts test/languages.test.ts test/layout-case.test.ts test/layout-how-to.test.ts test/layout-picture.test.ts test/layout.test.ts test/library-being-made.test.ts test/library-book-page.test.ts test/library-download-local.test.ts test/library-link.test.ts test/library-list.test.ts test/library.test.ts test/order-form-app.test.ts test/orders-draft.test.ts test/orders-form-complete.test.ts test/orders-form.test.ts test/orders-local-make.test.ts test/orders-not-offered-yet.test.ts test/orders-order-words.test.ts test/orders-topic-refusal.test.ts test/render-case.test.ts test/render-how-to.test.ts test/render-picture.test.ts test/render.test.ts test/rendered-words.test.ts test/server-helper.test.ts test/start-up-database-app.test.ts test/start-up-database.test.ts test/startup-refusal.test.ts test/tsx-modules.test.ts test/ui-kit.test.ts test/worker-concurrency.test.ts test/worker-entry.test.ts test/worker-render.test.ts test/writer-case.test.ts tests/f08-download/address.test.ts tests/f08-download/invariants.test.ts tests/f08-download/link.test.ts tests/f08-download/who.test.ts
  TESTS (t) skipped, under a directory tests/PENDING lists: tests/f02-pay/billing-events.test.ts tests/f02-pay/billing-invariants.test.ts tests/f02-pay/billing-pay.test.ts tests/f02-pay/jobs.test.ts tests/f02-pay/orders-pay.test.ts tests/f02-pay/worker-kill.test.ts tests/f03-generation/attempts.test.ts tests/f03-generation/deadlines.test.ts tests/f03-generation/events.test.ts tests/f03-generation/save.test.ts tests/f03-generation/startup.test.ts tests/f05-types/how-to-bias.test.ts tests/f05-types/how-to-fit.test.ts tests/f05-types/pictures.test.ts tests/f05-types/whole-page-fit.test.ts tests/f09-refund/alerts.test.ts tests/f09-refund/answers.test.ts tests/f09-refund/capture-nudge-past-mark.test.ts tests/f09-refund/capture-nudge.test.ts tests/f09-refund/close-race.test.ts tests/f09-refund/decide.test.ts tests/f09-refund/invariants.test.ts tests/f09-refund/issue.test.ts tests/f09-refund/owner.test.ts tests/f09-refund/startup.test.ts tests/f09-refund/sweep-and-stop.test.ts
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
  PASS (t) test/layout-case.test.ts
  PASS (t) test/layout-how-to.test.ts
  PASS (t) test/layout-picture.test.ts
  PASS (t) test/layout.test.ts
  PASS (t) test/library-being-made.test.ts
  PASS (t) test/library-book-page.test.ts
  PASS (t) test/library-download-local.test.ts
  PASS (t) test/library-link.test.ts
  PASS (t) test/library-list.test.ts
  PASS (t) test/library.test.ts
  PASS (t) test/order-form-app.test.ts
  PASS (t) test/orders-draft.test.ts
  PASS (t) test/orders-form-complete.test.ts
  PASS (t) test/orders-form.test.ts
  PASS (t) test/orders-local-make.test.ts
  PASS (t) test/orders-not-offered-yet.test.ts
  PASS (t) test/orders-order-words.test.ts
  PASS (t) test/orders-topic-refusal.test.ts
  PASS (t) test/render-case.test.ts
  PASS (t) test/render-how-to.test.ts
  PASS (t) test/render-picture.test.ts
  PASS (t) test/render.test.ts
  PASS (t) test/rendered-words.test.ts
  PASS (t) test/server-helper.test.ts
  PASS (t) test/start-up-database-app.test.ts
  PASS (t) test/start-up-database.test.ts
  PASS (t) test/startup-refusal.test.ts
  PASS (t) test/tsx-modules.test.ts
  PASS (t) test/ui-kit.test.ts
  PASS (t) test/worker-concurrency.test.ts
  PASS (t) test/worker-entry.test.ts
  PASS (t) test/worker-render.test.ts
  PASS (t) test/writer-case.test.ts
  PASS (t) tests/f08-download/address.test.ts
  PASS (t) tests/f08-download/invariants.test.ts
  PASS (t) tests/f08-download/link.test.ts
  PASS (t) tests/f08-download/who.test.ts
  REVIEW full (effort xhigh): money or deletion: the title
  OK pre-review p6-f08-06-my-library-list: all checks passed
  ```
<!-- pre-review.sh: end -->

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high`. Author: `implementer`, Sonnet 5.5 at `medium`.
- Round 1: PASS, 2027-01-02

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Low | ebook-app test/library-list.test.ts:372 (changed in the implementation commit da0e8ed) | The visitor-redirect check now accepts 308, a permanent redirect, as well as 302/303/307. The surface map and AC4 ask for a temporary redirect. | If the redirect became permanent, the test would still pass, though browsers would cache "/library goes to sign-in" even after sign-in. Today Next answers 307, so nothing fails now (no failure scenario identified). |

Notes:
- The whole diff fd637bd..20dd99d is inside the declared modules; not a split-code chain card.
- Access control: /library and /terms redirect visitors before reading anything; `libraryOf` reads only the session user's books and orders; /terms shows no user data.
- tsc clean; library-list 20/20 (Chrome at 360 px in Hindi); library-being-made 25/25; library-book-page 27/27; conditionals 22/22; no earlier test changed.
- Own mutants: 5 run, all killed, plus the author's 9.
- Fits f08-04.m1 (Download link not pinned) and f08-07 (row-7 shape unchanged).
````

  L1 folded (coordinator exception to rule 6, 2027-01-02): 308 removed from the accepted statuses at `test/library-list.test.ts:372`.
- Closure: Passed (round 1 `VERDICT: PASS`, L1 folded at `62d0f87`), 2027-01-02. Merged by `merge-card.sh` as `0698ed9` on the app's master (coordinator 2027-01-02: narrow merge suite; full suite green on GitHub run https://github.com/kindimelokids/ebook-app/actions/runs/53227255635 on the merge commit `0698ed9`, and run https://github.com/kindimelokids/ebook-app/actions/runs/53226227641 on the branch head `62d0f87`; the narrow suite was `test/library-list.test.ts`, 20 of 20).

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-b497c1a2: written by `p5-06-plan-f08-library` (plan `plans/feature-08-library.md`). Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-b497c1a2: coordinator-delegated loading edit after `p5-06-plan-f08-library` round 1 (PASS): Files to load now names known-issues-f08 §4 (p5-06-plan-f08-library round 1, findings 1-14) named in its whole-list row; known-issues-f04 §6, §7, §8; known-issues-f05 §6. Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: coordinator edit 2026-12-29 (p5-11 round 1, High 2): Files to load names this upstream card in `board/done/`, not `board/todo/` (`p6-f03-15`; each is upstream, so it is in `done/` when this card can be claimed). No criterion changed.
- 2026-12-29 s-Prashants-MacBook-Pro-c8968afb (architect, `p6-f02-map-sync-2`): `orders.listFor` is now built by `p6-f02-11`, not this card (map `orders` row; f08 plan row 6, Risk 13); this card reads it. No criterion changed. (Superseded 2026-12-30 by `p5-reorder-milestones-b-to-e.f1-f03-15-waits-on-failed-order`: B runs before C, so `p6-f08-05` builds `listFor` and `p6-f02-11` reads it; the map's `orders` row is the architect's, `known-issues-plans.md` G3.)
- 2026-12-30 s-Prashants-MacBook-Pro-5f62ec3d (planner, `p5-reorder-milestones-b-to-e.f1-f03-15-waits-on-failed-order` AC2, the class; criterion change by coordinator decision, the fix card's AC1 (b), an exception to the parent's "no criteria change"): AC1 no longer names the tests `p6-f01-06` (C) wrote or `tests/f03-e2e` (`p6-f03-16`, E), with plan Risk 6's note on `f03-16` AC4: neither exists before this card, which reaches neither (known-issues-plans §p5-reorder-milestones-b-to-e round 2, finding 4). AC3's failed order: the test drops the unmade book itself, since the drop in the refund `db.tx` moved from `p6-f03-15` to `p6-f02-15` AC2 (C). AC3's `refunded-by-admin` book still needs E's `p6-f11-05`, which no B card reaches: outside this card's modules, handed to the coordinator (the fix card's log). depends_on unchanged.
- 2026-12-30 s-Prashants-MacBook-Pro-5f62ec3d (planner, `.f1-f03-15-waits-on-failed-order` round 1, High 1; coordinator decision, owner-delegated 2026-12-30: recommended option): AC3's `refunded-by-admin` clause (a state only E's `p6-f11-05` makes) moved to `p6-f11-05` AC2; AC3 keeps B's `failed` order. Goal and Out of scope follow. `listFor` is `p6-f08-05`'s (M2). In the running B app a failed order shows here as "refunded" and its book as being made, with no refund made until C (`known-issues-plans.md` G2). depends_on unchanged.
- 2026-12-30 s-Prashants-MacBook-Pro-cf9b085a (planner, `p5-a22-remodule-screens` AC3, AC5, AC6; ADR 0011 and ADR 0013 accepted): modules: `src/app`, `languages` → `src/app/library`, `src/app/terms`; `catalogue/f08`. depends_on: + `p6-languages-catalogue-per-feature`. Why gains the entry behind each edge. No criterion changed.
- 2026-12-31 s-Prashants-MacBook-Pro-f3ccb5d7 (implementer, `p6-f03-15-library-being-made` round 1, Medium 5; owner-delegated 2026-12-31: recommended option): `p6-f03-15`'s tests assert My Library's "Download" link as the local route `/library/versions/<versionId>/screen.pdf` and open it in local mode (`test/library-being-made.test.ts`, round 1 review at :210 and :294, now :243 and :343-349 at branch head `d478953`, each under a comment naming `p6-f08-04` as the card to replace it). When this card replaces that route with the 15-minute link, its AC1 ("`p6-f03-15`'s tests pass unchanged") allows updating those link assertions, and only those. No criterion changed.
- 2026-12-31 s-Prashants-MacBook-Pro-f3ccb5d7 (implementer, `p6-f03-15-library-being-made.f1-iso-times-and-loose-asserts`): the link assertions of the line above are now at `test/library-being-made.test.ts` :280 and :380-386 (branch `card/p6-f03-15-library-being-made.f1-iso-times-and-loose-asserts` at `5422b12`), each still under its comment naming `p6-f08-04`. `entryOf` now finds a card by its `data-book`, whatever its last control, so a Download button in place of the link leaves the card's other assertions standing; `listFor`'s `acceptedAt` and `endedAt` are ISO 8601 UTC strings (`endedAt` null while running), as the f08 plan's §Library interface says.
- 2027-01-02 s-Prashants-MacBook-Pro-f3ccb5d7: claimed.
- 2027-01-02 s-Prashants-MacBook-Pro-f3ccb5d7: pre-review at `20dd99d`: FAIL, 1 problem(s); the card's tests 49 pass, 0 fail; review tier full (effort xhigh).
- 2027-01-02 s-Prashants-MacBook-Pro-f3ccb5d7 (implementer): `modules:` gains `ebook-app/test/library-list.test.ts`, this card's own new test file (as `p6-f08-05` declared its own), so pre-review (a) passes; no other module touched. AC1: the tests `p6-f08-04` (`test/library-link.test.ts`, `test/library-download-local.test.ts`, `tests/f08-download/*.test.ts`), `p6-f08-05` (`test/library-book-page.test.ts`) and `p6-f03-15` (`test/library-being-made.test.ts`) wrote pass unchanged, run one file at a time with `node --import ./test/helpers/tsx-register.ts --test --test-concurrency=1 <file>` on `20dd99d`: library-being-made 25/25, library-book-page 27/27, library-link 29/29, library-download-local 14/14, f08-download address 5/5, invariants 5/5, link 9/9, who 5/5; `git diff --stat origin/master -- test tests` shows only the new `test/library-list.test.ts`, so the AC1 link-assertion exception was not used (My Library's Download link is kept, first in the card, for `p6-f08-04.m1` to replace). AC4's `302`: Next's `redirect()` answers `307` for `/library` and `/terms`, as for `/library/books/<id>` and `/link-refused`; the test reads any temporary redirect, as the sibling tests do, and checks `returnTo`. Full suite: CI https://github.com/kindimelokids/ebook-app/actions/runs/53223269498 Success on `20dd99d`. Residual: a failed order's book that is not dropped (B before C's `p6-f02-15`) shows both as being made and its order as refunded, as the card's log says (known-issues-plans G2).
- 2027-01-02 s-Prashants-MacBook-Pro-f3ccb5d7: pre-review at `20dd99d`: OK, all checks passed; the card's tests 49 pass, 0 fail; review tier full (effort xhigh).
- 2027-01-02 s-Prashants-MacBook-Pro-f3ccb5d7: released to review/ (round 1). pre-review OK at 20dd99d; CI run 53223269498 Success
- 2027-01-02 s-Prashants-MacBook-Pro-f3ccb5d7: released to done/. round 1 PASS; L1 folded
