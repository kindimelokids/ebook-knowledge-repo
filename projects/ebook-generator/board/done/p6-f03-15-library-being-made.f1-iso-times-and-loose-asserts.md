---
id: p6-f03-15-library-being-made.f1-iso-times-and-loose-asserts
title: "Fix surviving finding: listFor's times as ISO 8601 UTC strings, and two loose assertions"
phase: 6
agent: implementer
reviewer: reviewer-code
milestone: B
status: done
modules: [ebook-app/src/app/library, ebook-app/src/modules/library, ebook-app/src/modules/orders, ebook-app/src/modules/languages/catalogue/f03, ebook-app/src/modules/ui-kit, ebook-app/test/library-being-made.test.ts, ebook-app/test/orders-draft.test.ts, ebook-app/test/orders-form.test.ts, ebook-app/test/order-form-app.test.ts, ebook-app/test/languages.test.ts, ebook-app/test/ui-kit.test.ts, ebook-app/test/helpers/explore.ts, ebook-app/test/helpers/rendered.ts, ebook-app/test/rendered-words.test.ts]
depends_on: []
repo: ebook-app
severity: High
parent: p6-f03-15-library-being-made
depth: 1
source: review of p6-f03-15-library-being-made round 2, 2026-12-31
created: 2026-12-31
claimed_by: s-Prashants-MacBook-Pro-f3ccb5d7
claimed_at: 2026-12-31T11:08:52+0530
branch: card/p6-f03-15-library-being-made.f1-iso-times-and-loose-asserts
review_round: 1
review_lines: 1
---

# p6-f03-15-library-being-made.f1-iso-times-and-loose-asserts — fix surviving finding: iso-times-and-loose-asserts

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

Paste the reviewer's row and its concrete failure from `p6-f03-15-library-being-made`'s round-2 verdict,
**unedited**. Rewriting it is how a finding becomes a different, easier problem.

> | # | Severity | File:line | Finding | Concrete failure |
> |---|----------|-----------|---------|------------------|
> | 1 | High | test/library-being-made.test.ts:180, :184-186, :202-203 (code: src/modules/orders/orders.ts:38 `OrderListing`, :328-329) | Round 1's High 1 is fixed for the missing key only. The test now pins row 6's times as epoch-ms numbers: `endedAt === null \|\| typeof endedAt === 'number'`, `acceptedAt: NOW`, and `OrderListing` literals with `acceptedAt: NOW`. The f08 plan's §Library interface, which row 6 belongs to, says "Times are ISO 8601 UTC strings. Build cards and their tests use exactly these shapes" (plan :48; f03 KI §4 f9 is marked "addressed" that way at :172). The f08-01 suite already reads `expiresAt` as an ISO string. The f11 plan says the same for `order`'s times. f08-05 loads §Library interface rows 1, 4, 6 and 7 and must build `listFor` "with row 6's shape" (its AC4). | Mutant A2: f08-05 fills an ended order's `endedAt` with an ISO string, as the plan says. The test fails at :180 with `endedAt is 2026-12-31T08:59:58.000Z`. Mutant A: `acceptedAt` as an ISO string fails the deepEqual at :184. Retyping `OrderListing` to strings also breaks `tsc` at :202-203, since test files are type-checked. f08-05 again cannot meet AC1 (this card's tests unchanged) and AC4 (row 6's shape) at once. Only a number passes: mutant B survives. |

Also fixed here, as a coordinator exception to rule 6 (2026-12-31): round 2's Medium 2 and Medium 3, verbatim:

> | # | Severity | File:line | Finding | Concrete failure |
> |---|----------|-----------|---------|------------------|
> | 2 | Medium | test/library-being-made.test.ts:362 | The parameter name is now right (`returnTo`), but the test pins the raw percent-encoding (`/returnTo=%2Flibrary$/`). f08-06 AC4 writes `302 /sign-in?returnTo=/library`. Round 1's own mutant m10, the literal unencoded form, still fails. | If f08-06 writes `redirect('/sign-in?returnTo=/library')` as its AC reads, or its own test asserts that literal Location, it collides with :362. This is not High: `%2Flibrary` decodes to the same value, follows the app's existing `next=` redirects, and gives f08-06 a way to pass both. |
> | 3 | Medium | test/library-being-made.test.ts:223 (`entryOf`), used at :228-246 | `entryOf` finds a card only if it ends in exactly `</a></div></div></div>`. The f08-04 and f08-06 handoff exception allows updating only the link assertions (:243, :343-349). | f08-06 might replace the made card's "Download" `<a>` with a button that POSTs `/api/library/download` (plan row 4) and put it last in the card. Then `entryOf(html, 'b-made')` returns `''`, and :238-241 and :244 fail (data-made, title, ready line, button text). Those assertions are outside the exception. f08-06 avoids this only by keeping an `<a>` last, for example its link to `/library/books/<id>`. |

## Reproduction

```sh
# in the parent's worktree (card/p6-f03-15-library-being-made at d478953): make listFor answer row 6's times as the f08 plan says
# (Library interface, :48: "Times are ISO 8601 UTC strings"), e.g. endedAt for an ended order, or acceptedAt, as toISOString(); then
node --import ./test/helpers/tsx-register.ts --test --test-concurrency=1 --test-name-pattern="orders.listFor" test/library-being-made.test.ts
```

Observed 2026-12-31 (round 2 reviewer, mutants A and A2): the test fails (`endedAt is 2026-12-31T08:59:58.000Z`; the deepEqual on
`acceptedAt`), and only an epoch-ms number passes (mutant B survives). Medium 2: `redirect('/sign-in?returnTo=/library')` fails the AC2
test's `/returnTo=%2Flibrary$/`. Medium 3: a made card whose last control is a `<button>` makes `entryOf` answer `''`.

## Acceptance criteria

- [x] AC1 — Given `orders.listFor(userId)`, then `acceptedAt` and `endedAt` are ISO 8601 UTC strings (`endedAt` null while the order
      runs), every field typed as the f08 plan's §Library interface row 6 says; the test accepts any ISO 8601 UTC string or null for
      `endedAt` and asserts the format, so `p6-f08-05` can fill an ended order's `endedAt` with the test unchanged: mutants A and A2
      pass, and an epoch-ms number now fails.
- [x] AC2 — The **class** is addressed: every other time this card's code answers in a §Library interface shape (row 7's
      `library.list` `madeAt`) is checked against "ISO 8601 UTC strings", and what was found is stated.
