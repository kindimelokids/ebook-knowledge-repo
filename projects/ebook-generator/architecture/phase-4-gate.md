# Phase 4 gate packet: what was decided, what the owner decides, what stays open

> Card `p4-12-architecture-gate`, written 2026-12-29 by the orchestrator (session s-Prashants-MacBook-Pro-fe54cef2).
> KICKOFF §7: the Phase 4 gate is **review plus prototypes pass**. The owner decided on 2026-12-28 that it passes with
> `p4-07` and `p4-09` deferred until before launch (`board/HANDOFF.md` §Decisions, row "Phase 4 gate passes…").
> **The gate is not passed by this file.** Only the owner's answers to §1 and §2 pass it; they are recorded in
> `board/HANDOFF.md` §Decisions. Paths below are under `projects/ebook-generator/` unless they start with `factory/`.

## INDEX
1. [Owner decisions needed now](#1-owner-decisions-needed-now) — read first: the one-sitting list
2. [Owner-delegated choices to accept or change](#2-owner-delegated-choices-to-accept-or-change) — every Phase 4 autopilot answer
3. [What Phase 4 decided](#3-what-phase-4-decided) — one line per done card, its document and status
4. [Risks R1-R6 after Phase 4](#4-risks-r1-r6-after-phase-4) — settled or open, and who settles each
5. [Deferred by owner decision](#5-deferred-by-owner-decision) — `p4-07` hosting, `p4-09` image provider
6. [Cheap or free next measurements](#6-cheap-or-free-next-measurements) — what each costs and settles
7. [Known-issues lists and open follow-ups](#7-known-issues-lists-and-open-follow-ups) — what Phase 5 must read
8. [Questions for later: owner, lawyer, accountant, providers](#8-questions-for-later) — not needed for the gate
9. [Gate check](#9-gate-check) — closures, definition-of-done checks, test results

## 1. Owner decisions needed now

Each line: the question, the options, the recommendation, and where it is argued. Answer each; "accept" takes the
recommended or provisional option.

| # | Decision | Options (recommended in bold) | Where |
|---|---|---|---|
| G1 | **Accept ADRs 0001-0008** (all `proposed`; `proposed` becomes `accepted` at this gate, with the owner) | **accept all** · accept with named changes · send one back | `adr/INDEX.md` header; §3 below |
| G2 | **Accept or change the owner-delegated choices** in §2 (D1-D10), as a batch or one by one | **accept all** · change named ones | §2 |
| G3 | **N1 (≤ ₹10 to make a Basic book) fails at peak on text alone**: planning mean ₹10.98 (₹0.58-17.27), 5 of 8 types over; off-peak mean ₹5.49 | **keep N1 as the target and measure ADR 0004's B1-B4 first (§6, ≈ $0.25)** · relax N1 · run Basic off-peak only | `architecture/cost-model.md:25-28` (§Answers) |
| G4 | **₹20 Basic loses money hosted at 100 books a month** (₹37.79 to make: the $25 database alone is ₹23.4 a book); locally it is a 43% margin | **set prices from §8 of the cost model once hosting (`p4-07`) is measured; plan with the 50% local figures** · keep "about ₹20" · price now on hosted figures | `architecture/cost-model.md:29`, :176-193 |
| G5 | **Price per tier, at a target margin** (before GST, local, planning mean): Basic ₹16 / **₹23** / ₹29 at 30 / **50** / 60%; Premium ₹86 / **₹122** / ₹154; hosted at 1,000 a month Basic ₹25 / ₹35 / ₹45, Premium ₹95 / ₹135 / ₹171; in $ Basic $0.65 / $0.96 / $1.25, Premium $1.45 / $2.14 / $2.79 | pick a margin, or say "decide at launch" | `architecture/cost-model.md:169-193` (§Prices the owner could set) |
| G6 | Cost-model OQ1-OQ3 (delegated; repeated as D6-D8): free sign-up credits **0**, Basic plans **5 images**, **one price per tier** | **accept** · change | `architecture/cost-model.md:240-266` |
| G7 | **Send the printer question** (colour PDF, CMYK or RGB, K-only text, ICC, JPEG quality) to Pothi, Notion Press and one more | **owner sends it as written** · shorten it · not yet | `prototypes/print-files/README.md:114-142` (§The question for the print services) |
| G8 | **Coloured small headings in print** (IngramSpark: print text ≤ 24 pt in 100% black; a 17 pt accent heading failed row 9) | **(a) every template's text ≤ 24 pt in black ink** · (b) print interior differs from the screen PDF in text colour only · (c) do not apply IngramSpark's rule | `board/done/p2-09-feature-08-library.m1-small-text-black-vs-template.md:31-36` (now `specs/features/known-issues-f08.md:41`); `adr/0003-render-engine.md:78` |
| G9 | **OQ-D1** (card AC3): a pack payment pending at account-deletion confirmation, confirmed later: refund in full, or deliver its credits? | **refund in full (the map's provisional choice; accept = no change)** · deliver credits (changes only `billing.handleProviderEvent` and the screen's wording) | `architecture/account-deletion.md:261-265`; `architecture/deletion-payments.md:34` |
| G10 | **OQ-D3**: a payment Razorpay captures up to 3 days after marking it failed | **accept if its purchase is unpaid and the account open, else refund; a plan's first or paused payment refunded at once (provisional)** · wait for a new mandate · resume the paused plan | `architecture/account-deletion.md:266-275` |
| G11 | **OQ-D2**: a paid image swap running at deletion confirmation | **counted as running; deletion waits for it (provisional)**; screen wording and its credits are the owner's | `architecture/account-deletion.md:276-280` |
| G12 | **ADR 0006 OQ3**: a download started in the minute before a deletion can keep working up to 60 s if its address is edited | **accept the 60 s window (Decision 3 stands)** · "stream" downloads (supersedes Decision 3, costs streaming) | `adr/0006-data-and-storage.md:142`, :73 |

G9-G12 are listed as gate questions in `board/HANDOFF.md:125`. G3-G5 depend on figures that are `UNVERIFIED`
(`architecture/cost-model.md` §UNVERIFIED, and what settles each, :221-238); §6 lists the runs that firm them up.

## 2. Owner-delegated choices to accept or change

Every Phase 4 answer recorded as "owner-delegated 2026-12-28 (or -29): recommended option", found by
`grep -rn -i 'owner-delegated 2026-12-2[89]'` over `adr/`, `architecture/`, `prototypes/`, `board/` (2026-12-29).

| # | Choice taken | Options weighed | Where written |
|---|---|---|---|
| D1 | ADR 0002 OQ-H1: SPEC C1 ("on Vercel") is read as the web app, so the job worker may run on a second host | yes (H2 container near Mumbai allowed) · no (H1 Vercel Daemon beta, or H3 scheduled functions within the step limit) | `adr/0002-hosting-and-jobs.md:167-172` |
| D2 | ADR 0003: Typst 0.15.1 for every PDF as a pinned child-process binary; print CMYK with K-only text, no ICC, no bookmarks; screen PDF RGB; right to left by template rule | headless Chrome · react-pdf · Prince (paid) · WeasyPrint (not installable here) · two engines · Typst in-process (typst.ts) | `adr/0003-render-engine.md:21-26`, :84-93 |
| D3 | ADR 0004: every text purpose and tier on DeepSeek `deepseek-flash`, thinking off, behind the `ai-text` port; no paying tier opens until it clears the release bar | Claude Sonnet 5.5 as local default · `deepseek-v4-pro` or thinking for Premium · open-weight model on this Mac · no port · DeepSeek as production now · decide nothing until keys exist | `adr/0004-text-ai.md:24-29`, :128-137 |
| D4 | ADR 0005: placeholder pictures behind the `images` port, chosen by `IMAGE_PROVIDER`, refused in production | a real provider now · DeepSeek images (impossible: no image API) · no pictures · bundled SVG art · open-weights locally · DeepSeek vision upload check · judge-passing placeholders · a judge-off switch · `validator` asks `images` · `APP_ENV`/`NODE_ENV` as the production marker | `adr/0005-image-ai.md:24-28`, :125-138 |
| D5 | `p4-08`: of the four Premium Hindi books only course and picture book were run, to stay under the $1.80 cap | run all four (over cap and balance) · run none | `prototypes/ai-cost/README.md:172-174` |
| D6 | Cost OQ1: free sign-up credits set to 0 in admin until feature 09 specifies a guard (the delete-and-sign-up loop is uncapped via Google and email) | (a) 0 until a guard · (b) keyed-hash guard on deleted identifiers (needs a legal reading, R14/R48) · (c) credits buy only the preview | `architecture/cost-model.md:245-255` |
| D7 | Cost OQ2: a Basic book plans for 5 images (text budget ₹6.21) | 0 (₹9.50) · 5 · 10 (₹2.92) | `architecture/cost-model.md:202-218`, :256-258 |
| D8 | Cost OQ3: one price per tier, set on the planning mean, admin's per-book cost watched for dear types | (a) per tier · (b) per type and language · (c) per tier on the dearest type (Basic ₹36) | `architecture/cost-model.md:259-266` |
| D9 | Phase 4 time box: three follow-up cards accepted and recorded, not run before the gate: `p4-01-module-map.m12-gathered`, `p4-04-renderer-bench.m1-gathered`, `risk-001-provider-refund-outside-tx.m2-gathered` | a card and a review round each before the gate · accept and record in known-issues lists | `board/HANDOFF.md:64-87`; `board/done/p0f-55-lean-review.md:92-95` |
| D10 | Wording of the "review depth by risk" rule (Opus xhigh only for payment, refund and deletion code and gate cards; high for paper; Sonnet low for wording) | the rule is the owner's (`p0f-55`); only the row's wording is delegated | `board/HANDOFF.md:234` |

**D9 is not finished:** the three cards are still in `board/todo/`, and their findings are not yet in any
`known-issues-*.md` (grep 2026-12-29). On the owner's acceptance, a document card copies them word for word into
`architecture/known-issues-architecture.md` (m12, risk-001 m2) and `adr/known-issues-adr.md` or
`prototypes/renderer-bench/` (p4-04 m1), then `release.sh --folded` moves them (`factory/standards/claim-protocol.md`).

## 3. What Phase 4 decided

Every ADR is `proposed` (`adr/INDEX.md`); the other documents carry no status line and were each closed by review.
Closure: PASS = `VERDICT: PASS`; SPLIT = round 2 split, its fix cards done (§9).

| Card | Decided or measured | Document (status) | Closure |
|---|---|---|---|
| `p4-01-module-map` (+ m1-m11 and fixes) | Every feature's modules, one responsibility and interface each, ports, allowed calls, core-first slice; deletion and payment flows | `architecture/module-map.md`, `account-deletion.md`, `deletion-payments.md`, `provider-calls.md` (+ `-alternatives`) | PASS; m3, m6, m10 SPLIT, fixes PASS; m3.f2.f1 ACCEPTED LIMITATION → `risk-001` |
| `p4-02-book-schema` (+ m1-m6) | One JSON Schema 1.1 for every book, its parts, versions and languages; owner answers Q1-Q3 (2026-12-24) | `architecture/book-schema.json`, `book-schema.md`, `book-schema-notes.md` | PASS (all) |
| `p4-03-page-fit` (+ m1-m4) | Words per page (492 A4 workbook, 590 Hindi, 443 6×9); no miss of N to N+2: round 1's 45 books in ≤ 3 renders, 243 books with a writer biased one way in up to 5 renders at ±15%, 6 at +25% (max 4 at 0 bias); a long case page is invisible to page counts | `prototypes/page-fit/README.md` | PASS (all) |
| `p4-04-renderer-bench` | Typst 0.96 s vs Chrome 9.79 s, react-pdf 9.72 s on 200 pages; react-pdf fails Nastaliq; rank Typst, Chrome, react-pdf | `prototypes/renderer-bench/README.md` | PASS |
| `p4-05-payment-provider` (+ m1-m5, f1) | Razorpay, one account, as an individual; PayPal for foreign payments | `adr/0001-payment-provider.md` (proposed) | SPLIT → `.f1-card-retry-status-time` PASS |
| `p4-06-hosting-jobs` (+ f1) | Local now: web, pg-boss worker, Postgres 17 as three processes; every queue's retry limit; dead letter runs the last step; 10-year retention guard; hosting deferred | `adr/0002-hosting-and-jobs.md` (proposed); `prototypes/job-runner/README.md` (Q1-Q9 pass) | SPLIT → `.f1-retention-sweep` PASS |
| `p4-08-ai-cost` (+ m1) | 14 real books on DeepSeek flash, $1.33: Basic ₹0.58-11.35 (mean ₹5.79), Premium en ₹3.35-50.82, hi ₹62.00; 31% of chapters fail format/length checks | `prototypes/ai-cost/README.md` | PASS (both) |
| `p4-10-print-files` (PDF half) | Both our PDFs fail 3 print rules (CMYK/greyscale, K-only text, no bookmarks); JPEG q95 an upper bound; printer question written, not sent | `prototypes/print-files/README.md` | PASS |
| `p4-11-cost-model` | Planning mean Basic ₹10.98, Premium ₹58.11 (`UNVERIFIED`, not a ceiling); N1 misses at peak; price options at 30/50/60% | `architecture/cost-model.md` | PASS |
| `p4-13-adr-render-engine` | Typst for every PDF; print CMYK, K-only text, no ICC; RTL by template rule | `adr/0003-render-engine.md` (proposed); `prototypes/render-engine/README.md` | PASS (round 2) |
| `p4-14-adr-text-ai` (+ f1) | DeepSeek flash for all local text, by setting; one release bar before any paying tier; B1-B9 before a paying tier | `adr/0004-text-ai.md` (proposed) | SPLIT → `.f1-one-release-bar` PASS |
| `p4-15-adr-image-ai` | Placeholder pictures behind `images`, refused in production; provider deferred to `p4-09` (Q1-Q10) | `adr/0005-image-ai.md` (proposed) | PASS (round 2) |
| `p4-16-adr-data-storage` (+ m1-m4, fixes) | Supabase Postgres (Mumbai) and private Vercel Blob (`bom1`) when hosted; local stand-ins now (owner 2026-12-28) | `adr/0006-data-and-storage.md` (proposed) | SPLIT → `.f1-expired-url-cache` PASS; m1 SPLIT → `.f1-restore-cancel` PASS |
| `p4-17-adr-sign-in` (+ m1-m2, fixes) | Better Auth library in the app: Google, email link, phone code; SMS budget caps | `adr/0007-sign-in.md` (proposed) | SPLIT → `.f1-sms-budget-lockout` SPLIT → `.f1`, `.f2` PASS |
| `p4-18-adr-messages` (+ m1-m8) | `messaging` port: email by AWS SES, texts by MSG91 when hosted; a local log now | `adr/0008-email-and-sms.md`, `0008-findings-and-evidence.md` (proposed) | PASS (all) |
| `risk-001-provider-refund-outside-tx` chain | A provider refund outside the transaction: refund queue, failed-refund bound, owner close note | `architecture/provider-calls.md`; `architecture/known-issues-architecture.md` §1-2 | SPLIT → `.f1-failed-refund-bound` PASS; `.m1` SPLIT → `.f1-close-note-intent` PASS |

**What the prototypes proved, locally** (KICKOFF §7 "prototypes pass", as the owner scoped it on 2026-12-28): the
job runner survives kills and restarts and loses no job (`prototypes/job-runner/README.md` §Answers); Typst renders
a 301-page book in 1.35 s and writes a print file passing CMYK, no-ICC, K-only and no-bookmark rules
(`prototypes/render-engine/README.md` §Answers); page fit misses no tested book's N to N+2, in ≤ 3 renders for round 1's 45 books but up to 5 at ±15% and 6 at +25% writer bias
(243 books; `prototypes/page-fit/README.md:26`, :46-56; `p4-08` measured a real bias of −29% to +76%, `architecture/cost-model.md:225`); a real book's text cost is measured (`prototypes/ai-cost/README.md`).
Not proved: anything on Vercel or a host (`p4-07`), any image model (`p4-09`), WeasyPrint (not installable on this Mac).

## 4. Risks R1-R6 after Phase 4

Phase 1 grades from `research/INDEX.md` §KICKOFF §9 risks after Phase 1 (:109-122).

| # | Risk | Phase 1 | After Phase 4 | Who settles what is left |
|---|---|---|---|---|
| R1 | Long generation vs serverless time limits | narrowed | **Settled locally** (ADR 0002, job runner Q1-Q9); hosted step limits (M1-M5) **open** | `p4-07`, when the owner creates the Vercel account |
| R2 | PDF rendering on Vercel | narrowed | **Engine settled locally** (ADR 0003: Typst, 1.07 s / 200 pages); Typst on the host **open** | `p4-07` |
| R3 | ≈ ₹20 per Basic book | still open | **Narrowed**: text measured; ₹20 holds locally (43%), loses hosted at 100/month; N1 misses at peak; images and hosting `UNVERIFIED` | owner (G3-G5); `p4-07`, `p4-09`; runs in §6 |
| R4 | Image style consistency over a book | still open | **Still open**: placeholders only (ADR 0005); owner's recorded risk: no reference-picture input may force feature 06 rework | `p4-09`, when the owner gives an image AI key |
| R5 | Payment provider for India and abroad | narrowed | **Decided, proposed** (ADR 0001: Razorpay, individual, PayPal abroad); live account, reserve, Razorpay's answers **open** | owner (ADR 0001 OQ1-OQ2), Razorpay (RQ), accountant (AQ) |
| R6 | Legal: disclaimers for AI medical, legal and financial content | still open | **Still open**: no Phase 4 card covers the law; disclaimer behaviour is the spec's (HANDOFF §Decisions 2026-12-22) | a lawyer (`research/INDEX.md` row 30; ADR 0006 LQ1-LQ2; ADR 0001 LQ1) |

## 5. Deferred by owner decision

Both run before launch, not before Phase 5 (`board/HANDOFF.md` §Decisions 2026-12-28).

| Card | Waits for | Must settle | Risk while deferred |
|---|---|---|---|
| `p4-07-vercel-pdf` | the owner's Vercel account | research rows 1-3 (Chrome/Typst on a function, cold start, memory); ADR 0002 M1-M5 and OQ-H1 (`adr/0002-hosting-and-jobs.md:160-172`, :238); ADR 0005 round 2 finding 1: on a non-Vercel worker host the placeholder guard 6b needs that host's own production marker, or a stand-in book can reach a paying user (`adr/known-issues-adr.md` §ADR 0005 round 2, :29); Typst on the host (`adr/0003-render-engine.md`) | hosted cost lines `UNVERIFIED`; prices (G4-G5) rest on them. Card log: `board/todo/p4-07-vercel-pdf.md:68-72` |
| `p4-09-image-consistency` | an image AI key with a cap | ADR 0005 Q1-Q10: style over a book, reference pictures, cost per picture, size for 300 ppi, speed, seed, restyling uploads, upload checks, lettering, file size (`adr/0005-image-ai.md:107-123`); then a provider ADR | feature 06 rework if the model takes no reference pictures; N1 with images unknown. Card log: `board/todo/p4-09-image-consistency.md:68-71` |

Other services deferred by "local first" (HANDOFF §Decisions 2026-12-28): live payments (Razorpay test mode or a
fake), SMS and email (a local log), print services (PDFs checked against the rules; G7).

## 6. Cheap or free next measurements

| Run | Cost | Settles | Where |
|---|---|---|---|
| Page-fit `fit_bias.py WORK RESULTS <b>` at each measured bias, for the 8 books beyond +25% or not run, and past 120 pages | free (local; the 9-bias run took 17 min) | the page-fit multiplier I5 under cost figure C; whether C is a ceiling | `architecture/cost-model.md:225`; `prototypes/page-fit/README.md:100` |
| ADR 0004 B1-B4 rerun (schema-enforced output, fewer retries, length control) on DeepSeek | ≈ $0.25 (not yet carded) | whether Basic clears the ₹6.21 text budget (G3, D7) | `adr/0004-text-ai.md:101-104`, :158 |
| Two Premium Hindi books not run (case, how-to) | ≈ $0.5-0.6 (four were forecast at $1.02) | replaces the two projected Premium figures (≈ ₹73, ≈ ₹39) | `prototypes/ai-cost/README.md:79`, :172-174 |

DeepSeek balance **$0.43** (`board/HANDOFF.md:39`, :53): enough for B1-B4 or the two Hindi books, not both with
margin. Any paid run needs the owner's go-ahead (no new spend without it: `adr/0004-text-ai.md:158`).

## 7. Known-issues lists and open follow-ups

Every Phase 5 planning card loads its feature's list, `specs/known-issues-spec.md`, and
`architecture/known-issues-architecture.md` (`factory/agents/orchestrator.md` §Loop step 6). Counts on 2026-12-29:
entries = `###` sections (spec lists) or table rows with a severity (the others). No `-part2` file exists.

| List | Entries | Read by |
|---|---|---|
| `specs/known-issues-spec.md` | 18 | every Phase 5 planning card |
| `specs/features/known-issues-f01.md` … `-f12.md` | 14, 8, 15, 10, 11, 15, 12, 7, 16, 9, 10, 10 (137) | that feature's planning card |
| `architecture/known-issues-architecture.md` | 15 | every Phase 5 planning card; refunds (f09/f10) |
| `adr/known-issues-adr.md` | 44 | cards building a module an ADR constrains; **`jobs` planner: §ADR 0002 fix card finding 1** |
| `prototypes/ai-cost/known-issues-ai-cost.md` | 4 | anyone quoting `p4-08` |
| `prototypes/print-files/known-issues-print-files.md` | 5 | `render` and print-file cards |

The 155 spec entries are the 155 folded `p2-` cards (`p0f-56`). Open cards in `board/todo/` on 2026-12-29:
- **Phase 4:** `p4-07`, `p4-09` (deferred, §5); `p4-01-module-map.m12-gathered`, `p4-04-renderer-bench.m1-gathered`,
  `risk-001-provider-refund-outside-tx.m2-gathered` (accepted and recorded on the owner's word, D9; still to fold).
- **Phase 3:** `p3-05….m4-sample-coverage`, `p3-06….m5-gathered`, `p3-07….m3-sample-depth`, `p3-12….m4-index-method`,
  `p3-13….m1-round-1-mediums`, `p3-13….m2-round-2-mediums` (directions 1 and 3's stay filed: HANDOFF 2026-12-24).
- **Factory:** `p0f-26` (merge policy, before Phase 6), `p0f-46`, `p0f-48`-`p0f-51`, `p0f-53`, `p0f-54….m1-gathered`,
  `p0f-55….m1-gathered`, `p0f-56….m1-gathered`; in progress `p0f-55-lean-review.f1-load-every-list`, `p0f-57`.
- **Demo:** `demo-01-course-workbook.m1-gathered` (only if the demo is used past 31 Dec).

## 8. Questions for later

Not needed to pass the gate; each blocks a hosted or paid launch, not Phase 5 (local first). Send as written.

| To | Questions | Where |
|---|---|---|
| Owner, before signing up to services | Razorpay as unregistered individual or sole proprietorship; a refund reserve (0001 OQ1-OQ2) · Supabase Pro $25/month from the first sale, Vercel Pro $20 for Mumbai files, telling buyers data stays in India (0006 OQ1, OQ1b, OQ2) · DLT registration, Google brand verification, SMS caps (0007 OQ1-OQ3) · domain and DNS, sender name, texts abroad, F3-F4 (0008 OQ1-OQ7) | `adr/0001-payment-provider.md:86-98`; `adr/0006-data-and-storage.md:129-142`; `adr/0007-sign-in.md:214-235`; `adr/0008-email-and-sms.md:131-158` |
| Accountant | GST registration, rate and exports; tax abroad on digital sales (0001 AQ1-AQ2); tax and card fees on AI bills (row 42); purpose code (row 40) | `adr/0001-payment-provider.md:128-133`; `research/INDEX.md` rows 39-42 |
| Lawyer | credits as a closed-system instrument and expiry (0001 LQ1); DPDP retention and backups after deletion (0006 LQ1-LQ2); what a medical or financial disclaimer must say (row 30, R6) | `adr/0001-payment-provider.md:134`; `adr/0006-data-and-storage.md:137-138`; `research/INDEX.md` row 30 |
| Providers | Razorpay RQ1-RQ7, PayPal PQ1-PQ4, MSG91 MQ1-MQ5 | `adr/0001-payment-provider.md:100-127`; `adr/0008-email-and-sms.md:160-165` |

## 9. Gate check

Run on 2026-12-29 in checkout `knowledge-repo-p4-16`, HEAD `b50532a` (this card's claim).

- **Closures.** All 73 Phase 4 and `risk-001` cards in `board/done/` carry a closure marker: 59 `VERDICT: PASS`,
  13 `round 2 outcome: SPLIT`, 1 `ACCEPTED LIMITATION` (`p4-01…m3…f2…f1-payment-confirm-race`, carried by `risk-001`,
  itself closed). Every fix card a split names is in `done/` (25 parent-to-fix links checked). No Phase 4 card is in
  `review/`, `in-progress/` or `blocked/`; `p4-07` and `p4-09` are in `todo/` by the owner's deferral.
- **Definition of done, acceptance criteria.** Unticked criteria in done cards are all marked with their carrier
  (split, moved, accepted), except two record gaps, found here and **not fixed** (they need a board-record card, not
  this one): `p4-06-hosting-jobs` AC4, AC5, AC7 are unticked with no carrier, though its pre-flight table marks each
  met (`board/done/p4-06-hosting-jobs.md:72-75`); `p4-15-adr-image-ai` AC1-AC4 are unticked though its table marks
  AC1, AC3, AC4 met and AC2 "deferred (owner 2026-12-28)" (`board/done/p4-15-adr-image-ai.md:68-71`).
- **Owner AC carried here.** OQ-D1 moved through `p4-01…m4` to `m11` and onto this card's AC3; it closes with G9.
- **`factory/scripts/tests/gate-records.sh`:** `ok 433 file(s) agree with the gates` (Architecture=4, Prototype=1).
- **`factory/scripts/tests/known-issues-rule.sh`:** ok, "the rule, every list and the four planning files agree".
- **`factory/scripts/tests/board-scripts.sh`:** **155 failures**, all one check: `FAIL 27 AC2 p2-… still matches`, from
  the fold of the 155 `p2-` cards. `p0f-57-board-test-folded-cards` (in progress) fixes the test; not fixed here.
- **Not a gate result:** this packet. The gate passes only when the owner answers §1 and §2 and the answers are
  committed to `board/HANDOFF.md` §Decisions.
