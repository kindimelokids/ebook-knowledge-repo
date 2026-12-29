# Known issues — feature 10, fixes and refunds

> Folded by `p0f-55-lean-review` on 2026-12-28 from the 9 open `p2-11-feature-10-fixes-refunds.…` follow-up cards
> (`.f1-untouched-parts-whole-book-checks.m*` included), under `factory/standards/review-loop.md` §Follow-up cards. One
> entry per card: its id, severity, source, title, Goal and acceptance criteria, copied word for word. "This card" in a
> criterion means the entry.

## INDEX
1. [How to use this list](#how-to-use-this-list) — read first, when you plan or build feature 10
2. [Medium](#medium) — 5 entries; which checks decide a fix, which windows a request counts against, fixes after a refund
3. [Low](#low) — 4 entries; notes for `p2-15`, a trace, an error path

## How to use this list

- Read it when you plan (Phase 5) or build (Phase 6) feature 10, beside
  [feature-10-fixes-refunds.md](feature-10-fixes-refunds.md). Its Phase 5 planning card lists this file in `Files to load`.
- An entry that still applies becomes a criterion of a code card or a spec edit the planning card makes, citing its
  card id; one that no longer applies is dropped with a line why, on the planning card. No card is filed per entry.
  The rule, and who grades a spec edit: `factory/standards/review-loop.md` §Follow-up cards.
- `p2-15`, which the criteria name, is done: an owner answer goes into [ANSWERS-F07-F12.md](../ANSWERS-F07-F12.md),
  as `p2-15`'s did. The cards themselves are in `board/done/` once released.

## Medium

### f1.m1-ac33-narrower-than-ac13
`p2-11-feature-10-fixes-refunds.f1-untouched-parts-whole-book-checks.m1-ac33-narrower-than-ac13` · Medium · review of p2-11-feature-10-fixes-refunds.f1-untouched-parts-whole-book-checks round 1, 2026-12-22 (finding 1, Medium)
**AC33's "passes or fails on chapter 5" is narrower than AC13 in the book's window**

AC33 of `specs/features/feature-10-fixes-refunds.md` says a fix naming chapter 5 "passes or fails on chapter 5 and the checks of the whole book". In the book's window the fix may change every part but text the user edited (AC1, AC11), so under AC13 other unedited chapters also decide. AC33's sentence holds only for a rewrite-window fix. Example: a book-window fix names chapter 5; the AI judge scores unchanged, unedited chapter 4 at 3.

- [ ] AC1 — AC33's closing sentence agrees with AC13 for both a book-window fix and a rewrite-window fix: what decides is the parts the fix may change and the whole-book checks; the chapter 4 example has one stated outcome.

### f1.m2-d1-record-superseded
`p2-11-feature-10-fixes-refunds.f1-untouched-parts-whole-book-checks.m2-d1-record-superseded` · Medium · review of p2-11-feature-10-fixes-refunds.f1-untouched-parts-whole-book-checks round 1, 2026-12-22 (finding 2, Medium)
**The parent card's record of D1 for p2-15 still lists required sections as a whole-book check**

`board/done/p2-11-feature-10-fixes-refunds.md`, handoff item 13 (D1, delegated), still puts "required sections" among the whole-book checks applied to the whole version. The fix card `p2-11-feature-10-fixes-refunds.f1-untouched-parts-whole-book-checks` moved required sections to the per-part checks; nothing tells `p2-15` that item 13 is superseded by the feature file's D1 row.

- [ ] AC1 — A dated record (on this card, or a dated line on the parent's handoff log, as `factory/standards/definition-of-done.md` allows for a closed card) tells `p2-15` that D1 is the feature file's D1 row, as restated by `.f1`, and that the parent's item 13 is superseded; `p2-15` reads the feature file, not item 13.

### m1-book-window-request-count
`p2-11-feature-10-fixes-refunds.m1-book-window-request-count` · Medium · review of p2-11-feature-10-fixes-refunds round 1, 2026-12-22 (finding 3, Medium)
**A fix request in the book's 7 days: which windows it counts against**

Assumption A4 of `specs/features/feature-10-fixes-refunds.md` says a fix request made inside the book's window counts against the book's window only, even when it names a part whose own rewrite window is open. That is a policy choice with another reasonable reading (it counts in both windows), so it is the owner's to make. Example from the review: chapter 2 rewritten on day 5, 3 requests used on it on day 6; on day 8 A4 gives 3 more, the other reading none.

- [ ] AC1 — The owner chooses (spec-interview) whether such a request counts against the book's window only or against every window it names; the feature file's A4 becomes that answer with its date, and AC8 and the Traceability table follow it.
- [ ] AC2 — The answer is recorded on this card for `p2-15` to carry into SPEC.md.

### m2-rewrite-after-refund
`p2-11-feature-10-fixes-refunds.m2-rewrite-after-refund` · Medium · review of p2-11-feature-10-fixes-refunds round 1, 2026-12-22 (finding 4, Medium)
**Rewrites made after a book refund, or after a rewrite's credits came back, and their fix windows**

AC24 of `specs/features/feature-10-fixes-refunds.md` refuses any fix of a refunded book "in its window or a rewrite's"; AC28 refuses a fix of a part whose rewrite credits came back. As written, both also refuse windows opened by paid rewrites made after the refund. The owner's answers O11 and O12 were about windows already open at the refund; R41 gives every rewrite its own 7-day window. Example: book refunded on day 3, chapter 4 rewritten (paid) on day 10, a fix asked on day 11 is refused.

- [ ] AC1 — The owner chooses (spec-interview) whether a rewrite paid for after a book refund (or after its part's rewrite credits came back) opens its own fix window; AC24 and AC28 of the feature file say so, traced to the answer with its date.
- [ ] AC2 — The answer is recorded on this card for `p2-15` to carry into SPEC.md.

### m4-counts-check-in-a-fix
`p2-11-feature-10-fixes-refunds.m4-counts-check-in-a-fix` · Medium · review of p2-11-feature-10-fixes-refunds round 2, 2026-12-22 (finding 2, Medium)
**F4's "counts" check is in neither of a fix's check lists**

AC13 of `specs/features/feature-10-fixes-refunds.md` lists the checks a fix's version gets: whole-book checks on
the whole version, content checks on the parts the fix changed. F4's free check "counts" (SPEC.md F4) is in
neither list, so an untouched, user-edited part that fails a count check during a fix of another part has no
expected outcome. It may be settled by the fix card `p2-11-feature-10-fixes-refunds.f1-untouched-parts-whole-book-checks`
(its AC2); if so, close this card with that evidence.

- [ ] AC1 — AC13 places the "counts" check on the whole version or on the changed parts, and says what an
  untouched part's failure of it does, traced to SPEC F4/F7 or an owner answer with its date.

## Low

### f1.m3-characters-check-in-a-fix
`p2-11-feature-10-fixes-refunds.f1-untouched-parts-whole-book-checks.m3-characters-check-in-a-fix` · Low · review of p2-11-feature-10-fixes-refunds.f1-untouched-parts-whole-book-checks round 1, 2026-12-22 (finding 3, Low)
**Feature-10 AC13 does not place the characters check; note 1 for p2-15 incomplete**

Feature-10 AC13 names pages, template and disclaimer as the checks that decide a fix and never places feature-04's page and file checks AC13-AC15, the characters check (F12) among them. Note 1 on `p2-11-feature-10-fixes-refunds.f1-untouched-parts-whole-book-checks` proposes aligning feature-04 AC3 with feature-04 AC2, which lets those checks decide; the two do not fully agree. Example: a broken character on an untouched page has no stated outcome in feature-10 (nearly unreachable, feature-04 A9).

- [ ] AC1 — Feature-10 AC13 places the characters check (and every page and file check of feature-04 AC13-AC15) with one outcome, and the note for `p2-15` about feature-04 AC3 matches it.

### f1.m4-note3-names-feature-11-ac25
`p2-11-feature-10-fixes-refunds.f1-untouched-parts-whole-book-checks.m4-note3-names-feature-11-ac25` · Low · review of p2-11-feature-10-fixes-refunds.f1-untouched-parts-whole-book-checks round 1, 2026-12-22 (finding 4, Low)
**Note 3 for p2-15 names feature-11 AC26, but the conflict with O11 is in AC25**

Note 3 on `p2-11-feature-10-fixes-refunds.f1-untouched-parts-whole-book-checks` says feature-11 AC26 must follow O11 (a book refund closes every fix window). The conflicting sentence is in feature-11 AC25 (`feature-11-admin.md:119-121`, "A refunded book can still be fixed"); AC26 is the admin-triggered fix.

- [ ] AC1 — The note for `p2-15` names feature-11 AC25 (and AC26 only where it also conflicts), with the line.

### f1.m5-n6-in-ac13-trace
`p2-11-feature-10-fixes-refunds.f1-untouched-parts-whole-book-checks.m5-n6-in-ac13-trace` · Low · review of p2-11-feature-10-fixes-refunds.f1-untouched-parts-whole-book-checks round 1, 2026-12-22 (finding 5, Low)
**Feature-10's trace of AC13 lists N6 among whole-book checks**

The Traceability row for AC13 in `specs/features/feature-10-fixes-refunds.md` lists N6 among the NFRs whose "whole-book checks hold for 100% of versions". N6 is the AI judge's per-chapter score, which AC13 deliberately does not apply to parts the fix may not change.

- [ ] AC1 — AC13's trace separates N3, N5, N7 (whole-book) from N6 (per chapter, only on parts the fix may change).

### m3-request-names-no-part
`p2-11-feature-10-fixes-refunds.m3-request-names-no-part` · Low · review of p2-11-feature-10-fixes-refunds round 1, 2026-12-22 (finding 5, Low)
**Fix request after the book's 7 days that names no part; Open questions column**

The Data-in rule of `specs/features/feature-10-fixes-refunds.md` says a request after the book's 7 days names at least one part with an open window, but no criterion says what a request naming none sees. The Open questions table also lacks the template's "Asked of Amit on <date>" column (the date is in the header instead).

- [ ] AC1 — A Given/when/then error-path criterion: a request after the book's 7 days that names no part is refused, with the parts that may still be fixed and until when (or that none may), traced to F10 and R41.
- [ ] AC2 — The Open questions table has the column `factory/templates/feature.md` gives it.
