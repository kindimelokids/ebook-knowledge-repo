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
10. [Dependency conflicts](#dependency-conflicts) — none left: the milestone moves, the needs removed, the measures
11. [In-flight cards](#in-flight-cards) — what keeps running
12. [Next speed lever](#next-speed-lever) — the one screen line, and what is left to shorten it
13. [Decisions and accounting](#decisions-and-accounting) — owner decisions, edges cut and added, `p6-f03-08`, method
14. [Known-issues accounting](#known-issues-accounting) — the 20 lists, each loaded, and where each entry went

## Milestones at a glance

| | Delivers | Open cards | Chain to finish it, today | Its own cards on that chain |
|---|---|---|---|---|
| A | An English course book ordered in local mode, made in one attempt (DeepSeek, placeholder pictures), checked, saved, its PDF downloaded | 0 (`f02-17` merged) | **0** | 0 |
| B | How-to, case and picture books written, laid out, made in an attempt; the library: download link, book page, My Library (English, local) | 15 | **6** (8 before the re-module) | 6 |
| C | Sign-in, price held, test payment, sensitive tick and disclaimer pages, refunds, receipts, emails, deadlines, retries; case and picture off sale; version rules; remake a missing file | 47 | **25** (32) | 19 |
| D | Hindi and other languages: Hindi book PDFs, the language checks, fonts, app language, every word in both | 13 | **29** (37) | 5 |
| E | Admin screens, every end-to-end suite, monitoring | 21 | **41** (50) | 13 |
| F | Live on the owner's accounts and keys | 2 (rest not carded) | 1 | 1 |
| side | Factory cards and non-customer hardening | 36 | — | — |
| | | **134** | | |

"Chain to finish it" = the longest `depends_on` path of open cards ending at the milestone's last card (done cards
excluded), measured by `p5-a22-remodule-screens` on 2026-12-30 before (in brackets) and after it re-moduled every todo
screen card: words per feature folder (ADR 0011), `src/app` per route folder and root file (ADR 0013); open counts then.
B to E still run on one line of 41 cards, now through `orders`, `composition.ts`, `billing`, `admin` and `ui-kit`, not a
shared folder ([§Next speed lever](#next-speed-lever)). `p6-languages-catalogue-per-feature` (B) comes before every card
that names a catalogue folder.

## Picking cards

- Take a card on A's path whenever one is claimable; then a card beside A's path; then the next milestone's.
- Side cards run only when nothing on A's path is claimable. Eleven side cards touch a module A uses, and each
  `depends_on` the last A card on it, so `claim.sh` keeps them behind A ([§Side track](#side-track)).
- `claim.sh` compares module entries by prefix (`p0f-65`, landed; `claim-protocol.md` §Module exclusivity): a folder entry
  holds every path under it, compared on whole path segments, and a trailing `/` changes nothing. A card names its test files by path, never `ebook-app/test`.
- A split-code chain's scope is held until it merges (`claim.sh` exit 3): see [§In-flight cards](#in-flight-cards).

## A My first book, locally

**Delivers.** In local mode (`APP_MODE=local`) the owner fills the order form in English, chooses "Make my book" and
the order goes straight to generation, with no price and no payment. The book is an English course book (owner
decision "English only to start", 2026-12-30); a sensitive topic, a ticked "sensitive" box and any other type are
refused at the form, and a book the AI judge finds sensitive is not saved. One attempt writes it with DeepSeek (ADR
0004) and placeholder pictures (ADR 0005), renders it with Typst, runs the free checks and the AI judge (a failing part
is written again, at most 2 times), and saves it in the library; the order's page links to its PDF. A failure is shown
in plain words, with no retry, deadline, refund or email. Outside local mode "Make my book" does not exist and is
refused if called; on the no-network fake AI it is refused outside tests.

**Critical path** (each needs the one before it; about 3-4 hours a card, review included):

| # | Card | Why it is on the path | Hours |
|---|---|---|---|
| 1 | `f03-04-compose-course-book` (done) | `layout`: the course template and its picture places | 3-4 |
| 2 | `f03-05-render-screen-pdf` | `render`: the English screen PDF, its page count; refuses a missing Typst or font | 3-4 |
| 3 | `f03-10-attempt-makes-book` | `generation`: writes, illustrates and fits one attempt | 3-4 |
| 4 | `f03-17-one-attempt-in-the-worker` (new) | `start`, the checks, save or failure record, `status`, a crash after the save | 3-4 |
| 5 | `f02-17-local-order-makes-the-book` (new) | local accept with no payment, refused elsewhere and on the fake AI; the order's page | 3-4 |

**Beside the path** (each done): `f03-17a` (worker entry, `npm run dev`), `f02-16` (the form refuses
what A cannot make), `f08-12` (local download), `f03-17c` (real Typst in the worker), `f03-17b` (rewrite a failing part),
`f03-05b` (the approved course layout), `f02-18` (the author name, feature-02 D4).

All five steps are done and merged (2026-12-30, app master `c969741`; `f03-17b` too).
**ETA:** one step, 3-4 hours with its review. No card on the path exceeds a day.

**The owner's one-time setup** (before the demo; agents never edit `.env.local`, download a binary or copy a font):
1. In `ebook-app/.env.local`: `AI_LIVE=on`, with the DeepSeek key already there. Without it the web and the worker use
   the no-network fake (`src/app/ai.ts` `makeAi`), and `f02-17` refuses to make a book. Also `IMAGE_PROVIDER=placeholder`
   in `.env.local` (ADR 0005 Decision 6a): without it the worker stops at start, and `npm run dev` with it (`f03-17a`).
2. Typst 0.15.1 from its release archive `typst-x86_64-apple-darwin` (the one ADR 0003 pins by sha256; `brew install
   typst` gives 0.15.1 built from source, whose binary may not match the pin), at the path `f03-05`'s setting names.
3. The course theme's fonts: no font in the repo or in `node_modules` fits (only `next`'s single Geist weight), so copy
   `/System/Library/Fonts/Avenir Next.ttc` and `/System/Library/Fonts/Supplemental/Charter.ttc` (the theme's own faces,
   `course-workbook/tokens.md` §Type) into a folder outside git, named by `f03-05`'s setting. Their licences are not
   checked: this Mac only; production fonts are F's (ADR 0003 §Consequences, E24).

**Demo** (this Mac, after the setup): `npm run dev` in `ebook-app` (web and worker, local mode).
1. Open `/new` and fill an English course book (topic, tier, pages). A medical topic, the "sensitive" box ticked and a
   how-to book are each refused as not offered yet.
2. Choose "Make my book": the order's page shows "chapters k of n", "pictures k of m", then "Your book is ready".
3. Download the PDF from the link and open it: N to N+2 pages, placeholder pictures, the course template's faces.
4. `npm test` is green: `f02-17`'s tests show "Make my book" refused with `APP_MODE=production`, with it unset and on
   the fake AI; `f03-17`'s show a failed attempt's page naming the stage, and nothing retried.
One book's text costs about ₹0.6-11 at peak (`prototypes/ai-cost/README.md`); the DeepSeek balance was $0.43.

**What A leaves out, and who brings it back:**

| A's limit | Lifted by |
|---|---|
| a sensitive topic or ticked box refused (`f02-16` AC1); a judged sensitive kind not saved (`f03-17` AC5) | `f02-10-sensitive-tick-or-confirm`, `f04-05-disclaimer-page-added` (C) |
| course book only (`f02-16` AC2) | `f05-11-case-and-picture-off-sale` (C since the re-order: its AC3 refuses at C's quote and payment routes) |
| English book PDFs only; any book language but English refused at the form (`f02-16` AC2) | `f03-05a-render-hindi` (D) for the PDFs; the form's refusal has no lifting card yet: a D card on `orders` after `f03-05a` is owed (`known-issues-plans.md` §p5-replan-milestones-a-f.f2 finding 1). `f03-04` was built whole: no `f03-04a` |
| the local download route (`f08-12`) | `f08-04-download-a-version` (B), which removes it |
| one attempt, no deadline acts, no events (`f03-17`, `-17b`) | `f03-11`, `f03-12` (C), passing `f03-08`'s suite on 17's path |
| the run command stops when the worker exits (`f03-17a` AC4) | `f02-11-pay-accepts-order` AC5 (C): a worker that restarts |
| no price and no payment in local mode (`f02-17`) | `f02-09` to `-11` (C); the local accept stays local-only |
| the author name starts empty (the stand-in has no name) and has no cover-fit cap at the form (`f02-18`) | `f01-02` AC5, `f01-06` AC3 (C) for the name; the cap is not carded: feature-07 Q7, `layout`'s number (`known-issues-f02.md` §6) |

The map syncs the new cards owe (rows `generation`, `orders`, `library`, `app`; the author name's in rows 7-9, with
`accounts`) are in `known-issues-plans.md` §p5-replan-milestones-a-f.

## B My book types

**Delivers:** how-to, case and picture books written, laid out and made in an attempt (f05), shared front pages and the
disclaimer page drawn (`f04-02`); the library: download link, book page, My Library, a book being made in My Library
(f08, `f03-15`); the remake of a missing file is C's (it tells the user through C's `notifications`). English, local.
**Demo:** `f05-09`'s suite makes a book of each type; a Course book opens from My Library; download a version. Ordering a how-to, case or picture
book at the form waits on `f05-11` (C), which lifts `f02-16`'s Course-only refusal with the for-sale hold
(`known-issues-plans.md` §Round 2). Until C, a failed order shows in My Library both as "refunded" (`f08-06`) and with
its book "being made" (`f03-15`), and no refund is made: C's `f02-15` AC2 drops the book and refunds (G2). An
admin-refunded book's mark is E's `f11-05` AC2, which makes that state (from `f08-05` AC4, `f08-06` AC3).

**Path after the re-order:** A's `f02-17` → `f04-02` → `f05-02` → `f05-04` → `-06` → `-07` → `f03-15` → `f08-04` → `-05`
→ `-06`. **Chain 6** since the re-module (9 before), all B's: `f05-01` → `-03` → `-05` → `-07` → `-08` → `-09`; `f05-04` → `f03-15` → `f08-04` → `-05` → `-06` runs beside. **Beside:** `f05-01` → `-03` → `-05` (after
the `f03-01…m1` chain merges), `f05-08` → `f05-09`, `f08-01`. B waits on no later card.

## C Ready to sell

**Delivers:** sign-in by Google and email link (f01); the price shown and held, the sensitive tick or confirmation, test
payment that accepts the order (`f02-09` to `-12`); disclaimer pages and the named, readability and template checks
(`f04-02` to `-10`, `-12`); retries with time limits, deadlines and the delay notice (`f03-08`, `-11`, `-12`, `f02-13`,
`-14`, `f03-worker-adapters`); emails and in-app notices (`f03-09`, `-13`, `-14`); refunds and receipts (`f09-01` to
`-10`, `f02-15`), and a failed order leaving no book (`f02-15` AC2, from `f03-15`); a missing file remade from stored
content with an in-app notice (`f08-02`, `f08-07`, from B: `f03-09` makes `notify`). **Demo:** sign up by the email link (local mail log); order and pay on the fake provider; a medical
topic asks for the tick and gets a disclaimer page; stop the worker: the delay notice arrives, and at 24 hours the
order is refunded; a receipt is in the mail log; delete a stored file and see it remade, with an in-app notice.

**Path after the re-order:** B's `f08-06` → `f02-09` → `-10` → `-11` → `-12` → `f03-09` → `f03-12` → `f02-14` → `f09-03` →
`f02-15` → `f03-13` → `f03-14` → `f01-04` → `-05` → `-06` → `-07` → `f09-04` → `-05` → `-07` → `-08` → `-09` → `-10` →
`f08-07` → `f04-12` → `f05-11`. **Chain 25** since the re-module (32 before), 19 of them C's: `f02-12`, `f01-04`, `-05`, `-07` and `f08-07` left the path (`f02-11` → `f03-09`, `f03-14` → `f01-06` → `f09-04`, `f09-10` → `f04-12`). **Beside:** `f03-11` (after B's `f05-09`), `f03-08a` (the f03 suite's three fixes, after `f03-08…m1`), `f04-03` …
`-10`, `f04-07`, `f08-03` → `f08-08` (C since the re-order), `f09-01`, `-02`, `-06`, `f02-13`, `f01-01` … `-03`,
`f03-worker-adapters`, `f08-02` (after `f03-14`).

## D Hindi and other languages

**Delivers:** the writer keeps the book language (`f12-03`), the language checks (`f12-01`, `-02`, `f04-11`), theme fonts
that draw every character (`f12-04`), public pages and the app in the user's language (`f12-05` to `-08`), the
`f03-01…m1-gathered` fix chain (`.f1` in progress, `.f3`, `.f2`) and its `.m2`, and the Indian-language samples' index
(`p3-12…m4`). **Demo:** switch the app to Hindi, order a Hindi course book locally, open its PDF: Devanagari joined, ₹
drawn, the language check passed. **Path after the re-order:** the `f03-01…m1` chain (`.f1` in progress, `.f3`, `.f2`,
`.m2`; beside A) · `f03-05a` (step 6, after B's `f05-07`) · C's `f05-11` → `f04-11` → `f12-04`, `f12-01` · `f12-05` →
`-06` → `-07` → `-08`. **Chain 29** since the re-module (37 before), 5 of them D's; `f04-12` → `f04-11` now, not `f05-11` → `f04-11`. `f12-02` is E since the re-order (its AC5 re-runs E's
`f04-13` suite). **Owed:** the lift of A's English-only form refusal has no card ([§A](#a-my-first-book-locally)).

## E Admin and launch-ready

**Delivers:** the admin screens (`f11-01` to `-09`, `f08-09`, `f08-10`) and the three money-admin design leftovers
(`p3-05…m4`, `p3-06…m5`, `p3-07…m3`, before `f11-03`); every end-to-end suite (`f03-16`, `f04-13`, `f05-10`, `f08-11`,
`f09-11`, `f11-10`, `f12-09`); monitoring (not carded yet: the coordinator seeds it with the owner when C is half
done). **Demo:** sign in as the owner: change a tier's price, find an order, refund a book, see overdue orders and a
book's cost; one `npm test` run with nothing left in `tests/PENDING` is green. **Path after the re-module:** D's `f12-07`
→ `f11-01` → `-03` … `-09` → `f11-10` → `f08-09` → `-10` → `f08-11` → `f12-09`; `f03-16`, `f04-13`, `f12-02` beside.
**Chain 41** (50 before the re-module), 13 of them E's; `f12-08` runs beside E's admin cards. Every admin screen follows D, which puts `f11-10` and
`f08-11` on the path ([§Next speed lever](#next-speed-lever)).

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
| after A's last card on a module A uses (`depends_on` added) | `f02-01…m2`, `f02-05…m1`, `f02-05a…m1`, `f02-08…m1`, `f02-16…m1`, `f08-12…m1` after `f02-17`; `f02-migrations-path-bundles…m1`, `f02-pending-test-suites…m2`, `f03-17a…m1`, `f03-17c…m1` after `f03-17` (and so `f03-17a`); `f03-02…m1` after `f08-12` |
| after B's first card on a plans file | `p0f-55…m2` (`known-issues-plans.md`), `p0f-65…m2` (`milestones.md`) after `p5-reorder-milestones-b-to-e` |
| needed by a later milestone's card first | `f02-07…m2` before `f02-11` (C); `f04-01…m3` before `f01-06` (C) |
| any time | every `p0f-`, `demo-01…m1`, `p3-13…m1` and `…m2`, `f02-02…m3`, `f02-03…m1`, `f02-04…m1`, `f02-05a-start-up-test-tmpdir-race…m1`, `f02-05b…m1`, `f02-06…m1`, `f02-07…m3`, `f02-shared-test-postgres…m1`, `f02-tsconfig-tests…m1`, `f03-03…m1`, `f03-06…m1`, `f03-07…m1`, `f03-book-model-version-time…m1` |

No hardening card's finding changes what A does, so none is kept in A: each is a test pin, a race A's one user does
not meet (`f03-02…m1`), a Low or a test Medium of the form (`f02-08…m1`), or start-up tidying.

## Dependency conflicts

None. `p5-reorder-milestones-b-to-e` (2026-12-30, two rounds) took the eleven edges that made a card wait on a later
milestone (each outcome in its handoff log) and put every shared module's cards in milestone order, B first: C's chain
starts at `f02-09` after B's `f08-06`, D's `f04-11` after C's `f05-11`, E's `f11-01` after D's `f12-08`. A real test
need moved the waiting card to the later milestone (AC2), or was removed:

| Card | Move | Why |
|---|---|---|
| `f05-11` | B → C | AC3 refuses at C's quote and payment-start routes (`f02-09`, `f02-11`) |
| `f08-03`, `f08-08` | B → C | `f08-03` AC3, AC5 need C's record (`f04-07`) and `template` check (`f04-09`); `f08-08` needs `f08-03` |
| `f12-02` | D → E | AC5 re-runs E's `f04-13` suite |
| `f04-02` | C → B | scope: every B type card draws or tests its disclaimer page (`f05-02` AC1, AC4; `f05-04`, `-06`, `-07` AC1) |
| `f08-01` | need removed | AC4's user B and visitor made by its own test setup (owner-delegated 2026-12-30: recommended option) |
| `f01-06` | need removed | `f03-16` (E) runs after it, turning the stand-in back on with feature-01 Risk 3's local setting |
| `f03-15` | AC3, AC4 → C's `f02-15` AC2 | the drop needs `f02-15`'s failed mark; `f02-15` reaches `f03-15` (`.f1-f03-15-waits-on-failed-order`) |
| `f08-04`, `-05`, `-06` | needs removed | "pass unchanged" drops suites of C and E cards not yet built; `f08-05` AC3's record and `f08-06` AC3's dropped book come from each test's own setup (`.f1`) |
| `f08-05`, `-06` | `refunded-by-admin` clauses → E's `f11-05` AC2 | only `f11-05` makes the state; it reaches both (`.f1` round 1; owner-delegated) |
| `f08-07`, `f08-02` | B → C | `f08-07` AC1, AC3, AC4 extend `notify` and run the suites of C's `f03-09` (which creates `notifications`) and `f03-14`; `f08-02` tests them. `f08-07` sits after `f09-10`, before `f04-12`; `f02-09` follows `f08-06` (`.f2`) |

**Measured** (§Decisions and accounting, Method): direct edges to a later milestone 11 → 0; todo cards waiting on a later
milestone, directly or not, 35 → 0; collision pairs 425 → 422 (0 added; 3 writer pairs on `f03-11` ordered); no cycle. `.f1` (no `depends_on` changed): 0 → 0,
pairs 468 → 468 at its claim, 467 → 467 at its round-1 fix (another session's `c370db5c` ordered one pair), chains unchanged.
`.f2` (four `depends_on` edits): 0 → 0, 0 → 0, no cycle, pairs 468 → 468 at `ecb253d3` (`comm`: 0 added, 0 removed); B 10 → 9, C 33.

## In-flight cards

A has no open card (`f02-17` merged). The `f03-01…m1` chain's `.f1` (D) is in progress: finish it. Run `.f3`, `.f2` in side slots: the open
chain holds `writer`, which B's `f05-01`, `-03`, `-05` and D's `f12-03` need (`claim.sh` exit 3, not `depends_on`).

## Next speed lever

`p5-a22-remodule-screens` applied ADR 0011 and ADR 0013 (B 8 → 6, C 32 → 25, D 37 → 29, E 50 → 41). The 41-card line runs on `orders`,
`composition.ts`, `src/worker`, `billing`, `admin`, `ui-kit` and needs; one link holds only `catalogue/f04` (`f04-12` → `f04-11`, named in its Why). Left:

| Lever | Change | Saves |
|---|---|---|
| E's tail | `f08-09` waits on `f11-09` instead of `f11-10`, and `f11-10` on `f08-10` (the admin e2e after every admin screen) | E 1 |
| ADR 0011, ADR 0013 | applied (`p5-a22-remodule-screens`; README §Applied) | taken: 9 of E |
| `orders`, `composition.ts`, `admin` | split a domain module or composition (ADR 0011 `orders`, ADR 0013 composition rows, §Alternatives rejected) | not measured |

## Decisions and accounting

- **Milestone = the scope a card delivers**, not when it can start; conflicts are listed, not hidden.
- **Round 1 decisions** (coordinator, 2026-12-30, owner-delegated: recommended option): web and worker choose the AI by
  one rule, `makeAi`, and a real local book needs the owner's `AI_LIVE=on` (`f03-17a` AC2; `f02-17` AC2 refuses the
  fake outside tests, the simpler option); a ticked "sensitive" box is refused, not hidden (`f02-16` AC1); `f03-17` is
  split into `f03-17a` (worker entry, `npm run dev`), `f03-17` (the attempt) and `f03-17b` (rewriting, by data path);
  "English only to start" moves `f03-05`'s Hindi parts to `f03-05a` (D); `f03-05` AC5 refuses a missing Typst or font.
- **Round 2 decisions** (coordinator, 2026-12-30, owner-delegated): `f03-17c` wires the real `render` into the worker
  and calls `f03-05` AC5's check at start-up (17a leaves a named slot); A refuses any book language but English at the
  form (`.f2-english-only-in-a`). Round 2 split this card into `.f1-render-in-worker` and `.f2-english-only-in-a`.
- **Edge cut on A's path:** `f03-04` → `f02-12-order-record`, which only ordered `f03-04` on `languages` behind the payment
  chain; replaced by `f03-04` → `f02-08` (the last card before it on `languages`). No sign-in, Hindi or deadline edge was
  on A's path: `f03-05` and `f03-10` wait only on A's cards.
- **Edges added** (collision check): `f02-09` → `f02-17` (the C chain, and every card after it on `src/app`, `orders`,
  `languages`, follows A); `f03-17` → `f03-17a`, `f03-17c`; `f03-17c` → `f03-05`, `f03-17a`; `f03-11` → `f03-17b` (`generation`); `f03-05a` → `f05-07` (B's last
  card on `render`); the seven side cards above; `p0f-55…m2`, `p0f-65…m2` → `p5-reorder-milestones-b-to-e`.
- **Collision check:** for each A card and each other open card sharing a module (by prefix), one reaches the other
  through `depends_on`, or both are in flight: 0 pairs left; the same for `f03-05a` and the reorder card (script run on
  2026-12-30, after round 1). No cycle; every open card has a milestone.
- **`p6-f03-08`'s suite is C's.** Its tests for `f03-11` and `f03-12` drive `generation.start(spec, policy)`,
  `JobSucceeded`, the `endAt` timer and the seal (`tests/f03-generation/support.ts` `startJob`; `save.test.ts`), so
  neither card can close on one attempt without the policy. `f03-17`, `-17a`, `-17b` were seeded instead; C builds on them.
- **Whose name is on the book** (`p5-author-name-on-the-book`, owner-delegated 2026-12-30: recommended option, feature-02
  D4): `f02-18` (new, beside step 4) asks for it on the form; `f02-17` AC1 passes it as `jobSpec.author`; `f03-17` AC1
  requires it in `start` and sets `cover.author`. C: `f02-11` AC2, `f02-12` AC1, `f01-02` AC5 (`profile.name`), `f01-06`
  AC3 (the form's default), `f03-08…m1` AC3 (the suite's spec). Edges added: `f02-17` → `f02-18`; `f02-16…m1`, `f08-12…m1`
  → `f02-17` (collision check, script run 2026-12-30: 0 pairs left on `f02-18`'s modules). A's path stays 5 steps.
- **`p5-milestone-reorder` folded** into `known-issues-plans.md` (its purpose, M3 before M4, no longer exists); its
  re-ordering and its re-module seed are carried by `p5-reorder-milestones-b-to-e`.
- **Method:** depth = 1 + the deepest open card in `depends_on` (done cards excluded), as `measure.py` E1 counts it. On
  2026-12-30, re-measured from the board (`depends_on` only; todo, in-progress and review) by `p0f-65…m2-gathered`: 147 open
  cards (A 0, B 16, C 45 with `f03-08a`, D 13, E 21, F 2, side 50); chains B 9, C 33, D 38, E 51 (before the re-order: B 42, C 33, D 47, E 48).

## Known-issues accounting

`review-loop.md` §Finding every list, run on 2026-12-30 for A's cards (features 02, 03, 08; modules `layout`,
`languages`, `render`, `generation`, `app`, `orders`, `library`): the find returns 20 lists; `known-issues-rule.sh`
passes. "f" is a finding, "→ card" an AC or a Files to load row there; "dropped" ends with its reason. B to F cards keep
what their own plans gave them.

| List | Loaded | Each entry loaded: where it went |
|---|---|---|
| `adr/known-issues-adr.md` | §1, §3, §5, §6, §7 | §1 f3 → `f03-10` (frame sizes, loaded there); f4-f6 dropped: ADR wording and timing. §3 f3 → `f03-17` AC4, `f03-17a`; f5 → `f03-17a` AC4; f4, f6-f9 and its round-2 Low dropped: closure backlog (C), demo record, cost counts, evidence wording, sweep keys (C). §5 f1, f2 → `f03-17` (fenced deletes); f6 → `f03-17a` (migration order); f3-f5 dropped: payload retention (C), evidence, a blank line. §6 f6 → `f03-05` AC5; round 2 f1, f2 → `f03-05` AC3; f2-f5, f7 dropped: WeasyPrint, map wording (loaded by `f03-05`), decision count, render count, wrap cover (B). §7 → `f03-17` (timers are C's) |
| `architecture/known-issues-architecture-part2.md` | §1, §2, §6, §7, §8, §9, §10, §11, §12, §13, §14, §16, §17, §18 | §1 AC7 → `f03-17` AC2 (`versionTime`); its other rulings are in the map rows each card loads. §2 item 2 → `f03-17a`; item 3 → `f03-17` AC2; items 1, 4, 5 dropped: the worker's disclaimer check (`f02-11`, C), an unmerged branch since merged, `listFor` (B). §6 f4-f11 dropped: route-folder rules of ADR 0011 (proposed; A's cards hold `src/app` whole), ADR records. §7 f2 → `f03-17a` AC5; f3, f4 → `f03-17a` AC3; f5 dropped: no `_wiring` folder exists; f6 dropped: an edge record. §8, §9 dropped: route-split measures; carried by `p5-reorder-milestones-b-to-e`, `p5-a22-remodule-screens` (B). §10, §11, §14 → `known-issues-plans.md` §9 (map syncs) and `f03-17`, `f02-16`, `f02-17`; §11 f8 → `f03-17a`. §12 → `f03-17` AC2 (`standIn`). §13 dropped: ADR 0010 wording. §16, §17 → `f02-17`, `f03-17a` (test-file rules). §18 → `f03-17a` (`src/worker` holders ordered after it) |
| `architecture/known-issues-architecture.md` | §5, §6, §7, §9, §10, §11, §12, §14, §15 | §5, §7 (no module) dropped: gate-packet and done-card wording. §6 f1 → `f03-10` AC2; f2 dropped: a count. §9 f6 → `f03-10` AC1 (required places); f2-f5, f7-f9 dropped: surface records and e2e groups (E). §10 dropped: notice payloads (C), records. §11 item 7 → `f03-17a` AC3 (a `setup()` per module with tables); the rest dropped: payment and quote interfaces (C). §12 f7 → `f03-17` AC1 (times are `Date`); f5, f6, f10-f12 dropped: payment adapter, subscriptions (C), built exports. §14, §15 dropped: test-helper wording, `tsconfig` (side `f02-tsconfig-tests…m1`) |
| `plans/known-issues-plans.md` | whole | §1 read. §2 f8 and §4 f3, f6, f7 → this file (the method in prose, measured today, lists named here); §3 f2 → this card (every file it edits is in its `modules:`); §2 f6, f7, f9-f11, §3 f1, f3-f5 dropped: gate-packet records. §4 f5 dropped: `tests/PENDING` is the side card `f02-pending-test-suites…m2`'s; f8 dropped: split rule, since landed (`p0f-65`). §5, §6, §7, §10 → `p5-reorder-milestones-b-to-e`, `p5-a22-remodule-screens`. §8 dropped: feature-11 plan (E). §9 → the next card that holds the map |
| `prototypes/ai-cost/known-issues-ai-cost.md` | whole | f1-f4 → `f03-17` (loaded); none changes an A criterion: README wording only |
| `prototypes/print-files/known-issues-print-files.md` | whole | f2 → `f03-05` (loaded there: pictures and ICC); f1, f3-f5 dropped: print-file wording, B and F's |
| `prototypes/renderer-bench/known-issues-renderer-bench.md` | whole | f2 → `f03-05` AC4, `f03-05a` AC2; f1, f3, f4 dropped: cost and other engines' wording (the list has no row 5) |
| `specs/features/known-issues-f01.md` | §4, §5, §7 | all dropped: sign-in, its queues and records (C); A uses the local stand-in user |
| `specs/features/known-issues-f02.md` | whole | m3 → `f02-16` AC4; m1, m4, m8 dropped: no preview in A; m2, m7: credits (C); m5: template order; m6: the pages field, done (`f02-08`); m9: style presets (B). §4 f6 → `f02-17` (accept, book and start in one transaction); f4, f5, f7, Low f1 dropped: C's planning edges, done cards. §5 f6 (a) → `f02-17` AC5, (b) → `f03-17a` AC1; f7 → `f03-17a` AC2; f5 dropped: `next build` proof, side card `f02-05a…m1` |
| `specs/features/known-issues-f03.md` | whole | §2 f1.m2 → `f02-17` (refresh to the last state); m1, m2, m5, m9, f1.m1 dropped: retries, notices, credits (C); m3, m4: previews; m6: a trace. §3 f1.m3, m8 → `f02-17` AC3; m7, m11, f1.m4: traces and wording; m10: notices (C). §4 f4 → `f03-17a` AC2; f6, f9 → `f03-17` AC2, AC1; f5, f7, f8 dropped: done cards (`f03-03`, `book-model`), a count. §5 f3 and §8 f2 → `f03-17` (an orphan file in the local folder, accepted for A); §5 f4-f7, §8 f4-f6 dropped: done card's depth, fence clocks and `stop` (C), records. §6 f2, f3 → `f03-10` AC1; f4, §7 dropped: catalog prices (C, E). §9 f3 → `f03-17` AC4; f1, f2, f4, f5 dropped: the seal, `endAt` and `stop` (C) |
| `specs/features/known-issues-f04.md` | §4, §5, §6, §7, §8, §10 | §4 f8 → `f02-17` (ready shown on the page only); f12 → `f03-17b`; f4-f7, f9-f11, f13 dropped: disclaimer cards and calibration (C), built `freeChecks`. §5-§8 dropped: render fake, suites, language checks (C, D, E). §10, beyond the rule (`validator`), → `f03-17` AC5 |
| `specs/features/known-issues-f05.md` | §4, §5, §6 | §5 f5 → `f02-16`; §4 f6 → `f02-16` AC2 (course only, lifted by `f05-11`); the rest dropped: other types, costs, payment depth (B, C) |
| `specs/features/known-issues-f06.md` | skipped: names only features and modules this plan does not touch | — |
| `specs/features/known-issues-f07.md` | skipped: names only features and modules this plan does not touch | — |
| `specs/features/known-issues-f08.md` | whole | all dropped: print files, links, versions, remakes, suites (B, E); `f08-12` has no link (l1) and its route is removed by `f08-04`; §4 f5 → `known-issues-plans.md` §9 |
| `specs/features/known-issues-f09.md` | §4, §5 | all dropped: payments and refunds (C) |
| `specs/features/known-issues-f10.md` | skipped: names only features and modules this plan does not touch | — |
| `specs/features/known-issues-f11.md` | §4 | all dropped: admin (E); f2's stand-in user: `f02-17` AC4's test makes the other user's order itself |
| `specs/features/known-issues-f12.md` | §4 | all dropped: language checks, Urdu, app language (D) |
| `specs/known-issues-spec.md` | whole (read at every planning card) | all 18 dropped: SPEC and feature-file record edits for `p2-15` and `p2-20`, print page counts and covers (B, F); none changes an A criterion |

`p5-author-name-on-the-book` (2026-12-30) ran the find again for `orders`, `generation` and `accounts`: 20 lists, the rule
passes; the lists above stand for A's cards, and `f01-02`, `f01-06` keep feature-01's plan's accounting. The one entry
on an author name, `known-issues-f12.md` m5 (an author name in another script), is dropped: D's language checks.
