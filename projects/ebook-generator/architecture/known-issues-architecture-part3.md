# Known issues — architecture (part 3)

> The continuation of [known-issues-architecture-part2.md](known-issues-architecture-part2.md), which reached 300 lines. Same rule:
> Medium and Low review findings and map rulings on architecture documents, kept here instead of as cards
> (`factory/standards/review-loop.md` §Follow-up cards). Read when the code for the named module is planned or built.

## INDEX
1. [p6-f02-07-per-book-payment.m2-gathered round 1, findings 2, 5-7](#p6-f02-07-per-book-payment.m2-gathered-round-1-findings-2-5-7) — `library`, `jobs`, `languages`, `orders`: a dropped book's stray rows outlive erasure (card `p6-f03-02-first-version-in-library.m2-stray-rows-of-dropped-books`); `jobs_steps` listed but not built; `digitsToAscii` missing from `orders` → `languages`; the `script` wording garbled
2. [p6-f09-01-refund-tests round 2, finding 2](#p6-f09-01-refund-tests-round-2-finding-2) — `billing`: the map row and the plan row lack `resolveRefund`'s settled answer and the seven owner-alert reason ids
3. [p6-f02-05a-order-draft-kept.m2a-server-entry-map-rule round 1, finding 2](#p6-f02-05a-order-draft-kept.m2a-server-entry-map-rule-round-1-finding-2) — `orders` (ADR 0010): ADR 0010's "not a second entry file" line beside map rule 1's `server.ts`; for the m2 code card and ADR 0010's next edit
4. [p4-book-schema-practice-fields round 1, findings 2-3](#p4-book-schema-practice-fields-round-1-findings-2-3) — `book-model`, `writer`, ADR 0014: the E14 prototype fails 3 of 8 tests on schema 2.0 with nothing in ADR 0014's files saying why; a "1.1" document may hold 2.0 shapes, and a 1.x book's new version may still hold a `write` name field
5. [p4-book-schema-practice-fields round 2, findings 1-2](#p4-book-schema-practice-fields-round-2-findings-1-2) — `writer`, `book-model`: the put-back of `numericals` needs a per-chapter condition (formula chapters only), or strict mode forces one into every chapter; the strip of `Worksheet.items` must keep `tasks` required in JSON mode
6. [p6-f02-01-order-form.m4-map-names-known-lists: ADR 0010 line 77 superseded in part](#p6-f02-01-order-form.m4-map-names-known-lists-adr-0010-line-77-superseded-in-part) — `app` (ADR 0010): `conditionals.ts` no longer holds `KNOWN`; each module and route folder owns its list
7. [p6-f02-01-order-form.m4-map-names-known-lists round 1, finding 1](#p6-f02-01-order-form.m4-map-names-known-lists-round-1-finding-1) — `app`: map line 71-72 (c) states the route-folder case only in a parenthesis

## p6-f02-07-per-book-payment.m2-gathered round 1, findings 2, 5-7

Source: review of `p6-f02-07-per-book-payment.m2-gathered` round 1 (2026-12-30, `reviewer-architecture`, PASS), `board/done/p6-f02-07-per-book-payment.m2-gathered.md`
§Review. Copied word for word. Findings 1 and 3 were folded on that card (a coordinator exception to rule 6). Finding 4 updates part 2 §10.
Finding 2 is also the card `p6-f03-02-first-version-in-library.m2-stray-rows-of-dropped-books` (milestone C), because the gap is in code.

Modules: `library`, `jobs`, `languages`, `orders`.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 2 | Medium | architecture/account-deletion.md:49; architecture/module-map-surface.md:66; ebook-app `card/p6-f03-02…` 537abb0 `library.ts:96-98, 119-120, 158-167` | Erasing by key prefix `<bookId>/` is sound as a matching rule: `bookId` is `randomUUID()`, so it has no `/` and no LIKE wildcards, and the trailing `/` stops one id matching the start of another. The set of ids it is applied to is incomplete, though. It runs only on `deleteBook`, and on `eraseUser` over the ids from `library.books` (account-deletion step 4, :130). `dropUnmade` deletes the book row and its seals but leaves its stray rows. `addVersion` can also write a stray after its `db.tx` finds no book row: it answers `sealed`, then `removeOrRecord` runs in `finally`. | A job ends and seals while a late attempt is still saving. The save is sealed, and the blob removal fails, so a `library_stray_files` row `<bookId>/<uuid>.pdf` is written. The failed order's `dropUnmade` then removes the book. At account erasure `library.books` no longer lists that id, so the row and the PDF holding the user's book both survive. The table has no user column, so nothing can find them afterwards. AC5's original failure therefore still holds for dropped books (F1 AC23/AC28-30). |
| 5 | Low | architecture/module-map.md:37 (`jobs` Owns); account-deletion.md:38 | The row now says `step` is "not built on `9156ba0`", yet Owns still lists `jobs_steps` as an existing table. No migration creates it: `jobs/migrations/001-keys-and-lost.sql` makes only `jobs_keys` and `jobs_lost`. | A migration author or a test reader looks for `jobs_steps` on master and does not find it. |
| 6 | Low | architecture/module-map.md:40 vs §Allowed calls `orders (7)` row | The `languages` row now names `digitsToAscii` as `p6-f02-08`'s, used by `orders` (`form-model.ts:1`, `order-form.tsx:4`). The Allowed-calls `orders` → `languages` list (`t`, `dir`, `LANGS`, `OFFERED`, `pickLang`) leaves it out, and nothing records the gap. The table was rightly left untouched. | A code reviewer who reads that list as closed flags a legitimate import. |
| 7 | Low | architecture/module-map.md:40 | The wording "`script` the ISO 15924 code, each language's the book schema's pair" is garbled. | A reader cannot tell what `p6-f02-17` added. |

## p6-f09-01-refund-tests round 2, finding 2

Source: review of `p6-f09-01-refund-tests` round 2 (2026-12-30, `reviewer-code`, PASS), `board/*/p6-f09-01-refund-tests.md` §Review.
The finding is copied word for word on that card; the coordinator folded it as a board-only exception to rule 6: the decision went to
HANDOFF §Decisions made since KICKOFF (2026-12-30), and the two rows below that still lack it are recorded here for the next map or
plan card. Module: `billing` (also `p5-09`'s admin screen, which reads these rows).

| # | Severity | File:line | Gap | Concrete failure |
|---|----------|-----------|-----|------------------|
| 2a | Medium | architecture/module-map.md:52 (`billing` row, `resolveRefund`) | The row gives `resolveRefund`'s arguments but not its answer. Settled in `ebook-app/tests/f09-refund/VERIFY.md` §Settled interfaces and HANDOFF §Decisions (2026-12-30): success `{state, ...}` (the row's new state, no `refused` key); refusal `{refused: 'not-found' \| 'state' \| 'in-flight'}`, nothing changed, never a throw for a business refusal. The owner-alert row lists `{reason, …}` but not the seven reason ids: `refund-failed`, `refund-refused`, `owner-fix`, `stopped`, `owed-24h`, `closing-24h`, `close-note-found`. | p5-09's planner, reading the map, treats any resolved answer as a completed close and tells the owner to pay outside after a refused close: the user is refunded twice (round 1 High 1 of the same card). |
| 2b | Medium | plans/feature-09-payments.md:58 (§Billing interface, `resolveRefund`) | Same gap in the plan row: no answer shape, no refusal reasons; the Owner alert row names no reason ids. | `p6-f09-05`, built from the plan, returns another shape and fails `tests/f09-refund` unchanged, or a screen reads the plan and misses the refusal. |

## p6-f02-05a-order-draft-kept.m2a-server-entry-map-rule round 1, finding 2

Source: review of `p6-f02-05a-order-draft-kept.m2a-server-entry-map-rule` round 1 (2026-12-31, `reviewer-architecture`, PASS),
`board/done/p6-f02-05a-order-draft-kept.m2a-server-entry-map-rule.md` §Review. Copied word for word. Findings 1, 3 and 4 were folded on
that card (a coordinator exception to rule 6, 2026-12-31, owner-delegated: recommended option). **For:** the m2 code card
`p6-f02-05a-order-draft-kept.m2-worker-orders-index` (its code reviewer reads this before calling `server.ts` a breach of ADR 0010) and
ADR 0010's next edit (ADR 0010 is still proposed; its Constraints line should name `server.ts`). Modules: `orders`; ADR 0010.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 2 | Medium | projects/ebook-generator/adr/0010-test-tooling.md:111; module-map.md:246, :285 | ADR 0010 says under its Constraints: "A module's screens stay in its `index.ts` (map rule 1); the hook, not a second entry file, makes them load." The new rule adds a second entry file. Read literally, the two do not conflict: the screens stay only in `index.ts`, and `server.ts` loads none of them. But neither the map nor the card's log mentions the ADR line. | A code reviewer of m2, or a later architect, reads ADR 0010:111 and calls `server.ts` a breach of the ADR. That costs a review round, or leads to a superseding ADR nobody needs. |

## p4-book-schema-practice-fields round 1, findings 2-3

Source: review of `p4-book-schema-practice-fields` round 1 (2026-12-31, `reviewer-architecture`, FAIL on High 1, fixed on that
card), `board/*/p4-book-schema-practice-fields.md` §Review. Copied word for word; line numbers as at `87838f6d`. Findings 4 and 5 were folded on that card (a
coordinator exception to rule 6, 2026-12-31). **For:** finding 2, ADR 0014's next review, acceptance or schema card (it re-runs
`prototypes/drawn-diagrams/writer-strip.test.mjs` against schema 2.0; `adr/known-issues-adr-part2.md` §ADR 0014 points here);
finding 3, the `book-model` planning card's upgrade (book-schema.md §Versioning rule 5) and the next book-schema version.
Modules: `book-model`, `writer`; ADR 0014.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 2 | Medium | projects/ebook-generator/architecture/book-schema.md:205-207 | The note that ADR 0014's E14 prototype now fails 3 of 8 tests is written only here. It is not in `prototypes/drawn-diagrams/README.md:105`, which still says "8 pass", nor in `writer-strip.test.mjs:2`, which still says "byte-identical to the app's" schema. It is not under `adr/known-issues-adr.md` §ADR 0014 either, and no ADR 0014 schema or acceptance card exists on the board to "re-base them". | I re-ran the prototype in a temp copy: 8/8 pass on the parent commit's schema, and 3 fail on 2.0, all on `workedExamples`. Whoever next grades or accepts ADR 0014 re-runs the prototype as reviewer-architecture requires. They see its evidence broken, with nothing in the ADR's own files that explains why. |
| 3 | Medium | projects/ebook-generator/architecture/book-schema.md:180-182 vs :194-199 (rule 5); book-schema-notes.md must-pass "chapter 1 has 7 MCQs and 4 QnA" and "a 1.1 book's version 2 with 2.0 tasks" | The reliance list says a consumer may rely on the fixed counts "within one major version". But 2.0 accepts a document labelled 1.1 that has 7 MCQs, or a 2.0 worksheet with `tasks`, and rule 5 tells writers to produce exactly that. The schema also still lets a new version of a 1.x book hold 1.x `items`, `write` included, which is the shape of the name and date fields AC37 forbids. | A `book-model` upgrade that picks the 1.x path from `schemaVersion`, as the reliance list invites, gets a 2.0-shaped version under a "1.1" label and handles it wrongly. A rewrite of a 1.x book can store a `write` name field, and the schema accepts it. |

## p4-book-schema-practice-fields round 2, findings 1-2

Source: review of `p4-book-schema-practice-fields` round 2 (2026-12-31, `reviewer-architecture`, PASS),
`board/done/p4-book-schema-practice-fields.md` §Review. Copied word for word; line numbers as at `85a1fafb`. **For:** the
`book-model` planning card (the strip, with the app's 2.0 copy) and the writer card that puts the 2.0 fields back
(book-schema.md §Versioning, "What reaches `writer`"). Modules: `writer`, `book-model`.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | projects/ebook-generator/architecture/book-schema.md:211-212 | The put-back plan limits worked examples to "formula sections and steps", but it puts back "the four arrays in `orderedExtras` when recorded" with no per-chapter condition. `numericals` needs one: F05P AC34 says "none if none does" teach a formula, and the schema's own `numericals` description and `ExamFormatsMatchOrder` say the same. `strictSchema` makes every property required, and `Extras.numericals` has `minItems: 1`. So a book-wide put-back forces at least one numerical into every chapter. | Take a curriculum book whose list records the numerical format, such as F05P AC33's CBSE example, and give it a chapter that teaches no formula ("life processes"). Strict mode forces `numericals` into that chapter. If the model returns `[]`, the writer's schema check refuses it. If it writes numericals, the validator fails it under AC34/AC41. Either way the chapter is regenerated, fails again, and the attempt fails. This is Medium, not High: AC34's must-hold for a chapter without numericals would show up in the writer card's own tests. |
| 2 | Low | projects/ebook-generator/architecture/book-schema.md:209-210 | The strip removes `Worksheet.items` but does not say what happens to `Worksheet`'s `oneOf`. The `Worksheet` def has `required: []`. If a planner drops the `oneOf` along with `items`, `tasks` becomes optional in JSON mode. | In JSON mode (the default), a worksheet holding only `title` and `instructions` passes the writer's schema. It is then refused by `WorksheetTasksFrom20` when the full document is validated, which costs a regeneration. Strict mode is not affected, because every property is required there. |

## p6-f02-01-order-form.m4-map-names-known-lists: ADR 0010 line 77 superseded in part

Source: `board/done/p6-f02-01-order-form.m2-gathered.md` AC5 (PASS, round 1, 2026-12-31) and its reviewer's out-of-scope note. Module: `app`.
ADR 0010 is accepted and is not edited; this entry is the superseding note for its Decision 7, line 77.

- **Superseded:** the words "`test/helpers/conditionals.ts` (lists the conditionals of every `.tsx` with the TypeScript compiler, compared with its `KNOWN` list)".
- **Now:** `test/helpers/conditionals.ts` still lists the conditionals of every `.tsx` with the TypeScript compiler, but holds no `KNOWN`. It compares them with the list each module owns, `src/modules/<m>/conditionals.known.ts`, and for `src/app` one `src/app/<route>/conditionals.known.ts` per route folder. A list at `src/app`'s root or below a module's top, and a conditional in a `src/app` root file, fail by name.
- **Effect on cards:** a screen card edits only its own module's or route folder's list, held through its `modules:` entry (map line 71, item c). `explore.ts` and `rendered.ts` remain shared screen files.

## p6-f02-01-order-form.m4-map-names-known-lists round 1, finding 1

Source: review of `p6-f02-01-order-form.m4-map-names-known-lists` round 1 (2026-12-31, `reviewer-architecture`, PASS), `board/done/p6-f02-01-order-form.m4-map-names-known-lists.md` §Review. Copied word for word. Module: `app`.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Low | projects/ebook-generator/architecture/module-map.md:71-72 | (c) is conditioned on the card holding `ebook-app/src/app`, but it says the list is held "through that module's own entry". The route-folder case is stated only in the parenthesis. | A planner of a `src/app/<route>` screen card could list only the folder and not the `conditionals.known.ts` path. Claim then fails to hold it apart from another card on that route. Not blocking, and the parenthesis answers it. |