- [x] AC3 — Given a visitor at `/library`, then the AC2 test parses the redirect's `Location` and asserts
      `searchParams.get('returnTo') === '/library'`, so the encoded and the literal form both pass (Medium 2).
- [x] AC4 — The screen tests find a card by its `data-book` container, not by its closing tags, so a card whose controls are a
      button or a link, in any order, still matches (Medium 3).
- [x] AC5 — A regression check fails without each fix (the number mutant for AC1).

If the finding is disputed, AC1 becomes "determine whether the finding is real,
with evidence"; closing with "it was not, and here is why" is a valid outcome.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `projects/ebook-generator/plans/feature-08-library.md` §Library interface (rows 6, 7) | the shapes and "Times are ISO 8601 UTC strings" |
| `ebook-app/src/modules/orders/orders.ts` (`OrderListing`, `listFor`), `ebook-app/src/modules/library/library.ts` (`list`) | the defect |
| `ebook-app/test/library-being-made.test.ts` | the tests the findings name |
| `projects/ebook-generator/board/done/p6-f03-15-library-being-made.md` | the parent's round-2 verdict |

## Out of scope

- The parent card's other scope — it passed and is closed.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist (two kinds: a bug fix and a test change) on 2026-12-31, 1 item fixed
      (`madeAt` was first converted with `new Date(...)`, which `library.test.ts` "AC3: library reads no clock" refuses; the database
      converts it now, `5422b12`).

