# Phase 2 sign-off — what the owner reviews and decides

> The owner's sign-off of SPEC.md and the twelve feature files is the Phase 2 gate. This page lists what that sign-off
> must look at: the answers the writers took on the owner's behalf, the conflicts only the owner can settle, and the
> SPEC.md edits that follow once they are settled. Written by `p2-15`.
> **Decided by the owner on 2026-12-23** (asked with `AskUserQuestion`; answer "Accept all"): every delegated answer
> in §1 is kept, and every conflict in §2 takes its recommended option. `p2-20` made the §3 edits.
> **Signed off by the owner on 2026-12-23** (asked with `AskUserQuestion`; answer "Sign off"): SPEC.md and the twelve
> feature files as `p2-20` left them. **Phase 2 gate passed.** The Medium and Low cards wait (§4).
> Last updated: 2026-12-30 by `p0f-55-lean-review.m2-gathered` (the decision's date in §4's note); before it by
> `p0f-55-lean-review.m1-gathered` (a dated note under §4); before it by
> `p5-10-pre-build-coordinator-edits` (§6, Phase 5's delegated decisions; a note under §2's X11).

## INDEX
1. [Conflicts and gaps to settle](#2-conflicts-and-gaps-to-settle) — §2; decide these first, each has a recommendation
2. [Delegated answers to review](#1-delegated-answers-to-review) — §1; keep each, or pick another option
3. [SPEC.md and feature-file edits that follow](#3-specmd-and-feature-file-edits-that-follow) — §3; made by one card after §1 and §2
4. [Medium and Low cards](#4-medium-and-low-cards) — §4; what waited and what went with §3, and the 2026-12-29 note: folded into known-issues lists
5. [Rests on Phase 4](#5-rests-on-phase-4) — §5; not for the owner to decide now
6. [Phase 5 delegated decisions](#6-phase-5-delegated-decisions) — §6; the plans' choices taken on autopilot, for the owner's next bulk review

## 1. Delegated answers to review

On 2026-12-22, and again on 2026-12-23, the owner told the sessions to take the recommended option for each open
choice. 43 answers were taken that way. Each is marked "delegated" in [ANSWERS-F01-F06.md](ANSWERS-F01-F06.md) and
[ANSWERS-F07-F12.md](ANSWERS-F07-F12.md), and each card's handoff log has the options weighed and the reason. None is
the owner's own answer until the owner keeps it here. **Owner 2026-12-23: all 43 kept.**

| Feature file | Delegated answers | Count |
|---|---|---|
| 01 accounts | D1 void a waiting password sign-up · D2 tell of a refunded debit in advance · D3 sign-up credits when usable | 3 |
| 02 order | D1 the sensitive tick keeps the preview · D2 a preview counts from its request · D3 the topic check cannot run: refuse with "try again" (owner-delegated 2026-12-28: recommended option) | 3 |
| 03 generation | Q9 an attempt running when the order ends is stopped | 1 |
| 04 validator | D1, D4 parts not rewritten give warnings · D2 order-date disclaimer wording · D3 previewed parts not judged again · D5 "never regenerated" is for the order's version only | 5 |
| 05 book types | D1 back cover · D2 cases by category · D3 an overflow grows its place · D4 extras per chapter 3/1/5/3/4 · D5 page sizes · D6 case headings from the topic check · D7 captions · D8 copyright page · D9 every case in the contents | 9 |
| 06 images | O19 low-resolution warning at the largest place · O20 where a few-words upload goes · O21 a retired model remakes every image | 3 |
| 07 editor | Q12 a "keep original" swap joins the draft · Q13 only the rewritten part is judged | 2 |
| 08 library | D1 spine text from 80 pages · D2 downloads free and unlimited · D3 the print interior's pages · D4 a later download retries · D5 what made each version | 5 |
| 09 payments | Q12 pay again while pending · Q13 24-hour notice for every plan · Q14 a late failed payment takes nothing · Q15 one mandate per plan · Q16 a plan payment after cancel is refunded | 5 |
| 10 fixes and refunds | D1 protected parts are not judged | 1 |
| 11 admin | 12 prices above zero · 13 a refunded book's fixes · 14 order-date disclaimer wording · 15 an admin credit return closes the window · 16 no pay-back while a run may pay it | 5 |
| 12 languages | 11 English set apart is allowed · 12 every disclaimer approved in nine languages before launch | 2 |

*Added 2026-12-29 (p5-09 seeding, plan `plans/feature-02-order.md` Risk 9):* feature 02 D3 was delegated on 2026-12-28, after the 2026-12-23 sign-off, so it is not among the 43 the owner kept; it waits for the owner's next bulk review.

## 2. Conflicts and gaps to settle

Each row is a place where two answers, or an answer and SPEC.md, cannot both hold, or where a writer found a question
no one asked. The recommendation is `p2-15`'s. **Owner 2026-12-23: the recommended option on every row, X1 to X11.**

| # | What clashes | Options | Recommended, and why |
|---|---|---|---|
| X1 | An admin-triggered fix after the windows that fails: feature-11 answer 2 (what was paid returns, as in F10) against feature-10 O10 (nothing returns automatically; the admin decides). Both are the owner's own answers | (a) feature-10 O10; (b) feature-11 answer 2 | (a): the admin can already refund any book at any time (feature-11 answer 1), so nothing is lost, and an old book's automatic refund may have to come back as credits (answer 10). Card `p2-12-feature-11-admin.m4-admin-fix-after-7-days` closes with it |
| X2 | Disclaimer wording in nine languages: feature-11 answer 5 (the admin writes all 27 texts; never translated) against feature-12 answer 6 (the admin writes one, the app translates it into eight, the admin approves or edits each). Both the owner's | (a) feature-12 answer 6; (b) feature-11 answer 5 | (a): nothing is used until the admin approves it, as in (b), and feature-12 answer 12 already requires all 27 approved before launch; the admin writes one text instead of 27. With (a), feature-11 AC28 changes |
| X3 | A blank page in the print interior: feature-05 Q10 (owner: no blank page is ever added) against feature-08 D3 (delegated: a blank page in the back cover's place, so the interior keeps N to N+2 pages). D3 also puts a title page in the front cover's place, beside feature-05 Q8's title page | (a) keep D3 as the print interior's one exception to Q10, and let D3's title page be Q8's; (b) the interior drops the cover pages, N − 2 pages, and the shortest book becomes 26 pages (KDP's minimum is 24); (c) a notes page instead of the blank | (a): it keeps N3 and R11 as they are and prints like an ordinary book; Q10 was asked about chapter starts. Card `p2-09-feature-08-library.f1-print-interior-covers.m2-interior-vs-screen-pages` goes with it |
| X4 | Feature-05 D1 gives the back cover a description written with the book, but feature-07 does not let the user edit it, and KICKOFF §3's editable list does not name it | (a) editable like chapter text, free; (b) not editable | (a): it is the user's book to sell (R21), and a wrong description cannot be fixed otherwise; it changes C5 and feature-07 |
| X5 | A fix's content checks: feature-04 AC3 validates a whole-book fix like a new book (every part judged, failing parts regenerated), while feature-10 D1 and AC13 list a content-check failure in a part the fix may not change (the user's own edits it was not asked to change, O5) as a warning, and never regenerate that part | (a) feature-10's rule for content checks; (b) feature-04's | (a): feature-10 O5 is the owner's own answer, and (b) would replace the user's text. Feature-04 AC3 changes. The template check is X11 |
| X6 | A retired image model: feature-06 O21 remakes every image on the next swap or fix, but feature-07 AC24 and AC25 (swaps) and feature-10 (fixes) do not say so | (a) both files take O21's rule, with the notice and free cancel; (b) keep O21 to feature-06 | (a): otherwise a swap under a retired model has no defined result |
| X7 | Covers in the print PDF: feature-12 AC14 still places the covers inside the print PDF, against feature-08 D3 (covers only on the wrap) | (a) feature-12 follows feature-08 | (a): one layout for every language. Card `p2-09-feature-08-library.f1-print-interior-covers.m1-feature-12-print-covers` |
| X8 | Picture-book extras: feature-05 Q6 puts them once at the end, while feature-04's check expects extras after every chapter and SPEC F2 step 2 says "after each chapter" | (a) the check and F2 follow Q6 | (a): Q6 is the owner's own answer. Card `p2-06-feature-05-book-types.m1-picture-extras-per-book` |
| X9 | A previewed part that fails the validator in the paid book: feature-02 Q1 (AC23) and feature-03 Q4 (AC10) regenerate it and tell the user, while feature-04 Q2 and AC7 never regenerate the previewed parts, so a failure on their own content or pages fails the attempt (and, after 4, the order is refunded). All three are the owner's own answers | (a) regenerate the failing previewed part and tell the user (feature-02 Q1, feature-03 Q4); (b) never regenerate it; the attempt fails (feature-04 Q2, AC7) | (a): two of the three answers say so, the user gets their book instead of a refund for a part that could be fixed, and the ready notice already tells them it differs from the preview. Feature-04 AC7 and its D3 change: the previewed parts are still not regenerated for book-wide checks (repetition is fixed in the later chapter), only for a failure on their own content or pages |
| X10 | A plan payment still pending at account deletion and confirmed after it: feature-09 Q16 (delegated, AC29) refunds it, cancels its mandate and tells the user by email, while feature-01 Q10 (owner, AC28) keeps no address or number after the final message; feature-01 D2 tells of an announced debit in advance for that reason | (a) refund it and cancel its mandate with no message after deletion; the deletion screen and the final message say in advance that a payment still pending will be refunded if it is confirmed, as D2 does for a debit; (b) keep the address until every pending payment settles, then send a notice; (c) refund it silently, with nothing said in advance | (a): it keeps the owner's Q10 and follows D2's pattern; (b) re-decides Q10; (c) leaves a refund the user cannot explain. Feature-01 AC19, AC21, AC22 and AC28 and feature-09 AC29 change |
| X11 | The template check in a fix: feature-04 AC3 (through AC2) and D4 make a template difference on a page the fix did not touch a warning, while feature-10 AC13 counts "every page matching the type's template" among the whole-book checks that decide the result | (a) feature-04 D4: a difference on an untouched page is a warning, and every page the fix changes must match; (b) feature-10 AC13: every page must match, so a fix fails on a page the user saved past a warning | (a): R28 lets the user save past a template warning, and under (b) a fix of chapter 5 would fail, and refund the book, because of the user's own chapter 3. Feature-10 AC13 changes |

*Note 2026-12-29 (`p5-10`, known-issues-spec `p2-15.m5`, carried by `plans/feature-04-validator.md` Risk 8):* X11 as written
holds for a one-chapter fix (feature-04 AC3 through AC2, D4). A whole-book fix is validated as feature-04 AC1, where every
page decides, so option (a) as kept extends D4 to whole-book fixes too: a difference on a page the fix did not change is a
warning, and every page it changes must match (*owner-delegated 2026-12-29: recommended option*, the reading `p2-15.m5`
gives; feature 10's plan applies it).

## 3. SPEC.md and feature-file edits that follow

`p2-15` does not change behaviour in SPEC.md or any feature file's criteria (its card's scope). Once §1 and §2 are
settled, one card, `p2-20-spec-reconcile`, makes these edits, with its own review; then the owner signs off.

**SPEC.md**

- Scope, R9, F3 step 4, F7 success, F8 and the glossary's "Version": four files per version, not three (feature-08 Q1).
- N3: the print-ready PDF is the print interior, as settled by X3 (feature-08 D3).
- N5: pages the user saved past a template warning, and pages a rewrite or fix did not touch, are not counted (R28,
  feature-04 D4, as X11 settles).
- N6 and F7 ("validated as in F4"): in a rewrite or fix only the part it may change is judged (feature-04 D1,
  feature-07 Q13).
- N4: a fix of an already-refunded book that ends unfixed, with nothing returned, counts as ended (feature-11
  answer 13; card `p2-12-feature-11-admin.m7-n4-refunded-fix`).
- F1 and R48: deletion cancels every mandate of the plan, a pending payment's included; a plan payment confirmed
  after deletion is refunded, and the user is told as X10 settles; an announced debit is not taken (feature-01 Q1,
  Q10, D2; feature-09 Q15, Q16).
- F2 step 2: the extras' numbers per chapter, once at the end for picture books (feature-05 Q6, D4); the style field
  and uploads (feature-06 O1, O2, O10, O16, O17).
- F3: retries and attempts stop when the order ends (feature-03 Q9); F3, F7 and F10 may cite R44 (the writer's
  reading of R44, not an owner answer).
- F5: the four templates, front pages, page sizes, back cover, wrap cover and spine (feature-05; feature-08 D1, D3).
- F6: drop "rewritten with AI" from the trigger (feature-06 O8); O15's exception to the failure path.
- F11: "the plan" (feature-09 Q4); the billing-country power (Q5); prices above zero (feature-11 answer 12);
  preset styles (feature-06 O13).
- C4: a book's image model is fixed at order and replaced only when retired (feature-06 O21). C5: as X4 settles.
  C7: the app's own 24-hour notice for every plan (feature-09 Q13).
- Glossary: part, kind, theme, preset style, paid swap, retired model, running (an order), balance, allowance,
  billing country, mandate, renewal, pending, active / ending / paused, app language, book language.
- TRACEABILITY.md: answers that add a behaviour cite their ANSWERS id (for example "feature-06 O6") instead of a new
  R-id, so no requirement has two names.

**Feature files** (criteria change only through `p2-20`)

- feature-01: AC19 and AC21 cancel every mandate of the plan, a pending payment's included (feature-09 Q15); AC19,
  AC22 and AC28 as X10 settles.
- feature-04 AC3 (X5); AC7 and D3 as X9 settles; its extras check for picture books (X8).
- feature-07: AC24 and AC25 take O21 (X6); the back-cover description, if X4 is (a); AC15 cites feature-04 D2 for the
  disclaimer wording (card `p2-08-feature-07-editor.m6-disclaimer-wording-version`).
- feature-09: AC29 as X10 settles.
- feature-10: AC13 as X11 settles; fixes under a retired model (X6); AC24 and AC28 also close windows on an admin refund and an admin
  credit return (feature-11 answers 13 and 15; feature-10 O11, O12); AC30 as X1 settles.
- feature-11: AC26 as X1 settles; AC28 as X2 settles.
- feature-12: AC14 (X7); AC25 and AC26 as X2 settles.

## 4. Medium and Low cards

The reviews filed about 140 Medium and Low cards (`p2-….m<n>-…`). A Medium or Low finding never blocks a gate
(`review-loop.md`). The ones named in §2 and §3 close with `p2-20`. Every other one stays in `todo/`, and is done
before the Phase 5 planning card of its own feature file, so a plan is never cut from a file with a known gap.

> **Note 2026-12-29 (`p0f-55-lean-review.m1-gathered`), added below the signed text, which stays as signed:** the
> owner's decision of 2026-12-27 (lean review; recorded 2026-12-28 as the "Lean review" row of `board/HANDOFF.md` §Decisions;
> corrected 2026-12-30 by `p0f-55-lean-review.m2-gathered`, this note said "of 2026-12-28", the row's date) replaced
> "stays in `todo/`, and is done before the Phase 5 planning card". The 155 open `p2-…` cards were folded, unchanged,
> into `features/known-issues-f01.md` to `-f12.md` and `known-issues-spec.md`, and left `todo/` by `release.sh --folded`
> (`p0f-56`). Planning reads those lists and turns each entry into a code card's criterion or a spec edit, or drops it
> with a reason (`factory/standards/review-loop.md` §Follow-up cards); no card waits.

## 5. Rests on Phase 4

- Whether required images on every picture-book page and case page fit N1's ₹10 for a Basic book (feature-05 Q11;
  card `p2-06-feature-05-book-types.m3-required-images-vs-n1`).
- Whether IngramSpark prints A4 and 8.5 × 8.5 in (feature-05 D5, `UNVERIFIED`).
- N1 measured in each of the nine languages (feature-12 answer 10).

## 6. Phase 5 delegated decisions

Each plan of Phase 5 took these on the owner's autopilot instruction (HANDOFF §Decisions 2026-12-28), each "owner-delegated
2026-12-28 (or -29): recommended option" with the options weighed in its source. None is the owner's until kept here; the
owner's next bulk review keeps each or picks another option. Added by `p5-10-pre-build-coordinator-edits`, 2026-12-29.

| Plan | Decision | Source |
|---|---|---|
| f02 | D3 the topic check cannot run: refuse with "try again" — already in §1 (note of 2026-12-29) | `plans/feature-02-order.md` Risk 9 |
| f03 | D1 ready or ended shows within 10 s too | feature-03 D1 |
| f03 | D2 attempts 2-4 show the stages again, counts from 0 | feature-03 D2 |
| f03 | D3 no delayed notice after its "could not be made" notice | feature-03 D3 |
| f03 | D4 an ended order's page shows the end, what was returned and the record, not the stages | feature-03 D4 |
| f03 | D5 the "could not be made" notice links to the order's page | feature-03 D5 |
| f03 | D6 the 24-hour mark during a save: one decider, `generation`'s job row, with `library.seal` (answer (d)) | feature-03 D6; plan Risk 3 (g) |
| f03 | D7 pictures: m = max(T, 1 + chapters) with an admin-set chapter cap K and `p4-09`'s price ceiling (option (e)) | feature-03 D7 |
| f03 | Risk 18 the weighing behind D7: at I14's dear price both tiers lose money on the worst-case book (≈ ₹0.73/picture hosted ceiling) | plan Risk 18; `architecture/cost-model.md` §10 |
| f09 | D1 a pending payment ends by the provider's answer; the app sets no timer | feature-09 D1; plan Risk 3 |
| f09 | Risk 2 the core runs on the fake provider; Razorpay test mode is a later switch-in card | plan Risk 2 |
| f09 | Risk 3 = D1 (when a pending payment ends) | plan Risk 3 |
| f09 | Risk 4 every captured payment gets a receipt at capture | plan Risk 4 |
| f09 | Risk 5 `pay` takes `item` (topic, tier); `billing` names it on its own receipts | plan Risk 5 |
| f09 | Risk 8 `billing` sends the owner alert by `messaging.send` to `OWNER_ALERT_EMAIL` | plan Risk 8 |
| f01 | D4 a new account's language is the one the sign-up screen was shown in | feature-01 D4; f02 plan Risk 14 |
| f01 | Risk 16 "send a new link" uses the one-time record's reference, never the address in a URL | plan Risk 16 |
| f01 | Risk 17 at 24 hours the link's address is blanked by an `accounts.links` job; a tombstone with no personal data stays | plan Risk 17 |
| p5-10 | On erasure a kept payment's `item` keeps `tierId` and has its `topic` blanked (not the whole `item` dropped), so the receipt line keeps the tier; feature-01 AC30 | `architecture/account-deletion.md` `billing_payments` row; known-issues-f09 §p5-05 round 1 finding 6 |
| f11 | Risk 1 the core admin: guard, prices with T and K, orders and refunds, not-ended list, cost per book, owner's refund calls, billing country | plan Risk 1 |
| f11 | Risk 2 an admin refund past the provider's age mark is refused with the reason | plan Risk 2 |
| f11 | Risk 3 a refund of the admin's own book is refused (AC19 later) | plan Risk 3 |
| f11 | Risk 4 the admin refund is decided in `orders.adminRefund`, under the order's lock | plan Risk 4 |
| f04 | D6 an MCQ has exactly one correct option | feature-04 D6 |
| f04 | D7 the judging of the content as delivered sets the disclaimer page's kinds | feature-04 D7 |
| f04 | D8 sentence and word length measured over a chapter's running text | feature-04 D8 |
| f04 | D9 a pair's limits: the 90th percentile of good at-level chapters, kept only if 90% of harder ones exceed one | feature-04 D9 |
| f04 | D10 a page that differs from its template fails the attempt; it is not regenerated | feature-04 D10 |
| f05 | D10 m = max(T, R); case and picture books built now, held off sale by `p6-f05-11` until the owner picks their price, page range or picture count. **Plainly: case and picture books lose money at every listed image price** (break-even ₹0.10-0.48 a picture) | feature-05 D10; plan Risk 4 |
| f05 | D11 a continuation page is text only | feature-05 D11 |
| f05 | D12 G8: text in ink is black; text reversed out of a ground stays as the themes draw it | feature-05 D12; plan Risk 1 |
| f08 | D6 the 15 minutes bound a link's opening, not the download's end | feature-08 D6; plan Risk 7 |
| f08 | D7 a delivered book whose order the admin refunded stays listed, marked "refunded" | feature-08 D7; plan Risk 8 |
| f08 | Risk 1 the core carries My Library, the book page, the link, the remake, the rules across versions and the admin's two F8 parts | plan Risk 1 |
| f08 | Risk 2 the rules across versions are built in `library` now | plan Risk 2 |
| f08 | Risk 3 a link is a row per link, its token kept only as a hash | plan Risk 3 |
| f08 | Risk 4 the local signed address falls back to a random key per process | plan Risk 4 |
| f08 | Risk 5 a remake counts 1 + 3 attempts on the file row, with a deadline at 30 minutes | plan Risk 5 |
| f08 | Risk 10 card 04's author at Sonnet `high` (security). Risks 6 and 9 are not delegated choices (a coordinator edit; the terms page is the owner's before launch); 7 and 8 are D6 and D7 | plan Risks 6-10 |
| f12 | Risk 1 another script in generated text: a sentence-level `language` check on prose (spec edit AC22) | plan Risk 1 |
| f12 | Risk 2 "set apart" is quotation marks, brackets and table cells | plan Risk 2 |
| f12 | Risk 3 the writer turns every non-0-9 digit into 0-9 | plan Risk 3 |
| f12 | Risk 4 `compose` drops bidi embeddings, overrides and isolates; keeps the marks | plan Risk 4 |
| f12 | Risk 5 the real render is proved by `p6-f12-04`, not by `validator` | plan Risk 5 |
| f12 | Risk 6 a visitor's choice is a `lang` cookie for a year | plan Risk 6 |
| f12 | Risk 7 wrongly joined letters: a fixed sample per script, plus the native speaker (spec edit AC18) | plan Risk 7 |
| f12 | Risk 8 an edit may hold what the theme's fonts draw (AC23) | plan Risk 8 |
| f12 | Risk 9 AC26a: the six wordings tested to exist; approval on the Phase 7 checklist | plan Risk 9 |
| f12 | Risk 10 Hindi and Marathi in one book: out of scope | plan Risk 10 |
| f12 | Risk 13 production fonts: a pre-launch item, like `p4-07` | plan Risk 13 |
| f12 | Risk 21 the `language` rule's shape: structural, N = 3. It narrows owner answer 3: whole English sentences in list items, headings, options and captions, sentences of under 3 counting words and an unterminated tail pass in a Hindi book | plan Risk 21; known-issues-f12 §round 2 finding 3 |
