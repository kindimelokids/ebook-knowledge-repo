# HANDOFF — ebook-generator

> Written for a session that knows nothing. Read this top-down, then the board.
> Last updated: 2026-12-30 by the coordinator session (milestone A code complete: app master `c969741`)

## INDEX
1. [State right now](#state-right-now) — one paragraph, read first
2. [Next action](#next-action) — the single thing to do next
3. [Board snapshot](#board-snapshot)
4. [Done so far](#done-so-far)
5. [Decisions made since KICKOFF](#decisions-made-since-kickoff)
6. [Open risks / blocked](#open-risks--blocked)
7. [Known gaps and deferred work](#known-gaps-and-deferred-work)
8. [How to start a session](#how-to-start-a-session)

## State right now

**Milestones A-F (owner, 2026-12-30): local use first, English first, essentials first.** Every open card has `milestone:` A-F or `side`; [plans/milestones.md](../plans/milestones.md) has each one's path, demo and measured chain. **A's code is complete (2026-12-30, app master `c969741`):** f03-04, f03-05, the f03-10 chain, f03-17, f03-17b and f02-17 are merged. A now waits only on the owner's one-time local setup (`AI_LIVE=on`, `IMAGE_PROVIDER=placeholder`, Typst 0.15.1 from the official darwin-x86_64 archive, the fonts `Avenir Next.ttc` and `Charter.ttc` copied to a folder, `RENDER_TYPST_PATH`, `RENDER_FONT_DIR`), then the owner's first real order via `npm run dev`. Its side follow-ups (`*.m1-gathered`) wait in todo/; `p6-f03-05b…m1-gathered` (layout) was held so as not to shift the fit while A was in flight and may start now. B-E wait on eleven later-milestone edges until `p5-reorder-milestones-b-to-e`.

**Phase 1 (research) is done: its gate passed on 2026-12-21 (`p1-08`, round 1 PASS).** 308 claims in six files were checked by 51
agents, one per cluster; the 23 findings were corrected, and fresh agents checked every changed claim again.
Now 228 are `CONFIRMED`, 60 `PARTIAL`, 0 `CONTRADICTED`, 20 `UNSOURCED`, and no finding is open.
**[research/INDEX.md](../research/INDEX.md) is the way in:** which claims a spec may cite (a `PARTIAL` one only
in its safe form), the six KICKOFF §9 risks graded, and 43 open questions, each with the Phase 4 test or the
person that would settle it. Phase 0 is closed except for `p0f-26` (waits for the owner) and `p0f-46`
(nothing waits for it). No app code exists yet.

**Phase 2 gate passed 2026-12-23: the owner signed off the spec.** [specs/SPEC.md](../specs/SPEC.md) and all twelve feature files
are written and reviewed (`p2-01` to `p2-19`, with their fix cards). `p2-15` carried the feature cards' 177 answers
(134 the owner's, 43 delegated) into `specs/ANSWERS-F01-F06.md` and `ANSWERS-F07-F12.md`, and wrote
[specs/SIGN-OFF.md](../specs/SIGN-OFF.md). On 2026-12-23 the owner kept all 43 delegated answers and took the
recommended option on all 11 conflicts (X1–X11); `p2-20` recorded that, made the edits in SPEC.md and the feature
files, and moved the glossary to `specs/GLOSSARY.md` (round 2 PASS). On 2026-12-23 the owner chose the business type (individual), the launch order (core first) and five other
questions: see §Decisions made since KICKOFF.

**Phase 3 gate passed 2026-12-24; Phase 4 gate passed 2026-12-29: the owner answered the gate packet "Accept all".** [architecture/phase-4-gate.md](../architecture/phase-4-gate.md) lists what each card decided; ADRs 0001-0008 are `accepted` (local first: every outside service behind its port on a local stand-in); the module map, book schema 1.1 and cost model stand; the 14 answers are in §Decisions (2026-12-29). Deferred until before launch: `p4-07` (hosting), `p4-09` (image AI). Planning prices: Basic ₹23, Premium ₹122 (G5); N1 kept, B1-B4 measured first (G3).


**Coordinator state 2026-12-29 (late, s-…747442ec):** Phase 5 in flight.
- Done: `p5-01` f02 (15 cards), `p5-02` f03 (16; fixes done), `p5-05` f09 (11), `p5-07` f01 (7; both fixes done), `p5-09` f11 (10), `p5-04` f05 (11 incl. `p6-f05-11` off-sale, payment-graded; fix done), `p5-03` f04 (13; both fixes done), `p5-06` f08 (11).
- Running: `p5-08` (f12 languages; owns script-per-language, bidi controls, production-font coverage of ₹ and the nine scripts — known-issues-f04 §8).
- **Before Phase 6:** seed ONE coordinator card applying every plan's module-map edits (f03 Risk 12: `seal`, `addVersion` shape, `generation`→`layout`, chapter cap on `catalog`, `stop` answers; f09 Risk 10: `billing`→`messaging` owner alert, `OWNER_ALERT_EMAIL`, `jobs.schedule`, `catalog.prices()`; f01 Risks 9-13, 15; f02 Risks) and make the first build card of each gated on it; also SIGN-OFF delegated list (f02 D3, f03 D1-D7, f09 D1, f01 D4, Risk 16), `specs/INDEX.md` line counts, cost-model update (picture rule m = max(T, 1 + chapters), K: Basic 7 / Premium 45; Basic text budget ₹4.24; Premium worst case ₹292 at dear price), deletion-plan note (erase `accounts_links` by address). Plus `p0f-26`.
- **Owner bulk review, top item:** feature-03 D7 picture rule and the image-price ceiling ≈ ₹0.73/picture hosted (carried on `p4-09`); at I14's dear price every tier loses money on its worst-case book.
- **Owner bulk review, more:** case and picture books lose money at every listed image price (break-even ₹0.10-0.48/picture; built but held off sale by `p6-f05-11`, f05 D10); a passed-on download link opens unboundedly for 15 min (≈ ₹2,050 for 500 opens of a 140 MB book; known-issues-f08 §4 f7) and the f08 size measurement uses placeholder pictures (f6); f04 calibration run ₹116-464 (UNVERIFIED) vs $0.43 DeepSeek balance; six disclaimer wordings to approve, including the English legal draft's sentence "it does not create a lawyer and client relationship", which makes a legal-effect claim: keep, reword or drop (AC5 of p6-f04-01-dated-disclaimer-wording.m1-gathered, left open); Hindi native reader.
- **Owner bulk review, ADRs to accept:** 0009 (proposed), 0010 (proposed; after `p6-f02-adr-0010-pending-runner`), 0011 (proposed; `languages` per feature only, `src/app` and `ui-kit` whole), 0012 (proposed; `IMAGE_USD_INR` amends ADR 0005's settings and is reset with `AI_USD_INR`, amending ADR 0009's trigger; `sharp` 0.35.6 pinned in `images`).
- **Coordinator card also:** `p6-f03-16` AC4 and `p6-f03-15` AC3 reworded for f08 (before claim; known-issues-f08 §4 f4); module-map edits before `p6-f08-04` / `p6-f11-01` are claimed; f04 Risk 8, f05 Risk 9 (incl. `p4-09` per type), f08 Risk 16, f11 Risk 7, f01 §7 f2 (`accounts.links`), `badChars(text, covers)`.
- Known-issues Mediums that decide one-outcome-per-order are wired into f03 cards 02/08/11/12/16 (known-issues-f03 §`.f2` round 2: timer queue bound vs Q9, post-lock fresh read, version-then-success gap).

## Next action

**2026-12-30 (s-…312bee73): `p5-reorder-milestones-b-to-e` done as split.** No `todo/` card waits on a later milestone
(35 → 0); chains B 10 (was 42), C 33, D 38 (was 47), E 51 (was 48); `plans/milestones.md` has the moves. Round 2 FAIL →
**next: `.f1-f03-15-waits-on-failed-order`, then `.f2-f08-07-needs-notifications`** (B's `f03-15` and `f08-07` still
need C's work; planner, reviewer-plan high; fresh reviewers each round). `p5-a22`, `p0f-65…m2`, `p0f-55…m2` now wait on
`.f2` (shared plans files). Owner-delegated (recommended option), for bulk review: `f08-01` AC4 makes its own test
visitor (lever L2). Owner to decide: accept ADR 0011; split `src/app` per screen (not yet written up). Seeded
`p0f-67-faster-card-cycle` (owner: a simple card in 15-20 min, every check kept). Coordinator slip to avoid: round-2
fixes made in `review/` leave `review_round: 1`; release the card back first, and never send round 2 to round 1's reviewer.

**Milestone order (2026-12-30, `p5-replan-milestones-a-f`):** A's path first: `p6-f03-04` (in progress) → `p6-f03-05` →
`-10` → `p6-f03-17` → `p6-f02-17`; beside it `p6-f03-17a` (in progress), `p6-f03-17c`, `p6-f02-16` → `p6-f08-12` → `p6-f02-18`, `-17b`.
**Owner, once, before A's demo** (no agent does these): `AI_LIVE=on` in `ebook-app/.env.local` (else the fake AI, and
no book); Typst 0.15.1 from its release archive; copy `Avenir Next.ttc` and `Charter.ttc` from `/System/Library/Fonts`
(and `Supplemental/`) into a font folder outside git; both paths in `.env.local` (milestones.md §A).
**In flight, not A:** `p6-f03-08` (C): finish its review round, then stop; the `p6-f03-01…m1-gathered` chain (D): `.f1`
in review, then `.f3`, `.f2` in side slots. Side cards only when nothing on A's path is claimable.
`claim.sh` holds module entries by prefix (`p0f-65`, landed): a folder holds every path under it; name test files by path.

**2026-12-29 (s-…747442ec): Phase 5 gate passed** — `p5-11-planning-gate` done (`b7883d90`; round 1 FAIL, 4 Highs fixed; round 2 PASS at xhigh). Packet [plans/phase-5-gate.md](../plans/phase-5-gate.md): 103 `p6-` cards, 0 overlapping pairs with a `p6-` card, 0 cycles, 0 suite-walk violations, every Files to load path valid at claim time. **Owner bulk review answered 2026-12-29: "Accept all"** (items 1-33 and the p5-10 choices; see §Decisions). **Next: Phase 6, claim `p6-f02-01-order-form`** (only root; implementer Sonnet high, reviewer-code Opus high; xhigh for payment/refund/deletion cards). Factory: `p0f-61` done (claim guard for split chains); `p0f-26` fixes f1, f3 done, `.f2` in round 2 (author in knowledge-repo-p4-08); then `.m1-gathered` (incl. a DoD §Closing order pointer to split-code-cards rules 4-5). **Owner, not blocking:** printer question (G7); spend for ADR 0004 B1-B4 (≈ $0.25) and two Premium Hindi books; calibration run (≈ ₹116-464 UNVERIFIED vs $0.43 balance).
**2026-12-29 coordinator (s-…312bee73), state for a fresh coordinator:** Phase 4 done: p4-01..06, p4-08, p4-10, p4-11, p4-14, p4-15 (p4-07, p4-09 deferred by owner). In flight: `p4-13-adr-render-engine` round 1 (reviewer-architecture, checkout knowledge-repo-p4-16; decision: Typst for every PDF, CMYK print); `p0f-55-lean-review.f1-load-every-list` being written (checkout knowledge-repo-p4-18). p0f-55 closed as split; p0f-56 done; the 155 `p2-` cards folded (13 commits ending fae070f). Next: close p4-13, then `p4-12` gate packet listing deferred items (p4-07, p4-09, printer question in prototypes/print-files README, free fit_bias runs, ADR 0004 B1-B4 rerun ≈$0.25) and every owner-delegated choice (p4-11 OQ1-OQ3: free credits 0, Basic 5 images, one price per tier; Basic misses N1 at peak; ₹20 loses money hosted at 100 books/month). DeepSeek balance $0.43.

**2026-12-29 (s-Prashants-MacBook-Pro-fe54cef2): `p4-12-architecture-gate` packet written (gate since passed, above).** [architecture/phase-4-gate.md](../architecture/phase-4-gate.md): §1 owner decisions G1-G12 (accept ADRs 0001-0008; N1 misses at peak; ₹20 hosted loss; prices at 30/50/60%; send the printer question; coloured small headings; OQ-D1 = card AC3, OQ-D2, OQ-D3, 0006 OQ3), §2 delegated choices D1-D10 to accept or change. Round 1 FAIL (1 High fixed: page fit takes up to 5-6 renders with a biased writer), round 2 PASS; Mediums/Lows in `architecture/known-issues-architecture.md` §5-6. **The card waits in `review/` with its PASS: only the owner's batch answers to §1-§2 remain** (AC3 = G9). On them: record in §Decisions, tick AC3, `release.sh p4-12-architecture-gate done`, mark the gate passed, seed Phase 5. Found, not fixed: `p4-06` AC4/5/7 and `p4-15` AC1-4 unticked though met per their tables; D9's three accepted cards still to fold; `board-scripts.sh` 155 failures from the fold (`p0f-57`).

**2026-12-29 (s-Prashants-MacBook-Pro-fe54cef2): `p4-13-adr-render-engine` is done** (round 1 FAIL, 1 High fixed by measurement; round 2 PASS). ADR 0003 (proposed): Typst 0.15.1 makes every PDF, a pinned binary run as a child process inside `render`'s adapter; print files CMYK (`cmyk()`, CMYK JPEGs with no ICC, no bookmarks or links), screen PDF RGB; right to left by template rule (root `set text(lang:)`, explicit binding side), no post-step. Deferred: module-map update (`overflows`, engine-neutral templates; `RenderInput` book language and direction), production fonts and licences, EPUB ADR, Typst on the `p4-07` host. WeasyPrint/PDF-X and the other Mediums and Lows in `adr/known-issues-adr.md` §ADR 0003. Evidence `prototypes/render-engine/` (app branch `card/p4-13-adr-render-engine`, unmerged).

**2026-12-29 (s-Prashants-MacBook-Pro-747442ec): `p4-10-print-files` is done** (round 1 PASS; PDF half only). Both our PDFs (demo/Chrome and a Typst print interior) fail 3 print rules: Pothi's greyscale-or-CMYK, IngramSpark's 100% black text, KDP's no bookmarks/annotations (Typst also fails IngramSpark's no-ICC; the demo also bleed and Pothi's margin). Typst can write CMYK text and panels (`cmyk()`), but tags pictures with ICC. JPEG floor 95 is an upper bound (1:1 screen score, finding 1). The printer question in `prototypes/print-files/README.md` waits for the owner to send it. Findings 1-5 in `prototypes/print-files/known-issues-print-files.md`; app branch `card/p4-10-print-files` stays pushed, unmerged.

**2026-12-29 (s-Prashants-MacBook-Pro-f266b915): `p4-06-hosting-jobs.f1-retention-sweep` is done** (round 1 PASS). ADR 0002 now ends every job through its last step on every pg-boss path: 10-year retention on every queue, only the worker supervises, and a `jobs_lost` guard (prototype Q9, six cases pass). Findings 1-6 in `adr/known-issues-adr.md`. **Whoever plans the Phase 6 `jobs` card must read finding 1 there: success-path deletes must be fenced to the active attempt** (a plain `deleteJob` of a `retry` row reads as a loss and runs `giveUp` for a book that was made).

**2026-12-29 (s-Prashants-MacBook-Pro-f266b915): `p4-06-hosting-jobs` is done as split** (round 1 FAIL, Highs fixed; round 2 FAIL → split). ADR 0002 (proposed): web, a pg-boss worker and Postgres 17 as three local processes; every queue's retry limit set; dead letter `jobs.giveup` runs the last step on expiry, heartbeat and handler failures (prototype `prototypes/job-runner/`, Q1-Q8 pass); hosting deferred to `p4-07` (M1-M5). **Open: `p4-06-hosting-jobs.f1-retention-sweep`** in `todo/` (High: pg-boss's retention sweep deletes waiting jobs with no last step); start from app branch `card/p4-06-hosting-jobs` commit `78216dc`. Mediums and Lows in `adr/known-issues-adr.md` §ADR 0002.

**2026-12-29 (s-p4-08): `p4-11-cost-model` is done** (round 1 FAIL, 1 High fixed; round 2 PASS). `architecture/cost-model.md`: text at peak, planning figure C (page fit at the measured writer bias, Hindi +10%), **Basic mean ₹10.98 (₹0.58-17.27), Premium ₹58.11 (₹3.35-89.70)**, `UNVERIFIED` and not a ceiling (8 of 16 books past the tested +25% bias; free `fit_bias.py` runs settle it). N1 fails at peak on text alone; ₹20 Basic = 43% margin locally, a loss hosted at 100 books a month (database ₹23.4 a book). Price options at 30/50/60% in ₹ and $ (Basic ₹23, Premium ₹122 at 50% local). Owner-delegated: OQ1 sign-up credits 0 until feature 09 has a guard (the delete-and-sign-up loop is uncapped via Google/email), OQ2 Basic plans 5 images (text budget ₹6.21), OQ3 one price per tier. Images (p4-09) and hosting (p4-07) `UNVERIFIED`. Mediums/Lows in `architecture/known-issues-architecture.md` §3-4.

**2026-12-29 (s-p4-08): `p4-14-adr-text-ai` is done** (round 1 FAIL, round 2 FAIL → split; fix card `.f1-one-release-bar` round 1 PASS). ADR 0004 (proposed): local use routes every text purpose and tier to DeepSeek `deepseek-flash`, thinking off, chosen by setting behind the `ai-text` port; no paying tier runs on any model until it clears the release bar (F4's four checks ≥ 4, N6, N7's labelled sample, a judge model different from the writer, cost inside the `p4-11` budget). Changes B1–B9 before a paying tier; the B1–B4 rerun (≈ $0.25) and other providers are deferred (no paid calls; balance $0.43). Mediums/Lows in `adr/known-issues-adr.md` §4.

**2026-12-29 (s-p4-08): `p4-08-ai-cost.m1-gathered` is done** (round 1 PASS): the ai-cost README's figures are corrected (3 of 8 Basic books over ₹10 counting missing chapters; account settled at $1.33 = ledger; like-for-like words; 6 Premium chapters truly never valid JSON, 16 had valid answers that failed the checks). `p4-14`/`p4-11` may quote it; read `prototypes/ai-cost/known-issues-ai-cost.md` first (1 Medium: §Answers still says "30 never valid JSON"). DeepSeek balance $0.43.

**2026-12-29 (s-p4-08, checkout knowledge-repo-p4-01): `p4-08-ai-cost` is done** (round 1 FAIL, 2 High fixed; round 2 PASS). 14 real books on DeepSeek `deepseek-flash` (thinking off), $1.33 billed of the $2 limit. Text cost at peak price (off-peak half): **Basic ₹0.58–11.35, mean ₹5.79; Premium English ₹3.35–50.82, Hindi course ₹62.00** (Hindi case and how-to not run: cap; projected ≈ ₹73 and ≈ ₹39, `UNVERIFIED`). Basic fits the ₹20 price; over N1's ₹10 at peak for 2 of 8 on text alone. By the committed rubric flash as prompted is **not** good enough for either tier: 31% of chapters fail the format/length checks (judge alone passes 97–98%). For `p4-11`/`p4-14`: `prototypes/ai-cost/README.md`. Follow-up `p4-08-ai-cost.m1-gathered` (Mediums/Lows). Deferred: other providers (owner's keys), human blind scoring.

**2026-12-28 (s-Prashants-MacBook-Pro-312bee73): `p0f-55-lean-review`; done 2026-12-29** (round 2 split; fix chain
`.f1-load-every-list` done). A Medium or Low on a product document card now goes into a known-issues list, not a card
(`review-loop.md` §Follow-up cards); review depth follows risk (§Decisions). The 155 `p2-…` follow-up cards are folded,
unchanged, into `specs/features/known-issues-f01.md` to `-f12.md` and `specs/known-issues-spec.md`, and left `todo/` by
`release.sh --folded` (`p0f-56`, 13 commits ending fae070f). Planners find every list by `review-loop.md` §Finding every
list, not by a fixed path. *(Corrected 2026-12-29 by `p0f-55…m1-gathered`: this said "in `in-progress/` for review",
that the cards were still in `todo/`, and that each planning card must list two fixed paths.)*

**Phase 4, time-boxed (`p0f-55` AC3).** Phase 4 closes on this list, not on an empty follow-up queue. The owner's two
2026-12-28 decisions (§Decisions) settle all but three. Those three are owner-delegated 2026-12-28 (recommended option),
for the owner's bulk review at the `p4-12` gate:

| Remaining card | Before the gate, or accept and record as a known issue | Settled by |
|---|---|---|
| `p4-06`, `p4-08`, `p4-10` (PDF half), `p4-13`, `p4-14`, `p4-15`, `p4-11` | before the gate, local first | owner 2026-12-28 |
| `p4-12` | the gate, with every deferred and accepted item on its packet | owner 2026-12-28 |
| `p4-07` (Vercel), `p4-09` (image AI) | deferred until before launch, each with its risk on the gate packet | owner 2026-12-28 |
| `risk-001…m1-gathered` (in review) | before the gate: a High is fixed or split, never accepted at a gate | the review loop |
| `p4-01-module-map.m12-gathered` | accept and record | owner-delegated 2026-12-28: recommended option |
| `p4-04-renderer-bench.m1-gathered` | accept and record; `p4-11` and `p4-13` read its finding 1 | owner-delegated 2026-12-28: recommended option |
| `risk-001-provider-refund-outside-tx.m2-gathered` | accept and record; f09/f10 planning reads it | owner-delegated 2026-12-28: recommended option |

Weighed. `p4-01…m12` (a check's header comment and two AC sentences overclaim): a card before the gate costs a round
and fixes wording only; accepting costs nothing, as the module map is read again at Phase 5. `p4-04…m1` (Typst's cost
floor from the wrong measure; heading and Devanagari font gaps; README): a fix before the gate would protect `p4-11`'s
cost model, but `p4-11` and `p4-13` can read finding 1 themselves for less. `risk-001…m2` (refund doc: a 6-month 400 row;
an `owner-fix` on a `pending` read; AC9's list; the age mark): finding 3 touches money, but another paper round would
lengthen the chain that did not converge (parent, `.f1`, `.m1`, `.m2`). The refund code is planned against it and
reviewed at `xhigh`. Each accepted card's findings go, word for word, to
`architecture/known-issues-architecture.md` once `risk-001…m1` leaves review (`architecture/` is under review now), and
the card leaves `todo/` by `p0f-56`'s move. *(Corrected 2026-12-29 by `p0f-55…m1-gathered`: `p4-04…m1`'s findings went to
`prototypes/renderer-bench/known-issues-renderer-bench.md`, their one place, as a prototype's do; `p4-01…m12`'s and
`risk-001…m2`'s are `known-issues-architecture.md` §7 and §8.)*

**2026-12-28 (s-Prashants-MacBook-Pro-312bee73): `demo-01-course-workbook` is done** (round 1 PASS, merged to app `master`
`9260ef4`). It runs on DeepSeek by default, any provider by setting (owner, 2026-12-28; §Decisions). Proof books: 24 met, 60 met
at 62, 120 missed at 125, kept as is by the owner. Run it: `cd ebook-app/demo && npm run demo`, http://localhost:4310. Its
2 Mediums and 5 Lows are on `demo-01-course-workbook.m1-gathered` (only if the demo is used past 31 Dec).
**Next, in the owner's order:** finish `p0f-54` (AC6 effort test), then `p0f-55-lean-review`, then the `risk-001…m1` High fix
(both claimed by this checkout).
**Then Phase 4, local first (owner, 2026-12-28; §Decisions):** no card waits for an owner account or key. Runs now: `p4-06`
(local job runner; hosting later), `p4-08` (DeepSeek only), `p4-10` (PDF half; the printer question waits), `p4-13`, `p4-14`
(DeepSeek for local, provisional), `p4-15` (placeholder images for local), `p4-11` (cost model provisional, DeepSeek's), then the
`p4-12` gate with every deferred item listed. Deferred until before launch (owner: the gate passes without them): `p4-07` (Vercel), `p4-09`
(image models). Then Phase 5 planning and Phase 6 build, core first, until a book can be ordered, written, edited and downloaded
on this Mac with payments in test mode.

**Older entries (2026-12-24 to 2026-12-27: Phase 3 start, pauses, the demo's first steps) are superseded by the Phase 4 close above;** they are in git (`git log -p board/HANDOFF.md`) and the cards' handoff logs. Still open from them: `p0f-46`, `p0f-48`-`p0f-51` any time; `p0f-26` before Phase 6.

Until `p0f-46` lands, paste every review in a fence, and add no git hook that changes files in this repo.

If a card is in `in-progress/` or `review/` when you arrive, look at its `claimed_by`: only the
checkout with that id can move it. If nobody works there any more and the claim is older than
24 hours, [claim-protocol.md](../../../factory/standards/claim-protocol.md#stale-claims) says how
to break it. A card leaves `review/` only with a verdict under its round line, or with
`--ungraded -m "why"`.

## Board snapshot

On 2026-12-29, Phase 6 started (`ls board/<column>/` for the live state).

| Column | Cards |
|---|---|
| todo (124) | Phase 6 build: 103 `p6-` cards · Phase 4 deferred: `p4-07`, `p4-09` · Phase 3 follow-ups: `p3-05…m4`, `p3-06…m5`, `p3-07…m3`, `p3-12…m4`, `p3-13…m1`, `p3-13…m2` · factory: `p0f-26…m2`, `p0f-46`, `p0f-49`-`p0f-51`, `p0f-53`, `p0f-54…m1`, `p0f-55…f1-tag-check-selftest.m1`, `p0f-56…m1`, `p0f-57…m1`, `p0f-58`, `p0f-61…m1` · `demo-01…m1` |
| in-progress (3) | `p0f-48-any-tool-check-holes`, `p0f-55-lean-review.m1-gathered`, `p0f-62-chain-guard-script-gaps` |
| review (1) | `p6-f02-01-order-form` |
| blocked | — |
| done (436) | Phases 0-5 incl. `p4-12-architecture-gate`, `p5-11-planning-gate`, `p0f-55-lean-review` and the 155 folded `p2-` cards |

## Done so far

| Phase | Output | Where | Gate status |
|---|---|---|---|
| 0 | Router, 7 standards, 8 templates, 6 skills, 18 agents, 5 scripts | `CLAUDE.md`, `README.md`, `factory/` | built |
| 0 | App-repo wiring: router, `permissions.additionalDirectories`, agents symlink | `../ebook-app` | built |
| 0 | Board + 8 Phase 1 cards | `board/` | built |
| 0 | Dry run, 2 parallel sessions | `board/dry-run-report.md` | **passed** 2026-12-19 |
| 0 | 46 follow-up cards on the factory: scripts, standards, agents, records | `board/done/p0f-*` | all closed 2026-12-20, each by an independent review |
| 0 | Independent review, 2 rounds | `board/factory-review.md` | failed round 2 → split onto `p0h-01` and `p0h-02`, now closed |
| 1 | Six research files: competitors, book design, PDF rendering, image consistency, AI cost, payments | `research/INDEX.md` | reviewed, corrected and verified; `p1-18` to `p1-28` closed |
| 1 | Verification pass: 308 claims, 51 verifiers, 23 findings | `research/verification-log.md` | closed 2026-12-21 by an independent review |
| 1 | Research index: what to cite, risks graded, open questions | `research/INDEX.md` | **Phase 1 gate passed** 2026-12-21 (`p1-08`, round 1 PASS) |
| 2 | SPEC.md, 12 feature files, 177 feature answers, the sign-off sheet | `specs/INDEX.md`, `specs/SIGN-OFF.md` | all reviewed; the owner's §1/§2 decisions made in `p2-20` (round 2 PASS); **Phase 2 gate passed** 2026-12-23 (owner sign-off, `specs/SIGN-OFF.md`) |

## Decisions made since KICKOFF

| Date | Decision | Why | Recorded in |
|---|---|---|---|
| 2026-12-30 | **ADR 0011 accepted** (owner, in chat: "Both splits (Recommended)"): a card holds its own feature's `languages` catalogue folder, not all of `languages`. The owner also asked for `src/app` per route to be re-measured on today's board and proposed as a new ADR | C, D and E run as one line: 46 of 50 links on their longest paths share `languages` or `src/app`; upper bound on today's board E 51 → 33 (words), → 24 (both) | `adr/0011-app-route-split.md`; card `p4-a24-app-route-split-remeasured` |
| 2026-12-19 | Agents and skills authored in `factory/`, surfaced via `.claude/` symlinks | Claude Code only discovers them under `.claude/`; KICKOFF §4 makes `factory/` canonical. Confirmed working — all 18 agents and 6 skills are discovered | `dry-run-report.md` test 23 |
| 2026-12-19 | A local bare remote `~/projects/ebook/knowledge-repo.git` is `origin` | The claim protocol's safety *is* push rejection, which is untestable without a remote. **Since moved to GitHub**, under `kindimelokids`; the local one is no longer used | this row |
| 2026-12-19 | `settings.json` uses `permissions.additionalDirectories` | KICKOFF §8's top-level spelling is not the actual schema | both `.claude/settings.json` |
| 2026-12-19 | **One checkout per parallel session**, not two terminals in one | Push rejection cannot separate two processes sharing an index and HEAD | `claim-protocol.md` §One checkout per session |
| 2026-12-19 | `done/` is reachable only from `review/`, with a recorded verdict | Found in the dry run: the review loop was otherwise a dead end | `claim-protocol.md` §Releasing a card |
| 2026-12-19 | **A review outcome never parks a card.** Round-2 Critical/High splits onto its own card; at depth 2 it is accepted and recorded. `blocked/` is external dependencies only | Parking stopped the 90% of a card that had passed and made a review result look like an external dependency | `review-loop.md`, `split.sh`, `factory-review.md` §Policy change |
| 2026-12-19 | **One passing review closes a card.** Round 2 happens only after a round-1 FAIL | Owner's answer; README and `p0f-11` disagreed | `review-loop.md#the-loop`, `p0f-11` AC3 |
| 2026-12-19 | A card cannot enter `review/` without a completed **pre-flight** against the reviewer's own checklist | There are only two rounds; none should be spent on what the grading criteria would have caught | `review-loop.md#pre-flight`, `release.sh` |
| 2026-12-20 | **Each checkout has its own directory of worktrees**, `ebook-app-wt/<checkout>/` | Inside a worktree, `../knowledge-repo` must lead to the checkout of the session that works there | `claim-protocol.md` §Worktree rule, `p0f-30` |
| 2026-12-20 | One verdict counts per review round: the first after its `- Round N:` line | A review that quotes another card could close the card it failed | `review-loop.md#the-verdict`, `p0f-31` |
| 2026-12-20 | A round is graded or ungraded, never guessed: no card leaves `review/` without a verdict under its round line or `--ungraded -m`. A verdict that comes after that is input for the next round, not a round | The scripts took a missing or misplaced verdict for "not graded", which allowed a third round | `review-loop.md#the-loop`, `p0f-33` and its two fix cards |
| 2026-12-20 | A calculation is judged by its results, each no safer than the weakest number it rests on | An estimate from our own sample text could have reached the spec as a confirmed cost | the research skill §Claims without a page, `p0f-43`, `p0f-45` |
| 2026-12-22 | **Delegated answers.** The owner told the feature sessions to take the recommended option for each open choice (repeated 2026-12-23). Each is recorded "owner-delegated 2026-12-22: recommended option" with the options weighed, never as the owner's own, and is reviewed at the sign-off | The owner: "Go ahead with your recommended approach", "run in auto pilot mode" | `specs/SIGN-OFF.md` §1 |
| 2026-12-23 | **Sign-off decisions: accept all.** The owner kept every delegated answer as their own and took the recommended option on X1–X11 | The owner's answer to `AskUserQuestion` ("Accept all") | `specs/SIGN-OFF.md`, `p2-20` |
| 2026-12-23 | **Spec signed off; Phase 2 gate passed.** | The owner's answer to `AskUserQuestion` ("Sign off") | `specs/SIGN-OFF.md` header |
| 2026-12-21 | **The factory must work with any agentic tool**, not only Claude Code. This replaces KICKOFF §3 "Coding environment" | The owner: "i want the project to work with any agentic model setup" | `p0f-47` |
| 2026-12-22 | **The disclaimer page follows the user's tick.** If the order-time topic check judges an unticked topic medical, legal or financial, the user must tick or confirm it is not, before paying. The AI judge also adds the page to an unticked book it finds sensitive, unless the user confirmed it is not. This narrows KICKOFF §3 "mandatory disclaimer pages" | The owner's answers in the spec interview | `specs/TRACEABILITY.md` R24, `specs/SPEC.md` C6; `p2-01` |
| 2026-12-22 | **An upload marked "keep original" is not restyled**; it gets only the theme's frame and caption style. This narrows KICKOFF §3 Images ("uploads follow the style guide") | The owner's answer in the spec interview | `specs/TRACEABILITY.md` R19, `specs/SPEC.md` C4; `p2-14` |
| 2026-12-22 | **`p2-19` is the last spec card before the feature files.** Medium and Low findings of its own review that concern one flow go onto that flow's feature card as a criterion, not onto another spec card | Spec review findings were getting smaller each round; the feature cards ask the owner anyway | `p2-19` |
| 2026-12-22 | **`AGENTS.md` is the router** in both repos; each `CLAUDE.md` is the one line `@AGENTS.md`. A tool other than Claude Code reads `factory/INDEX.md` §Working in any tool | Codex reads `AGENTS.md` itself; Claude Code documents the import; nothing to keep in step by hand. `factory/scripts/tests/any-tool.sh` checks it | `p0f-47`, `board/any-tool-dry-run-report.md` |
| 2026-12-22 | **Codex claims only with `.git` writable**, so with its sandbox off (`-s danger-full-access`): the owner's choice per session, not a default | Its `workspace-write` sandbox keeps `.git` read-only; `claim.sh` exits 1. Seen with codex-cli 0.179.0 | README §First time setup |
| 2026-12-23 | **Business type: individual (sole proprietor).** Phase 4 picks the payment provider for it: Indian payments in full; foreign payments as research allows an individual (Razorpay with PayPal; Stripe serves individuals domestically only). GST goes to an accountant | The owner's answer to `AskUserQuestion` ("Individual / sole prop") | this row; `research/INDEX.md` R5, Q31 |
| 2026-12-23 | **Launch order: core first.** Build and launch order, pay and download the PDF in English and Hindi first; then the remaining features, to the same standard. The signed-off scope is unchanged; only its order | The owner's answer ("Core first (Recommended)") | this row; Phase 5 plans slices in this order |
| 2026-12-23 | **Build at the current usage limit** (2-3 parallel sessions in Phase 6, no extra plan or API billing) | The owner's answer ("Keep current limit") | this row |
| 2026-12-23 | **A split code card's branch never merges with its known defect.** It waits; the fix card branches from it, and both merge together once the fix passes. Main never holds a known Critical/High | The owner's answer ("No, keep main clean (Recommended)"); closes Q1 | `p0f-26` (to state it in `definition-of-done.md` and `review-loop.md` before Phase 6) |
| 2026-12-23 | **The editable back-cover description has a hard character cap with a live counter**, sized to fit the cover at the theme's type size | The owner's answer ("Character limit (Recommended)") | `p2-20….m5` (to state in feature-07 and feature-05) |
| 2026-12-23 | **Native readers: Hindi before the core launch; Urdu before Urdu ships** | The owner's answer ("Hindi now, Urdu later") | this row |
| 2026-12-24 | **Phase 3 gate passed: app direction 2, "Friendly workshop"** (`design/app/direction-2/`), the only one with a drawn phone layout. Its open follow-ups run; directions 1 and 3's stay filed | The owner's answer to `AskUserQuestion` ("2 Friendly workshop") | `design/compare.md` |
| 2026-12-24 | **Book themes approved** (course/workbook, reference/case book, how-to guide, picture book; Hindi and Urdu samples), native-reader checks as decided 2026-12-23 | The owner's answer ("Approve all (Recommended)") | `design/book-themes/` |
| 2026-12-24 | **Phone matters for first buyers:** the core launch works fully on a phone (direction 2's phone views are built with each core screen) | The owner's answer ("Yes, design phone too (Recommended)") | this row |
| 2026-12-24 | **A failed order's page shows the full order record beside what was refunded** (f02 AC29 with f03 AC17) | The owner's answer ("Yes, show the record (Recommended)") | `design/compare.md` open item 4 |
| 2026-12-24 | **Book editor scope:** image captions are editable text; the buyer changes text only (no adding or removing sections, steps, cases or pages; shape changes go through Rewrite with AI); the course theme keeps its one-line chapter intro as an editable field (schema 1.1); the back-cover description may be 1 to 4 paragraphs under the character cap | The owner's answers to `AskUserQuestion` (all four "Recommended") | `architecture/book-schema.md` Q1-Q3, C12 |
| 2026-12-24 | **Text only, inside a section:** the buyer may add or remove paragraphs and bullet points freely; callouts, quiz answer options and table rows stay fixed (changed through Rewrite with AI) | The owner's answer to `AskUserQuestion` ("Free text, fixed boxes"), asked from `p4-02-book-schema.m2-owner-answer-ripple` |
| 2026-12-27 | **Cost levers**, measured on this session's own spend (reviews 34%, coordinator 28%, first-pass work 27%, follow-ups 12%; mostly re-reading context): (1) batch the spec follow-ups, one card and one review per feature file; (2) light coordination: a fresh coordinator session at each gate or at about 150k tokens, and no watchers unless asked; (3) follow-up reviews read only the diff, the findings and the touched sections; (4) tight briefs: `Files to load` by section, short command output; (5) the model and effort table below; (6) a stronger pre-flight, with an AC-to-evidence table before release. Estimate: 30-40% less on the remaining work, plus most of the follow-ups' cost. Levers 2, 3, 4 and 6 are written into the standards by `p0f-54-cost-levers`, run first after the reset | The owner: "yes apply all your suggested levers" | `p0f-54-cost-levers` |
| 2026-12-27 | **Model and effort per kind of work** (refines speed-up (c)): Opus 5.5 at xhigh for reviews of design, payment and gate cards; Opus high for every other review, for design and decision cards, and for prototypes whose answer later cards use; Sonnet 5.5 at low for wording and small follow-ups (spec follow-ups batched by feature file); Sonnet medium for factory scripts, research, UI and tests, and for app code (high for payments, refunds, deletion and page fit); Haiku low for cleanup. Every agent is started with an explicit effort level. **No DeepSeek:** a blind benchmark on p4-03 had Flash fail with 2 High findings where Claude passed (branch `bench/p4-03-verdict`) | The owner: "lets not use deepseek, go ahead with your rest of recommendation" | this row |
| 2026-12-27 | **Narrow 31 Dec demo ahead of the full process**: one Course workbook, topic in and PDF out, text by Claude Sonnet 5.5, local on this Mac, headless Chrome; no accounts, payments, images or other types. Plan stays Pro, so scope is cut to one review round. The product as specified is not feasible by 31 Dec (estimate: core first cut about 12-19 Jan with `p0f-55`) | The owner: "I am targeting a strict timeline and expecting to finish it by december 31"; chose "Narrow Dec 31 demo", Course workbook, Sonnet 5.5, locally, stay on Pro | `demo-01-course-workbook` |
| 2026-12-28 | **Demo text AI: DeepSeek, any provider by setting.** The demo runs on DeepSeek (`deepseek-flash`) by default and on any provider set in `ebook-app/.env.local` (`AI_PROVIDER`, key, model, URL, price); Sonnet 5.5 stays one setting away. Demo only: the product's text AI is still `p4-14`'s call, and the demo's costs are DeepSeek's, not Claude's | The owner: no Anthropic API budget; "For now, i want to use deepseek, but it should be flexible enough for me to change it to any provider" | `demo-01-course-workbook` (app `1fb3160`) |
| 2026-12-28 | **Local first, outside services later.** The product is built to run end to end on this Mac before any account or paid service: every outside service runs behind its module on a local stand-in, and the real one is switched in later without changing the rest. Hosting: local (Vercel later, `p4-07` deferred). Database and files: local. Text AI: DeepSeek, any provider by setting (as the demo). **Images: placeholder pictures** behind the `images` port until the owner gives an image AI key (the owner asked for DeepSeek, but DeepSeek's API has no image generation: https://api-docs.deepseek.com/quick_start/pricing lists text models only). Payments: Razorpay test mode or a fake. SMS and email: written to a local log. Print services: PDFs checked against the print rules; the question to printers waits. Owner questions at the Phase 4 gate take the recommended option, marked delegated, reviewed in one batch | The owner: "make the application ready with minimal input from [my] side … vercel account, api keys etc can come later, and i am fine with end product first running end to end in local"; images: "use deepseek for testing, later i'll provide more suitable one" | `p4-06` to `p4-15`, `p4-12` gate |
| 2026-12-28 | **Phase 4 gate passes with `p4-07` and `p4-09` deferred.** KICKOFF §7's "review plus prototypes pass" is met at the gate by every prototype that runs locally; `p4-07` (Vercel) and `p4-09` (image AI) are recorded on the gate packet as deferred, each with its risk, and run before launch, not before Phase 5. Known risk recorded for `p4-09`: if the chosen image model cannot take reference pictures, part of the image feature (feature 06) may need rework | The owner, asked whether these two are needed before Phase 5: "Yes, record it" (to: the gate passes with them deferred until before launch) | `p4-07`, `p4-09`, `p4-12` |
| 2026-12-28 | **Review depth by risk** (a new row: it refines the 2026-12-27 model and effort row and replaces that row's "Opus 5.5 at xhigh for reviews of design, payment and gate cards"). Opus 5.5 at `xhigh` only for reviews of payment, refund and deletion **code**, and of phase-gate cards. Opus 5.5 at `high` for reviews of a paper design or ADR, payment and deletion ones included. Sonnet 5.5 at `low` for wording and spec follow-ups, and their reviews. The rest of the 2026-12-27 row stands | The rule is the owner's: they filed `p0f-55` on 2026-12-27 ("File the card"), approving the retrospective's changes 1-3. This row's wording is owner-delegated 2026-12-28 (recommended option), for the owner's bulk review at the Phase 4 gate | `orchestrator.md` §Cost discipline; `p0f-55` AC2 |
| 2026-12-28 | **Lean review: no follow-up cards for paper Mediums and Lows; Phase 4 time-boxed.** A Medium or Low on a document card (research, spec, design, ADR, architecture, plan) goes into the `known-issues-<name>.md` of its feature or module, beside the document reviewed. It is read at Phase 5 planning and Phase 6 build. Any other card keeps one card per finding. The two-round cap and the split are unchanged. The 155 open `p2-…` cards are folded into `specs/features/known-issues-fNN.md` and `specs/known-issues-spec.md`. Phase 4 closes on the list in §Next action, three items owner-delegated | The owner: "File the card" (2026-12-27), on the retrospective's changes 1-3. The retrospective counted 55% of commits as bookkeeping and 163 of 181 todo cards as follow-ups, and found a paper chain that did not converge | `review-loop.md` §Follow-up cards, AGENTS.md rule 6; `p0f-55` AC1, AC3, AC4 |
| 2026-12-23 | **Speed-ups, owner-approved:** (a) Phase 4 starts alongside the Phase 3 gate, since architecture does not depend on the visual direction; (b) Medium/Low findings still each become a card, but gather as criteria on one todo follow-up card per module and run near the end of a phase, not chained after every card; in Phase 3 only the picked direction's run; (c) the model fits the job: strong for code, reviews, money and security; a cheaper one for mechanical steps (regeneration, counting, cleanup) | The owner: "Yes, do that" to the proposed levers 2, 4 and 5 | this row |
| 2026-12-29 | **Phase 4 gate passed.** The owner accepted every recommended or provisional option in the gate packet's §1 (G1-G12) and every choice in its §2 (D1-D10). `p4-07` and `p4-09` stay deferred until before launch (2026-12-28 row) | The owner: "Accept all" (2026-12-29), to the `p4-12` gate packet | `architecture/phase-4-gate.md`; `p4-12` |
| 2026-12-29 | **G1: ADRs 0001-0008 accepted** (status `proposed` → `accepted`). From now on an ADR changes only by a new one superseding it | The owner: "Accept all" (2026-12-29), to the `p4-12` gate packet | `adr/INDEX.md`, each ADR's status line |
| 2026-12-29 | **G2: the owner-delegated choices are accepted as their own** (see the D1-D10 row) | The owner: "Accept all" (2026-12-29), to the `p4-12` gate packet | `architecture/phase-4-gate.md` §2 |
| 2026-12-29 | **G3: N1 (≤ ₹10 to make a Basic book) stays the target**; ADR 0004's B1-B4 rerun (≈ $0.25) is measured first, before N1 or the model is reconsidered | The owner: "Accept all" (2026-12-29), to the `p4-12` gate packet | `architecture/cost-model.md` §Answers; `adr/0004-text-ai.md:158` |
| 2026-12-29 | **G4: prices are set from the cost model's §8 once hosting (`p4-07`) is measured**; plan with the 50% local figures meanwhile | The owner: "Accept all" (2026-12-29), to the `p4-12` gate packet | `architecture/cost-model.md` §Prices the owner could set |
| 2026-12-29 | **G5: planning prices at a 50% margin, local, planning mean: Basic ₹23, Premium ₹122** ($0.96 and $2.14); final prices follow G4 | The owner: "Accept all" (2026-12-29), to the `p4-12` gate packet | `architecture/cost-model.md:176-193` |
| 2026-12-29 | **G6: cost-model OQ1-OQ3 as recommended**: free sign-up credits 0 until feature 09 has a guard; a Basic book plans for 5 images (text budget ₹6.21); one price per tier | The owner: "Accept all" (2026-12-29), to the `p4-12` gate packet | `architecture/cost-model.md` §Owner questions |
| 2026-12-29 | **G7: the printer question is accepted as written, to be sent by the owner** (not sent by us); until answered, print files follow ADR 0003 (CMYK, K-only text, no ICC) | The owner: "Accept all" (2026-12-29), to the `p4-12` gate packet | `prototypes/print-files/README.md` §The question for the print services |
| 2026-12-29 | **G8: every template's text of 24 pt or below is 100% black ink** (option (a)), on screen and in print; IngramSpark's rule applies. Note `architecture/known-issues-architecture.md` §5 finding 4: no document argued for (a) over (b) | The owner: "Accept all" (2026-12-29), to the `p4-12` gate packet | `board/done/p2-09-feature-08-library.m1-small-text-black-vs-template.md`; `specs/features/known-issues-f08.md`; `adr/0003-render-engine.md:78` |
| 2026-12-29 | **G9 (OQ-D1): a pack payment pending at account-deletion confirmation and confirmed later is refunded in full** (the map's provisional choice; no map change) | The owner: "Accept all" (2026-12-29), to the `p4-12` gate packet | `architecture/account-deletion.md:261-265`; `p4-12` AC3 |
| 2026-12-29 | **G10 (OQ-D3): a late capture is accepted if its purchase is unpaid and the account open, else refunded; a plan's first or a paused plan's late-captured payment is refunded in full at once** | The owner: "Accept all" (2026-12-29), to the `p4-12` gate packet | `architecture/account-deletion.md:266-275`; `deletion-payments.md` |
| 2026-12-29 | **G11 (OQ-D2): a paid image swap running at deletion confirmation counts as running; the deletion waits for it**, as for a rewrite | The owner: "Accept all" (2026-12-29), to the `p4-12` gate packet | `architecture/account-deletion.md:276-280` |
| 2026-12-29 | **G12 (ADR 0006 OQ3): the up-to-60-second download window after a deletion is accepted; Decision 3 stands.** Note `architecture/known-issues-architecture.md` §5 finding 2: f08 AC24/AC28 allow no window as written, so the spec needs the matching amendment (Phase 5 feature 08 planning) | The owner: "Accept all" (2026-12-29), to the `p4-12` gate packet | `adr/0006-data-and-storage.md:73`, :142 |
| 2026-12-29 | **D1-D10 accepted as written**: OQ-H1 worker may run on a second host; ADR 0003's, 0004's and 0005's author choices; p4-08's two Premium Hindi books; cost OQ1-OQ3; the three Phase 4 follow-ups accepted and folded into known-issues lists (D9); the review-depth wording | The owner: "Accept all" (2026-12-29), to the `p4-12` gate packet | `architecture/phase-4-gate.md` §2 |
| 2026-12-29 | **A split code card's chain, at the depth guard too, never merges until its last card passes**: an accepted limitation's branch stays pushed and unmerged, the `risk-` card branches from the chain's tip (the accepted card itself) and merges the chain when it passes. Owner-delegated 2026-12-29: recommended option (weighed: merge at acceptance, which breaks the 2026-12-23 rule; discard the branch, which loses the scope that passed). The cost: after an accepted limitation, the scope that passed stays off main until the `risk-` card passes, however long that takes. | Extends the owner's 2026-12-23 row to the case it did not name | `split-code-cards.md`; `p0f-26` |
| 2026-12-29 | **A chain of split code cards runs as one line**: every chain card (fix or `risk-`) starts from the chain card that closed last, and the last to pass merges the whole chain alone. **Refined 2026-12-30 (`p0f-26…m2-gathered` AC10, owner-delegated: recommended option, for the owner's bulk review): the last card merges its own branch `card/<id>` after `git merge-base --is-ancestor "$(chain.sh --tip <id>)" card/<id>` succeeds; otherwise no merge, rule 6** (weighed: a `chain.sh` change, held by `p0f-61…m1`). Owner-delegated 2026-12-29: recommended option (weighed: every child from the parent, the last merging all siblings at once, which lands an unreviewed merge on main; one fix card per parent, which contradicts `split.sh`) | Fix and `risk-` cards hold the parent's modules, so a chain already runs one card at a time | `split-code-cards.md` §Starting a chain card; `p0f-26` |
| 2026-12-29 | **An open code chain's scope is guarded by hand until `claim.sh` guards it**: the session closing a chain card lists the chain in HANDOFF Known gaps, re-points dependents to the chain's open card and claims that card next; every session skips a card touching an open chain. A factory code card (to seed) then makes `claim.sh` refuse such cards. Owner-delegated 2026-12-29: recommended option (weighed: the script alone, not yet written; the hand rule alone, which relies on reading) | `claim.sh` counts a card in `done/` as finished and its modules free, and chain cards reach `done/` unmerged | `split-code-cards.md` §The held scope; `p0f-26` |
| 2026-12-29 | **One split-code chain card at a time; the hand skip rule is superseded.** Claim a chain card only when `chain.sh <id>` shows no other chain card in `in-progress/` or `review/`; two at once start from one tip and diverge (rule 6, a reconcile card). Owner-delegated 2026-12-29: recommended option (weighed: a hand rule now and a script refusal later, `p0f-62`; accepting divergence and reconciling every time). **Supersedes** the row above (2026-12-29, "every session skips a card touching an open chain"): since `p0f-61` `claim.sh` holds such cards itself, and the claim protocol's first step is now to merge a closed, unmerged chain (rule 5) | `p0f-26…m1-gathered` AC2, AC9; its round 1 finding 4 | `split-code-cards.md` §Starting, §The held scope; `claim-protocol.md` §Claiming a card |
| 2026-12-29 | **Phase 5 bulk review accepted in full.** Every item of `plans/phase-5-gate.md` §1 (1-33) and the `p5-10` owner-delegated choices not listed there (X11 note, module-map split, A15 `seal(bookId, jobId)` → `{sealed}`, `accounts.links` queue settings, `judge`'s optional `marks`, `p6-f03-16` after `p6-f04-05`; `plans/known-issues-plans.md` finding 1) stand as taken. Includes the "one chain card at a time" rule | The owner, shown items 1-34 with the riskiest called out (1, 4, 5, 7, 29-30): "Yes i am blindly accepting" | `plans/phase-5-gate.md` §1; `specs/SIGN-OFF.md` §6 |
| 2026-12-29 | **A capture whose amount or currency is not the payment's is never confirmed** (`p6-f02-04` round 1, finding 14a; coordinator edit 2026-12-29 (p6-f02-04 round 1)): `billing` holds the payment unconfirmed (never `unclaimed`, never claimable) and alerts the owner through `messaging.send` (`owner-alert`, one key per payment and reason); it neither auto-confirms nor auto-refunds. Owner-delegated 2026-12-29: recommended option (hold + alert; never auto-confirm, never auto-refund), for the owner's bulk review | ADR 0001 and the map say nothing; a short or foreign-currency capture confirmed as paid in full, or refunded unseen, loses money either way | `tests/f02-pay/billing-pay.test.ts` (ebook-app `card/p6-f02-04-pay-tests`); `p6-f02-07` builds it; the map's `billing` row to say so (map-sync follow-up) |
| 2026-12-29 | **Superseded by the 2026-12-29 row below (`tests/PENDING`).** A test-first card's branch is not merged when the card closes. The implementer card that makes its tests pass starts its branch from the test branch and merges both together (coordinator decision 2026-12-29, owner-delegated: recommended option) | `npm test` now runs `tests/**` (`p6-f02-01-order-form.m1-gathered`, AC19): a merged failing suite makes master red (97 failures with `tests/f02-quote` and `tests/f02-pay`), and no other card can meet "Full test suite passes locally" | `p0f-63-test-first-branches-merge-with-implementer`; notes in `p6-f02-03-quote-tests` and `p6-f02-04-pay-tests` |
| 2026-12-29 | **A test-first suite merges to master when its card or chain closes, as the chain rules expect; `npm test` skips every directory listed in `ebook-app/tests/PENDING`.** One line per suite: the directory, then the implementer card(s) that will make it pass; the last implementer card removes its line. Master stays green, split-code-cards rules 4-5 and `claim.sh` stay unchanged, and the suite still runs by hand with ADR 0010's command (coordinator decision 2026-12-29, owner-delegated: recommended option; supersedes the row above) | The row above fought the chain rules and the claim guard: `claim.sh p6-f02-06` and `p6-f02-09` exit 3 on the unmerged chain, and every session's first step is to merge a closed chain (found when `p6-f02-03-quote-tests` closed) | `p6-f02-pending-test-suites`, `p0f-63-test-first-branches-merge-with-implementer` (rewritten) |
| 2026-12-29 | Coordinator decision 2026-12-29, owner-delegated: recommended option. `any-tool.sh` drops the "opening" exemption for a capitalised "Agent tool(s)" (parent `p0f-48-any-tool-check-holes.m2-gathered` AC3): it is flagged everywhere, as `m1-gathered` did; neutral prose that trips it is reworded | Two review rounds found silent misses with any opening exemption (wrapped lines, indented continuations, abbreviations); the problem it solved was a Low, a loud false positive. Loud over-matching beats a silent miss | `p0f-48-any-tool-check-holes.m2-gathered.f1-no-opening-exemption` Goal |
| 2026-12-29 | **Split `src/app` per route to shorten the 53-card screen chain** (map choice A22 lists it whole; with `languages` and `ui-kit` it puts 53 todo cards on one serial line). An architect card writes ADR 0011 and the map change, no code; the screen cards are re-moduled only after the ADR is accepted. Coordinator decision 2026-12-29, owner-delegated: recommended option, for the owner's bulk review (weighed: keep A22 and accept the serial chain) | The owner asked for faster delivery without lowering quality; this is the largest speed lever left (`p5-speedup-milestones` round 1 Medium 4) | `plans/milestones.md` §Next speed lever; `p4-a22-app-route-split`; `p5-milestone-reorder` AC5 |
| 2026-12-29 | **ADR 0011 (proposed) narrowed to `languages` per feature; route split, `_wiring` and ui-kit split rejected with measurements** (`p4-a22-languages-only`, round 1 PASS; it supersedes the 2026-12-29 route-split row above as the plan). Longest open chain 52 → 47 on `depends_on`, 28 → 25 among M1-M3 cards; the route split changed no number. Owner-delegated 2026-12-29: recommended option; accept at bulk review | The f1 card's round 1 finding 1: all of the gain comes from `languages` | `adr/0011-app-route-split.md`, `prototypes/app-route-split/README.md`, `architecture/known-issues-architecture-part2.md` §p4-a22-languages-only |
| 2026-12-30 | **Milestones A-F replace M1-M5.** A: my first book, locally (English course book, local mode with no payment step, DeepSeek and placeholder pictures, free checks and the AI judge, saved and downloaded, sensitive topics refused, one attempt; English only to start: Hindi PDFs move to `p6-f03-05a`, D). B: my book types. C: ready to sell. D: Hindi and other languages. E: admin and launch-ready. F: live. Side: factory and non-customer hardening, only when nothing on A's path is claimable | The owner, in chat: "Yes, re-plan to milestones A–F"; runs the product end to end locally first, deploys later; English-only to start | `plans/milestones.md`; `p5-replan-milestones-a-f` |
| 2026-12-30 | **Whose name is on the book: an "Author name" field on the order form, required, starting as the account's name; `orders` passes it as `jobSpec.author`; `generation` puts it in `cover.author` (cover, title page, copyright holder, back cover).** Owner-delegated: recommended option (coordinator), for the owner's bulk review. A's stand-in user has no name, so in A it starts empty; Google's name fills it in C. No cover-fit length cap at the form yet (feature-07 Q7; `layout`'s number, not carded) | `p6-f03-10` round 1, finding 6: A's PDF had blank author lines and "© 2027" with no holder. Weighed: always the account's name (no pen name; an email-link account has none); a name on the account (one more F1 screen) | feature-02 D4; `plans/milestones.md` §Decisions; cards `p6-f02-18` (new), `p6-f02-17` AC1, `p6-f03-17` AC1; C: `p6-f02-11`, `-12`, `p6-f01-02`, `-06`, `p6-f03-08…m1` |

## Open risks / blocked

| # | Risk or blocker | Affects | Who decides |
|---|---|---|---|
| B1 | ~~Session id changed on every command, so a claim holder could not release its own card~~ — **fixed** 2026-12-19: each checkout keeps one identity, and `FACTORY_SESSION` is optional | — | `p0h-01` |
| B2 | ~~Research gate deadlocked Phase 1's first card~~ — **fixed and independently verified** 2026-12-19 | — | closed under `p0h-02` |
| B3 | ~~The done gate demanded a PASS that split and accepted closures never have~~ — **fixed** 2026-12-19 | — | `p0f-19` |
| Q1 | ~~May a code card that closes by splitting merge its branch with the known defect in it?~~ **Answered 2026-12-23: no** (see Decisions); `p0f-26` writes it into the standards | Phase 6 | `p0f-26` |
| R1–R6 | The six KICKOFF §9 hypotheses (serverless limits, PDF rendering, ₹20/book, image consistency, payments, legal) | Phases 1 and 4 | resolved by research + prototypes |

Graded in [research/INDEX.md](../research/INDEX.md#kickoff-9-risks-after-phase-1) (`p1-08`): R1 serverless
limits, R2 PDF on Vercel and R5 payments are **narrowed**; R3 ₹20 per book, R4 image consistency and R6 legal
are **still open**. None is settled. Nothing may be designed as if one were; Phase 4 prototypes settle R1 to R4,
and R5 and R6 need the owner, an accountant or a lawyer.

## Known gaps and deferred work

- **`tests/PENDING` (ebook-app) lists `tests/f02-quote` and `tests/f02-pay`**: the quote chain merged to master at `8e07e63` (2026-12-29, `p6-f02-pending-test-suites` AC4), the pay chain at `ebe800b` (2026-12-29), whose merge commit added the line `tests/f02-pay  p6-f02-07-per-book-payment p6-f02-11-pay-accepts-order`; that line has landed. `p6-f02-11` removes the pay line when it passes (`p6-f02-07` is its first implementer). The last implementer card of each suite removes its line.
- **Gate prerequisite: ADR 0010 stays `proposed` until `p6-f02-adr-0010-pending-runner` passes.** The `test` script now reads `tests/PENDING` (`p6-f02-pending-test-suites`); Decisions 2 and 8 and E4 still describe the old glob command. The next gate that takes ADR 0010 waits for that card.
- **The provider's signature on the event route is not decided** (`p6-f02-04` round 1, finding 14b; coordinator edit 2026-12-29 (p6-f02-04 round 1)). Nothing in ADR 0001 or the map says how `billing.handleProviderEvent` checks that an event came from Razorpay; with the fake provider it cannot be forged, with Razorpay a forged `completed` POST would accept an order unpaid. Carrier: new ADR before the Razorpay adapter (`p5-05`). Not decided here; no test asserts it.
- **Codex has run only the board steps, in a throwaway copy** with a local remote (`p0f-47` AC6): claim,
  release, cleanup. It has not yet done a real card or pushed to GitHub. No Claude Code session has yet
  listed the six skills from `ebook-app` (`p0f-49`).
- **Verifiers and reviewers read most web pages as extracts.** "Not on the page" in a row means not
  found after narrower questions. The pages that only a browser shows (Razorpay's prices, the end
  of the AppSumo reply, `open.maricopa.edu`, which refuses automated requests) were opened in a
  real browser on 2026-12-20 and bear out the claims, as far as their rows say.
- **Nothing was measured on the real services.** No PDF was made on Vercel, no AI model was
  called, no image was generated and no payment was made. Each research file lists the tests
  that would settle its open questions.
- **Not verified in Phase 0:** two real `claude` processes in separate checkouts; a race against
  the GitHub remote; a Claude Code session started in `ebook-app`, to see the agents and skills
  listed by name. See `dry-run-report.md` §Not verified here.
- **The scripts were only run on this Mac:** bash 3.2, git 2.31.1. Not on Linux or a newer git.
- **Phase 5 follow-ups to seed** (from `p5-10` Pre-flight, review Medium 4): f05 admin per-type on-sale switch card + f02 off-sale criterion (f05 R9); f02 R7 preset-style criterion; feature 06 planning card (f03 R13); Razorpay switch-in (f09 R2); credits and plan planning cards (f09 R11); later f11 cards (f11 R11); `p6-f05-11` AC5 names e2e groups outside its closure (f04-13, f09-11, f11-10); production fonts and licences (f04 R4, f12 R13); Hindi native reader step on the Phase 7 checklist (f12 R14); three free `fit_bias.py` runs before `p6-f05-09` (f05 R2).
- **Spec edits with no carrier yet** (outside every Phase 5 card's modules): SPEC F1/F2/F5/N2/N4/N5 (incl. f08 R16 remake-time NFRs), GLOSSARY, ANSWERS, feature-01/-03/-06/-09/-11 rows listed in `p5-10`'s Pre-flight "not applied" rows — one spec-writer follow-up card.
- **`ebook-app/tests/PENDING` is edited by cards that do not name it** (`p5-speedup-milestones` round 1 Medium 5): every test-writer that adds a pending suite and every implementer that un-pends one edits it, and no card lists it in `modules:`, so two such cards (e.g. `p6-f02-09` removing `tests/f02-quote` and `p6-f03-08` adding `tests/f03-generation`) can be in flight together. Recorded in `plans/known-issues-plans.md`; no carrier yet. Until one exists, a session that edits it pulls and rebases just before pushing.

## How to start a session

Any agentic tool can run the factory (`p0f-47`). Start it in this checkout, with `../ebook-app` in reach:

```sh
cd ~/projects/ebook/knowledge-repo
claude --add-dir ../ebook-app     # Claude Code: reads CLAUDE.md, which imports AGENTS.md
codex --add-dir ../ebook-app      # Codex: reads AGENTS.md itself; needs .git writable (README)
```

Codex claims only with `.git` writable (for example `-s danger-full-access`, which removes its
sandbox): that is the owner's choice per session, not a default. See README §First time setup.

Any other tool: give it both directories, a shell and the network, and say "read AGENTS.md first,
then resume the work". Each tool's way of doing it, with sources: `README.md` §First time setup.

Then read this file, list `board/todo/`, and follow `AGENTS.md`. For a second
parallel session, clone the remote beside `ebook-app` first — see
`README.md` §Running two sessions at once.

**Speed rules in force (2026-12-30), for every session:**
- Claims are prefix-aware (`p0f-65`). A card names exact test files, never `ebook-app/test` whole. The rule is in `module-map.md` §Files no module owns.
- Run `pre-review.sh` before every release (`implementer.md` step 6).
- Merge with `FACTORY_MERGE_INSTALL='npm ci --offline'`.
- Use one board checkout per agent (`knowledge-repo-p4-NN`).
- The shared test Postgres is merged (`p6-f02-shared-test-postgres`): one cluster per `npm test` run, one database per `startTestPg` call; it stops itself when the runner ends.