| AC | Evidence (file:line or command) | Met? |
|---|---|---|
| AC1 | `test/library-being-made.test.ts:181` "AC1: orders.listFor answers…" (:198-199 `acceptedAt` ISO UTC, `endedAt` null or ISO UTC; :200-207 `Date.parse(acceptedAt)` equals the accepted time), red at `a62aa78` (`acceptedAt is 1798707600000`), green at `10b121e`; `:176` the format check (a number, `+05:30`, a date alone refused). `src/modules/orders/orders.ts` `OrderListing` `acceptedAt: string; endedAt: string \| null`. Mutant A2 (an ended order's `endedAt` an ISO string): passes; mutant B (`endedAt` a number): fails; `acceptedAt` a number: fails | yes |
| AC2 | The class: row 7's `madeAt` was the stored text at its own offset (`2026-12-23T10:00:00+05:30`); now ISO UTC, converted by the database (`library.ts` `list`, `to_char(... at time zone 'UTC' ...)`), so `library` still reads no clock. `test/library-being-made.test.ts:81` (:103-106), red at `a62aa78` (`madeAt is 2026-12-23T10:00:00+05:30`), green at `5422b12`. No other time is answered in a §Library interface shape by this card's code (`shelfOf` and the screen read no time) | yes |
| AC3 | `test/library-being-made.test.ts:410` reads the redirect through `signInFor` (:414: `/sign-in`, `returnTo` decoded `/library`); `:401` the literal and encoded forms pass, `next=`, another path or name fail | yes |
| AC4 | `test/library-being-made.test.ts` `entryOf` slices from the card's `data-book` to the next card's; `:253` a card ending in a `<button>`, or a link then a button, is found whole, not mixed with the next | yes |
| AC5 | AC1's mutants (number `endedAt`, number `acceptedAt`) fail; AC2 red at `a62aa78`; `:401` and `:253` refuse the wrong forms | yes |

- [x] Merged, and with it the chain (`chain.sh --may-merge` exit 0, the tip `d478953` an ancestor of `00bd754`): ebook-app master `02f2bff` (merge-card.sh, `--suite` library-being-made 25/25, head run 290 https://github.com/kindimelokids/ebook-app/actions/runs/53181797436). Closure: coordinator 2027-01-02: narrow merge suite; full suite green on GitHub run https://github.com/kindimelokids/ebook-app/actions/runs/53183502255.

Full suite: CI run 282 on `5422b12` (this head), success: https://github.com/kindimelokids/ebook-app/actions/runs/52911991830 (tsc, `npm test`, build).
pre-review's FAILs, below, are none of this card's. They are noted, not fixed, by analogy with `factory/agents/implementer.md` Method
step 6 ("On a split-code chain fix card, a FAIL caused only by the parent's commits is noted in Pre-flight, not fixed"): that rule names
the parent's commits only, and these are a master merge's and the machine's load (round 1 Low 4; `p0f-70-pre-review-chain-master-merge`
makes pre-review leave out what a merge of origin/master brought):
- the 16 `(a)` files are exactly what the merge `71645df` of origin/master `d145163` brought (`git diff --name-only 71645df^1 71645df`);
  the base is the chain's tip `d478953`, so master's files read as this card's. This card's own commits touch only
  `test/library-being-made.test.ts` (`a62aa78`), `src/modules/orders/orders.ts` and `src/modules/library/library.ts` (`10b121e`, `5422b12`).
- the 8 `(t)` files failed while the shared machine's load stood at 90-400 (timeouts, "The shared test Postgres did not come up",
  "app did not start"); none touches `listFor` or `library.list`, and all pass in CI run 282 on the same head. Not rerun here: the load
  stayed above 30.

Mutants (round 1 Low 3), lines at `54dd40a`; the AC table above and the pre-review block give lines at `5422b12`, 9 lower from :110 on:
- Mutant: src/modules/orders/orders.ts `listFor` `endedAt: null` → an ISO string for an ended order (A2), survives as intended, by test/library-being-made.test.ts:190
- Mutant: src/modules/orders/orders.ts `listFor` `endedAt: null` → `Number(row.accepted_at) + 2000` for an ended order (B), killed by test/library-being-made.test.ts:190
- Mutant: src/modules/orders/orders.ts `listFor` `acceptedAt: new Date(...).toISOString()` → `Number(row.accepted_at)`, killed by test/library-being-made.test.ts:190
- Mutant: src/modules/library/library.ts:255 `to_char(... at time zone 'UTC' ...)` dropped, `String(v.created_at)` (the stored `+05:30` text), killed by test/library-being-made.test.ts:81
- Mutant: src/modules/library/library.ts:255 `HH24` → `HH`, killed by test/library-being-made.test.ts:110 (round 1 Medium 1, `54dd40a`)

