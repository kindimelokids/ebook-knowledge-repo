# Milestones A-F — the board in delivery order

> Written by `p5-replan-milestones-a-f` (2026-12-30) on the owner's decision of 2026-12-30, in chat: "Yes, re-plan to
> milestones A–F". The owner first runs the product end to end on this Mac for their own use, and deploys later;
> English first, other languages later; the essentials first. It replaces M1-M5 (`p5-speedup-milestones`, 2026-12-29).
> Every open card carries `milestone:` A, B, C, D, E, F or `side`. Card ids drop the `p6-` prefix below.

## INDEX
1. [Milestones at a glance](#milestones-at-a-glance) — what each delivers, card counts, measured chains
2. [Picking cards](#picking-cards) — A first; side only when nothing on A's path is claimable
3. [A My first book, locally](#a-my-first-book-locally) — the path, its steps, the demo, what A leaves out
4. [B My book types](#b-my-book-types)
5. [C Ready to sell](#c-ready-to-sell)
6. [D Hindi and other languages](#d-hindi-and-other-languages)
7. [E Admin and launch-ready](#e-admin-and-launch-ready)
8. [F Live](#f-live)
9. [Side track](#side-track) — factory cards and non-customer hardening
10. [Dependency conflicts](#dependency-conflicts) — eleven edges where a card waits on a later milestone
11. [In-flight cards](#in-flight-cards) — what keeps running
12. [Next speed lever](#next-speed-lever)
13. [Decisions and accounting](#decisions-and-accounting) — edges cut and added, `p6-f03-08`, known issues, method

## Milestones at a glance

| | Delivers | Open cards | Chain to finish it, today | Its own cards on that chain |
|---|---|---|---|---|
| A | An English course book ordered in local mode, made in one attempt (DeepSeek, placeholder pictures), checked, saved, its PDF downloaded | 8 | **5** (`f02-08`, the sixth, closed 2026-12-30) | 5 |
| B | How-to, case and picture books; library versions, book page, My Library, remake, download link (English, local) | 20 | 46 | 10 |
| C | Sign-in, price held, test payment, sensitive tick and disclaimer pages, refunds, receipts, emails, deadlines, retries | 41 | 37 | 22 |
| D | Hindi and other languages: the language checks, fonts, app language, every word in both | 14 | 51 | 5 |
| E | Admin screens, every end-to-end suite, monitoring | 21 | 52 | 11 |
| F | Live on the owner's accounts and keys | 2 (rest not carded) | 1 | 1 |
| side | Factory cards and non-customer hardening | 43 | — | — |
| | | **149** | | |

"Chain to finish it" = the longest `depends_on` path of open cards ending at the milestone's last card (done cards
excluded; [§Decisions and accounting](#decisions-and-accounting)). B, D and E are long today because of the edges in
[§Dependency conflicts](#dependency-conflicts); `p5-reorder-milestones-b-to-e` re-orders them and measures again.

## Picking cards

- Take a card on A's path whenever one is claimable; then a card beside A's path; then the next milestone's.
- Side cards run only when nothing on A's path is claimable. Seven side cards touch a module A uses, and each
  `depends_on` the last A card on it, so `claim.sh` keeps them behind A ([§Side track](#side-track)).
- `claim.sh` compares module entries by prefix (`p0f-65`, landed): a folder entry holds every path under it, compared on
  whole path segments, and a trailing `/` changes nothing. A card names its test files by path, never `ebook-app/test`.
- A split-code chain's scope is held until the chain merges (`claim.sh` exit 3): the open `f03-01…m1-gathered` chain
  holds `writer`, which no A card touches, but B's `f05-01`, `-03`, `-05` and D's `f12-03` wait for it.

## A My first book, locally

**Delivers.** In local mode (`APP_MODE=local`) the owner fills the order form in English, chooses "Make my book" and
the order goes straight to generation, with no price and no payment. The book is a course book; a sensitive topic and
any other type are refused at the form. One attempt writes it with DeepSeek (ADR 0004) and placeholder pictures (ADR
0005), renders it with Typst, runs the free checks and the AI judge (a failing part is written again, at most 2 times,
inside the attempt), and saves it in the library; the order's page links to its PDF. A failure is shown in plain words,
with no retry, deadline, refund or email. Outside local mode "Make my book" does not exist and is refused if called.

**Critical path** (each needs the one before it; about 3-4 hours a card, review included):

| # | Card | Why it is on the path | Hours |
|---|---|---|---|
| 0 | `f02-08-form-complete-and-pages` (done 2026-12-30) | the complete order; the last card before `f03-04` on `languages` | done |
| 1 | `f03-04-compose-course-book` | `layout`: the course template and its picture places | 3-4 |
| 2 | `f03-05-render-screen-pdf` | `render`: the screen PDF and its page count | 3-4 |
| 3 | `f03-10-attempt-makes-book` | `generation`: writes, illustrates and fits one attempt | 3-4 |
| 4 | `f03-17-one-attempt-in-the-worker` (new) | checks, save, failure record, `start` and `status`, the worker entry, `npm run dev` | 3-4 |
| 5 | `f02-17-local-order-makes-the-book` (new) | local accept with no payment, refused elsewhere; the order's page | 3-4 |

Chain: 5 cards in `todo/`: **about 15-20 hours** of serial work; `f03-04` is claimable now.

**Beside the path** (done before step 5 needs them, at no extra time): `f02-16-form-refuses-what-a-cannot-make` (new;
after `f03-04` on `languages`) and `f08-12-download-the-pdf-locally` (new; after `f02-16` on `src/app`).

| Step | Claimable together (`claim.sh` permitting) |
|---|---|
| 1 | `f03-04` (claimable now: `f02-08` is in `done/`) |
| 2 | `f03-05`, `f02-16` |
| 3 | `f03-10`, `f08-12` |
| 4 | `f03-17` |
| 5 | `f02-17` |

**Demo** (this Mac): `npm run dev` in `ebook-app` (web and worker, local mode, the DeepSeek key in the AI settings).
1. Open `/new` and fill an English course book (topic, tier, pages). A medical topic is refused as not offered yet, and
   so is a how-to book.
2. Choose "Make my book": the order's page shows "chapters k of n", "pictures k of m", then "Your book is ready".
3. Download the PDF from the link and open it: N to N+2 pages, placeholder pictures, the course template.
4. With the AI key removed, a new order's page says "Your book could not be made" and names the stage; nothing retries.
5. `npm test` is green; `f02-17`'s tests show "Make my book" refused with `APP_MODE=production` and with it unset.
One book's text costs about ₹0.6-11 at peak (`prototypes/ai-cost/README.md`); the DeepSeek balance was $0.43.

**What A leaves out, and who brings it back:**

| A's limit | Lifted by |
|---|---|
| a sensitive topic refused (`f02-16` AC1) | `f02-10-sensitive-tick-or-confirm` (C) |
| course book only (`f02-16` AC2) | `f05-11-case-and-picture-off-sale` (B) |
| the local download route (`f08-12`) | `f08-04-download-a-version` (B), which removes it |
| one attempt, no deadline acts, no events (`f03-17`) | `f03-11`, `f03-12` (C), passing `f03-08`'s suite on 17's path |
| the run command stops when the worker exits (`f03-17` AC5) | `f02-11-pay-accepts-order` AC5 (C): a worker that restarts |
| no price and no payment in local mode (`f02-17`) | `f02-09` to `-11` (C); the local accept stays local-only |

The map syncs the new cards owe (rows `generation`, `orders`, `library`) are in `known-issues-plans.md`
§p5-replan-milestones-a-f.

## B My book types

**Delivers:** how-to, case and picture books written, laid out and made in an attempt (f05), case and picture off sale
outside local mode, shared front pages; the library: download link, book page, My Library, versions and their rules,
remake a missing file, a book being made in My Library (f08, `f03-15`). English, local. **Demo:** order one book of
each type locally; open each from My Library; download a version; delete a stored file and see it remade.

**Path today** (B's own cards, by depth in the open graph): `p5-reorder-milestones-b-to-e` (first; planning, runs
beside A) · `f05-01` → `f05-03` → `f05-05` (after the `f03-01…m1` chain merges) · `f05-02` · `f03-15` · `f08-02` ·
`f08-01` · `f05-11`, `f08-03` → `f05-04` → `f05-06` → `f05-07` → `f05-08`, `f08-04` → `f05-09`, `f08-05` → `f08-06` →
`f08-07` → `f08-08`. **Chain today 46**, 10 of them B's: `f05-02`, `f03-15`, `f08-01`, `f08-03` and `f05-11` wait on C,
D or E cards ([§Dependency conflicts](#dependency-conflicts)). **Beside:** nothing until A ends.

## C Ready to sell

**Delivers:** sign-in by Google and email link (f01); the price shown and held, the sensitive tick or confirmation, test
payment that accepts the order (`f02-09` to `-12`); disclaimer pages and the named, readability and template checks
(`f04-02` to `-10`, `-12`); retries with time limits, deadlines and the delay notice (`f03-08`, `-11`, `-12`, `f02-13`,
`-14`, `f03-worker-adapters`); emails and in-app notices (`f03-09`, `-13`, `-14`); refunds and receipts (`f09-01` to
`-10`, `f02-15`). **Demo:** sign up by the email link (local mail log); order and pay on the fake provider; a medical
topic asks for the tick and gets a disclaimer page; stop the worker: the delay notice arrives, and at 24 hours the
order is refunded; a receipt is in the mail log.

**Path today:** `f02-09` → `-10` → `-11` → `-12` → `f03-09` → `f03-12` → `f02-14` → `f09-03` → `f02-15` → `f03-13` →
`-14` → (B's `f03-15`) → `f01-04` → `-05` → `-06` → `-07` → `f09-04` → `-05` → `-07` → `-08` → `-09` → `-10`, then
`f04-12` behind E's `f11-01` to `-09` and D's `f04-11`. **Chain today 37**, 22 of them C's. **Beside:** `f03-08` (in
review), `f09-01`, `f04-02`, `f03-11`, `f01-01` to `-03`, `f04-03` to `-10`, `f02-13`, `f09-02`, `f03-worker-adapters`.

## D Hindi and other languages

**Delivers:** the writer keeps the book language (`f12-03`), the language checks (`f12-01`, `-02`, `f04-11`), theme fonts
that draw every character (`f12-04`), public pages and the app in the user's language (`f12-05` to `-08`), the
`f03-01…m1-gathered` fix chain (`.f1` in review, `.f3`, `.f2`) and its `.m2`, and the Indian-language samples' index
(`p3-12…m4`). **Demo:** switch the app to Hindi, order a Hindi course book locally, open its PDF: Devanagari joined, ₹
drawn, the language check passed. **Path today:** the chain `.f1` → `.f3` → `.f2` → `.m2` (`writer`; beside A) ·
`f12-03` · `f04-11` → `f12-01` → `f12-02` · `f12-04` · `f12-05` → `-06` → `-07` → `-08`. **Chain today 51**, 5 of them
D's (`f04-11`, `f12-02` and `f12-05` wait on E's).

## E Admin and launch-ready

**Delivers:** the admin screens (`f11-01` to `-09`, `f08-09`, `f08-10`) and the three money-admin design leftovers
(`p3-05…m4`, `p3-06…m5`, `p3-07…m3`, before `f11-03`); every end-to-end suite (`f03-16`, `f04-13`, `f05-10`, `f08-11`,
`f09-11`, `f11-10`, `f12-09`); monitoring (not carded yet: the coordinator seeds it with the owner when C is half
done). **Demo:** sign in as the owner: change a tier's price, find an order, refund a book, see overdue orders and a
book's cost; one `npm test` run with nothing left in `tests/PENDING` is green. **Path today:** `f11-01` → … → `-10` ·
`f08-09` → `-10` → `-11` · `f12-09` last. **Chain today 52**, 11 of them E's.

## F Live

`p4-07-vercel-pdf` (does the host finish a 200-page book) and `p4-09-image-consistency` (the image model; the owner's
image-price question). Not carded yet: the owner's payment, Google sign-in, email, image-model and hosting accounts and
keys (ADR 0002), and the switch from fakes to them; the coordinator seeds those with the owner when E's path is half
done. **Demo:** a real payment on the live site buys a book that arrives in My Library within 30 minutes.

## Side track

The 18 `p0f-` factory cards, `demo-01…m1`, `p3-13…m1` and `…m2`, and the 22 `.mN-gathered` hardening cards of shipped
code. None changes what A shows, so no demo depends on them; they run only when nothing on A's path is claimable.

| Rule | Cards |
|---|---|
| after A's last card on a module A uses (`depends_on` added) | `f02-01…m2`, `f02-05…m1`, `f02-05a…m1`, `f02-08…m1` after `f02-17`; `f02-migrations-path-bundles…m1`, `f02-pending-test-suites…m2` after `f03-17`; `f03-02…m1` after `f08-12` |
| needed by a later milestone's card first | `f02-07…m2` before `f02-11` (C); `f04-01…m3` before `f01-06` (C) |
| any time | every `p0f-`, `demo-01…m1`, `p3-13…m1` and `…m2`, `f02-02…m3`, `f02-03…m1`, `f02-04…m1`, `f02-05a-start-up-test-tmpdir-race…m1`, `f02-05b…m1`, `f02-06…m1`, `f02-07…m3`, `f02-shared-test-postgres…m1`, `f02-tsconfig-tests…m1`, `f03-03…m1`, `f03-06…m1`, `f03-07…m1`, `f03-book-model-version-time…m1` |

No hardening card's finding changes what A does, so none is kept in A: each is a test pin, a race A's one user does
not meet (`f03-02…m1`), a Low or a test Medium of the form (`f02-08…m1`), or start-up tidying.

## Dependency conflicts

Eleven `depends_on` edges, all shared-module serialisation from the feature plans' order, make a card wait on a card
of a later milestone (34 cards wait through them). `p5-reorder-milestones-b-to-e` (B's first card) removes or replaces
each; A has none.

| Card | Waits on | | Card | Waits on |
|---|---|---|---|---|
| `f05-02` (B) | `f04-02` (C) | | `f05-11` (B) | `f04-12` (C) |
| `f05-09` (B) | `f04-07` (C) | | `f08-01` (B) | `f11-01` (E) |
| `f03-15` (B) | `f03-14` (C) | | `f04-12` (C) | `f04-11` (D) |
| `f08-03` (B) | `f04-12` (C) | | `f01-06` (C) | `f03-16` (E) |
| `f04-11` (D) | `f11-09` (E) | | `f12-02` (D) | `f04-13` (E) |
| `f12-05` (D) | `f08-10` (E) | | | |

## In-flight cards

| Card | Milestone | Advice |
|---|---|---|
| `f02-08-form-complete-and-pages` (done 2026-12-30, while this card ran) | A | nothing: A's step 1 is free |
| `f03-08-attempt-policy-tests` (review, round 2) | C | finish this round, then stop: its suite is C's (the policy) |
| `f03-01…m1-gathered.f1-all-caps-english` (review) | D | finish this round; then run `.f3`, `.f2` in side slots rather than pause: the open chain holds `writer`, which B's writer cards need |

## Next speed lever

`src/app` (map choice A22) and `languages` put most screen cards of B to E on one line. ADR 0011 (proposed) narrows
`languages` per feature; once the owner accepts it, `p5-a22-remodule-screens` (seeded by `p5-reorder-milestones-b-to-e`
AC5) re-modules the cards. A is not on that line: its three `src/app` cards are off its critical path.

## Decisions and accounting

- **Milestone = the scope a card delivers**, not when it can start; conflicts are listed, not hidden.
- **Edge cut on A's path:** `f03-04` → `f02-12-order-record`, which only ordered `f03-04` on `languages` behind the payment
  chain; replaced by `f03-04` → `f02-08` (the last card before it on `languages`). No sign-in, Hindi or deadline edge was
  on A's path: `f03-05` and `f03-10` wait only on A's cards.
- **Edges added** (collision check): `f02-09` → `f02-17` (the C chain, and every card after it on `src/app`, `orders`,
  `languages`, follows A); `f03-11` → `f03-17` (`generation`); the seven side cards above.
- **Collision check:** for each A card and each other open card sharing a module (by prefix), one reaches the other
  through `depends_on`, or both are in flight: 0 pairs left (script run on 2026-12-30).
- **`p6-f03-08`'s suite is C's.** Its tests for `f03-11` and `f03-12` drive `generation.start(spec, policy)`,
  `JobSucceeded`, the `endAt` timer and the seal (`tests/f03-generation/support.ts` `startJob`; `save.test.ts`), so
  neither card can close on one attempt without the policy. `f03-17` was seeded instead; `f03-11` and `-12` build on it.
- **`p5-milestone-reorder` folded** into `known-issues-plans.md` (its purpose, M3 before M4, no longer exists); its
  re-ordering and its re-module seed are carried by `p5-reorder-milestones-b-to-e`.
- **Known-issues lists:** the find returned 20 lists, and each one's INDEX was read. Loaded in full, for A's modules:
  `known-issues-adr.md` §3 (findings 3 and 5 → `f03-17` AC3, AC5; 4 and 6-9 stay with their cards) and §5 (→ `f03-17`
  Files to load: fenced deletes); `known-issues-f02.md` §5 (finding 6 → `f02-17` AC5, `f03-17` AC4; 5 and 7 stay with
  `f02-11`); `known-issues-f03.md` §4 (finding 4 → `f03-17` AC4; 5-9 stay with their f03 cards);
  `known-issues-architecture-part2.md` §11, §14 (map rows behind → `known-issues-plans.md` §p5-replan-milestones-a-f);
  `known-issues-plans.md` §4-§7 (→ `p5-reorder-milestones-b-to-e` AC5). Skipped: every other section, each naming only
  modules A does not touch or already accounted by the feature plan of the card that carries it; this card changes no
  existing card's criteria.
- **Method:** depth = 1 + the deepest open card in `depends_on` (done cards excluded), as the previous version of this
  file and `prototypes/app-route-split/measure.py` E1 count it. Counts on 2026-12-30: 149 open cards (A 8, B 20, C 41,
  D 14, E 21, F 2, side 43), after `p5-milestone-reorder` was folded and `f02-08` closed.
