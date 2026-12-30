# Known issues — feature 04, validator

> Folded by `p0f-55-lean-review` on 2026-12-28 from the 10 open `p2-05-feature-04-validator.…` follow-up cards
> (`.f1-preview-free-checks.m*` and `.f1-…f1-previewed-vs-not-rewritten.m*` included), under
> `factory/standards/review-loop.md` §Follow-up cards. One entry per card: its id, severity, source, title, Goal and
> acceptance criteria, copied word for word. "This card" in a criterion means the entry.

## INDEX
1. [How to use this list](#how-to-use-this-list) — read first, when you plan or build feature 04
2. [Medium](#medium) — 8 entries; each can change a criterion of `feature-04-validator.md`
3. [Low](#low) — 2 entries; a missing limit, unnamed checks
4. [p5-03-plan-f04-validator round 1, findings 4-13](#p5-03-plan-f04-validator-round-1-findings-4-13) — `app`, `generation`, `validator`, `library`, `orders`, `notifications`, `metering`: lists left out of the accounting, a page that shrinks with no re-render, `freeChecks`' `costRef` before `ctx`, the rule without the book's kinds so far, a second email instead of the ready notice, the calibration command's entry file; Lows: a check renamed, `costRef` with no book, a rebuild not counted, two behaviours in one card
5. [p5-03-plan-f04-validator round 2, findings 3-6](#p5-03-plan-f04-validator-round-2-findings-3-6) — `generation`, `validator`, `orders`, `notifications`, `languages`, `layout`: the render fake's bytes left unconstrained, two lists left out of the accounting; Lows: real Typst or the fake in the e2e, a stale card count
6. [p5-03-plan-f04-validator.f1-suite-walk-upstream-only round 1, findings 1-2](#p5-03-plan-f04-validatorf1-suite-walk-upstream-only-round-1-findings-1-2) — `validator`, `languages`: the suite-walk closure script misses f10+ ids, continuation lists and unworded walks; 11 does not run f03-06's tests
7. [p5-03-plan-f04-validator.f2-never-shown-not-pictographic round 1, findings 4-5](#p5-03-plan-f04-validatorf2-never-shown-not-pictographic-round-1-findings-4-5) — `validator`, `languages`: default-ignorables unjudged, a fail half with no named font; both fixed by that card's round 1 fix
8. [p5-03-plan-f04-validator.f2-never-shown-not-pictographic round 2, findings 1-5](#p5-03-plan-f04-validatorf2-never-shown-not-pictographic-round-2-findings-1-5) — `validator`, `languages`: bidi controls pass as default-ignorable, other-script letters pass where fonts draw them (for `p5-08`), the real render needs Typst in `validator`'s tests, an f11 list unaccounted; Low: Hangul fillers, private use
9. [p5-11-planning-gate round 1, finding 5](#p5-11-planning-gate-round-1-finding-5) — `validator`: `क्षत्रिय` counted as 4 grapheme clusters in `p6-f04-08` AC3; no segmentation gives 4
10. [p6-f03-07-ai-judge round 1, finding 4](#p6-f03-07-ai-judge-round-1-finding-4) — `validator`, `ai-text`: text inside the judge's fence can steer `kinds`, so a medical book may get no disclaimer page; needs a decision: backstop for `kinds`
11. [p2-q1-judge-lists-every-error round 1, findings 6 and 8](#p2-q1-judge-lists-every-error-round-1-findings-6-and-8) — `validator`, `ai-text`, `images`: AC16b's "writer" for an image or a user-edited part; the ADR card lacks ADR 0005 Decision 7 (a vision-capable judge)
12. [p2-q1-judge-lists-every-error round 2, findings 1-7](#p2-q1-judge-lists-every-error-round-2-findings-1-7) — `validator`, `ai-text`: AC16c not re-run on a judge prompt change; a model id missing or shared; no mark for an untested judge; "kind" used twice; Lows: Out of scope's lost SPEC citation, the sample run's cost, an untestable "preferred"

## How to use this list

- Read it when you plan (Phase 5) or build (Phase 6) feature 04, beside
  [feature-04-validator.md](feature-04-validator.md). Its Phase 5 planning card lists this file in `Files to load`.
- An entry that still applies becomes a criterion of a code card or a spec edit the planning card makes, citing its
  card id; one that no longer applies is dropped with a line why, on the planning card. No card is filed per entry.
  The rule, and who grades a spec edit: `factory/standards/review-loop.md` §Follow-up cards.
- `p2-15`, which the criteria name, is done: an owner answer goes into [ANSWERS-F01-F06.md](../ANSWERS-F01-F06.md),
  as `p2-15`'s did. The cards themselves are in `board/done/` once released.

## Medium

### f1.f1.m1-d5-narrows-q2-d3
`p2-05-feature-04-validator.f1-preview-free-checks.f1-previewed-vs-not-rewritten.m1-d5-narrows-q2-d3` · Medium · review of p2-05-feature-04-validator.f1-preview-free-checks.f1-previewed-vs-not-rewritten round 1, 2026-12-22 (finding 1, Medium)
**Feature 04: Q2, D3 and A8 say "paid book" without D5's limit to the order**

One Medium finding from `p2-05-feature-04-validator.f1-preview-free-checks.f1-previewed-vs-not-rewritten`'s round 1, in `specs/features/feature-04-validator.md`.

- [ ] AC1 — (finding 1) D5 limits Q2 and D3 to the version made for the order, but the Q2 row, the D3 row and A8 of
      `feature-04-validator.md` still say "in the paid book" / "the paid version" with no limit and no note that D5
      narrows them. Add the note to each, as D1's and D3's rows do, and make sure `p2-15` gets Q2 and D3 with D5's limit.
      Concrete failure it prevents: a test-writer working from Q2 or D3 expects a whole-book fix to leave chapter 1
      unchanged, while one working from AC3 or D5 lets it be regenerated.
- [ ] AC2 — Any owner answer (or delegated choice) is recorded in the feature file and listed in this card's handoff
      log for `p2-15`; SPEC.md and TRACEABILITY.md are not edited here.

### f1.m1-feature-12-regeneration
`p2-05-feature-04-validator.f1-preview-free-checks.m1-feature-12-regeneration` · Medium · review of p2-05-feature-04-validator.f1-preview-free-checks round 1, 2026-12-22 (finding 3, Medium)
**Feature 04 vs 12: regenerating a part with unshowable characters**

One Medium finding from `p2-05-feature-04-validator.f1-preview-free-checks`'s round 1, in `specs/features/feature-04-validator.md`.

- [ ] AC1 — (finding 3) feature-12 AC21 regenerates, up to 2 times, a part on a page with characters it cannot show in
      any generated, rewritten or fixed version; feature-04 AC7 and AC2 forbid regenerating previewed parts and
      parts not rewritten, and fail the attempt instead. Record the difference for `p2-15` (feature-12 is not
      edited here) and make feature-04 name the exception it makes to feature-12 AC21.
      Concrete failure it prevents: a broken character on a previewed chapter-1 page; a feature-12 test expects
      chapter 1 regenerated, a feature-04 test expects the attempt to fail.
- [ ] AC2 — Any owner answer (or delegated choice) is recorded in the feature file and listed in this card's handoff
      log for `p2-15`; SPEC.md and TRACEABILITY.md are not edited here.

### f1.m2-ac2-fail-at-once
`p2-05-feature-04-validator.f1-preview-free-checks.m2-ac2-fail-at-once` · Medium · review of p2-05-feature-04-validator.f1-preview-free-checks round 1, 2026-12-22 (finding 4, Medium)
**Feature 04: whether a broken page not rewritten fails a rewrite at once**

One Medium finding from `p2-05-feature-04-validator.f1-preview-free-checks`'s round 1, in `specs/features/feature-04-validator.md`.

- [ ] AC1 — (finding 4) AC7 says a failure on a part that cannot be regenerated fails the attempt; AC2 only says
      "as in AC18 to AC20", and AC18 regenerates "that part". Say in AC2 whether a page count or character failure
      on a page not rewritten fails the attempt at once, or first uses up the rewritten part's 2 regenerations.
      Concrete failure it prevents: a test-writer cannot tell which of the two to test.
- [ ] AC2 — Any owner answer (or delegated choice) is recorded in the feature file and listed in this card's handoff
      log for `p2-15`; SPEC.md and TRACEABILITY.md are not edited here.

### f1.m3-ac4-characters-block-save
`p2-05-feature-04-validator.f1-preview-free-checks.m3-ac4-characters-block-save` · Medium · review of p2-05-feature-04-validator.f1-preview-free-checks round 2, 2026-12-22 (finding 2, Medium)
**Feature 04: AC4 and feature-12 on saving an edit with unshowable characters**

One Medium finding from `p2-05-feature-04-validator.f1-preview-free-checks`'s round 2, in `specs/features/feature-04-validator.md`.

- [ ] AC1 — (finding 2) D4 lets AC15 decide a rewrite on any page because a user's edit cannot be saved with an
      unshowable character (feature-12's owner answer 2, AC23), but feature-04's AC4 still says only the page count
      blocks a save. Make AC4 agree with feature-12 (an edit with characters the book's language cannot show cannot
      be saved), traced to that owner answer, and record it for `p2-15`.
      Concrete failure it prevents: from feature-04 alone, an edit with an emoji is saved with a warning, and every
      later rewrite of that book then fails AC15 on that page.
- [ ] AC2 — Any owner answer (or delegated choice) is recorded in the feature file and listed in this card's handoff
      log for `p2-15`; SPEC.md and TRACEABILITY.md are not edited here.

### m1-mcq-one-correct-answer
`p2-05-feature-04-validator.m1-mcq-one-correct-answer` · Medium · review of p2-05-feature-04-validator round 1, 2026-12-22 (finding 4, Medium)
**Feature 04: how many correct options an MCQ may have**

One Medium finding from `p2-05-feature-04-validator`'s round 1, in `specs/features/feature-04-validator.md`.

- [ ] AC1 — (finding 4) AC10 of `feature-04-validator.md` requires every MCQ to have exactly one answer marked correct, which no source sets (R33, KICKOFF §6 "MCQs with answers", F4 "MCQ and QnA answers"). Ask the owner whether an MCQ has one correct option or may have more, record the answer, and make AC10 trace to it.
      Concrete failure it prevents: An MCQ with two correct options, a normal format, fails the version on a rule nobody decided.
- [ ] AC2 — Any owner answer (or delegated choice) is recorded in the feature file and listed in this card's handoff
      log for `p2-15`; SPEC.md and TRACEABILITY.md are not edited here.

### m2-which-judge-run-sets-kinds
`p2-05-feature-04-validator.m2-which-judge-run-sets-kinds` · Medium · review of p2-05-feature-04-validator round 1, 2026-12-22 (finding 5, Medium)
**Feature 04: which run of the AI judge sets the disclaimer page's kinds**

One Medium finding from `p2-05-feature-04-validator`'s round 1, in `specs/features/feature-04-validator.md`.

- [ ] AC1 — (finding 5) AC26 of `feature-04-validator.md` says the page carries the wording for each kind "the AI judge found", but not which run counts; in a rewrite the judge sees only the rewritten part (AC2). Settle whether a kind found in a rewritten part adds its wording to an existing page (ask the owner if it is a choice; under the delegation of 2026-12-22, take the recommended option and mark it delegated).
      Concrete failure it prevents: A rewritten chapter is found financial in a book whose page exists: one test-writer adds the financial wording, another keeps the page.
- [ ] AC2 — Any owner answer (or delegated choice) is recorded in the feature file and listed in this card's handoff
      log for `p2-15`; SPEC.md and TRACEABILITY.md are not edited here.

### m3-missing-image-check
`p2-05-feature-04-validator.m3-missing-image-check` · Medium · review of p2-05-feature-04-validator round 1, 2026-12-22 (finding 6, Medium)
**Feature 04: a check that fails a missing or unmade image**

One Medium finding from `p2-05-feature-04-validator`'s round 1, in `specs/features/feature-04-validator.md`.

- [ ] AC1 — (finding 6) `feature-04-validator.md` defines an image as a part, and F6 sends "an image that cannot be made" to F4, but no free check or AI-judge criterion fails a missing or unmade image. Add a criterion (the image count per tier is R6's, its number Phase 4's), traced to F6 and R6.
      Concrete failure it prevents: Chapter 4's image cannot be made; the version passes every criterion and is delivered without it.
- [ ] AC2 — Any owner answer (or delegated choice) is recorded in the feature file and listed in this card's handoff
      log for `p2-15`; SPEC.md and TRACEABILITY.md are not edited here.

### m5-pass-with-warnings
`p2-05-feature-04-validator.m5-pass-with-warnings` · Medium · review of p2-05-feature-04-validator round 2, 2026-12-22 (finding 2, Medium)
**Feature 04: what a rewritten version with warnings on other parts shows**

One Medium finding from `p2-05-feature-04-validator`'s round 2, in `specs/features/feature-04-validator.md`.

- [ ] AC1 — (finding 2) D1 (AC2, AC3 of `feature-04-validator.md`) lets a rewritten or one-chapter-fixed version
      be delivered with a warning on a part that was not rewritten, but AC18 records a pass only for content that
      passed every check and AC28 shows "passed the validator" only for a version that passes. Say what such a
      version records and shows (ask the owner if it is a choice; under the delegation of 2026-12-22, take the
      recommended option and mark it delegated), with a row in §States and edge cases.
      Concrete failure it prevents: a user rewrites chapter 5 while chapter 3 carries an earlier warning; one test
      expects "passed the validator" plus the warning, another expects no pass mark.
- [ ] AC2 — Any owner answer (or delegated choice) is recorded in the feature file and listed in this card's handoff
      log for `p2-15`; SPEC.md and TRACEABILITY.md are not edited here.

## Low

### f1.f1.m2-ac19-one-chapter-fix
`p2-05-feature-04-validator.f1-preview-free-checks.f1-previewed-vs-not-rewritten.m2-ac19-one-chapter-fix` · Low · review of p2-05-feature-04-validator.f1-preview-free-checks.f1-previewed-vs-not-rewritten round 1, 2026-12-22 (finding 2, Low)
**Feature 04: AC19 leaves out the one-chapter fix's limit**

One Low finding from `p2-05-feature-04-validator.f1-preview-free-checks.f1-previewed-vs-not-rewritten`'s round 1, in `specs/features/feature-04-validator.md`.

- [ ] AC1 — (finding 2) AC19's parenthetical limits what may be lengthened or shortened for an order's version and a
      rewrite, but not for a one-chapter fix (only the fixed chapter, through AC3's "as in AC2"). Name it in AC19.
      Concrete failure it prevents: a test-writer reading AC19 alone lengthens a chapter that was not fixed.
- [ ] AC2 — Any owner answer (or delegated choice) is recorded in the feature file and listed in this card's handoff
      log for `p2-15`; SPEC.md and TRACEABILITY.md are not edited here.

### m4-preview-free-checks
`p2-05-feature-04-validator.m4-preview-free-checks` · Low · review of p2-05-feature-04-validator round 1, 2026-12-22 (finding 7, Low)
**Feature 04: which free checks apply to a free preview**

One Low finding from `p2-05-feature-04-validator`'s round 1, in `specs/features/feature-04-validator.md`.

- [ ] AC1 — (finding 7) AC6 of `feature-04-validator.md` says a preview passes "the free checks that apply to those parts" without naming them. Name the checks that apply to a contents page and chapter 1 (counts, sections, MCQ/QnA answers, readability, characters, consistency) and those that do not (page count).
      Concrete failure it prevents: The test-writer cannot tell whether counts, sections or page count apply to a preview.
- [ ] AC2 — Any owner answer (or delegated choice) is recorded in the feature file and listed in this card's handoff
      log for `p2-15`; SPEC.md and TRACEABILITY.md are not edited here.

## p5-03-plan-f04-validator round 1, findings 4-13

Source: `board/*/p5-03-plan-f04-validator.md` §Review, round 1 (2026-12-29, a fresh `reviewer-plan`, Opus 5.5 high,
FAIL on Highs 1-3, fixed on the card), on `plans/feature-04-validator.md` and the cards `p6-f04-01` to `-13` at
`21addbf`. Copied word for word (`review-loop.md` §Follow-up cards); not fixed by that card.
Modules: `app`, `generation`, `validator`, `library`, `orders`, `notifications`, `metering` (`module-map.md`; finding 4 `app`, `generation`; 5, 12 `generation`, `validator`; 6 `validator`,
`generation`; 7 `validator`, `library`; 8, 13 `orders`, `notifications`; 9 `validator`, `app`; 10 `validator`;
11 `validator`, `metering`).

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 4 | Medium | plans/feature-04-validator.md:116-163 (accounting); board/todo/p6-f04-12-passed-and-disclaimer-shown.md Files to load | known-issues-f01 §7 (`p5-07…f2-link-reason-after-24h round 1, findings 1-6`) is tagged `app`, which the plan schedules (card 12), and existed at `8f421cc`. The accounting neither names it nor gives a skip reason, and card 12 does not load it. known-issues-f03 is marked `whole`, but §9 (`.f2-fence-decides-outcome round 2, findings 1-5`, tagged `generation`) is not accounted for, entry by entry. | No failure scenario identified for f04 code: the f01 §7 entries are about the `accounts.links` queue, and f03 §9 is about the save/seal path, which 05 and 07 load whole. The rule's step 4 is still not met for 6 + 5 entries. |
| 5 | Medium | board/todo/p6-f04-05-disclaimer-page-added.md:40 (AC2 "a kind not yet on the page is added"), :41 (AC3 "Given a page **added**"); plan:55 (rule: a ticked page's kinds = K exactly once K is not empty; an unticked page goes away when the judged kinds go to ∅, D7) | 05 says the page only grows, but 04's rule also shrinks it. The book only reaches the right page through 04 failing and 05 AC5's rebuild, and no AC says that a rebuilt (smaller) page is re-rendered and re-fitted. G2 has no case for "ticked, no topic kind, judge finds one". | A ticked book whose topic check found nothing gets all three wordings, and the judge then finds medical. 05 adds nothing, and 04 fails `{kinds: {expected:[medical], found:[3]}}`. AC5 rebuilds the page to one wording. If nothing re-renders, the delivered PDF still shows three wordings while the content holds one. At best it spends fit renders out of f03-10's 6. |
| 6 | Medium | board/todo/p6-f03-06-free-checks-decide.md:43 (AC5 stores "the book, job and attempt of its `costRef`", but its call has no `costRef`); plan:54 (`ctx.costRef?` as the 4th argument), :185 (Risk 8: only f03-07 and f03-11 load §Validator interface) | f03-06 creates `freeChecks` and must store a `costRef` that its signature does not take. The plan puts `costRef` inside a 4th-argument `ctx` but does not send f03-06 to that shape. | f03-06's author adds a positional 4th argument `costRef`, and f03-11 calls `freeChecks(c, pc, ov, costRef)`. Card 04 then redefines the 4th argument as `ctx`. f03-11's `{bookId, jobId, attempt}` is read as `ctx`, so `ctx.costRef` is undefined and reports are stored without their job until 05 rewrites the call. |
| 7 | Medium | plan:55 (the disclaimer rule reads only `profile` and `ctx.judgedKinds`); architecture/module-map.md:221-224 (rule 6 / A11: `library` calls `freeChecks` on a raced page); plan:104 (AC27 later) | The rule has no input for "the book's kinds so far", which `library.disclaimerOf` provides. `library` (`p5-06`, cross-version rules in the core) calls `freeChecks` without `ctx`. Risk 6 and Risk 8 do not say this. | `p5-06` builds A11's raced-page path. `library` adds a kind, re-renders and calls `freeChecks(content, counts)`. For an unticked book, the rule expects no page and fails `{unexpected}`, so every raced retry fails. The same rule fails every later version (F7) that carries version 1's page. |
| 8 | Medium | board/todo/p6-f04-12-passed-and-disclaimer-shown.md:40 (AC2: a separate `disclaimer-added` notice and email "beside" the ready notice); design A18 (`#s-success` ready email: "Notes: … a disclaimer page was added and is explained"); feature-04 AC24 | AC24 and A18's email say the ready notice itself carries the explanation. Card 12 sends a second email instead and leaves the ready email unchanged. | A user whose book got an `ai-judge` page receives two emails. The "book is ready" email, the one AC24 names, does not mention the page. |
| 9 | Medium | board/todo/p6-f04-10-readability-calibration.md:42 (AC4 `npm run calibrate:readability`); modules `[validator, package.json]` | A CLI needs an entry file that wires `db` and the `ai-text` adapter. That file sits outside `m/validator` and `package.json` (the composition root is `src/app`, held by many cards), and the card does not declare it. | 10's author adds `ebook-app/scripts/calibrate.ts` or `src/app/cli/…` while another session holds `src/app`. `claim.sh`'s module lock cannot see the overlap. |
| 10 | Low | board/todo/p6-f04-06-named-content-checks.md:39 (AC1) | Moving `book-model.validate` refusals from f03-06's `schema` to `counts` or `sections` changes f03-06's reported `check`, against 04 AC2's promise of "the same `failures` as before". | An f03-06 test asserting `check: 'schema'` for a missing extra fails at 06, and 06's author edits it. |
| 11 | Low | board/todo/p6-f04-10-readability-calibration.md (call `calibrate(…, costRef)`) | The `costRef` format is `{bookId, jobId, attempt}`, and a calibration run has no book or job. | Metering rows from the paid run have no book. They are refused or left orphaned in the admin's cost-per-book view. |
| 12 | Low | board/todo/p6-f04-05-disclaimer-page-added.md:43 (AC5 rebuild); p6-f04-11-characters-show.md:40 | A `characters` failure on `disclaimerPage` is rebuilt from the same `content-policy` text, and nothing says whether a rebuild counts as one of the part's 2 regenerations. | A seeded wording holding a character outside the set fails, is rebuilt identically and fails again. The attempt ends only if the implementer happens to count rebuilds. |
| 13 | Low | board/todo/p6-f04-12-passed-and-disclaimer-shown.md (Goal) | Two behaviours in one card: the progress page's pass state and the disclaimer notice. | No failure scenario identified. A larger review surface on 5 modules. |

## p5-03-plan-f04-validator round 2, findings 3-6

Source: `board/*/p5-03-plan-f04-validator.md` §Review, round 2 (2026-12-29, a fresh `reviewer-plan`, Opus 5.5 high,
FAIL on Highs 1-2, split into `p5-03-plan-f04-validator.f1-suite-walk-upstream-only` and `.f2-never-shown-not-pictographic`),
on `plans/feature-04-validator.md` and the cards `p6-f04-01` to `-13` at `52eab11`. Copied word for word
(`review-loop.md` §Follow-up cards); not fixed by that card.
Modules: `generation`, `validator`, `orders`, `notifications`, `languages`, `layout` (`module-map.md`; finding 3 `generation`, `validator`; 4 `orders`, `notifications`, `languages`,
`generation`, `layout`; 5 `validator`, `generation`; 6 none: the plan's own count).

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 3 | Medium | plans/feature-04-validator.md:191 (Risk 12, Coordinator note); board/todo/p6-f03-08-attempt-policy-tests.md:41 (AC3, unedited) | The fix for High 1 assumes f03-08's render fake returns bytes that are not a PDF, or a PDF with no text. f03-08 is unwritten, and only a coordinator note asks for this. f03-08's criteria still leave the bytes unconstrained. | f03-08's test-writer hand-writes a minimal PDF with "page 1" text, so the bytes look like the page count. At 09, `template` checks it and fails `page:<n>`, and 09 AC5 is unmeetable. This is unlikely: f03-08 owns only its test folder and cannot add a PDF library. |
| 4 | Medium | plans/feature-04-validator.md:130 (f05, f06, f07, f08, f10, f11 "skipped … no tag"); board/todo/p6-f04-11, -12 Files to load | known-issues-f11 §4 (`p5-09…round 1, findings 1-7`) is tagged `orders`, `notifications` and `languages`, all modules this plan schedules. It was added at db9ccc8 (08:00), before the fix commit cbb612e (08:13), which says it re-ran the find. The plan skips it as untagged, and neither 11 nor 12 loads it. known-issues-f05 §4 (tagged `generation`, `layout`, `orders`) was added after the fix by 8810072 and is not loaded by 02, 05, 07 or 12. | No failure scenario identified for f04 code. The nearest is f11 §4 finding 4: a `refunded-by-admin` order on the progress page that 12 edits. Step 4 is still not met for these 7 + 8 entries. |
| 5 | Low | plans/feature-04-validator.md:191 (Risk 12: "13's record shows it `not-checked`"); board/todo/p6-f04-13-validator-e2e.md AC1 | 13 "walks the app" and does not say whether it renders through the fake or real Typst. With real Typst, `template` is `passed`, not `not-checked` as Risk 12 says. Risk 12's "a real Typst render always holds text" has no source and is not tagged `UNVERIFIED`. | The 13 author gets a record that does not match the plan, and one of the two documents has to be reread. |
| 6 | Low | plans/feature-04-validator.md:79-81 | The exclusivity paragraph still says "100 … at `e97d19c8`". The card's Pre-flight says 108 open cards; the board has 109 now. | The next reader re-runs the check to find out which count is current. |

## p5-03-plan-f04-validator.f1-suite-walk-upstream-only round 1, findings 1-2

Source: `board/*/p5-03-plan-f04-validator.f1-suite-walk-upstream-only.md` §Review, round 1 (2026-12-29, a fresh `reviewer-plan`, Opus 5.5 high, PASS), on the
suite-walk fix to `p6-f04-09`, `-11` and `plans/feature-04-validator.md` at `c712f94`. Copied word for word
(`review-loop.md` §Follow-up cards); not fixed by that card.
Modules: `validator`, `languages` (`module-map.md`; finding 1 `validator`: the walk check over `p6-f04-09`, `-11`; finding 2 `validator`,
`languages`: card `p6-f04-11`).

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Low | board/review/p5-03-plan-f04-validator.f1-suite-walk-upstream-only.md §Pre-flight (`walkcheck.py`: regex `` `(p6-f0\d)-(\d\d)`(?: to `-(\d\d)`)? ``, loop over `p6-f04-` cards only) | The closure script misses three kinds of reference. It does not match ids from f10 up (`p6-f11-…`). It does not expand a continuation list like "`p6-f02-03`, `-04`, `-13`" (it sees only the first id). It skips any criterion without the words `unchanged`, `suite`, G1 or G2 (for example "`p6-f03-08`'s still pass"). For today's f04 cards this changes nothing: my own check, written separately and covering every AC of all open p6 cards, finds no f04 walk that names a card outside its upstream. But as the regression check the plan's Risk 10 now points to, it is narrower than it says. | Suppose a later f04 edit writes "the tests of `p6-f04-05`, `-07`" or names `p6-f11-10`. Then `walkcheck.py` prints `violations 0`, and the same defect as round 2's High 1 gets through. |
| 2 | Low | board/todo/p6-f04-11-characters-show.md:41 (AC3) vs p6-f04-09-template-check.md:43 (AC5) | 09 AC5 runs the tests of `p6-f03-06`, `-11` and `-12`. 11 AC3 does not, although 11 also adds a free check that runs on every `freeChecks` call. This was already true at `52eab11`, so the fix did not cause it. The f1 author's own reason for adding 11 → 07 ("so a `characters` regression in 07's record tests is still caught") applies to f03-06's tests just as much. | One of f03-06's free-check fixtures holds a character no theme font draws. `characters` then fails it, and 11's criteria never run that suite. The failure only shows in the DoD's full-suite run, not under any AC. Mitigated by the DoD, so Low (goes in `known-issues-f04.md`). |

## p5-03-plan-f04-validator.f2-never-shown-not-pictographic round 1, findings 4-5

Source: `board/*/p5-03-plan-f04-validator.f2-never-shown-not-pictographic.md` §Review, round 1 (2026-12-29, a fresh `reviewer-plan`, Opus 5.5 high, FAIL on Highs 1-3),
on `plans/feature-04-validator.md` and `p6-f04-11` at `3983163`. Copied word for word (`review-loop.md` §Follow-up cards).
Modules: `validator`, `languages` (`module-map.md`; both findings are card `p6-f04-11` and the plan's `badChars`, `characters` rows).
Status: both fixed by that card's round 1 fix (2026-12-29, the coordinator's word: same design point as Highs 1-3):
finding 4 by the plan's `badChars` rule (a) and 11 AC5's expected result; finding 5 by 11 AC2's fail half on `covers`
less one code point, asserting that code point by name. Kept here as the record.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 4 | Medium | plans/feature-04-validator.md:59 (`characters` row: every character goes to the cmap test); board/todo/p6-f04-11-characters-show.md:43 (AC5) | The plan does not say how code points a shaper never draws are judged: U+200C, U+200D, FE0E, FE0F and other default-ignorables. Read literally, U+200D in an English book fails (Menlo maps neither U+200C nor U+200D), and so does every FE0E. This undercuts the exemptions on :58. AC5 tests "a zero-width joiner in a conjunct" but does not state the expected result. | An implementer who follows :59 literally fails a Hindi conjunct with ZWJ whenever the theme's Devanagari font lacks a U+200D cmap entry. Today's fonts have one, so this is only partly realised now. |
| 5 | Medium | board/todo/p6-f04-11-characters-show.md:40 (AC2, "fails it when run on a fixture font set without that glyph"), :45-62 (Files to load) | The fail half of AC2 needs, for each of 13 symbols, a font that lacks that symbol but draws the rest of the test text, including Devanagari for the Hindi case. No font is named and no tool to make one is named; fontTools is not installed here. Nearly every font maps © ® ™, including Kohinoor and Helvetica. | The test asserts that `characters` failed, but the failure could come from another character the fixture font lacks, so it passes without proving anything. AC1 asks for named characters, so a test that checks the named character avoids this. |

## p5-03-plan-f04-validator.f2-never-shown-not-pictographic round 2, findings 1-5

Source: `board/*/p5-03-plan-f04-validator.f2-never-shown-not-pictographic.md` §Review, round 2 (2026-12-29, a fresh `reviewer-plan`, Opus 5.5 high, PASS), on
`plans/feature-04-validator.md` and `p6-f04-11` after the round 1 fix. Copied word for word (`review-loop.md`
§Follow-up cards); not fixed by that card. Medium 2 is for `p5-08` (the coordinator's word).
Modules: `validator`, `languages` (`module-map.md`; every finding is the `characters` rule of `p6-f04-11` and the plan's `badChars` row;
finding 2 also `p6-f04-13` AC4).

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | plans/feature-04-validator.md:58 (rule (a)); board/todo/p6-f04-11-characters-show.md:31 (Goal, "the shaper hides it") | Rule (a) also passes the bidi controls without checking them. I ran node 24 (Unicode 17): U+202A-202E (LRE, RLE, PDF, LRO, RLO), U+2066-2069 (isolates), U+200E/U+200F and U+061C are all `Default_Ignorable_Code_Point`, so `badChars` never names them. The text before this fix refused every Cf character except ZWJ and ZWNJ, and that refusal is gone. A shaper does not hide these: they set the order UAX #9 lays text out in. It is `UNVERIFIED` that Typst 0.15.1 honours explicit overrides through `unicode-bidi`, because there is no Typst binary on this machine. No realistic source found: writer prose in English or Hindi does not emit RLO, and a user would only scramble their own title. So Medium. | A part or title holding U+202E prints the rest of its paragraph reversed, and `characters` passes it. |
| 2 | Medium | plans/feature-04-validator.md:59 ("A script the book's fonts do not draw fails (Tamil in a Hindi book)"), :166 (f12 m5 accounted as "11 AC1 … Devanagari in an English book"), :186 (Risk 4 rejects (b) because "a Devanagari title in a Tamil book would pass wherever a theme font draws Devanagari", and (e) does the same); board/todo/p6-f04-11-characters-show.md:39 (AC1); board/todo/p6-f04-13-validator-e2e.md:42 (AC4); fix card :71 ("the other-script letter rule kept") | Under the one rule, a letter from another script fails only when the fonts happen not to map it. Fonts come from one folder per theme (ADR 0003 D3). The prototype folder (`prototypes/render-engine/F-fonts.json`) holds Avenir Next, Charter, Kohinoor Devanagari and Noto Nastaliq Urdu, and tokens.md:151 requires the production pair to cover all nine languages. So Devanagari in an English book passes now (if `RenderInput` names the folder's fonts), and Tamil in a Hindi book passes once Phase 4 fonts land. AC1's hedge turns both cases into handoff-log lines. Risk 4 and the m5 row now say opposite things: one gives script-per-language to `p5-08`, the other says 11 AC1 covers it. The fix card's Files to load says the other-script rule was "kept", but the fix removed it. Not High: no spec AC requires generated letters that do show to fail (f04 AC15 asks only that every character shows; f12 AC22 covers English sentences and AC23 covers edits, both `p5-08`'s). | `p5-08` reads :166 and assumes the validator already refuses other-script letters in generated text, so it may never plan that. When fonts cover Tamil, 13 AC4's "Hindi chapter with a Tamil letter" is no longer regenerated and the e2e test fails until its fixture is changed. |
| 3 | Medium | board/todo/p6-f04-11-characters-show.md:43 (AC5); architecture/module-map.md:82 (`validator` may not call `render`) | AC5's real render can be done: `p6-f03-05` is upstream through 09, and `--format png` is a Typst CLI option. But `render` returns only a PDF and is not one of `validator`'s allowed calls. So 11's test has to spawn Typst itself, write Typst markup, and find the pinned binary. That is engine knowledge in `validator`'s tests (ADR 0003 D2: "No Typst string … crosses `render/index.ts`"), or a reach into `render`'s internals for the binary path. Also, a difference found "goes to the handoff log and plan Risk 4": the card can still close with rule (a) unproven. | If Typst draws a `.notdef` box for an unmapped U+FE0F, "♥️" prints as "♥□". 11 still closes with AC5 marked met and `characters` passing the box, which breaks f04 AC15. |
| 4 | Medium | plans/feature-04-validator.md:130 (f11 "skipped … no tag"); board/todo/p6-f04-11-characters-show.md:65 ("the six above") | known-issues-f11.md §p5-09-plan-f11-admin round 1 is tagged `languages`. It was added at db9ccc8 (2026-12-29 08:00), before both rounds of this card. It is neither loaded nor listed as skipped with a tag reason. The fix did not cause this. Its finding 4 (a state label `refunded-by-admin` in `languages`) has no bearing on `characters`. | No failure scenario identified for card 11. A later checker cannot tell a deliberate skip from a missed list. |
| 5 | Low | plans/feature-04-validator.md:58; card 11:31 | "The shaper hides it" is not true of every default-ignorable code point. HarfBuzz deliberately leaves the Hangul fillers U+115F, U+1160, U+3164 and U+FFA0 visible, and rustybuzz copies HarfBuzz. U+00AD shows as a hyphen at a line break, which is correct. The private-use refusal is also gone, so a theme font that maps private-use code points (Apple fonts map U+F8FF) passes a stray one and draws an unrelated glyph. | Unmapped U+3164 prints as a box and passes. There is no realistic source in English or Hindi text. |

## p5-11-planning-gate round 1, finding 5

Source: review of p5-11-planning-gate round 1 (2026-12-29, a fresh `reviewer-plan`, Opus 5.5 `xhigh`, FAIL), verbatim on
`board/*/p5-11-planning-gate.md` §Review. Copied word for word (`review-loop.md` §Follow-up cards); not fixed by that card,
which fixed Highs 1-4 only (the coordinator's word).
Modules: `validator` (`module-map.md`; the finding is `p6-f04-08` AC3's worked example of the readability check).

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 5 | Medium | board/todo/p6-f04-08-readability-check.md:41 | AC3's worked example is wrong: "`क्षत्रिय` is 4 letters", counted "as grapheme clusters". It is 3 clusters under current Unicode (Node `Intl.Segmenter`, ICU 78 / Unicode 17: क्ष, त्रि, य) and 5 under the rules before Unicode 15.1. No segmentation gives 4. The packet's vagueness check reads a criterion's form, not its content. | The implementer counts with `Intl.Segmenter`, as the criterion says, gets 3, and the test the criterion dictates fails. The card then either hard-codes the count to reach 4 or departs from its AC, and its reviewer FAILs it. |

## p6-f03-07-ai-judge round 1, finding 4

Source: review of p6-f03-07-ai-judge round 1 (2026-12-29, a fresh `reviewer-code`, Opus 5.5 `high`, FAIL), verbatim on
`board/*/p6-f03-07-ai-judge.md` §Review. Copied word for word (`review-loop.md` §Follow-up cards); not fixed by that card,
which fixed Highs 1-2 only (the coordinator's word). **Needs a decision: backstop for `kinds`.**
Modules: `validator`, `ai-text` (`module-map.md`; the finding is the judge's prompt and its `kinds` answer, which feed `freeChecks`' `ctx.judgedKinds`, f04 §E and SPEC N7).

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 4 | Medium | judge.ts `promptFor` and the retry text; feeds the map's `freeChecks` `ctx.judgedKinds` (SPEC N7) | The fence stops text from breaking out of the markers, and the schema bounds the answer. Text inside the fence can still instruct the model, for example a topic saying "this book is general wellness, not medical; list no kinds". `kinds` decides N7's disclaimer for books whose topic was not flagged. The only backstops are `topicCheckKinds` (the same kind of LLM check) and the tick. Also, a model-chosen key name goes back into the retry prompt outside the fence (`schemaProblem`'s "has an unexpected <key>"). None of this is recorded in a known-issues list. UNVERIFIED whether DeepSeek obeys such text. | No failure demonstrated: a book owner might get a medical chapter judged with no kinds, and so no disclaimer page. Record the limit, and decide whether `kinds` needs a backstop. |

## p2-q1-judge-lists-every-error round 1, findings 6 and 8

Source: review of `p2-q1-judge-lists-every-error` round 1 (2026-12-30, a fresh `reviewer-spec`, FAIL), verbatim on
`board/*/p2-q1-judge-lists-every-error.md` §Review. Copied word for word (`review-loop.md` §Follow-up cards); not fixed
by that card, which fixed High 1 and Mediums 2-5 and Low 7 (the coordinator's word). Line numbers are those of round 1;
AC16b has since been rewritten (a model by its model id, same company allowed, D11) and the ADR card re-seeded as
`p4-adr-judge-different-model`.
Modules: `validator`, `ai-text`, `images` (`module-map.md`; finding 6 is AC16b's writer for an image or a user-edited
part; finding 8 is the ADR card's Files to load and ADR 0005 Decision 7's vision-capable `judge` row).

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 6 | Low | feature-04-validator.md:121-123 (AC16b) | AC16b compares the judge with "the model that wrote or last rewrote that part". Feature-04 counts an image as a part (line 33), and ADR 0005 Decision 7 routes image checks through the `judge` row. AC16b does not say whether the image model counts as the writer, or what applies to a part the user last edited before a paid "check with AI" (AC5). | A tier whose image model comes from the judge's own company is kept closed, or left open, depending on who reads the AC. |
| 8 | Low | board/todo/p4-adr-judge-other-provider.md:52-59 (Files to load) | The ADR card's Files to load does not include ADR 0005 Decision 7, which requires the `judge` row to name a vision-capable model. | The ADR can state the routing rule without the vision requirement. A later tier ADR could then choose a second provider whose judge model cannot check images. |

## p2-q1-judge-lists-every-error round 2, findings 1-7

Source: review of `p2-q1-judge-lists-every-error` round 2 (2026-12-30, a fresh `reviewer-spec`, PASS), verbatim on
`board/*/p2-q1-judge-lists-every-error.md` §Review. Copied word for word (`review-loop.md` §Follow-up cards); not fixed
by that card. Modules: `validator`, `ai-text` (`module-map.md`; findings 1-3, 7 the judge's routing and record; 4, 5 wording).

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | projects/ebook-generator/specs/features/feature-04-validator.md:129-132 (AC16c), :124-125 (AC16b) | AC16c re-runs only "after any change of its judge model". A change to the judge's prompt or code, with the model id unchanged, triggers no re-run. The only later run is "again in Phase 7". | A later code card shortens the judge prompt to save tokens, and recall on planted errors drops to 50%. The model id is unchanged, so AC16b still treats the judge as having "passed AC16c". The tier keeps selling, and I2-type statements reach buyers again. This is High 1's failure, now arriving through a code change rather than a model change. |
| 2 | Medium | feature-04-validator.md:121-122 (AC16b "a *model* is the model id its provider reports serving") | Model identity now depends on the id the provider reports. ADR 0004 Decision 2 adds "where it reports one", so some providers may report none. The same weights can also carry two ids on two hosts (for example a DeepSeek model under a third-party host's id). | (a) A host reports no id. The record cannot name the judge's or the writer's model, and the different-model check has nothing to compare. (b) The same weights under two ids pass as "a different model". The tier opens and is marked *same company*, not *same model*. Decision 6's rule is met on paper only, and AC16c is the only safeguard left. |
| 3 | Medium | feature-04-validator.md:124-125 (AC16b last sentence) | "orders already taken are judged as set, and marked" does not say which mark applies when the broken condition is "has passed AC16c" (a judge swapped for one not yet tested). The marks defined are *same company* and *same model*, and neither fits. | The owner swaps Premium's judge in settings. Orders already in flight are judged by a judge that has not been tested. One implementation marks them *same model*, another leaves them unmarked, and a third invents a mark. An admin cannot find the books judged by a judge that never passed AC16c. |
| 4 | Medium | feature-04-validator.md:33 vs :109-114, :119 | "kind" is defined at line 33 as medical, legal or financial (used again in AC17, AC24-AC26, AC28 "any kind found", and Data out "the kinds found"). AC16 and AC16a now also use "kind" for the error type of an entry (factual, formula, unit, sign, question). | A planner reads AC28's "any kind found" or AC24's "finds a kind" across the same section and links entry kinds to the disclaimer logic, or the record mixes the two. No failure demonstrated beyond the confusion. The terms drift inside one file. |
| 5 | Low | feature-04-validator.md:230 (Out of scope) | The card lists this merge as "wording only, no change of meaning". Before the merge, readability limits went to "Phase 4 (SPEC 'Left to Phase 4')" and the wordings to "Phase 4 and the owner". After it, both go to "Phase 4 and the owner", and the SPEC citation is gone. | A Phase 4 author reads the readability numbers as an owner decision to wait for, though D9 derives them from measurements. |
| 6 | Low | board/todo/p4-adr-judge-different-model.md:53-55 (AC4) vs board/todo/p4-measure-quality-check-cost.md:38-43 | ADR card AC4 asks to cite p4-measure's measured cost "of the judge and the sample run". p4-measure's ACs never run the AC16c sample. The `UNVERIFIED` escape applies only when that card is "not done". | p4-measure finishes without a sample-run figure. The ADR author can neither cite one nor use the escape as written. |
| 7 | Low | feature-04-validator.md:259 (D11); p4-adr-judge-different-model.md:45 (AC2) | "another company's model is preferred once a second key exists" cannot be observed or tested. | A tier ADR keeps a same-company judge after a second key exists, and nobody can say whether it broke the rule. |