<!-- pre-review.sh: begin. Written by pre-review.sh --write; fill every ? by hand -->
- pre-review p6-f03-15-library-being-made.f1-iso-times-and-loose-asserts at `5422b12` (base `d478953`), 2026-12-31: FAIL, 24 problem(s). Review tier: full (effort xhigh): a module that holds money or deletion, always reviewed in full: src/modules/library/library.ts.
  The card's tests (`pre-review.sh --tests`): 41 file(s), 33 pass, 8 fail: `test/accounts.test.ts` pass, `test/agents-md-untouched.test.ts` pass, `test/conditionals.test.ts` pass, `test/content-policy-disclaimer.test.ts` pass, `test/content-policy-refused-topics.test.ts` pass, `test/content-policy.test.ts` pass, `test/explore.test.ts` pass, `test/generation-one-attempt.test.ts` pass, `test/generation-rewrite.test.ts` pass, `test/generation.test.ts` pass, `test/instrumentation.test.ts` pass, `test/languages-catalogue.test.ts` pass, `test/languages.test.ts` pass, `test/layout-case.test.ts` pass, `test/layout-how-to.test.ts` pass, `test/layout.test.ts` pass, `test/library-being-made.test.ts` pass, `test/library-download-local.test.ts` pass, `test/library.test.ts` pass, `test/order-form-app.test.ts` pass, `test/orders-draft.test.ts` fail, `test/orders-form-complete.test.ts` fail, `test/orders-form.test.ts` pass, `test/orders-local-make.test.ts` fail, `test/orders-not-offered-yet.test.ts` pass, `test/orders-order-words.test.ts` pass, `test/orders-topic-refusal.test.ts` fail, `test/render-case.test.ts` pass, `test/render-how-to.test.ts` pass, `test/render.test.ts` fail, `test/rendered-words.test.ts` pass, `test/server-helper.test.ts` pass, `test/start-up-database-app.test.ts` fail, `test/start-up-database.test.ts` fail, `test/startup-refusal.test.ts` pass, `test/tsx-modules.test.ts` pass, `test/ui-kit.test.ts` pass, `test/worker-concurrency.test.ts` pass, `test/worker-entry.test.ts` fail, `test/worker-render.test.ts` pass, `test/writer-case.test.ts` pass.

  | AC | Evidence (file:line or command) | Met? |
  |---|---|---|
  | AC1 | `test/library-being-made.test.ts:176` p6-f03-15.f1 AC1, AC5: a time of the library interface is an ISO 8601 UTC string: a number, a local offset or a date alone is not (pass, a62aa78) | yes |
  | AC2 | `test/library-being-made.test.ts:81` (:103-106 `madeAt` ISO UTC), red at `a62aa78`, green at `5422b12` (pre-review named master's tests, merged in `71645df`) | yes |
  | AC3 | `test/library-being-made.test.ts:401` p6-f03-15.f1 AC3: the sign-in redirect is read decoded: the literal and the encoded returnTo both pass, another path or name does not (pass, a62aa78) | yes |
  | AC4 | `test/library-being-made.test.ts:253` p6-f03-15.f1 AC4: a card is found whole by its data-book, whatever its last control (pass, a62aa78) | yes |
  | AC5 | `test/library-being-made.test.ts:176` p6-f03-15.f1 AC1, AC5: a time of the library interface is an ISO 8601 UTC string: a number, a local offset or a date alone is not (pass, a62aa78) | yes |

  ```
  pre-review p6-f03-15-library-being-made.f1-iso-times-and-loose-asserts: origin/card/p6-f03-15-library-being-made...HEAD in /Users/prashantkumar/projects/ebook/ebook-app-wt/knowledge-repo-p4-30/p6-f03-15-library-being-made.f1-iso-times-and-loose-asserts
  FAIL (a) src/modules/languages/catalogue/f05/en.ts is not under any of the card's modules (modules: src/app/library src/modules/library src/modules/orders src/modules/languages/catalogue/f03 src/modules/ui-kit test/library-being-made.test.ts test/orders-draft.test.ts test/orders-form.test.ts test/order-form-app.test.ts test/languages.test.ts test/ui-kit.test.ts test/helpers/explore.ts test/helpers/rendered.ts test/rendered-words.test.ts)
  FAIL (a) src/modules/languages/catalogue/f05/hi.ts is not under any of the card's modules (modules: src/app/library src/modules/library src/modules/orders src/modules/languages/catalogue/f03 src/modules/ui-kit test/library-being-made.test.ts test/orders-draft.test.ts test/orders-form.test.ts test/order-form-app.test.ts test/languages.test.ts test/ui-kit.test.ts test/helpers/explore.ts test/helpers/rendered.ts test/rendered-words.test.ts)
  FAIL (a) src/modules/layout/front-matter.ts is not under any of the card's modules (modules: src/app/library src/modules/library src/modules/orders src/modules/languages/catalogue/f03 src/modules/ui-kit test/library-being-made.test.ts test/orders-draft.test.ts test/orders-form.test.ts test/order-form-app.test.ts test/languages.test.ts test/ui-kit.test.ts test/helpers/explore.ts test/helpers/rendered.ts test/rendered-words.test.ts)
  FAIL (a) src/modules/layout/index.ts is not under any of the card's modules (modules: src/app/library src/modules/library src/modules/orders src/modules/languages/catalogue/f03 src/modules/ui-kit test/library-being-made.test.ts test/orders-draft.test.ts test/orders-form.test.ts test/order-form-app.test.ts test/languages.test.ts test/ui-kit.test.ts test/helpers/explore.ts test/helpers/rendered.ts test/rendered-words.test.ts)
  FAIL (a) src/modules/layout/templates/extras.ts is not under any of the card's modules (modules: src/app/library src/modules/library src/modules/orders src/modules/languages/catalogue/f03 src/modules/ui-kit test/library-being-made.test.ts test/orders-draft.test.ts test/orders-form.test.ts test/order-form-app.test.ts test/languages.test.ts test/ui-kit.test.ts test/helpers/explore.ts test/helpers/rendered.ts test/rendered-words.test.ts)
  FAIL (a) src/modules/layout/templates/how-to.ts is not under any of the card's modules (modules: src/app/library src/modules/library src/modules/orders src/modules/languages/catalogue/f03 src/modules/ui-kit test/library-being-made.test.ts test/orders-draft.test.ts test/orders-form.test.ts test/order-form-app.test.ts test/languages.test.ts test/ui-kit.test.ts test/helpers/explore.ts test/helpers/rendered.ts test/rendered-words.test.ts)
  FAIL (a) src/modules/layout/themes/case.ts is not under any of the card's modules (modules: src/app/library src/modules/library src/modules/orders src/modules/languages/catalogue/f03 src/modules/ui-kit test/library-being-made.test.ts test/orders-draft.test.ts test/orders-form.test.ts test/order-form-app.test.ts test/languages.test.ts test/ui-kit.test.ts test/helpers/explore.ts test/helpers/rendered.ts test/rendered-words.test.ts)
  FAIL (a) src/modules/layout/themes/how-to.ts is not under any of the card's modules (modules: src/app/library src/modules/library src/modules/orders src/modules/languages/catalogue/f03 src/modules/ui-kit test/library-being-made.test.ts test/orders-draft.test.ts test/orders-form.test.ts test/order-form-app.test.ts test/languages.test.ts test/ui-kit.test.ts test/helpers/explore.ts test/helpers/rendered.ts test/rendered-words.test.ts)
  FAIL (a) src/modules/layout/types.ts is not under any of the card's modules (modules: src/app/library src/modules/library src/modules/orders src/modules/languages/catalogue/f03 src/modules/ui-kit test/library-being-made.test.ts test/orders-draft.test.ts test/orders-form.test.ts test/order-form-app.test.ts test/languages.test.ts test/ui-kit.test.ts test/helpers/explore.ts test/helpers/rendered.ts test/rendered-words.test.ts)
  FAIL (a) src/modules/render/adapters/typst/book.typ is not under any of the card's modules (modules: src/app/library src/modules/library src/modules/orders src/modules/languages/catalogue/f03 src/modules/ui-kit test/library-being-made.test.ts test/orders-draft.test.ts test/orders-form.test.ts test/order-form-app.test.ts test/languages.test.ts test/ui-kit.test.ts test/helpers/explore.ts test/helpers/rendered.ts test/rendered-words.test.ts)
  FAIL (a) src/modules/render/render.ts is not under any of the card's modules (modules: src/app/library src/modules/library src/modules/orders src/modules/languages/catalogue/f03 src/modules/ui-kit test/library-being-made.test.ts test/orders-draft.test.ts test/orders-form.test.ts test/order-form-app.test.ts test/languages.test.ts test/ui-kit.test.ts test/helpers/explore.ts test/helpers/rendered.ts test/rendered-words.test.ts)
  FAIL (a) test/helpers/how-to-book.ts is not under any of the card's modules (modules: src/app/library src/modules/library src/modules/orders src/modules/languages/catalogue/f03 src/modules/ui-kit test/library-being-made.test.ts test/orders-draft.test.ts test/orders-form.test.ts test/order-form-app.test.ts test/languages.test.ts test/ui-kit.test.ts test/helpers/explore.ts test/helpers/rendered.ts test/rendered-words.test.ts)
  FAIL (a) test/helpers/pdf-runs.ts is not under any of the card's modules (modules: src/app/library src/modules/library src/modules/orders src/modules/languages/catalogue/f03 src/modules/ui-kit test/library-being-made.test.ts test/orders-draft.test.ts test/orders-form.test.ts test/order-form-app.test.ts test/languages.test.ts test/ui-kit.test.ts test/helpers/explore.ts test/helpers/rendered.ts test/rendered-words.test.ts)
  FAIL (a) test/layout-case.test.ts is not under any of the card's modules (modules: src/app/library src/modules/library src/modules/orders src/modules/languages/catalogue/f03 src/modules/ui-kit test/library-being-made.test.ts test/orders-draft.test.ts test/orders-form.test.ts test/order-form-app.test.ts test/languages.test.ts test/ui-kit.test.ts test/helpers/explore.ts test/helpers/rendered.ts test/rendered-words.test.ts)
  FAIL (a) test/layout-how-to.test.ts is not under any of the card's modules (modules: src/app/library src/modules/library src/modules/orders src/modules/languages/catalogue/f03 src/modules/ui-kit test/library-being-made.test.ts test/orders-draft.test.ts test/orders-form.test.ts test/order-form-app.test.ts test/languages.test.ts test/ui-kit.test.ts test/helpers/explore.ts test/helpers/rendered.ts test/rendered-words.test.ts)
  FAIL (a) test/render-how-to.test.ts is not under any of the card's modules (modules: src/app/library src/modules/library src/modules/orders src/modules/languages/catalogue/f03 src/modules/ui-kit test/library-being-made.test.ts test/orders-draft.test.ts test/orders-form.test.ts test/order-form-app.test.ts test/languages.test.ts test/ui-kit.test.ts test/helpers/explore.ts test/helpers/rendered.ts test/rendered-words.test.ts)
  PASS (b) no relative new URL with import.meta.url under src/
  PASS (c) a test-only commit (1acb486) precedes the first commit that touches src/ (178c20e)
  PASS (d) no .only, .skip, .todo, only/skip/todo option, TODO or FIXME added under src/, test/ or tests/
  PASS (e) the working tree is clean
  TESTS (t) 41 test file(s) are this card's: test/accounts.test.ts test/agents-md-untouched.test.ts test/conditionals.test.ts test/content-policy-disclaimer.test.ts test/content-policy-refused-topics.test.ts test/content-policy.test.ts test/explore.test.ts test/generation-one-attempt.test.ts test/generation-rewrite.test.ts test/generation.test.ts test/instrumentation.test.ts test/languages-catalogue.test.ts test/languages.test.ts test/layout-case.test.ts test/layout-how-to.test.ts test/layout.test.ts test/library-being-made.test.ts test/library-download-local.test.ts test/library.test.ts test/order-form-app.test.ts test/orders-draft.test.ts test/orders-form-complete.test.ts test/orders-form.test.ts test/orders-local-make.test.ts test/orders-not-offered-yet.test.ts test/orders-order-words.test.ts test/orders-topic-refusal.test.ts test/render-case.test.ts test/render-how-to.test.ts test/render.test.ts test/rendered-words.test.ts test/server-helper.test.ts test/start-up-database-app.test.ts test/start-up-database.test.ts test/startup-refusal.test.ts test/tsx-modules.test.ts test/ui-kit.test.ts test/worker-concurrency.test.ts test/worker-entry.test.ts test/worker-render.test.ts test/writer-case.test.ts
  TESTS (t) skipped, under a directory tests/PENDING lists: tests/f02-pay/billing-events.test.ts tests/f02-pay/billing-invariants.test.ts tests/f02-pay/billing-pay.test.ts tests/f02-pay/jobs.test.ts tests/f02-pay/orders-pay.test.ts tests/f02-pay/worker-kill.test.ts tests/f03-generation/attempts.test.ts tests/f03-generation/deadlines.test.ts tests/f03-generation/events.test.ts tests/f03-generation/save.test.ts tests/f03-generation/startup.test.ts tests/f08-download/address.test.ts tests/f08-download/invariants.test.ts tests/f08-download/link.test.ts tests/f08-download/who.test.ts tests/f09-refund/alerts.test.ts tests/f09-refund/answers.test.ts tests/f09-refund/capture-nudge-past-mark.test.ts tests/f09-refund/capture-nudge.test.ts tests/f09-refund/close-race.test.ts tests/f09-refund/decide.test.ts tests/f09-refund/invariants.test.ts tests/f09-refund/issue.test.ts tests/f09-refund/owner.test.ts tests/f09-refund/startup.test.ts tests/f09-refund/sweep-and-stop.test.ts
  PASS (t) test/accounts.test.ts
  PASS (t) test/agents-md-untouched.test.ts
  PASS (t) test/conditionals.test.ts
  PASS (t) test/content-policy-disclaimer.test.ts
  PASS (t) test/content-policy-refused-topics.test.ts
  PASS (t) test/content-policy.test.ts
  PASS (t) test/explore.test.ts
  PASS (t) test/generation-one-attempt.test.ts
  PASS (t) test/generation-rewrite.test.ts
  PASS (t) test/generation.test.ts
  PASS (t) test/instrumentation.test.ts
  PASS (t) test/languages-catalogue.test.ts
  PASS (t) test/languages.test.ts
  PASS (t) test/layout-case.test.ts
  PASS (t) test/layout-how-to.test.ts
  PASS (t) test/layout.test.ts
  PASS (t) test/library-being-made.test.ts
  PASS (t) test/library-download-local.test.ts
  PASS (t) test/library.test.ts
  PASS (t) test/order-form-app.test.ts
  FAIL (t) test/orders-draft.test.ts failed: run it alone with: node --import ./test/helpers/tsx-register.ts --test --test-concurrency=1 test/orders-draft.test.ts
  FAIL (t) test/orders-form-complete.test.ts failed: run it alone with: node --import ./test/helpers/tsx-register.ts --test --test-concurrency=1 test/orders-form-complete.test.ts
  PASS (t) test/orders-form.test.ts
  FAIL (t) test/orders-local-make.test.ts failed: run it alone with: node --import ./test/helpers/tsx-register.ts --test --test-concurrency=1 test/orders-local-make.test.ts
  PASS (t) test/orders-not-offered-yet.test.ts
  PASS (t) test/orders-order-words.test.ts
  FAIL (t) test/orders-topic-refusal.test.ts failed: run it alone with: node --import ./test/helpers/tsx-register.ts --test --test-concurrency=1 test/orders-topic-refusal.test.ts
  PASS (t) test/render-case.test.ts
  PASS (t) test/render-how-to.test.ts
  FAIL (t) test/render.test.ts failed: run it alone with: node --import ./test/helpers/tsx-register.ts --test --test-concurrency=1 test/render.test.ts
  PASS (t) test/rendered-words.test.ts
  PASS (t) test/server-helper.test.ts
  FAIL (t) test/start-up-database-app.test.ts failed: run it alone with: node --import ./test/helpers/tsx-register.ts --test --test-concurrency=1 test/start-up-database-app.test.ts
  FAIL (t) test/start-up-database.test.ts failed: run it alone with: node --import ./test/helpers/tsx-register.ts --test --test-concurrency=1 test/start-up-database.test.ts
  PASS (t) test/startup-refusal.test.ts
  PASS (t) test/tsx-modules.test.ts
  PASS (t) test/ui-kit.test.ts
  PASS (t) test/worker-concurrency.test.ts
  FAIL (t) test/worker-entry.test.ts failed: run it alone with: node --import ./test/helpers/tsx-register.ts --test --test-concurrency=1 test/worker-entry.test.ts
  PASS (t) test/worker-render.test.ts
  PASS (t) test/writer-case.test.ts
  REVIEW full (effort xhigh): a module that holds money or deletion, always reviewed in full: src/modules/library/library.ts
  FAIL pre-review p6-f03-15-library-being-made.f1-iso-times-and-loose-asserts: 24 problem(s)
  ```
<!-- pre-review.sh: end -->

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `xhigh` (pre-review's full tier: `library` holds deletion).
- Round 1: PASS (1 Medium, 3 Lows), 2027-01-02, reviewer-code at xhigh — not a reviewer of either round of `p6-f03-15-library-being-made`:

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | src/modules/library/library.ts:255 (test: test/library-being-made.test.ts:103-106) | A mutant survives: changing `HH24` to `HH` (12-hour clock) in the `made_at` format. The only fixture time is `CREATED_AT` 10:00+05:30, which is 04:30 UTC, and a 12-hour clock prints that hour the same way. | If a later edit swaps `HH24` for `HH`, a version made at 14:30 UTC (20:00 IST) is listed as `…T02:30:00.000Z`, 12 hours off, and every test stays green. The current code is correct. Class 1. |
| 2 | Low | test/library-being-made.test.ts:34 (`ISO_UTC`) | The test allows at most 3 fraction digits and only `Z`, which is stricter than "ISO 8601 UTC". | If f08-05 writes an end time as `2026-12-31T09:00:05.123456Z` (for example from `to_char(…US…)`), the listFor test fails (mutant E6 is killed). f08-05's natural path, `toISOString()` on the bigint-ms times `orders` keeps, passes. So this is not a realistic failure. |
| 3 | Low | card §Pre-flight | There are no `- Mutant:` lines, so pre-review gives WARN (m). The mutants appear only as prose in the AC table. | The author's mutants cannot be checked line by line against the reviewer's. |
| 4 | Low | card §Pre-flight, the note on pre-review's FAILs | It cites split-code-cards.md §Starting a chain card for "a FAIL not from the card's own work is noted, not fixed". That section says nothing of the kind. | A reader who follows the citation finds no such rule. |

Notes:
- Full tier at xhigh; tests first (a62aa78 before 10b121e); tsc clean; CI 52911991830 success.
- chain.sh --check-base exits 0; chain.sh --may-merge exits 0, so this card merges the chain under rule 3.
- The High and M2/M3 are fixed; f08-04, f08-05 and f08-06 can each meet AC1 with their other ACs (mutants E1-E5, S1-S6).
- madeAt conversion matches toISOString() across four session zones and offset edges; library reads no clock (library.test.ts 44/44).
- Pre-review (a) confirmed: the 16 files are exactly the master merge 71645df; (t) all 8 files pass at load ≤30.
- Mutants: 24 run, 17 killed, 6 survived as intended, 1 real gap (finding 1).
- Outside scope: library.version(id) still answers createdAt as stored (+05:30).
````

  Folded as a coordinator exception to rule 6 (2027-01-02): Medium 1 (test only, `54dd40a`: a version made at 20:00+05:30 is listed
  at `2026-12-23T14:30:00.000Z`; the `HH` mutant now fails with `2026-12-23T02:30:00.000Z`), Low 3 (the `- Mutant:` lines in
  Pre-flight), Low 4 (the citation corrected). Low 2 is left as graded (not a realistic failure: f08-05's path, `toISOString()`, passes).
  The pre-review behaviour the Notes name goes to `p0f-70-pre-review-chain-master-merge`.
- Round 2: pending — fresh

## Handoff log

- 2026-12-31 s-Prashants-MacBook-Pro-f3ccb5d7: created by split.sh from p6-f03-15-library-being-made round 2 (depth 1).
- 2026-12-31 s-Prashants-MacBook-Pro-f3ccb5d7: claimed.
- 2026-12-31 s-Prashants-MacBook-Pro-f3ccb5d7: pre-review at `5422b12`: FAIL, 24 problem(s); the card's tests 33 pass, 8 fail; review tier full (effort xhigh).
- 2026-12-31 s-Prashants-MacBook-Pro-f3ccb5d7: released to review/ (round 1). round 2 split fix: listFor's times ISO 8601 UTC, madeAt too; returnTo read decoded; entryOf by data-book
- 2027-01-02 s-Prashants-MacBook-Pro-f3ccb5d7: round 1 PASS; M1 (`54dd40a`), L3, L4 folded; origin/master merged (`00bd754`, run 290 green); merged to master `02f2bff`. Closure: coordinator 2027-01-02: narrow merge suite; full suite green on GitHub run https://github.com/kindimelokids/ebook-app/actions/runs/53183502255.
- 2027-01-02 s-Prashants-MacBook-Pro-f3ccb5d7: released to done/. round 1 PASS; M1 L3 L4 folded; chain merged
