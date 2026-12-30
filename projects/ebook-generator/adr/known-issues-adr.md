# Known issues — ADRs

> Medium and Low review findings on ADRs, kept here instead of as cards
> (`factory/standards/review-loop.md` §Follow-up cards, rule of `p0f-55`). Read when the code for
> the named module is planned (Phase 5) or built (Phase 6). Each entry keeps its source and is
> copied unchanged from the verdict; its line numbers are those of the ADR as reviewed. Continued in
> [known-issues-adr-part2.md](known-issues-adr-part2.md).

## INDEX
1. [ADR 0005 round 1, findings 3-6](#adr-0005-round-1-findings-3-6) — `images`, `generation`, `validator`: frame size call path, placeholder timing, two decisions, the map's Ports pointer
2. [ADR 0005 round 2, findings 1-2](#adr-0005-round-2-findings-1-2) — `images`, `validator`, `edits`: no judge backstop on a non-Vercel worker; no read of a stored stand-in mark
3. [ADR 0002 round 1, findings 3-9](#adr-0002-round-1-findings-3-9) — `jobs`, `generation`, `account-closure`, `render`: Mac sleep mid-job, `closure.steps` backlog vs the 10-minute bound, no worker restart, demo's 120-page miss, render runs counted, Q5/Q6 settings, sweep-key growth; round 2 finding 2: backoff days slightly overstated
4. [ADR 0004 round 1, findings 2-11, and round 2, findings 2-6](#adr-0004-round-1-findings-2-11-and-round-2-findings-2-6) — `ai-text`, `writer`, `validator`, `catalog`, `metering`, `book-model`: six decisions in one, strict-mode schema limits, image input, judge independence, B6/B8 figures, catalog check, prices, the bar's N7 sample, marks and languages, the bar's short form
5. [ADR 0002 fix card .f1-retention-sweep, round 1, findings 1-6](#adr-0002-fix-card-f1-retention-sweep-round-1-findings-1-6) — `jobs`, `messaging`, `generation`: success-path deletes must be fenced to the active attempt (read before planning the Phase 6 `jobs` card); paths the guard misses (TRUNCATE, partitions, redrive, fail on waiting); contacts kept while the worker is down; the reinsert skip unmeasured; E17 row; migration order
6. [ADR 0003 round 1, findings 2-7](#adr-0003-round-1-findings-2-7) — `render`, `layout`, `validator`: WeasyPrint weighed only by install failure (it lists PDF/X), two map contracts changed uncarded, eight decisions in one, worst-case compiles undercounted, a macOS-only sha256, the wrap cover untested; round 2 findings 1-2: `RenderInput` lacks the book language and direction Decision 6 needs, `binding: auto` wording; build finding 11 (`p6-f03-05`): the pinned binary sha256 `a6fb5786…6b46` and the archive it came from
7. [ADR 0003 time per book, re-measured](#adr-0003-time-per-book-re-measured) — `render`, `generation`: **read before planning anything on render time or N2.** A 300-page Course render takes 83-131 s on this Mac, not 1.35 s: the element library passes the whole book to every function (80-92% of it, PDFs byte-identical without it), and each render compiles twice; at the fit loop's 6 renders a Premium book spends 10.6-13.1 min of N2's 30 rendering; 2.2 GB per render. Since this entry, a plan's "§7" written before it means §8
8. [ADR 0002 §Queues, the generation timer queue](#adr-0002-queues-the-generation-timer-queue) — `generation`, `jobs`: `generation.timers` (map row `generation`) has no settings in §Queues
9. [ADR 0013 round 1, findings 1-7](#adr-0013-round-1-findings-1-7) — `src/app`, `languages`: route list misses `api/library` for f08-07; admin home link in f11-03/-04/-06/-07; ADR 0011 Decision 4 also superseded; sweep cards miss unheld screens; `NEEDW` verbs; map wording; README D figure. **`p5-a22` reads this before re-moduling**
10. [ADR 0002 Decision 4, `jobs.step` not built](#adr-0002-decision-4-jobsstep-not-built) — `jobs`, `generation`, `account-closure`: steps are kept by their owner; `generation_steps`; no `jobs_steps`
11. [ADR 0015 round 1, findings 6 and 7](#adr-0015-round-1-findings-6-and-7) — `validator`, `ai-text`: the sample may drift from what the writer produces; feature-04 AC16b, AC16c, AC28 need a matching spec edit
12. [ADR 0015 round 2, findings 2-6](#adr-0015-round-2-findings-2-6) — `ai-text`, `validator`, `catalog`: the probe's id may differ from a live call's; no probe retry or admin notice; the duty to re-run names only the judge's files; serverless probe records; `no-pass` or `identity-unknown`
13. [ADR 0014 round 2, finding 2](#adr-0014-round-2-finding-2) — `book-model`, `diagrams`: the schema shape uses `dependentSchemas`, which the app's checker neither enforces nor allows; `if`/`then` does (folded into `.f1-writer-rollout`)
14. [ADR 0014 fix card .f1-writer-rollout, round 2, finding 2](#adr-0014-fix-card-f1-writer-rollout-round-2-finding-2) — `writer`: the prototype names its two writer schemas by hand, so it cannot show a new one is caught; only the schema card's app test over every exported writer schema can

## ADR 0005 round 1, findings 3-6

Source: `board/*/p4-15-adr-image-ai.md` §Review, round 1 (2026-12-29, `reviewer-architecture`, high), on
`adr/0005-image-ai.md` at commit `cda0d1f`. Modules: `images`, `generation`, `validator` (`module-map.md`). Its Highs 1
and 2 were fixed on the card.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 3 | Medium | `adr/0005-image-ai.md:57, :133, :138-140`; `architecture/module-map.md:85` | Callers must pass each place's pixel size "taken from `layout`'s theme". But `generation`, the main caller of `make`, may not import `layout` under the map's allowed calls, and neither may `images` (:81). The follow-up names only the change to `make`'s signature, not the missing call path. | In the Phase 6 build of order images, `generation` has no allowed way to get the frame size. The coder has to break the import rule, or stop for a map change that no card exists for yet. |
| 4 | Medium | `adr/0005-image-ai.md:69` (also :118, :191) | "About a second" per picture is `p4-04`'s 1.03 s, which is spread over batches of 12 pictures per Chrome launch. The port's `make` makes one picture per call. One picture with one launch, re-run today on this Mac: 3.81, 3.73 and 3.70 s. | Following the ADR's own example of a 30-picture local book, the pictures take about 110 s, not about 30 s. The "change our mind" trigger in the alternatives table (:118) is measured against the batched number, so it would not fire when it should. No NFR is affected, because the slowdown is local only. |
| 5 | Medium | `adr/0005-image-ai.md:43-48, :134` | Two decisions in one ADR. "The port carries reference pictures, callers may not skip them" is a decision about the port's interface, separate from the placeholder. Decision 5 also says the later provider ADR "does not supersede this one". | Revisit trigger :198 / risk G1 is the case where `p4-09` finds no affordable model that takes references. The provider ADR then has to overturn Decision 4 and the constraint at :134. Accepted ADRs cannot be edited, so it must supersede 0005 as a whole, including the placeholder. That contradicts Decision 5. |
| 6 | Low | `architecture/module-map.md:158` | The map's Ports row still says the image AI provider is "Decided by `p4-15` (ADR 0005)". ADR 0005 does not decide the provider, and its follow-ups (:137-143) do not list fixing this pointer. | A reader looking for the provider decision lands on 0005 and has to follow it on to an ADR that has not been carded yet. |

## ADR 0005 round 2, findings 1-2

Source: `board/done/p4-15-adr-image-ai.md` §Review, round 2 (2026-12-29, `reviewer-architecture`, high), on
`adr/0005-image-ai.md` at commit `2fc724f`. Modules: `images`, `validator`, `edits` (`module-map.md`); finding 1 also
for `p4-07` (the worker's host). The round passed.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | `adr/0005-image-ai.md:51-54` with :57-62, :166, :225-226; `adr/0002-hosting-and-jobs.md:37-39, :133-137` | Decision 7 takes away a backstop that 6c relied on, and the ADR does not record that. In ADR 0002, the worker is the process that runs `images` (0002:37-39). The recommended worker host is H2, a container host that is not Vercel (0002:133-137, owner-delegated). On H2, `VERCEL_ENV` is never set, so 6b never fires. That leaves 6a, which stops only an unset variable. The ADR's own follow-up puts `IMAGE_PROVIDER=placeholder` in `.env.example` (:166). In round 1, the judge's real vision model would have failed any placeholder that reached production, on AC6 and AC23. Now `validator` skips every image check on a marked picture, the R16 refused-content check included, and its rule has no production refusal of its own. So 6c's "seen on its first picture" (:53-54) now means seen by the paying user. The revisit trigger (:225-226) records the host gap. It does not record that the judge no longer catches a placeholder that gets through. | Production runs the worker on H2 with an env file copied from `.env.example`, and nobody changes `IMAGE_PROVIDER`. Every picture is a stamped placeholder with `standIn: true`. The judge skips all their image checks, the order passes, and the user receives a `PLACEHOLDER` book: the outcome Decision 6 exists to prevent. Medium rather than High: the revisit trigger at :225-226 makes `p4-07`, due before launch, add that host's production marker. That is cheap, and it closes the gap first. |
| 2 | Medium | `adr/0005-image-ai.md:58-59, :164-165`; `architecture/module-map.md:47` | The mark only comes back in the answer to `make` or `restyle`. The `images` interface (`styleGuide`, `make`, `checkUpload`, `restyle`, `presets`, `deleteForBook`, `eraseUser`) has no function that reads the stored mark of an existing asset. The map follow-up says `generation` and `edits` "pass the mark from `images`" but names no such function. | f06 AC26, the paid "check with AI", judges the pictures of a version saved earlier, long after `make` answered (feature-06-images.md:118-119). In the Phase 6 build of `edits.check`, the coder has no allowed way to get each picture's mark. Either `images` gains a function nobody planned, or every local paid check reports every placeholder as failing AC6 and AC23. `edits` is outside the core slice (module-map.md:142), so the next map revision catches this. |

## ADR 0002 round 1, findings 3-9

Source: `board/*/p4-06-hosting-jobs.md` §Review, round 1 (2026-12-29, `reviewer-architecture`, high), on
`adr/0002-hosting-and-jobs.md` at commit `bc380d9`. Modules: `jobs`, `generation`, `account-closure`, `render`
(`module-map.md`); findings 3 and 5 also for `p4-07` (the worker's host). Its Highs 1 and 2 were fixed on the card.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 3 | Medium | adr/0002-hosting-and-jobs.md:184 | "Jobs wait, and resume when it wakes" is credited to P3b. P3b only covers queued jobs while Postgres was stopped. An active job across a sleep loses its heartbeat (10 s), and the job can be retried while the original run is still going. | The Mac sleeps mid-generation. On wake, the monitor fails the job by heartbeat and a second worker slot (concurrency 2) runs the same unfinished step at the same time. That uses up one of the 2 crash retries and repeats AI or render cost. The ADR says only "a sleep itself not tested". |
| 4 | Medium | adr/0002-hosting-and-jobs.md:79, :95 | The AC6 bound (≤ 542 s) is shown for one entry (P6). But `closure.steps` runs at concurrency 1, and the sweep adds a new entry per lagging closure every 10 minutes (`<closure id>:sweep:<slot>`). Each of those entries retries for up to 31 days. | After a store outage of some hours, dozens of entries per closure become due on one worker when the store answers. A closure whose step is far down the queue restarts more than 10 minutes after the store answers, against account-deletion.md's bound. |
| 5 | Medium | adr/0002-hosting-and-jobs.md:52-53, :113 | "Resumes ≤ 22 s after a kill" assumes a new worker process starts at once, as `run.mjs` does. Decision 1's "one command" names nothing that restarts a worker that has died. | The worker crashes at night with an uncaught exception. Jobs wait until the owner restarts it, so sign-in codes expire and N2's 30 minutes pass. |
| 6 | Low | adr/0002-hosting-and-jobs.md:117-118 | The ADR says the demo "made" a 120-page book in 91 s. The demo README (app `12a8379`) records that book as "125, missed", i.e. it failed N3. A book that passes takes more fit renders. | A reader takes 91 s as a passing 120-page book. The margin to 30 minutes is large, so no NFR is at risk. |
| 7 | Low | adr/0002-hosting-and-jobs.md:154-160 | The render cost per book counts 3 runs. E14 (cited in A7) says a fit loop takes up to 5-6. | The per-book render line is understated by up to 2×. The line is `UNVERIFIED` and tiny next to N1. |
| 8 | Low | prototypes/job-runner/README.md:65-70 | Q5 ran two pg-boss instances in one process, while QUESTION.md says "two worker processes". The README says so. Q6 read back `retryLimit` 2,100 and `retryDelayMax` 600, not the ADR's `billing.mandates` values of 5,000 and 540. | The exact settings the ADR binds were never shown to be accepted. Small risk. |
| 9 | Low | adr/0002-hosting-and-jobs.md:91, :95-96 | Sweep keys get a new `jobs_keys` row per row per 10-minute slot, and keys are never deleted. | A refund that stays `owed` or `owner-fix` for 7 days adds about 1,008 key rows. The table grows without bound, which is harmless at 1,000 books a month. |

Round 2, finding 2 (same card, round 2, 2026-12-29, `reviewer-architecture`, high), on `adr/0002-hosting-and-jobs.md`
at commit `6299a63`. Its High (finding 1) was split to `p4-06-hosting-jobs.f1-retention-sweep`.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 2 | Low | adr/0002-hosting-and-jobs.md:85-87 | "The earlier, shorter backoff steps only add to this" has the sign wrong. The first four retry delays are 60-120, 120-240, 240-480 and 480-540 s (`failJobsBody` backoff in `plans.js`, then capped by `LEAST(retry_delay_max, …)`). So 1,000 retries take at least 538,740 s = 6.24 days, not ≥ 6.25, and 5,000 take at least 31.24 days. | A reader relying on "≥ 6.25 days" is off by about 0.01 day. Nothing depends on it: the 3-day and 14-day marks are enforced by the handlers, with a wide margin. |

## ADR 0004 round 1, findings 2-11, and round 2, findings 2-6

Source: `board/done/p4-14-adr-text-ai.md` §Review, round 1 (2026-12-29, `reviewer-architecture`, high) on
`adr/0004-text-ai.md` at `5079313`, and round 2 (same day, a fresh reviewer, high) at `d975078`. Module: `ai-text`
(also `writer`, `validator`, `catalog`, `metering`, `book-model`). Round 1's High 1 was fixed in part; what survived
round 2 is `p4-14-adr-text-ai.f1-one-release-bar`.

Round 1:

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 2 | Medium | `adr/0004-text-ai.md:3, :11, :30-52` | One ADR holds six decisions: the local routing, two format adapters, routing by setting, the schema contract of the port, the paying-tier release bar, and a judge independent of the writer. The title already joins two of them. This is the same defect recorded as Medium for ADR 0005 (`known-issues-adr.md` round 1, #5). | Changing the bar (finding 1) or the port's schema contract means superseding all of 0004, which reopens the local default. The alternative is a new ADR that contradicts part of 0004 while Decision 5 says 0004 "stands". |
| 3 | Medium | `adr/0004-text-ai.md:43-46, :89`; `architecture/book-schema.json` | DeepSeek strict mode supports only object, string, number, integer, boolean, array, enum and anyOf. It rejects minLength/maxLength and minItems/maxItems, and returns an error for a nonconforming schema (tool_calls guide, fetched 2026-12-29). `book-schema.json` uses allOf ×13, if ×28, not ×4, minItems ×29, maxItems ×16 and minLength ×1. B1's conversion ("oneOf written as anyOf, all keys required") misses all of these. Making optional keys required also changes the book schema, which `book-model` owns, yet B1's module column lists only the `ai-text` adapter. Strict mode also needs the `/beta` base URL, but the default `AI_BASE_URL` (:111) is not `/beta`. | The ≈ $0.25 B1 rerun, built as B1 describes, gets a schema error from DeepSeek on every write call. The other way out, a schema rewritten so strict mode accepts it, means editing `book-model`'s schema, which B1 never lists. |
| 4 | Medium | `adr/0004-text-ai.md:37-39, :140-141` | The ADR says the local routing "meets" ADR 0005 Decision 7, which sends the judge's picture checks through `ai-text`. The decided port, `complete({purpose, tier, prompt, schema, costRef})`, has no image input. The vision ✓ for `deepseek-flash` itself is confirmed on the pricing page (fetched 2026-12-29). | When `validator.judge` is built to send pictures, the `ai-text` interface and the module map's interface row must both change. That touches `ai-text` and `validator` for one behaviour, and it contradicts "meets it". |
| 5 | Medium | `adr/0004-text-ai.md:50-52` vs `:84`, `:93` | What "independent" means is defined two ways. Decision 6 and the bar say "a different model from the writer". B5 says "a second model family". | A run with `deepseek-v4-pro` judging `deepseek-flash` clears the bar as written in Decision 6 and :84, while B5 and KICKOFF's "independent LLM judge" would reject it. The gate passes on an ambiguity. |
| 6 | Medium | `adr/0004-text-ai.md:94, :132` | The B6 cost of "≈ $1–20 per provider" is priced on the tokens of 14 books. The bar needs the full set of 4 types × en, hi per tier, and the two Premium Hindi books not run are projected at ≈ ₹112 peak, about 49% of the measured 14-book peak cost ($2.45). The Consequences line also drops the 14-book qualifier. Claude's ~30% extra tokens is noted at :94 but left out of the $20. | The owner caps a Sonnet key at $20 on the strength of the ADR. The run stops partway through Premium, as p4-08's own run did at its cap, so the Premium bar cannot be judged. A realistic Sonnet figure is ≈ $35–40. |
| 7 | Medium | `adr/0004-text-ai.md:96, :144, :177` | B8 compares plain-column words per page (590 against 492, +20%). `p4-08` asked for words per laid-out page (course 269), and `page-fit` row 1 gives Hindi laid out as 296 against 269, which is +10%. E15 quotes only the plain figures. | `p4-11` applies "B8's Hindi correction" of +20% to every Hindi text cost, about twice the correction the laid-out figures support, and overstates Hindi book costs and prices (C8). |
| 8 | Medium | `adr/0004-text-ai.md:40-42, :113, :139` | The constraint that "`catalog` may not open a paying tier whose routing row has not cleared the bar" has no record that `catalog` could check. Any row can be re-routed with an environment setting and no code change (Decision 3). | An operator sets `AI_WRITE_PREMIUM_MODEL` to an unmeasured model in production. Paying orders run on it, and nothing in the system can tell that the row was never measured against the bar. |
| 9 | Low | `adr/0004-text-ai.md:112, :138` | There is one `AI_PRICE_*` per row. DeepSeek's price is halved off-peak, so metering always records the peak price. `p4-08` recorded both the peak and the billed figure. | The admin's cost per book (F11) and the C8 pricing inputs show twice the real cost of every off-peak book. |
| 10 | Low | `adr/0004-text-ai.md:122, :124` | Two of the six rejected alternatives have no trigger that would change the team's mind ("None", "—"). The checklist asks for one on each. | A reader cannot tell when "decide nothing" or "no port" would ever be reconsidered. Minor, since four rows do give one. |
| 11 | Low | `adr/0004-text-ai.md:62, :82` | The bar is defined on "that tier's `p4-08` book set", and Standard has none. | No paying Standard tier can ever be judged against the bar as written. |

Round 2 (line numbers at `d975078`):

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 2 | Medium | adr/0004-text-ai.md:91-93, :106 | B9 says the bar's evidence comes from the B1 rerun with "no extra calls". The bar also needs N7's labelled sample: an unticked medical topic, and an unflagged topic with a medical chapter. The `p4-08` book set has no medical topic (prototypes/ai-cost/README.md:190 lists finance, garden, tiffin, elephant). | The ≈ $0.25 rerun card, budgeted from B1/B9, cannot produce the N7 sample. Clearing the bar takes chapters that were never budgeted or carded, and the rerun reports the bar as evaluated when it was not. |
| 3 | Medium | adr/0004-text-ai.md:89-91, :188 (E16) | The bar names accuracy, repetition and topic fit as judged criteria but gives a pass mark only for simplicity (≥ 4). The product's mark is in specs/features/feature-04-validator.md:100-101 and Q1 :208 ("4 or more on each of the four"), and E16 cites only SPEC.md, which sets no mark for those three. | Someone writing a rerun card from the ADR alone could carry over `p4-08`'s ≥ 3 for those three criteria. A model would then clear the bar while failing the product validator's accuracy or repetition check at run time. |
| 4 | Medium | adr/0004-text-ai.md:87-88 | The bar now claims N6, but measures it only on en and hi. N6 requires simplicity ≥ 4 "in all nine languages" (SPEC.md:236). | A tier opens on a model cleared in two languages. In the other seven, N6 failures show up only at run time as regenerations, failed attempts and refunds. The validator still catches them, which is why this is Medium. |
| 5 | Low | adr/INDEX.md:11 | The Lines cell is "     197", with `wc -l` padding pasted in. The count itself is correct (197). | Cosmetic. Any tool or reader that compares the cell exactly against `wc -l \| tr -d ' '` sees a mismatch. |
| 6 | Low | adr/0004-text-ai.md:106-107 | B9 is placed before B8 in the table. | A reader scanning B1 to B9 in order misreads the sequence. |

Fix card `p4-14-adr-text-ai.f1-one-release-bar`, round 1 (2026-12-29, a fresh `reviewer-architecture`, high) at `d9cdf47`, PASS:

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | adr/0004-text-ai.md:3, :11, :27-28 (against :93-96) | The bar's short form, "(the validator's F4 checks, N6, N7)" in the title and H1 and "F4 with N6 and N7 (E16)" in the attribution, leaves out two checks of §The release bar: a judge that is a different model from the writer (Decision 6, from KICKOFF's "independent LLM judge", E7) and text cost inside the tier's `p4-11` budget. The attribution also files judge independence under the author's own choices, while Decision 6 credits KICKOFF. | A Phase 6 `catalog` or gate card written from the title or INDEX row alone takes "F4 checks, N6, N7" as the whole bar and opens a tier with the writer judging itself, or over budget. Medium, not High: the title says "this ADR's release bar" and :152 sends readers to Decision 5 and that section. |

## ADR 0002 fix card .f1-retention-sweep, round 1, findings 1-6

Source: `board/*/p4-06-hosting-jobs.f1-retention-sweep.md` §Review, round 1 (2026-12-29, `reviewer-architecture`, high),
on `adr/0002-hosting-and-jobs.md` at commit `d8a3300`. Modules: `jobs`, `messaging`, `generation`
(`module-map.md`). The round passed. **Finding 1 must be read by whoever plans the Phase 6 `jobs` card:** success-path
deletes must be fenced to the active attempt.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | adr/0002-hosting-and-jobs.md:76, :85-87, :93 | The guard treats any delete of a `created`/`retry` row whose id is then missing as a loss. But the ADR's own success path, "on any success `jobs` deletes the job row", is not required to be limited to the active attempt. In pg-boss 12.43.0, `deleteJob(name, id)` applies that limit (`attemptFence`: `state = 'active'` and the same `retry_count`) only if the caller passes a `JobAttempt` or the handler's `db` (`manager.js` `#handlerAttempts`). A plain `deleteJob(name, id)` deletes whatever state the row is in (`plans.js` `deleteJobsById`). Before this fix, such a delete of a `retry` row did no harm; now it reads as a loss. P9f tests only a delete after completion. | Known issue 3 case: the Mac sleeps while a `generation.attempts` job is running. On wake the monitor moves it to `retry` (same id, as P9b shows). The original run then finishes and succeeds, and `jobs` deletes the row with a plain delete. The trigger copies it to `jobs_lost`, the id is gone, and the sweep runs `giveUp`: the attempt is recorded failed and `JobEnded` published for a book that was made. The caller then retries (paying for the AI calls again) or refunds a delivered book. Medium because it needs known issue 3's timing plus an implementation choice the Phase 6 plan can still pin down. |
| 2 | Medium | adr/0002-hosting-and-jobs.md:75, :238 | (a) The API row says "if anything does, the guard", which is false for some paths. `deleteAllJobs()` with no name runs `TRUNCATE` on the base job table (`manager.js` `deleteAllJobs`, `plans.truncateTable`). `deleteQueue`/`deleteAllJobs(name)` on a `partition: true` queue run `DROP TABLE`/`TRUNCATE`. Neither fires a row trigger, and the ADR does not forbid `partition: true`. `cancel` deletes nothing, so the guard never sees it. (b) Some paths that end or remove a waiting job are missing from the table: `redrive` (deletes `state < 'active'` rows and re-inserts them under new ids, `plans.js` `redriveWhere`), `complete(..., {includeQueued})`, and `fail()` on a waiting job (`selectJobsToFailById`: `state < 'completed'`). If such a `fail()` sends the job to the dead letter, the dead-letter worker deletes the original before the 10-minute sweep, and `giveUp` then runs twice. (c) A `jobs.giveup` copy deleted while waiting is recorded under queue `jobs.giveup`, whose `giveUp` is "none", so the source's last step never runs. (d) The upgrade rule (:238) re-runs P9, but `q9.mjs` creates the trigger fresh on an empty database. So it cannot detect a pg-boss migration (run automatically at `start()`) that rebuilds `pgboss.job` and drops the existing trigger without an error. | No failure under the ADR as written: the adapter calls none of these on a waiting entry, and 10-year retention keeps the guard idle. But a later card that relies on "the guard covers API deletes", or a pg-boss major that rebuilds the job table, loses entries with no last step, and P9 still passes. Not a High: the design's main defences (10-year retention, only the worker supervises) do not depend on the guard. |
| 3 | Medium | adr/0002-hosting-and-jobs.md:89-92, :225-226; architecture/module-map.md:38 (`messaging.signin`/`.send`: "an entry holds the contact until sent, dropped or ... its code or link expires"); account-deletion.md:38 | 10-year retention removes the only limit on how long a waiting payload is kept when no worker runs. Sign-in and send entries hold an email address or phone number. Under the old retentions, a dead worker's `messaging.signin` payload was gone within 2 h, though without its last step. Now it stays until a worker runs the handler again, for however long known issue 5 leaves the worker down. The ADR does not record this against the map's "until ... expires" or ADR 0008's "keeps no contact". During normal running nothing changes: handlers end entries at their age marks. | The worker crashes on Friday night and nothing restarts it (known issue 5). Sign-in entries holding users' addresses and phone numbers stay in `pgboss.job`, and in any backup taken meanwhile, until Monday. That is days past their 10-minute or 1-hour expiry, against the map's statement. |
| 4 | Medium | adr/0002-hosting-and-jobs.md:76, :87 | "A re-inserted id is skipped (P9f)" cites evidence that does not show it. In run 4 and in my re-run, `reinsertedSkipped` is 0: the trigger never fired on the retry, because the deleted row was `active`. The skip branch of the sweep was never run. | A reader takes the skip as measured. If it is wrong in the adapter (for example, a check on `(name, id)` against the wrong table), the `fail()` path in finding 2(b) produces a false loss that P9 never shows. |
| 5 | Low | adr/0002-hosting-and-jobs.md:274-275 | A blank line separates the E17 row from the Evidence table. It renders as a loose line, outside the table. | A reader scanning the Evidence table does not find E17, which the path table at :68 cites. |
| 6 | Low | adr/0002-hosting-and-jobs.md:83-84 | Nothing says the order in which `jobs`' migration and pg-boss's schema install run. The trigger is created `on pgboss.job`, which exists only after the first `boss.start()`. | On a fresh database, the app's migrations run before any pg-boss `start()` and fail with "relation pgboss.job does not exist". This shows up on the first run, so it costs little. |

## ADR 0003 round 1, findings 2-7

Source: `board/*/p4-13-adr-render-engine.md` §Review, round 1 (2026-12-29, `reviewer-architecture`, high), on
`adr/0003-render-engine.md` at commit `fc156038`. Modules: `render`, `layout`, `validator` (`module-map.md`). Its High 1
(what sets `/Direction`) was fixed on the card.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 2 | Medium | adr/0003-render-engine.md:87 (with :86, :98, :160) | WeasyPrint's only stated reason for rejection is that it failed to install on this Mac. Its trigger, "passes rows 7-9 and 13 where Typst fails one", can never fire: D2 passes all four. The one rule Typst cannot meet (row 12, PDF/X; accepted cost :98) is one WeasyPrint's docs list. They give `pdf/x-1a, pdf/x-3, pdf/x-4, pdf/x-5g` and `device-cmyk()` (https://doc.courtbouillon.org/weasyprint/stable/api_reference.html, fetched 2026-12-29). | A printer answers that PDF/X is required (Revisit :160). The table then points the team only to Prince (USD 3,800, licence-marked PDFs). The free HTML/CSS engine, in the language the Phase 3 themes are already written in, is never weighed. The owner's bulk review sees the options weighed without this one. Contained, because the Revisit trigger reopens the decision. |
| 3 | Medium | adr/0003-render-engine.md:33-40, :107-108 | Decision 2 changes two module-map contracts and records them only as an uncarded follow-up. It adds `overflows` to `render`'s return. It also puts "the element library that draws each of the four types' element kinds" in `render`'s adapter, while the map gives `layout` "the four templates, themes and fonts" and `validator` reads template values from `layout` (N5). At the same time it says it "moves no responsibility between modules". | A Phase 5 planner of `validator` loads `module-map.md`, sees `render → {bytes, pages}`, and plans no overflow check. That is the case p4-03 showed page counts cannot see. Separately, a look value written into the Typst element library and not passed as a token is invisible to `validator`'s N5 comparison against `layout`'s template values. |
| 4 | Medium | adr/0003-render-engine.md:28-63 | The ADR holds eight decisions: engine and binary, port and `RenderInput` contract, font policy, CMYK policy, overflow mechanism, R2L post-step, EPUB deferral, version pin. `factory/templates/adr.md` §Rules says "One decision per ADR", because such decisions "cannot be superseded independently". | The printers answer p4-10's open question with "RGB accepted". Decision 4 must change, and the only way is to supersede ADR 0003 whole, including the engine choice and the port contract. |
| 5 | Low | adr/0003-render-engine.md:75 | The worst-case time uses 6 renders. p4-03's loop is up to 6 fit renders plus the contents render. Decision 5's overflow query adds a compile per render (the README says it compiles again). | Worst case at 301 pages locally is about 14 compiles, roughly 19 s, not 8.1 s. N2 and the 300 s step limit are not at risk. |
| 6 | Low | adr/0003-render-engine.md:30-31, E19 :149 | The pinned sha256 `7f9fdd95…e0fa` belongs to the `typst-x86_64-apple-darwin` archive. I checked it against my download. | Decision 1 says "the release binary checked by its sha256 (E19)". A Linux host (p4-07) needs a different archive whose hash this ADR does not record, so the check cannot be followed there as written. |
| 7 | Low | adr/0003-render-engine.md:30 | The wrap cover is assigned to Typst, but no wrap cover was made (README "Not tested"). The needs table has no wrap-cover row and no `UNVERIFIED` tag. | A reader of the needs table takes all three PDFs as shown. The spine-width page with bleed is assumed. Low risk, since Typst sets custom page sizes. |

Round 2 (source: `board/*/p4-13-adr-render-engine.md` §Review, round 2, 2026-12-29, `reviewer-architecture`, high, PASS), on
`adr/0003-render-engine.md` at commit `b82fa7a0`:

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | projects/ebook-generator/adr/0003-render-engine.md:37-39 (Decision 2), with :57-62 (Decision 6) | Decision 6 now needs a book-level input: a root `set text(lang: <book language>)` and a binding side "from the book's direction". The `RenderInput` contract in Decision 2 still lists only "language and direction per run". It has no book language or book direction field. The fix added the dependency but did not change the contract. | The `layout` build card follows Decision 2's field list and emits a language for each run only. The `render` adapter then has to work out the book language itself. If it takes the first run, an Urdu book that opens with an English title page gets a root `en`. That is case G3/G5: `/Direction /L2R`, `/Lang en`. The binding side is set from the wrong direction too. Contained: Decision 6 says "book language" in words, so a careful builder would add the field. |
| 2 | Low | adr/0003-render-engine.md:62 (Decision 6), E25 :159; prototypes/render-engine/README.md:28 and :121-123 | The ADR says `binding: auto` "follows each page's language" (README: "the language of each page's content"). Q5's own G4 contradicts this. Page 1 there is English content in `text(lang: "en")` but stays right-bound (outside edge left). So auto follows the language in force where the page starts, not the language of the content on it. | A reader could take the wording as a rule about content. No wrong build follows from it, because Decision 6 bans `auto` anyway. |

From the build (source: `board/*/p6-f03-05-render-screen-pdf.md` §Review, round 1, 2026-12-30, fresh `reviewer-code`, Opus 5.5
high), finding 11, beside round 1's finding 6. Module: `render`. The binary's sha256 it asks to record: the `typst` binary of the
darwin-x64 release archive `typst-x86_64-apple-darwin.tar.xz` (v0.15.1) is `a6fb5786e71f6f95d8323b326353770734c1e4624e7c108783ea578723916b46`
(app `src/modules/render/adapters/typst/index.ts`, `PINNED`), taken on 2026-12-30 from that archive, whose sha256 is
`7f9fdd9584866245de9a79e0add8f9236fae6f40a8a45e2c4771ccc14db4e0fa`, equal to E19 and to the digest GitHub publishes for it
(`prototypes/renderer-bench/installs.json`).

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 11 | Low | src/modules/render/adapters/typst/index.ts:17-25 vs adr/0003-render-engine.md:30-31, E19 | Pinning the binary's sha256, not the archive's, is the right reading of Decision 1: the archive's hash (E19) cannot check an installed binary. I verified it myself: archive `7f9fdd95…e0fa` = E19, and the `typst` inside it is `a6fb5786…6b46` = `PINNED`. But the binary hash is recorded only in app code, nowhere in the knowledge repo. ADR 0003 is accepted, so this goes to `adr/known-issues-adr.md` §ADR 0003, beside finding 6 (darwin-x64 only). | A later reviewer or an operator setting up a host cannot trace `a6fb…` to any committed source. Only the archive hash is in the ADR. |

## ADR 0003 time per book, re-measured

Source: `board/*/p6-f05-02-shared-front-pages.md` §Review, round 1 (2026-12-30, `reviewer-code`, Opus 5.5 high), finding 2
(Medium; raised to High by the coordinator, 2026-12-30), measured by `p4-render-time-remeasured` (2026-12-30) in
[`prototypes/render-time/README.md`](../prototypes/render-time/README.md). Modules: `render`, `generation`
(`module-map.md`). ADR 0003 is accepted and is not edited.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 2 | Medium | card §Residual risks, first bullet; `adr/0003-render-engine.md:79` | The 300-page render time is recorded only on this card, which goes to `done/`. ADR 0003 still says "301 pages: 1.35 s … Met with a wide margin", and nothing a planner reads carries the new measurement. This is not caused by this card: `render` is unchanged and the compose input is byte-identical. | In my run (load 5-7) the AC1 test took 287 s for its two renders, about 140 s each; the author measured 127 s. The fit loop is up to 6 renders (known-issues-adr §ADR 0003 r1 #5), so a 300-page Premium attempt spends about 13-14 min rendering. Up to 4 attempts would not fit N2's 30 min. Generation's planners keep building on the 1.35 s premise. |

Measured (app `7c6cd1d`, Typst 0.15.1, this Mac, load 3.2-23.5 recorded per run; every figure is a committed row of the
README's CSVs or `traces.jsonl`):

- **Time** (`adr/0003-render-engine.md:79`). One render of the Course book `test/render.test.ts` builds, through the app's
  port: 302 pages **83-131 s** (mean 106.4 s, highest 130.9 s at load 23.5), 201 pages 62-93 s, 101 pages 12-17 s; the effect of
  pictures is not distinguishable from load noise. Typst is over 99% of the step (compose, folder, read and free checks under 0.3 s together). ADR 0003's
  own 301-page book, run again now on the same Mac: 1.7-3.1 s, the same order as its 1.35 s; the app's template is not.
- **Cause.** The app's `book.typ` passes the whole `RenderInput` (697 KB at 302 pages) to every element function, though
  all but the contents need only five theme values. Passing a theme dict instead left the PDF byte-identical in every run
  checked (`ablate.csv` `identical`) and took 80-92% off the compile (88.2 s to 7.3 s) and 82-90% off the second run; the original grows with the
  square of the pages, the variant about linearly. The mechanism, Typst memoizing each closure call on its arguments, is
  inferred, not measured. Second: each render runs Typst twice, `compile` then `eval` for the overflow marks (Decision 5),
  a second full layout of 0.77-1.15x the compile. The rest (4 layout iterations against the bench's 2, `measure` in
  `together`, `beside`, `headed-table`; richer content) leaves 7-21 s against 1.7-3.1 s, not separated further.
- **Renders.** At most 6 per fit cycle (`MAX_RENDERS`), 2 Typst runs each, no separate contents render; the cycle restarts
  after each check round, so an attempt renders at most 2 (n + 1) + 1 times (93 at 45 chapters). Up to 4 attempts.
- **N2** (30 min, books that pass on their first attempt). Render alone, 300 pages, at 106.4-130.9 s a render: 1 render
  1.8-2.2 min; the fit loop's worst, 6 × 106.4 s to 6 × 130.9 s = **10.6-13.1 min** (35-44% of N2); one check round,
  12 renders, 21.3-26.2 min (71-87%); 3 attempts, 18 renders, 31.9-39.3 min; 4 attempts at 6 renders, 24 renders,
  **42.6-52.4 min: does not fit**. The attempt also writes chapters and makes
  pictures one after another; the whole attempt's time is `UNVERIFIED`. A render stays inside ADR 0002's 300 s step (28-44%).
- **Memory** (`:80`, `:100`). 2,184 MB max RSS for a 302-page render with pictures, against ADR 0003's 1.2 GB and its
  "about 1.3 GB per concurrent render".
- **What it changes.** Nothing measured here is against the engine choice: the same Typst renders ADR 0003's book in
  1.7-3.1 s, and the cost is in the template inside `render`'s adapter, which can change without changing the port. The time and memory rows of ADR
  0003's needs table do not hold for the app's template; read them with this entry. A faster render is a follow-up card
  (the card's §Out of scope); dropping the second Typst run would change Decision 5 and needs a superseding ADR.
- **Faster render merged** (2026-12-30, `p4-render-speed-theme-dict`): element functions take a theme dict; 302 pages now render in 8-12% of the old time (201.7 to 24.0 s, 155.9 to 12.8 s; reviewer 143.3 to 12.2 s), PDFs byte-identical; `typst eval` kept, about half of a render.
- **Section numbers.** This entry became §7 of the INDEX, so the ADR 0002 timer-queue section is now §8:
  `plans/feature-03-generation.md:202` and `:207`'s "`known-issues-adr.md` §7" (written before it) mean §8.

## ADR 0002 §Queues, the generation timer queue

Source: `board/*/p6-f03-08-attempt-policy-tests.md` §Review, round 1 (2026-12-30, `reviewer-code`, high), finding 8
(Medium), and the coordinator's decision D5 of 2026-12-30 (owner-delegated), recorded by
`p5-generation-interface-decisions`. Modules: `generation`, `jobs` (`module-map.md`). ADR 0002 is accepted and is not edited.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | `adr/0002-hosting-and-jobs.md` §Queues; `architecture/module-map.md` row `generation` | `generation` now owns a third queue, `generation.timers`, for its `lateAt` and `endAt` delayed entries, which attempts never occupy (D5). ADR 0002 §Queues gives settings for `generation.attempts` and `generation.events` only: no `retryLimit`, expiry or concurrency for the timer queue. | `jobs.defineQueue` refuses a queue without `retryLimit`, so `p6-f03-12`'s implementer must choose the timer queue's settings with no ADR behind them; a later ADR that supersedes 0002 should list them. |

## ADR 0013 round 1, findings 1-7

Source: `board/*/p4-a24-app-route-split-remeasured.md` §Review, round 1 (2026-12-30, `reviewer-architecture`, high), on
`adr/0013-app-route-split-per-route.md` at `bc08fe30^`. Modules: `src/app`, `languages`. Verdict PASS; findings 1, 2 and 4 are for
`p5-a22-remodule-screens` to apply when it names route folders; finding 3 for whoever records the owner's acceptance of ADR 0013.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | prototypes/app-route-split/measure.py:18-19 (`R['f08-07']`) | `f08-07` maps to `library` and `composition.ts` only. But module-map-surface §Routes gives `POST /api/library/download` to `p6-f08-04` and `-07`, and `f08-07` AC2 has "the route" answer `202 {remaking}`. So `api/library` is missing. | `p5-a22` AC3 starts from `R`, so `f08-07` would be re-moduled without `api/library`. Its builder then finds an unnamed route and must stop and release (ADR 0013 Decision 5), which also counts toward the Revisit limit. The chain numbers are not affected: `f08-04`, the other holder, is upstream through `library`. |
| 2 | Medium | adr/0013-app-route-split-per-route.md:38-45; measure.py:21-23 | `f11-01` AC4 says each later admin card (prices, orders, owner refunds, overdue) adds its own link to the admin home (B11). Decision 1 and `R` give `f11-03`, `-04`, `-06` and `-07` only their sub-folders, and their own criteria never mention the home. So the derivation in Decision 5 ("from its criteria") names no `admin/page.tsx` for them. | Up to four admin cards stop and release on the home file. The `admin` module keeps them in order, so no two edit it at once, but this is a stop-and-release we can predict now, and it eats into the "more than 2 of the first 10" Revisit trigger (E7). |
| 3 | Medium | adr/0013-app-route-split-per-route.md:7-8, 52-55, 106 | The supersession covers ADR 0011 Decision 2 only. Decision 3 here also replaces ADR 0011 Decision 4's sentence "`p6-f12-07` and `p6-f12-08` hold `src/app` whole". Follow-ups plan only "Decision 2 superseded by 0013" on ADR 0011's status. | After acceptance, a planner who reads ADR 0011 §Decision (it is on `p5-a22`'s Files to load) is still told that both sweep cards hold `src/app` whole. That contradicts ADR 0013 Decision 3, and the E admin cards would queue behind D again. |
| 4 | Medium | adr/0013-app-route-split-per-route.md:52-55; measure.py:63-65 (`SWEEP`) | The sweep cards name only route folders and root files that some open A-D card holds. Existing screens that no open card holds fall outside `f12-07` and `-08`: `refused-topics/`, `not-found.tsx`, `error.tsx`, `global-error.tsx`, `error-screen.tsx`, `client-lang.ts` (ebook-app `c969741`). | `f12-08`'s every-screen walk finds a word to fix in one of them, for example the not-found or error screen, and has to stop and release instead of fixing it. |
| 5 | Low | prototypes/app-route-split/measure.py:97 (`NEEDW`) | `ordering()` treats a span as order-only when it has an ordering phrase and none of the `NEEDW` verbs. `NEEDW` lacks "creates", "adds", "holds" and "exists", so a span like "the card before this one on `x`, which creates `y`" would count as order only. No failure scenario identified: none of the 9 drops depends on it (all checked), and `diff_up.py` shows every loss. | A future re-derivation could drop an edge that carries a real need, phrased with one of those verbs. |
| 6 | Low | architecture/module-map.md:77 | "never one file in it" was removed from the current `src/app` rule while ADR 0013 is still pending. | This loosens A22 before acceptance. Prefix compare still holds the entries apart, so it is wording drift only. |
| 7 | Low | prototypes/app-route-split/README.md:42 | "(33 → 32 since `.f2`)" explains E only. D also moved, 20 → 19. | A reader comparing against the seed table cannot account for D. |

## ADR 0002 Decision 4, `jobs.step` not built

Source: `p6-f03-10-attempt-makes-book` round 1, finding 5 (Medium, 2026-12-30, `reviewer-code`), gathered into
`p6-f03-10-attempt-makes-book.m1-gathered` (owner-delegated 2026-12-30: recommended option). Modules: `jobs`, `generation`
(`module-map.md`), `account-closure` (`architecture/account-deletion.md`). ADR 0002 is accepted and is not edited; this note
qualifies Decision 4.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | `adr/0002-hosting-and-jobs.md` Decision 4 (`jobs.step(name, fn)` records each finished step in `jobs_steps`, owned by `jobs`); ebook-app `a7e123f` `src/modules/jobs`, `src/modules/generation/migrations/001-attempts.sql` | Decision 4's `jobs.step` and `jobs_steps` are **not built**, and no card builds them. `generation` keeps its own steps in `generation_steps` (job, attempt, step name, JSON result, bytes; deleted with its attempt row): a step's result, and a picture's or a render's bytes, are its owner's to keep, and the map allows `jobs_steps` to hold only ids, never a result. The behaviour Decision 4 asks for holds: a retried attempt skips the steps it finished, and every step is safe to repeat. The ADR's text and the follow-up at :236 (`jobs` owns `jobs_steps`) say otherwise. | A card planned from the ADR builds against `jobs.step`, which `jobs` does not export, or looks for a `jobs_steps` table, which no migration makes. The map's `jobs` row, `account-deletion.md` and this note say what is built; the account-closure design's "each later step is its own `jobs.step`" reads as a step of its own, whose state is the row's. |

What becomes of `generation_steps` rows: erased with their attempt (foreign key, `on delete cascade`) by
`generation.eraseUser(userId, bookIds)` (`account-deletion.md` AC30 row). A change of Decision 4 itself, such as a shared `jobs.step`
for more than one owner, is a new ADR that supersedes it.

## ADR 0015 round 1, findings 6 and 7

Source: `board/*/p4-adr-judge-different-model.md` §Review, round 1 (2026-12-30, `reviewer-architecture`, FAIL on High 1; Mediums
2-3 and Lows 4-5 were fixed by the card, by the coordinator's word). Copied word for word (`review-loop.md` §Follow-up cards);
its line numbers are those of the ADR as reviewed. Modules: `validator`, `ai-text` (`module-map.md`). Finding 7's spec edit is
named as a follow-up in ADR 0015 §Consequences.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 6 | Low | adr/0015-judge-different-model.md:84-98 | Leaving the writer's prompt out of the fingerprint is right: it does not change the judge's recall on the fixed sample. But no trigger checks that the sample still looks like what the writer produces. No failure shown beyond this scenario. | A writer card adds an extra type, or changes chapter length (ADR 0004 B3). The judge receives content the sample never tested, with no re-run and no review of the sample. |
| 7 | Low | adr/0015-judge-different-model.md:183-185 | The Open section calls `known-issues-f04` §12 findings 1-3 "met". feature-04 AC16b, AC16c and AC28 still say "after any change of its judge model" and list no `independence` or `judgeTested` fields or 90-day expiry. No matching edit to the spec is named. | A planner builds from AC16c's text and the ADR's C5/C6. The two disagree on when a re-run is needed until someone edits the spec. |

## ADR 0015 round 2, findings 2-6

Source: `board/*/p4-adr-judge-different-model.md` §Review, round 2 (2026-12-30, a fresh `reviewer-architecture`, FAIL on High 1,
which `split.sh` filed as `p4-adr-judge-different-model.f1-two-process-settings`). Copied word for word (`review-loop.md`
§Follow-up cards); numbered as in that verdict, its line numbers those of the ADR as reviewed. Modules: `ai-text`, `validator`,
`catalog` (`module-map.md`). Findings 3 and 5 are folded into ADR 0015 C4 by the `.f1` card (2026-12-31: probe retry with backoff and an admin notice;
probe records in the shared database, no web probe); 2, 4 and 6 are for the planner.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 2 | Medium | 0015:77-79, :83-84, :105 | The probe is "the cheapest request ... (a one-token completion)". It does not have to send the row's own parameters (thinking, schema mode), and nothing says what happens when its reported id differs from a real call's. The fingerprint (i) contains "the id reported", and a live call's id replaces the probe's. The tier fails closed, so this is not High. | Suppose a provider reports a different id for the one-token probe (Y) than for real judge calls (X). That is possible by thinking mode or by echoing the alias, and E3 is untested. The pass is recorded on F(X). After each restart the probe gives F(Y), so every paying tier answers `no-pass`. It reopens only after a sample run (₹170-616 `UNVERIFIED`) or some incidental judge call. Each deploy closes sales. |
| 3 | Medium | 0015:102-103, :75-77 | "If the provider is down at the probe, the tier stays `identity-unknown` and opens at the next successful probe". But the only triggers for a probe are start-up and a setting change (and settings change only at a restart). No retry is defined. | A DeepSeek outage of a few minutes during a deploy leaves every paying tier closed until someone restarts the app. Nothing tells the admin. |
| 4 | Medium | 0015:111-116, :196-197, :209 | C5 (ii) and (v) now hash code outside the judge files (`strictSchema`, the adapter, the shared chapter-to-text path, which the writer also uses). That is right, but the duty to re-run the sample (:209) and the accepted cost (:196) still name only "the judge's files". | An `ai-text` adapter card or a `book-model` `strictSchema` card for the writer deploys. Every paying tier closes with `no-pass` in every language, and no card's criteria say to re-run the sample or who runs it. The tiers stay closed until someone notices. Fingerprint churn arrives from deploys that never touched the judge. |
| 5 | Medium | 0015:75-77 (with ADR 0002 / SPEC C1: web on Vercel) | "At start-up" in a serverless web process means at each cold start. The ADR does not say whether probe records are shared, or whether a fresh instance answers `identity-unknown` until its own probe returns. No failure is certain: the planner can persist the records. | If records are per instance, quotes on a cold instance fail intermittently. The nine probes also repeat on every cold start, which is outside the "each start-up" cost (:203). |
| 6 | Low | 0015:98-100 vs :105 | Case (b) says `no-pass` comes "at once, before any probe". But the fingerprint's part (i) includes the reported id, which is unknown before the probe, so `identity-unknown` also applies. Both close the tier. | The planner has to choose which of the two reasons to show. The result is the same. |

## ADR 0014 round 2, finding 2

Source: `board/*/p4-adr-drawn-diagrams.md` §Review, round 2 (2026-12-30, `reviewer-architecture`, FAIL on High 1, which
`split.sh` filed as `p4-adr-drawn-diagrams.f1-writer-rollout`; Low 3 was fixed on the card). Copied word for word
(`review-loop.md` §Follow-up cards); its line numbers are those of the ADR as reviewed. Modules: `book-model` (the schema
checker), `diagrams` (`module-map.md`). Folded into the `.f1` card's direction (use `if`/`then`, which the checker supports).

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 2 | Medium | adr/0014-drawn-diagrams.md:67-68 | The shape the ADR fixes uses `dependentSchemas`. The app's only schema checker does not support that keyword: `schema-check.ts` lists it in neither ENFORCED nor NOTES. `unsupportedKeyword` refuses it, and `schemaProblems` (which `book-model.validate` uses) would not enforce it. The `if`/`then` keywords, which the checker does support, express the same rule. | The existing test `test/schema-check.test.ts:146` (`unsupportedKeyword(bookSchema) === null`) fails on the schema card, so the schema card has to depart from "this ADR fixes its shape". The test catches it at low cost, which is why this is Medium and not High. |

## ADR 0014 fix card .f1-writer-rollout, round 2, finding 2

Source: `board/*/p4-adr-drawn-diagrams.f1-writer-rollout.md` §Review, round 2 (2026-12-30, `reviewer-architecture`, PASS;
Medium 1 was folded into ADR 0014's how-to row by the coordinator's exception to rule 6). Copied word for word
(`review-loop.md` §Follow-up cards); its line numbers are those of the prototype as reviewed. Modules: `writer` (the schema
card's no-`diagram` test), `prototypes/drawn-diagrams`.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 2 | Low | projects/ebook-generator/prototypes/drawn-diagrams/writer-strip.mjs:79, writer-strip.test.mjs:73-74 | `writerSchemas` names its two schemas by hand. The test then asserts that the keys equal `['chapterSchema','howToSchema']`, which is always true, so the prototype cannot catch a new writer schema. ADR line 99 correctly asks the schema card's test to cover every exported writer schema. The prototype only models that rule. | A reader of E14 may think the prototype shows that a new writer schema would be caught. It does not; only the schema card's app test can. |
