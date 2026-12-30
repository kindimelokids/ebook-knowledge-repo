---
id: feature-03-generation
title: Generate a book with progress, or return the credits
flow: F3
priority: must
status: draft
spec: ../SPEC.md
created: 2026-12-22
---

# feature-03 — Generate a book with progress, or return the credits

## INDEX
1. [User story](#user-story)
2. [Acceptance criteria](#acceptance-criteria) — the contract; read first
3. [States and edge cases](#states-and-edge-cases)
4. [Data in / data out](#data-in--data-out)
5. [Assumptions](#assumptions) — the author's, each with its one answer; not the owner's
6. [Out of scope](#out-of-scope)
7. [Open questions](#open-questions) — eight answered by the owner (2026-12-22, 2026-12-23); one owner-delegated; D1-D7 owner-delegated at planning; D8 by `p2-q2`, D9 by `p2-q3` (2026-12-30)
8. [Traceability](#traceability)

## User story

As a user who has paid for a book, I want to watch it being made, leave and be told when it is ready, and get my
credits or money back without asking if it cannot be made, so that I never pay for a book I do not receive.

## Acceptance criteria

Terms are in [GLOSSARY.md](../GLOSSARY.md). "Accepted" means the order was paid or its credits spent (F2,
F9); every time below counts from that moment. "Attempt" is the Glossary's: 1 first attempt plus up to 3 more, so
4 in all (R32). "Notice" means an email and an in-app notice, both in the user's app language (R5), both sent
within 1 minute of the event that causes them (owner 2026-12-23, Q8). "Running" means accepted and neither
delivered nor ended as in AC14 or AC15; an order is running from acceptance until one of those happens, and never
again after it.

### Progress

- **AC1** — Given a running order, when the user opens its progress page, then the page lists these stages, each
  marked done, in progress or to come: contents; chapters written, as "k of n" where n is the number of chapters
  in the book's contents; images made, as "k of m" where m is the number of images the app makes or restyles for
  the book; checking; making the four files; ready. A book with m = 0 shows no images stage.
- **AC2** — Given a running order's progress page open, when a stage changes its mark, a count goes up, or the order
  becomes ready (AC6) or ended (AC16), then the page shows the change within 10 seconds, without the user reloading it
  (D1).
- **AC3** — Given a running order, when the user closes the page or signs out and later signs in again while it
  is still running, then
  "My Library" lists the book as being made, with a link to its progress page, and that page shows the stage
  reached while the user was away: with no page open, the stages advance and the order ends by AC6 to AC17 exactly
  as with it open.
- **AC4** — Given an accepted order, running or not, when the user is on its progress page or its library entry, then no control
  cancels, pauses or changes the order, and at no point after acceptance does generation stop to ask the user
  anything (it never waits for the user).
- **AC5** — Given a running order accepted after the user's free preview of its contents and chapter 1 (R45),
  when its progress page first opens, then the contents stage shows done and chapters written shows at least "1 of n".

### Delivery

- **AC6** — Given an accepted order for N pages whose first attempt passes, when the book is delivered, then within
  30 minutes of acceptance "My Library" holds it as a version with a screen PDF, a print-ready PDF and an EPUB,
  each downloadable; the screen PDF, the print interior PDF and a fixed-layout EPUB each have N to N+2 pages (the
  wrap cover is not counted), and a reflowing EPUB carries the same content as the PDF (N3); and the progress page
  shows every stage done and "ready".
- **AC6a** — Given an accepted order, when its book is delivered on any attempt before 24 hours from acceptance,
  then it meets AC6's success state, except AC6's 30-minute limit when it is delivered after the 30-minute mark
  (AC13).
- **AC7** — Given a running order, when an attempt has finished writing, then the book is delivered only if that
  attempt passed the validator (F4), and the delivered version shows that it passed.
- **AC8** — Given an accepted order, when its book is delivered (on time or late), then the user receives a notice
  that the book is ready, naming the book and linking to it in "My Library"; the email is sent and the in-app
  notice is shown no earlier than the book appears in the library and within 1 minute after it.
- **AC9** — Given an order accepted after a free preview (R45), when its book is delivered and the validator
  passed the previewed chapter 1, then the book's contents list the previewed chapters and its chapter 1 is the
  previewed text.
- **AC10** — Given an order accepted after a free preview, when the validator fails the previewed chapter 1 within
  the full book, then that chapter is regenerated like any other failing part (R49), and the ready notice (AC8)
  tells the user that chapter 1 differs from the preview.

### Retries and the 30-minute mark

- **AC11** — Error path: given a running order, when an attempt cannot finish, or does not pass the validator
  after a failing part has been regenerated twice (R49), then, if the order is still running, a new attempt starts
  with no action from the user, up to attempt 4, and the progress page shows "attempt k of 4" with no technical
  reason. When attempt k (2 to 4) starts, every stage shows "to come" again and the counts start from 0, except
  the contents and chapter 1 a previewed order keeps (AC5) (D2). No attempt starts for an order that is not running.
- **AC12** — Error path: given an accepted order, when 30 minutes have passed from acceptance and it is neither
  delivered nor ended as in AC14 or AC15, then within 1 minute of that mark the user receives a notice that the book
  is delayed and will arrive, or be refunded, within 24 hours of the order; the progress page says the same; and
  attempts go on. An order delivered, or ended as in AC14 or AC15, before the 30-minute mark gets no delayed notice,
  and its progress page shows only that it is ready (AC6) or ended (AC16). An order that ends as in AC14 or AC15
  within that minute gets no delayed notice after its "could not be made" notice, and its page shows only that it
  ended (D3).
- **AC13** — Given an order already reported delayed (AC12), when an attempt passes before 24 hours from
  acceptance, then the book is delivered as in AC6 (except the 30-minute limit) with the ready notice of AC8.

### Final failure: credits back, money back

- **AC14** — Error path: given an order paid with credits, when attempt 4 fails, or 24 hours pass from acceptance
  with no book delivered, whichever comes first, then at that moment every credit spent on the order returns to
  the user's balance, each as the kind it was spent as, with no action from the user; credits that came from a
  plan's allowance never expire and are not reset at the month's end (R44); and the user receives a notice that the
  book could not be made and how many credits were returned.
- **AC15** — Error path: given an order paid per book, when attempt 4 fails, or 24 hours pass from acceptance
  with no book delivered, whichever comes first, then one refund of the full amount paid is issued at that moment, with no action from the user; and
  the user receives a notice that states the amount refunded and how long their bank may take to show it, as the
  chosen payment provider publishes it (for Razorpay: 3–5 working days at Razorpay, then 5–7 at the bank).
- **AC16** — Given an order, when it ends as in AC14 or AC15, then "My Library" holds no book, version or file from
  it; its progress page shows that the order ended and what was returned, beside the order's record, with no stage
  list (D4); the "could not be made" notice links to that page (D5); and nothing that existed before the order, a
  free preview included, is changed or removed.
- **AC17** — Error path: given an order with an attempt not yet finished, when the order ends as in AC14 or AC15
  (for example at the 24-hour mark), then that attempt is stopped at that moment (owner-delegated 2026-12-22:
  recommended option, Q9); no new attempt starts; the progress page shows no further "attempt k of 4" or stage
  change, only that the order ended (AC16); no book is delivered and no ready notice is sent: an order ends
  delivered or refunded, never both. A save of a book that passed the validator counts only if the library keeps it before the order's end is
  recorded at the mark (D6): one kept by then is delivered; one that comes after is refused, nothing of it stays, and
  the order is refunded.
- **AC18** — Given 100% of the accepted orders in a test run, including ones whose every attempt is forced to fail,
  when 24 hours have passed from each acceptance, then each has ended delivered (AC6, AC13) or refunded (AC14,
  AC15), none is still running, and none waited for the user.
- **AC19** — Given an accepted order still running, when the user deletes their account (F1), then the order still
  ends by AC6 to AC17, delivered or refunded, before the account, books and credits are deleted; a per-book
  refund it earns is issued, and a delivered book is not refunded because of the deletion.

### Writing

- **AC20** — Given an accepted order or a free preview, when its contents page is written, then with it the writer
  records, once, the book's *conventions*: every sign rule, symbol, unit, constant and formula the book uses, each with
  its meaning or value (a topic that uses none records that it has none); and, kept with the book but not printed, one
  line per section on what it teaches. Both belong to the contents page as a part (feature-04) and pass feature-04 AC31
  before any chapter is written. Every chapter's writing, rewriting with AI and fixing, and its judging and book-wide
  checks (feature-04 AC16, AC31 to AC34), is given the conventions; a previewed order keeps the preview's. For the
  topic of `prototypes/book-quality-review` (Class 10 physics, light) they include the sign rule for distances measured
  along the incident light. They add no AI call of their own (D8).
- **AC21** — Given an order or a free preview with a curriculum (feature-02 AC30), when its contents page is written
  (AC20), then the writer is given the chosen topics of the order's syllabus list version (feature-02 AC43), each with
  its name, unit, required or optional, and excluded items; and each section's line names the list ids of the topics
  it teaches, or marks the section *practice* (it practises earlier sections and teaches nothing new). Every required
  chosen topic is named by at least one line; an optional one may be; no line names a topic outside the chosen units.
  Every chapter's writing, rewriting with AI and fixing is given its sections' topics and their excluded items.
  feature-04 AC39 and AC40 check the contents before any chapter is written. Must pass, on feature-02-order-curriculum's
  example list (CBSE Class 10 Science 2026-27, Units III and IV): a line "2.1 Laws of refraction and refractive index"
  naming the topic "Refraction; laws of refraction, refractive index". Must fail (feature-04 AC39): no line naming it; a
  line with no list id that is not marked practice. A topic keeps its id across list versions (feature-04 D24). No AI
  call of its own (D9).
- **AC22** — Given any order or free preview, when its contents, chapters, rewrites or fixes are written, then the
  writer is given the order's region (feature-02 AC38) with its region sheet's values, or its name alone when it has
  no sheet, and the syllabus list's curriculum values, which win where both give a value (feature-04 AC43); the
  conventions (AC20) are built from them: each value the book uses that the list or the sheet gives is copied from it,
  the curriculum's winning, and feature-04 AC46 checks that before any chapter is written (feature-04 D21). Must pass:
  a book on the example list whose conventions carry "mains supply: AC 220 V, 50 Hz". Must fail (feature-04 AC46): its
  conventions carrying 230 V. Must pass: a book in a country with no sheet, written with the country's name alone. No
  AI call of its own (D9).

## States and edge cases

| State | What the user sees | Notes |
|---|---|---|
| empty | — | F3 starts only from an accepted order (F2); there is no empty progress page |
| loading | The progress page with stages marked to come | AC1 |
| partial / in progress | Stages done, in progress, to come; counts "k of n" and "k of m"; "attempt k of 4" after a failure | AC1, AC2, AC11 |
| delayed (30 min) | Notice and progress page: will arrive or be refunded within 24 hours | AC12 |
| error (recoverable) | Another attempt starts by itself | AC11; R49's regeneration within an attempt is not shown |
| error (fatal) | Notice: the book could not be made; credits returned or full refund issued, with the bank time | AC14, AC15, AC16 |
| success | Book in "My Library" with four files; ready notice | AC6, AC8 |
| after a free preview | Contents and chapter 1 shown done from the start; chapter 1 changed only if it failed | AC5, AC9, AC10 |
| user left the page | Library entry "being made" linking to the progress page | AC3 |

## Data in / data out

**In:** an accepted order (F2): topic, book type, language, tier, pages N (24 to 300, within the tier's maximum),
the optional extras, uploads and the disclaimer tick or confirmation; the curriculum, its list version and the region (feature-02 AC46); how it was paid (credits of each kind, or a
per-book payment and its amount); the free preview's contents, conventions (AC20) and chapter 1 when there was one.
**Out:** on success, one version in "My Library" with its validator pass and four files (F8); on final failure,
the credits returned or the refund issued, and nothing in the library. A notice in each case, and one at 30
minutes for an order still running then (AC12).
**Persisted:** the order's stage, attempt number and outcome survive the user leaving or reloading (AC3); the
returned credits and the refund's issue are kept with the order; the conventions and section lines (AC20), with each
line's topic ids (AC21), with the book.

## Assumptions

The author's, each with one real answer; none is an owner answer.

| # | Assumption | Why it has one answer |
|---|---|---|
| A1 | Notices go by email and in the app, in the app's language, for ready, delayed and failed alike | R17 and SPEC F3 give both channels for ready and delayed; R5 gives the language |
| A2 | Credits return as the kind they were spent as; allowance credits never expire once returned | R44 says so of allowance credits "returned after a failure", which includes F3's; other kinds keep their own rules (R22, SPEC Left to Phase 4) |
| A3 | Once an order is refunded, no attempt starts for it and none delivers it | SPEC F3 and N4: an order ends delivered **or** refunded; R32's retries are for an order not yet ended |
| A4 | m counts the images the app makes or restyles; uploads marked "keep original" are not counted | R19: those are not restyled, so no work shows for them |
| A5 | A previewed order shows contents and chapter 1 done at the start | R45: the paid book keeps them, so they are not made again |
| A6 | A stage with nothing to make is not shown: a book with m = 0 has no images stage (AC1) | Q5 shows stages as counts of work; "0 of 0" shows no work |

## Out of scope

- The order form, its price and the payment itself → feature-02, feature-09.
- What the validator checks, and the disclaimer page the AI judge may add before delivery (R36) → feature-04.
- Page layout by type and image making → feature-05, feature-06.
- The library, downloads and remaking a file that cannot be served → feature-08.
- Fixes after delivery, and their own refunds (R39, R41, R50) → feature-10.
- The admin's list of orders not ended after 30 minutes (N4's check) → feature-11.
- Which payment provider, and so its exact published refund time; how generation runs beyond one server request
  (`pdf-rendering` C1.1, C9.2) → Phase 4, SPEC [Left to Phase 4](../SPEC.md#left-to-phase-4).

## Open questions

**Kept by the owner, 2026-12-23:** at the Phase 2 sign-off the owner kept every answer marked "owner-delegated" below as their own ([SIGN-OFF.md](../SIGN-OFF.md) §1).

| # | Question | Blocks | Asked of the owner (2026-12-22 unless shown) | Answer |
|---|---|---|---|---|
| Q1 | Can a user cancel a book being made? | AC4 | yes | No cancel: it runs to delivery or automatic refund |
| Q2 | What does the user keep from a failed run? | AC16 | yes | Nothing: no partial book in the library |
| Q3 | How much of a per-book payment comes back? | AC15 | yes | The full amount paid; the owner bears the provider's kept fee and GST |
| Q4 | Validator fails the previewed chapter 1? | AC9, AC10 | yes | Regenerated like any part; the ready notice says it changed |
| Q5 | What does the progress page show? | AC1 | yes | Named stages with "k of n" counts |
| Q6 | Are retries shown? | AC11 | yes | Yes, as "attempt k of 4", no reason |
| Q7 | How fresh is the progress page? | AC2 | yes | A change shows within 10 seconds, no reload |
| Q8 | How soon is a notice sent after its event? | AC8, AC12, AC14, AC15 | on 2026-12-23 | Within 1 minute |
| Q9 | An attempt still running when the order ends at 24 hours? | AC17 | owner 2026-12-23 (delegated 2026-12-22, kept) | Recommended option: stopped at that moment (not left to finish and be thrown away) |

**Owner-delegated 2026-12-28: recommended option** (the owner's standing instruction; for the next bulk review),
taken by `p5-02-plan-f03-generation` from `known-issues-f03.md`, options weighed; none is the owner's own:

| # | Question | Blocks | Options weighed | Answer |
|---|---|---|---|---|
| D1 | Must the change to ready or ended show within 10 s too? (f1.m2) | AC2 | (a) yes, the same 10 s; (b) on the next reload only; (c) a separate bound | (a): the last change matters most to a user who is watching |
| D2 | What does the page show when attempt 2-4 starts? (m2) | AC11 | (a) stages to come again, counts from 0; (b) keep the counts; (c) hide counts | (a): each attempt makes the whole book again (cost-model §Refunds), so kept counts would be untrue |
| D3 | An order that ends inside the minute after the 30-minute mark? (m9) | AC12 | (a) no delayed notice after its "could not be made" notice, one state on the page; (b) send both | (a): the later, final fact wins; two notices contradict each other |
| D4 | Does an ended order's page keep its stage list? (f1.m3) | AC16 | (a) no: ended, what was returned and the record (A10 `#s-fatal`); (b) the frozen stage list too | (a): AC17 already says "only that the order ended"; owner 2026-12-24 put the record beside the refund |
| D5 | How does the user reach an ended order's page? (m8) | AC16 | (a) the "could not be made" notice, email and in app, links to it; (b) a past-orders list; (c) no path | (a): no new screen, and every failed order has that notice |
| D6 | The 24-hour mark passes while a passing book is being saved? | AC17 | (a) a save begun before the mark finishes and the order is delivered — conflicts with AC15 ("at that moment"), AC6a ("before 24 hours"), N4 (100% end within 24 hours) and Q9 (owner-kept: "stopped at that moment"); (b) the mark wins and a saved version is removed — needs a version deletion the core lacks; (c) the save is fenced at commit in `library` against a time fixed when it starts — withdrawn (fix card `.f2-fence-decides-outcome`): the job's end is decided elsewhere, so a version can commit as the order is refunded, and `stop` cannot fence; (d) one decider: the library keeps a save in its own short step; the order's end (the mark, `stop`, the last failure) first seals the job's saves in the library, which answers whether a version was already kept; whichever reaches the book first decides, and the other changes nothing (plan Risk 3, option (g)) | (d): it keeps Q9 and N4, which the owner kept and which outrank a delegated answer, and ends every order delivered or refunded, never both; (a) was this card's first answer (p5-02 round 1, High 2) and (c) its second (round 2, High 2), both withdrawn; a save inside the job's transaction (fix card `.f2` round 1) was withdrawn too, as it breaks the map's rule 9 |
| D7 | How many images does m (AC1) count for an order? (p5-02 round 2, High 1; its fix card's round 1, High 1) | AC1 | (a) a per-tier chapter cap so 1 + cap ≤ the tier's count T; (b) 1 + chapters + the tier's extras; (c) T as a floor, raised to 1 + chapters; (d) (c) with a chapter cap sized to I14's dear image price — none works for Basic; (e) (c) with an admin-set chapter cap K at `p4-08`'s planned chapters and an image-price ceiling on `p4-09`; (f) (c) with the ceiling only — no stated worst case | (e): m = max(T, 1 + chapters), chapters ≤ K (Basic 7, Premium 45), the cover and every chapter opener first, then section images in book order up to m; it keeps feature-05 AC21 and Q11 (owner-kept, which outranks a delegated count) and one price per tier (G6). Worst case a book: Basic 8 images, ₹5.26-37.68; Premium 46, ₹30.27-216.66 (I14). At I14's dear price both tiers lose money on it (Basic up to ₹53.82 against ₹23, Premium ₹292.36 against ₹122), so `p4-09`'s model must cost at most ₹0.85 an image, or the admin lowers K and T; T and K are admin-set catalog data; options and costs in plan Risk 18 |
| D8 | What does the writer fix once for the whole book, and who is given it? (`p2-q2` AC1; owner-delegated 2026-12-30: recommended option, by `p2-q2`, not `p5-02`) | AC20 | (a) the conventions (sign rules, symbols, units, constants, formulas) and a line per section, written with the contents, checked before chapter 1 and given to every chapter's writing and checks; (b) the conventions only, overlap judged from headings alone ("Power" and "Electric power" may read as two topics); (c) nothing fixed, contradictions found only after writing, each costing a chapter's regeneration | (a): I1 broke a convention the book never fixed; fixed before chapter 1, every chapter is written to it and checked against it (feature-04 AC32), and the line per section lets feature-04 AC31 see two sections teaching one thing; it adds no AI call |
| D9 | How is a syllabus turned into the outline, and how does the region reach the writer? (`p2-q3` AC2, AC5; owner-delegated 2026-12-30: recommended option, by `p2-q3`) | AC21, AC22 | (a) each section line names the list topic ids it teaches, so coverage is checked without an AI (feature-04 AC39), and the writer gets the topics, excluded items, region values and curriculum values; (b) the writer plans freely and an AI matches sections to topic names afterwards — a missed match costs a contents rewrite, and names in other languages match poorly; (c) the topic list only, no ids — the same, with no record of which section covers what | (a): coverage of I3 and I4 becomes a count over ids, the AI judge only checks that a section teaches what its ids say, and region values are given, not guessed (feature-02 D7, D8) |

## Traceability

| AC | Source |
|---|---|
| AC1 | SPEC F3 step 1; R17; owner 2026-12-22 (Q5); A4; A6; owner-delegated 2026-12-28 (D7) |
| AC2 | owner 2026-12-22 (Q7); owner-delegated 2026-12-28 (D1) |
| AC3 | SPEC F3 step 2; R17; N4 |
| AC4 | owner 2026-12-22 (Q1); R24 ("generation never waits for the user"); N4 |
| AC5 | R45; A5 |
| AC6 | SPEC F3 success; N2; R18; N3; R9; R20; feature-08 Q1 (four files; the print interior counted, GLOSSARY) |
| AC6a | SPEC F3 success; R32; N4 |
| AC7 | SPEC F3 step 3; F4 success; R10 |
| AC8 | R17; R5; A1; owner 2026-12-23 (Q8) |
| AC9 | R45 |
| AC10 | R45; R49; owner 2026-12-22 (Q4) |
| AC11 | R32; R49; owner 2026-12-22 (Q6); A3; owner-delegated 2026-12-28 (D2) |
| AC12 | SPEC F3 failure modes; R32; N4; A1; A3; owner 2026-12-23 (Q8); owner-delegated 2026-12-28 (D3) |
| AC13 | R32; N4 |
| AC14 | R12; R32; R40; R44; A1; A2; owner 2026-12-23 (Q8) |
| AC15 | R12; R32; R40; owner 2026-12-22 (Q3); owner 2026-12-23 (Q8); `payments-india` C6.1 (CONFIRMED) |
| AC16 | owner 2026-12-22 (Q2); owner 2026-12-24 (record beside the refund, HANDOFF); owner-delegated 2026-12-28 (D4, D5) |
| AC17 | N4; R32; A3; owner-delegated 2026-12-22 (Q9); owner-delegated 2026-12-28 (D6) |
| AC18 | N4; R32; R40 |
| AC19 | R48; R14; SPEC F1 failure modes |
| AC20 | SPEC F3, F4 steps; R10; `prototypes/book-quality-review` I1, I8; feature-04 AC31 to AC34; owner-delegated 2026-12-30 (D8) |
| AC21 | SPEC F3 steps; R51, R52; `prototypes/book-quality-review` I3, I4; feature-02 AC30, AC43; owner-delegated 2026-12-30 (D9; feature-02 D5 to D7) |
| AC22 | SPEC F3 steps; R54; `prototypes/book-quality-review` I5; feature-02 AC38, AC45; owner-delegated 2026-12-30 (D9; feature-02 D8; feature-04 D21, AC46) |
