# Known issues — feature 02, order

> Folded by `p0f-55-lean-review` on 2026-12-28 from the 8 open `p2-03-feature-02-order.…` follow-up cards, under
> `factory/standards/review-loop.md` §Follow-up cards. One entry per card: its id, severity, source, title, Goal and
> acceptance criteria, copied word for word. "This card" in a criterion means the entry.

## INDEX
1. [How to use this list](#how-to-use-this-list) — read first, when you plan or build feature 02
2. [Medium](#medium) — 4 entries; each can change a criterion of `feature-02-order.md`
3. [Low](#low) — 4 entries; template order, an error path, a month boundary, a message

## How to use this list

- Read it when you plan (Phase 5) or build (Phase 6) feature 02, beside
  [feature-02-order.md](feature-02-order.md). Its Phase 5 planning card lists this file in `Files to load`.
- An entry that still applies becomes a criterion of a code card, citing its card id; one that no longer applies is
  dropped with a line why, on the planning card. No card is filed per entry.
- `p2-15`, which the criteria name, is done: an owner answer goes into [ANSWERS-F01-F06.md](../ANSWERS-F01-F06.md),
  as `p2-15`'s did. The cards themselves are in `board/done/` once released.

## Medium

### m1-preview-failure-and-checks
`p2-03-feature-02-order.m1-preview-failure-and-checks` · Medium · review of p2-03-feature-02-order round 1, 2026-12-23 (finding 3, Medium)
**Feature 02: what a failed preview is, its retries, and its checks**

AC21 ends a preview on any failure, but the file never says what a failed preview is, or whether a failed attempt is tried again ("like a rewrite": a rewrite gets up to 3 more attempts within 30 minutes). Out of scope sends "what the validator checks in a preview" to feature-04, but SPEC F4's trigger does not include previews. Example from the review: a first attempt crashing at minute 1, and a preview chapter 1 with an MCQ without an answer.

- [ ] AC1 — The owner chooses (spec-interview, or "owner-delegated" if the owner has delegated) what makes a preview fail, whether a failed attempt gets more attempts within the 30 minutes, and which checks a preview passes before it is shown; the feature file gets criteria for them, traced to the answers, and its Out of scope line no longer points to feature-04 for it unless feature-04 covers previews.
- [ ] AC2 — Any answer is recorded on this card for `p2-15` to carry into SPEC.md.

### m2-part-credits-part-money
`p2-03-feature-02-order.m2-part-credits-part-money` · Medium · review of p2-03-feature-02-order round 1, 2026-12-23 (finding 4, Medium)
**Feature 02: paying part in credits and part in money**

Assumption A4 ("wholly in credits or wholly by the per-book price") is a pricing choice, not a point with one real answer; SPEC lists the options offered on too few credits but does not rule out part-payment. Example from the review: 40 credits for a 50-credit book.

- [ ] AC1 — The owner chooses (spec-interview, or "owner-delegated" if the owner has delegated) whether a book may be paid part in credits and part in money; A4 becomes that answer, and AC25-AC27 follow it, traced to it.
- [ ] AC2 — Any answer is recorded on this card for `p2-15` to carry into SPEC.md.

### m3-topic-check-unavailable
`p2-03-feature-02-order.m3-topic-check-unavailable` · Medium · review of p2-03-feature-02-order round 1, 2026-12-23 (finding 5, Medium)
**Feature 02: the topic check cannot run**

Nothing says what happens when the topic check itself errors or times out, though it gates the price, the preview and payment (R16, N7).

- [ ] AC1 — The owner chooses (spec-interview, or "owner-delegated" if the owner has delegated) what the user sees and may do when the topic check cannot run; the feature file gets an error-path criterion for it, traced to that answer.
- [ ] AC2 — Any answer is recorded on this card for `p2-15` to carry into SPEC.md.

### m4-change-while-preview-runs
`p2-03-feature-02-order.m4-change-while-preview-runs` · Medium · review of p2-03-feature-02-order round 1, 2026-12-23 (finding 6, Medium)
**Feature 02: the order changed while its preview is being made**

AC24 covers an order changed after its preview is shown, not one changed while the preview is still being made. Example from the review: the tier changed at minute 2 of a preview.

- [ ] AC1 — The owner chooses (spec-interview, or "owner-delegated" if the owner has delegated) whether such a preview is still shown, whether it counts toward the 3, and whether the paid book may keep it; the feature file gets a criterion for it, traced to that answer.
- [ ] AC2 — Any answer is recorded on this card for `p2-15` to carry into SPEC.md.

## Low

### m5-template-order
`p2-03-feature-02-order.m5-template-order` · Low · review of p2-03-feature-02-order round 1, 2026-12-23 (finding 7, Low)
**Feature 02: section order and headers as in the feature template**

The INDEX puts Acceptance criteria before User story and adds an "Assumptions" section, and the Open questions header says "owner" where the template says "Amit"; card AC1 says the file follows `factory/templates/feature.md`.

- [ ] AC1 — The feature file's sections and headers follow `factory/templates/feature.md`, or the departure is one the template allows and the file says so; the assumptions still have a place.
- [ ] AC2 — Any answer is recorded on this card for `p2-15` to carry into SPEC.md.

### m6-page-count-not-a-number
`p2-03-feature-02-order.m6-page-count-not-a-number` · Low · review of p2-03-feature-02-order round 1, 2026-12-23 (finding 8, Low)
**Feature 02: a page count that is not a whole number**

AC5 covers counts outside 24 to the tier's maximum, but not an entry that is not a whole number ("30.5", "abc"), though "Data in" says whole number.

- [ ] AC1 — The feature file has an error-path criterion for a page count that is not a whole number, traced to SPEC F2 step 1 and R11.
- [ ] AC2 — Any answer is recorded on this card for `p2-15` to carry into SPEC.md.

### m7-give-back-across-months
`p2-03-feature-02-order.m7-give-back-across-months` · Low · review of p2-03-feature-02-order round 2, 2026-12-23 (finding 1, Low)
**Feature 02: a failed preview given back across a month boundary**

Since D2 a preview counts from when it is asked for and is given back if it fails (AC21). Nothing says which calendar month (India time) gets it back when the request and the failure fall in different months. Example from the review: asked at 23:58 IST on 31 January, failed at 00:28 on 1 February.

- [ ] AC1 — The owner chooses (spec-interview, or "owner-delegated" if the owner has delegated) which month a failed preview is given back to when its request and its end fall in different months; the feature file gets a criterion for it, traced to that answer.
- [ ] AC2 — Any answer is recorded on this card for `p2-15` to carry into SPEC.md.

### m8-reset-message-and-ac20-trace
`p2-03-feature-02-order.m8-reset-message-and-ac20-trace` · Low · review of p2-03-feature-02-order round 2, 2026-12-23 (finding 2, Low)
**Feature 02: AC19's reset message with a preview still running; AC20's trace**

AC19 tells a user with 3 previews counted that previews reset on the 1st of next month, but under D2 a counted preview still being made that fails is given back sooner (AC21). AC20's traceability row cites N2 and Q3 only, while its "stays counted" rests on D2.

- [ ] AC1 — AC19's message is correct when one of the 3 counted previews is still being made (the owner chooses the wording's promise if it is a choice), and AC20's traceability row cites D2.
- [ ] AC2 — Any answer is recorded on this card for `p2-15` to carry into SPEC.md.
