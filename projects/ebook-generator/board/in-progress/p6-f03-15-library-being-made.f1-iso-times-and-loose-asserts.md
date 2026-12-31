---
id: p6-f03-15-library-being-made.f1-iso-times-and-loose-asserts
title: "Fix surviving finding: listFor's times as ISO 8601 UTC strings, and two loose assertions"
phase: 6
agent: implementer
reviewer: reviewer-code
milestone: B
status: in-progress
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

- [ ] AC1 — Given `orders.listFor(userId)`, then `acceptedAt` and `endedAt` are ISO 8601 UTC strings (`endedAt` null while the order
      runs), every field typed as the f08 plan's §Library interface row 6 says; the test accepts any ISO 8601 UTC string or null for
      `endedAt` and asserts the format, so `p6-f08-05` can fill an ended order's `endedAt` with the test unchanged: mutants A and A2
      pass, and an epoch-ms number now fails.
- [ ] AC2 — The **class** is addressed: every other time this card's code answers in a §Library interface shape (row 7's
      `library.list` `madeAt`) is checked against "ISO 8601 UTC strings", and what was found is stated.
- [ ] AC3 — Given a visitor at `/library`, then the AC2 test parses the redirect's `Location` and asserts
      `searchParams.get('returnTo') === '/library'`, so the encoded and the literal form both pass (Medium 2).
- [ ] AC4 — The screen tests find a card by its `data-book` container, not by its closing tags, so a card whose controls are a
      button or a link, in any order, still matches (Medium 3).
- [ ] AC5 — A regression check fails without each fix (the number mutant for AC1).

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

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist (two kinds: name both) on <date>, <n> items fixed.

| AC | Evidence (file:line or command) | Met? |
|---|---|---|
| AC1 | <file:line, or the command and its result> | <yes/no> |

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `xhigh` (pre-review's full tier: `library` holds deletion).
- Round 1: pending — **not** a reviewer who graded either round of `p6-f03-15-library-being-made`
- Round 2: pending — fresh

## Handoff log

- 2026-12-31 s-Prashants-MacBook-Pro-f3ccb5d7: created by split.sh from p6-f03-15-library-being-made round 2 (depth 1).
- 2026-12-31 s-Prashants-MacBook-Pro-f3ccb5d7: claimed.
