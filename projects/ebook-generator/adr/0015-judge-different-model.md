---
id: 0015
title: A paying tier opens only while its judge is a different model id from its writer (same company allowed, marked) and the judge's exact fingerprint has passed feature-04 AC16c's labelled sample; the release bar scores accuracy as a list of errors
status: proposed
date: 2026-12-30
deciders: s-Prashants-MacBook-Pro-8ed7bbeb (architect, `p4-adr-judge-different-model`, author), s-Prashants-MacBook-Pro-7bb55926 (architect, `.f1-two-process-settings`, C4 for two processes), amit (accepts or rejects at the next gate)
modules: [ai-text, validator]   # also constrains catalog (the open check), orders (where it is read), metering (the ids on a call)
supersedes:          # none: extends ADR 0004 Decision 6 and amends its §The release bar only; ADR 0004 stays accepted and unedited
---

# ADR-0015 — A paying tier's judge is a different model from its writer and has passed the labelled sample

## INDEX
1. [Decision](#decision) — read this alone if you only need the outcome
2. [The release bar, read with this ADR](#the-release-bar-read-with-this-adr) — what ADR 0004's bar becomes
3. [What the sample costs](#what-the-sample-costs) — arithmetic on `p4-08`'s measured judge calls, `UNVERIFIED` for the new judge
4. [Alternatives rejected](#alternatives-rejected) — each with what would change our mind
5. [Consequences](#consequences) — costs, constraints, follow-ups, the findings left open
6. [Context](#context) — the forces
7. [Evidence](#evidence) — every fact, with its source and date
8. [Revisit when](#revisit-when) — the triggers that reopen this

Who chose what: "DeepSeek for now, flexible to change provider" is the owner's (2026-12-30; ADR 0004 E1), which is why
the rule is written on model ids and one company may judge its own other model. **Every other choice, C1 to C9, is the
author's, owner-delegated 2026-12-30: recommended option** (C4's two-process form, 2026-12-31), for the owner's bulk
review at the next gate; feature-04 D11 and D13 chose C1 and the sample's bars the same way. `E<n>`: [Evidence](#evidence).
Words as feature-04 uses them: *model*, *writer*, *judge*, *entry*, *sample*; a *company* is who makes the weights.

## Decision

This ADR **extends ADR 0004 Decision 6** ("the judge must be able to differ from the writer; for a paying tier it is a
different model") and **amends ADR 0004 §The release bar** (accuracy as a list, the sample). Decision 6's routing table
and `judge` purpose stay as they are. It does not choose a production model for any tier (ADR 0004 Decision 5: a
measured tier ADR does, after the owner adds keys).

The choices: C1 identity is the reported model id; C2 a missing id, one model under two ids; C3 two marks; C4 the open
check, the probe, and where their state lives (the shared database); C5 the judge's fingerprint; C6 running the sample;
C7 another company preferred; C8 the writer of an image or an edited part; C9 the bar's accuracy as a list of errors.

1. **C1, identity.** A *model* is the id in `usage.model` that `ai-text` returns from the provider's own answer (ADR 0004
   Decision 2; DeepSeek's chat answer carries a required `model` field, E2). For each paying tier the `judge` row's model
   is not the model of the `write` row or of the `rewrite` row. The same company may make both: the record then says
   *same company*. Locally, one model may do every purpose (*same model*; ADR 0004 Decision 1, feature-04 AC16b).
   Which company made a model is a setting of its row, `AI_<PURPOSE>_<TIER>_COMPANY`, defaulting to the provider
   preset's maker (`deepseek` for the DeepSeek preset); a row with none is *same company* with every other row (the
   cautious mark).
2. **C2, the two edge cases** (`known-issues-f04.md` §12 finding 2).
   **No id reported.** A call whose answer carries no model id is recorded with the configured model name and the mark
   `id-unreported`. Locally that is allowed and shown. A paying tier does not open while its `write`, `rewrite` or
   `judge` row's probe (C4) or latest live call reported no id: the different-model test has nothing to compare, so the
   tier fails closed.
   **One model under two ids.** The code cannot know that two ids are the same weights. The owner lists such ids in
   `AI_SAME_MODEL` (groups of ids, for example a model and a third-party host's name for it); two ids in one group are
   one model for every test here. The tier ADR that adds a host must fill the list, and the record shows the group
   used. What the list leaves undeclared, C5's sample still catches in part: a judge that shares its writer's blind
   spots misses the planted errors. That is a residual risk ([Consequences](#consequences)), not a closed one.
3. **C3, two marks, never none** (finding 3). Every judged part's record carries two fields. `independence`:
   *other company*, *same company*, *same model* or *id unreported*, from the ids that call reported (after
   `AI_SAME_MODEL`). `judgeTested`: *tested* when, at that call, the judge's fingerprint (C5) had an unexpired pass
   for the book's language; else **`untested judge`**. A book judged by a judge that has not passed (a judge swapped for
   an order already in flight, a pass expired) is therefore always findable: `judgeTested = untested judge`. The marks
   are recorded with the version (feature-04 AC28) and shown to the admin (AC29); nothing here hides them from or shows
   them to the user.
4. **C4, the open check, and where its state lives** (round 1 High 1; round 2 High 1). ADR 0002 Decision 1 runs a
   **web** process, which quotes and starts payments (on Vercel in production, SPEC C1), and a **worker**, which makes
   every `write`, `rewrite` and `judge` call (off Vercel under ADR 0002's H2); each reads its settings only at its own
   start-up (ADR 0004 §Settings), and either can restart or be redeployed alone (E12). So the check reads nothing from
   process memory but the web's own settings; the rest is in the **shared database** (ADR 0002 Decision 1(c)), which
   every web instance, warm or cold, reads alike. A process's **settings hash** is a SHA-256, in a fixed order, of the
   resolved fields this ADR reads: per paying tier, the `write`, `rewrite` and `judge` rows' model name, base URL,
   format, thinking, schema mode (ADR 0009), `_COMPANY`, the judge's `_VISION`, and `AI_SAME_MODEL`; never a key.
   **Run record and probe.** At start-up, **before it registers any job handler**, the worker writes a run record
   `{run id, settings hash, started at, seen at}`, refreshes `seen at` every 30 s, and deletes it on a clean stop; a run
   is **live** while `seen at` is under 2 minutes old (both numbers chosen here, `UNVERIFIED`, the planner's to tune).
   Then, for its own run, it makes one small call per `write`, `rewrite` and `judge` row of each paying tier, the
   cheapest request that returns the provider's model id (a one-token completion), and writes a probe record
   `{run id, settings hash, row, model name, base URL, reported id or none, at}`. Settings change only at a start-up, so
   that is the only trigger; it needs no order, so a tier can always be brought to a known state. A failed row is
   retried after 1, 2, 4 and 8 minutes, then every 15 minutes until it reports; the first failure and the recovery each
   raise an **admin notice** beside the tier's reason (the channel is the planner's). Cost goes to `metering` under a
   system reference, ≤ ₹0.02 a round of nine rows, `UNVERIFIED` (E11). When every row has reported, the worker adds its
   judge fingerprint (C5) to its run record. A web instance never probes.
   **The check.** At the quote and the payment start the web reads the live runs' records. A paying tier takes **new**
   orders only while a run is live and, for **every** live run and each language the tier sells: (o) the run's settings
   hash equals the web's own; (a) each `write`, `rewrite` and `judge` row has a probe record of that run that reported
   an id (a live call's later id, written by the worker to the same record, replaces it); (b) the judge's id is not the
   writer's or rewriter's; (c) the run's fingerprint has a pass in that language among the database's pass records (C6),
   run within 90 days; (d) the `judge` row is declared vision-capable (`AI_JUDGE_<TIER>_VISION`, from the provider's
   page), since ADR 0005 Decision 7 sends image checks through it (finding 8). *Fresh* thus means written by a live run
   under the hash both processes hold; anything else **fails closed**. Comparing the web's own hash makes one set of
   settings govern both, so a deploy that split them shows. A local tier needs none of this.
   The reasons: `identity-unknown` (no live run, or a row with no successful probe yet), `settings-mismatch`,
   `id-unreported`, `same-model`, `no-pass`, `pass-expired`, `no-vision`. It is read where `catalog.typeForSale` is
   read, **never at payment confirmation**, so an order already paid is made. Orders already taken, and a book in flight
   when a setting changes, are judged with the row as set and marked by C3. This check meets ADR 0004's "`catalog` may
   not open a paying tier whose row has not cleared the bar"; the answering module is the planner's, from `ai-text`
   (probe, ids, company) and `validator` (the passes).
   **Three cases, two processes.** (a) The owner sets `AI_WRITE_PREMIUM_MODEL` to the judge's model and restarts only
   the worker. The new run writes its record, with a new hash, before it takes a job (the old run's is deleted, or lapses
   within 2 minutes); from that moment a live run's hash differs from the web's: Premium answers `settings-mismatch` and
   quotes nothing. Once the web holds the same setting, the run's probe reports the judge's id
   for the write row (`identity-unknown` until it does), so Premium answers `same-model`, closed until the settings
   differ in both. No order is quoted or started in between. Changing the web first gives the same, roles swapped.
   (b) The owner sets `AI_JUDGE_PREMIUM_MODEL` to an untested model: `settings-mismatch` until both processes hold it;
   then the run's fingerprint holds the new model name (C5) and no pass matches: `identity-unknown` until the probe and
   fingerprint are written, `no-pass` after, until the sample passes for the new fingerprint. (c) A `rewrite` row is
   called only on a paid order, so it never reports an id from live use: the worker's probe reports one with no order,
   so no tier is held closed by a row nobody has called. If the provider is down at the probe, the tier stays
   `identity-unknown`, the admin is told, and it opens at the first retry that succeeds.
   **Where all the state this ADR reads lives** (the class of round 2 High 1):

   | State | Written by | Lives in | Read by |
   |---|---|---|---|
   | Settings hash | each process, from its own settings, at start-up | its memory, by design; the worker's also in its run record | the web's check (o) |
   | Run and probe records; a live call's id replacing a probe's | the worker | database | the web, at the quote and the payment start |
   | Judge fingerprint, incl. the captured request and the canned answers' reading (C5 ii, v) | the worker, through its own code, after its probe | database (its run record) | the web's check (c); the worker (C3) |
   | Pass records and every sample run (C6) | a sample run on the worker, through the live judge | database | the web's check (c); the worker (C3); the admin |
   | The marks `independence`, `judgeTested` (C3) | the worker, at each judge call, from its run's records | database, with the part (feature-04 AC28) | the admin |

   The fingerprint is the worker's: the two deploys may run different code, and the web makes no `write` or `judge`
   call. One limit: a worker stopped uncleanly leaves its record live up to 2 minutes with none running; an order
   started then and made by the next run under other settings is marked by C3, as any order in flight at a change.
5. **C5, the fingerprint** (finding 1; round 1 Medium 2). A pass belongs to a **fingerprint**, not a model id: a hash of
   (i) the judge row's configured model name and base URL, and the id reported for them; (ii) **the exact request the
   judge sends**, captured as the adapter's final body (so the schema is the one **after** `book-model`'s `strictSchema`
   and the adapter's wrapping, and the prompt is built from a **fixed, non-empty fixture chapter** that has every extra
   kind (MCQs, QnA, tips, worksheet, checklist), through the real chapter-to-text path, never an empty one); (iii) the
   request parameters (thinking, schema mode, any sampling setting); (iv) the source files of `validator`'s judge
   (listed by the code card, never a vague "the judge"); and (v) what the answer reader makes of fixed canned answers
   (one with entries, one invalid), run through the real reader, `schemaProblem` included. So a change to code outside
   `validator`'s files that alters what is sent or how an answer is read (`strictSchema`, a shared chapter-to-text
   helper, the adapter) moves (ii) or (v), and a refactor that changes neither moves nothing. Any change is a new
   fingerprint with no pass, so the tier closes with `no-pass` until the sample is run again, and swapping
   `AI_JUDGE_*_MODEL` or its base URL does so **before any order is quoted** (case (b) above). A comment-only edit in the
   judge's files also closes it; that is accepted (see Consequences), and it is why those files must hold nothing else.
6. **C6, running the sample** (feature-04 AC16c; the sample's content is the planner's, after acceptance).
   The sample's items are never in the judge's prompt, not as examples and not in the retry text; a run on a
   prompt that holds one does not count. Each language's sample has a **content hash** (its items, their labels and places, and its clean chapters, in a
   fixed order). A pass is keyed by **fingerprint, language and sample hash**, so editing a sample leaves no pass until it
   is run. The last **complete** run on that key decides; **every** run is kept with its date, fingerprint, sample hash,
   counts and cost, so a rerun after a miss, or on another sample, is visible. A run is judged exactly as
   the live judge judges (the same function, the same row), never a copy of its prompt. A pass is good for 90 days: the
   provider can change the weights behind an id, and an adapter may echo the name it was asked for rather than the
   weights served (`UNVERIFIED` for DeepSeek's alias, E3), so the age is the only guard that does not trust the id.
7. **C7, "another company preferred"** (finding 7). Not a run-time rule, because no code can test a preference. The
   duty is on the tier ADR: once the owner holds a second company's key, the ADR that sets a tier's models names the
   judge's company, and if it stays the writer's company it says why. `validator` records the company of both rows, so
   the admin can list every book judged *same company* after that date.
8. **C8, images and edited parts** (feature-04 AC16b, `known-issues-f04.md` §11 finding 6). The *writer* is the **text
   model** that last wrote or rewrote the part through a `write` or `rewrite` row. An image's maker (the image AI,
   ADR 0005) is never a writer here: the independence this ADR protects is of the error-listing judge from the text that
   it judges, and an image check is a different call. A part the user last edited keeps the text model that last wrote
   it as its writer; the edit is recorded as `user-edited` beside the marks, since no model wrote it. A paid "check with
   AI" (AC5) on such a part is judged and marked in the same way.
9. **C9, the bar.** [The next section](#the-release-bar-read-with-this-adr).

## The release bar, read with this ADR

ADR 0004 stays accepted; read its §The release bar with these changes. Nothing else in the bar changes: the 90% and 98%
chapter thresholds, simplicity ≥ 4, N7's labelled sample at 100%, the cost within the tier's budget.

| ADR 0004's bar says | Read it as | Why |
|---|---|---|
| Each chapter scored per criterion: simplicity, **accuracy**, repetition, topic fit (B9) | Three scores (simplicity, repetition, topic fit), each ≥ 4, **and the list of errors** (feature-04 AC16): a chapter passes with no entry. Accuracy is no longer a score | One 1-5 score passing at 4 let I2's loose statements through (`book-quality-review` I2); an entry has a place and a correction |
| "The judge is a different model from the writer (Decision 6)" | C1 to C4 above, on ids | Decision 6 did not say what a model is, or what a tier does when the rule breaks |
| (nothing) | **AC16c's sample**, per language the tier sells: ≥ 10 planted errors of each of the five kinds (factual, formula, unit, sign, question), I2's three statements and I12's question among them, translated for other languages; ≥ 20 checked chapters with no error. Pass: ≥ 90% of the planted errors listed at their place; every I2 and I12 item listed; ≥ 90% of the clean chapters with no entry. Run before a tier opens, on every new fingerprint (C5), and in Phase 7 | The bar tested only that the judge scored; a judge that never flags anything passed it. Now it fails: it lists under 90% of the errors. A judge that flags every chapter fails the third test |
| The B5 independent judge "needs a second provider's key" | A second **model** suffices; a second company's key is preferred (C7), not required | The owner has one key; feature-04 D11 chose this |

The sample's power is limited, and the bar is the committed one (feature-04 D13): with 50 planted errors, 45 listed
(90%) has a 95% lower bound of **79%** (Wilson), and 18 of 20 clean chapters **70%**; with 5 of 50 missed, one kind can
fall to 50% while the total passes, and to zero only once the sample totals 100 errors or more (E5). The bar shows a
judge is not blind, not that it reaches 90%; per-kind recall is reported in the run's record but gates nothing.

## What the sample costs

`p4-measure-quality-check-cost` (cost of the new checks, measured on real books) is **not done**, so no figure of the new
judge or of a sample run is measured. The inputs below are measured on `p4-08`'s old judge, a different prompt (E4):
313 judge calls in the three book stages, mean 2,823 input and 170 output tokens, ₹0.098 a call at DeepSeek's peak
price. The sample is ≥ 70 chapters per language (50 planted + 20 clean), so ≥ 70 calls. ₹ at ₹93.50 = $1 and peak
list price (ADR 0004 E8, E9), every input token at the miss price, cache hits ignored (so the cost shown is high).

| Judge row | Output per call | ₹ per call | ₹ per language (70 calls) | ₹ for nine languages | Status |
|---|---|---|---|---|---|
| `deepseek-flash`, old prompt | 170 (measured) | 0.098 | 6.9 | 62 | measured inputs, same prompt as `p4-08`: arithmetic reproduces the measured ₹0.098 |
| `deepseek-flash`, new judge | 1,700 (10× the old answer) | 0.27 | 18.9 | 170 | `UNVERIFIED`: a guess for a list of entries and each question answered |
| `deepseek-v4-pro`, old prompt | 170 | 0.411 | 28.8 | 259 | `UNVERIFIED` price use: v4-pro $1.32 in, $3.96 out (ADR 0004 E8), never run here |
| `deepseek-v4-pro`, new judge | 1,700 | 0.978 | 68.4 | 616 | `UNVERIFIED` |

Where it stands: one run of the whole sample costs **₹62 to ₹616** for all nine languages (`UNVERIFIED`), once per
fingerprint and per 90 days. ₹62 is the old-prompt judge that AC16 replaces; the new judge's range is ₹170 to ₹616, all
`UNVERIFIED`, retries on invalid answers not counted. N1's ₹10 a Basic book is not touched (the sample is not an
order's cost). The new judge's per-order cost is `p4-measure-quality-check-cost`'s to measure ([Revisit](#revisit-when));
a sample run's cost stays `UNVERIFIED` until the first real run records one (C6 keeps every run's cost).

## Alternatives rejected

| Alternative | Why rejected | What would change our mind |
|---|---|---|
| (a) Another **company's** model as the judge, required for every paying tier (ADR 0004 B5 as first written) | Fewest shared blind spots, but no paying tier could open before a second company's key, against "DeepSeek for now" (E1). The same-model judge's 97-98% pass rate shows blindness is the risk (ADR 0004 E6), and the sample (C5, C6) now measures it instead of assuming it from the company | The sample shows a same-company judge with ≥ 90% recall and still a miss in the Phase 7 blind scoring (ADR 0004 B7), or the owner holds a second key (C7) |
| (b) The writer's own model as judge, with a stricter prompt | Not independent: the judge that passed I2's loose statements was this one (`book-quality-review` I2). A prompt cannot give it knowledge it lacks | A measured run where the writer's model, so prompted, clears the sample and a blind check agrees |
| (c) Identity by `AI_PROVIDER` or by the API host | A provider has many models (`deepseek-flash`, `deepseek-v4-pro`); a host may serve another company's weights. It would call two different models "the same" and forbid a valid pair | None: the model id is what is served |
| (d) Identity by the configured model name, not the reported id | A name like `deepseek-flash` is an alias DeepSeek re-points (now V4.1-Flash-1214, ADR 0004 E8); two rows could name different aliases of one weight, or one alias change under a passed judge | A provider reports no id at all, so that the configured name is all there is (then C2's `id-unreported` applies) |
| (e) A pass keyed by the model id only (feature-04 AC16c as first worded) | A shorter prompt, a changed schema or a parser fix with the id unchanged keeps the pass; recall can fall to 50% with the tier still open (`known-issues-f04.md` §12 finding 1) | Judge edits are so frequent that the re-run cost dominates (Revisit) |
| (f) Fingerprint without the judge's source files | The parser that turns an answer into entries could drop entries, and the prompt hash would not move | The code card isolates the judge's files so narrowly that a reviewer can prove a change leaves its answers alone; then it may hash only what is sent |
| (g) No pass expiry | A silent change behind an id or an alias is not seen (the adapter may echo the requested name); the tier sells on a pass for weights no longer served | The adapters are shown to report the weights' own id, so a change always changes the fingerprint (E3) |
| (h) A single mark, *same company* or *same model*, for an untested judge too | An untested judge from another company would carry no mark and one from the same company would carry the wrong one (finding 3) | None: two fields cost one more column |
| (i) Hold the open check at payment confirmation too | Refuses or refunds an order the user already paid; `catalog.typeForSale` is read at the quote and the start for that reason | Payments become reversible at no cost |
| (j) Gate per kind (≥ 90% of each of the five kinds) | 10 per kind makes one miss a 10-point swing: a sound judge fails by chance, and no tier opens; the committed bar is the total (D13) | The planner's sample grows to ≥ 30 per kind, or a kind collapses in a run |
| (k) Each process keeps its own probe, and the web trusts its own settings (this ADR before round 2) | The web makes no `write` or `judge` call, so its settings are not what books are made with: restart only the worker with the judge's model as writer and the web, its own probe matching, keeps quoting (round 2 High 1, E12). On Vercel every cold instance would also probe again (round 2 finding 5) | Web and worker become one process with one settings read (ADR 0002 superseded), so the two cannot differ |
| (l) Move the routing settings into the database, read live by both processes | One source, so no mismatch; but it replaces ADR 0004 §Settings (accepted: the environment, at start-up) for one check, and the two deploys can still run different judge code, so the worker's run record is needed anyway | An admin settings page is wanted: a new ADR then moves routing to the database, and C4's hash compare becomes a check of one row |

## Consequences

**Accepted costs**
- A judge edit of any size closes the tier until the sample is run again (C5): `UNVERIFIED` ₹170 to ₹616 a run for the new judge (₹62 is the old
  prompt's floor; above) and the time to run it, for every language the tier sells. Judge files must be kept to the prompt and the answer parser.
- A tier that has not passed in a language does not sell in that language, so a ninth-language launch waits for its own
  sample (its translation and its check by a person, `UNVERIFIED` in time and cost).
- A change **behind** an unchanged model name and base URL (the provider re-points an alias) is seen only when a call or
  the next start-up probe reports the new id; an order quoted before then is judged and marked from its own calls
  (C3). The 90-day age bounds it. A **settings** change in either process has no such lag: the web compares its own
  hash with every live worker run's at each quote and payment start (C4), so it is seen once the changed process runs;
  the one window is an unclean worker stop, ≤ 2 minutes (C4).
- Each worker start makes up to nine identity calls, plus retries of a failed row (C4), ≤ ₹0.02 a round, `UNVERIFIED`
  (E11); a web instance makes none. A worker restart closes paying tiers until its probes return (seconds, `UNVERIFIED`).

**Constraints this imposes**
- No module compares provider names, hosts or `AI_PROVIDER` for independence; only ids and `AI_SAME_MODEL` groups.
- `ai-text`'s `usage` already carries the id (ADR 0004 Decision 2); it must also carry that none was reported, and
  no vendor type may appear in the check's interface (`design-principles`: no vendor SDK type in a core module).
- A code card touching the judge's files must say in its criteria that the sample is re-run, and by whom.
- The judge's row names a vision-capable model while a paying tier is open (C4 d); a tier ADR picking a second company
  must pick one that reads pictures.
- The web's and the worker's environments carry the same `AI_*` rows for every paying tier (a deploy step, the
  planner's); a deploy that does not answers `settings-mismatch` and sells no paying tier.

**Open (recorded, not closed)**
- `known-issues-f04.md` §12 findings 1-3 are **answered, not closed**: feature-04 AC16b, AC16c, AC28 read otherwise until
  the spec edit below. Finding 7 is answered by C7, §11 findings 6 and 8 by C8 and C4(d); 4 and 5 stay in that list.
- **The sample may drift from what the writer produces** (a new extra type, longer chapters: ADR 0004 B3). Nothing
  re-checks the sample's likeness to live chapters; recorded in `known-issues-adr.md` §ADR 0015, with the planner.
- **Undeclared aliases.** Two ids of one model not listed in `AI_SAME_MODEL` pass the id test; only the sample can
  catch it, and its power is limited (79% lower bound, above).
- **The image judge is not sampled.** AC16c's sample holds text errors only, so image checks' recall (ADR 0005 Decision
  7; f06 AC5, AC6, AC20, AC23) is not measured; the planner decides whether a labelled picture sample is wanted.
- **Run-to-run variance.** The last run decides and all are kept: a rerun until a pass shows in the record; none stops it.
- The sample's chapters and the 90-day age (a number chosen here, no measurement of how often providers change weights)
  are `UNVERIFIED`; the age is a default of the pass's record, and changing it needs no new ADR.

**Follow-ups**
- A planner card after acceptance: the labelled sample (≥ 10 of each of five kinds, ≥ 20 clean, per language, I2 and
  I12 first), the judge's files, the fingerprint, the run, probe and pass records, the `independence` and `judgeTested` fields,
  `AI_SAME_MODEL`, `AI_<PURPOSE>_<TIER>_COMPANY`, `AI_JUDGE_<TIER>_VISION`, the open check and where `orders` reads it.
  Module-map rows of `ai-text` and `validator` change then, not before this ADR is accepted. Not yet carded.
- **A spec edit of feature-04** (a spec card or the Phase 5 plan, not yet carded): AC16b gains the probe, the ids and the
  two marks (`independence`, `judgeTested`, `untested judge`); AC16c re-runs on a new fingerprint (not only a new judge
  model), keyed by fingerprint, language and sample hash, and expires after 90 days; AC28's record names the marks.
- `p4-measure-quality-check-cost`: the per-order cost of the new judge (this ADR cites it as `UNVERIFIED` above).
- The tier ADR (after the owner's keys) records the production models and C7's duty.

## Context

- **Owner, 2026-12-30:** "DeepSeek for now, flexible to change provider". One key exists (ADR 0004 E1), so the rule
  cannot require another company; it must be written on what is served, so that a provider change is a setting.
- **Spec:** feature-04 AC16, AC16b, AC16c and D11 to D13 (E1); the judge lists errors, a chapter with an entry fails.
  ADR 0004's bar still scored accuracy 1-5, so a model could be "cleared" by a judge that listed nothing.
- **The risk is real:** I2 (loose statements) and I12 (a garbled question) passed the writer's own model as judge (E6);
  on `p4-08` that judge passed 97-98% of chapters (ADR 0004 E6), which shows its leniency, not its accuracy.

## Evidence

| # | Claim | Source / measurement | Date |
|---|---|---|---|
| E1 | AC16b (a *model* is the id its provider reports; a same-company judge allowed and marked; a live tier whose judge and writer become one model takes no new orders), AC16c (the sample and its bars), D11, D12, D13 (owner-delegated: recommended option) | `specs/features/feature-04-validator.md` §C, §Open questions | 2026-12-30 |
| E2 | DeepSeek's chat completion answer has a `model` field, "The model used for the chat completion", required | https://api-docs.deepseek.com/api/create-chat-completion (read for this card). Other providers' answers: `UNVERIFIED` here | 2026-12-30 |
| E3 | Whether DeepSeek reports the weights served (V4.1-Flash-1214) or the alias asked for (`deepseek-flash`) in that field: not tested (no paid calls); the alias is re-pointed by DeepSeek | ADR 0004 E8 (the alias and its mapping); no run | 2026-12-30 |
| E4 | `p4-08` judge calls: 313 calls (steps `judge`, stages `basic`, `premium-en`, `premium-hi`); mean input 2,823 and output 170 tokens (883,750 and 53,100 in all); peak price $0.3287, ₹0.098 a call at ₹93.50 | `prototypes/ai-cost/calls.csv`, summed by step; reproduce: sum `input`, `output`, `peak_usd` over rows with `stage` in basic, premium-en, premium-hi and `step` = judge | 2026-12-28 |
| E5 | Wilson 95% lower bounds: 45 of 50 → 78.6%; 18 of 20 → 69.9%; 9 of 10 → 59.6%. DeepSeek peak prices per million: flash $0.30 in (miss), $1.20 out; v4-pro $1.32, $3.96; ₹93.50 = $1 | arithmetic by this card (z = 1.96); ADR 0004 E8, E9 | 2026-12-30 |
| E6 | I2 (loose statements), I12 (a garbled question), both passed the writer's own model as judge; the sample's named items | `prototypes/book-quality-review/README.md` §Issues | 2026-12-28 |
| E7 | The `judge` row must name a vision-capable model; image checks run through `validator` → `ai-text`; a picture marked `standIn` is `skipped: stand-in` | ADR 0005 Decision 7 | 2026-12-29 |
| E8 | ADR 0004's bar and its Decisions 2, 5, 6; the settings table (`AI_<PURPOSE>_<TIER>_*` per row) | `adr/0004-text-ai.md` §Decision, §The release bar, §Settings | 2026-12-29 |
| E9 | The findings answered: §11 findings 6, 8; §12 findings 1 to 7 | `specs/features/known-issues-f04.md` §p2-q1-judge-lists-every-error rounds 1 and 2 | 2026-12-30 |
| E10 | ADR 0009 amended ADR 0004's settings without editing it: the pattern used here | `adr/0009-text-ai-schema-mode-and-rupee-rate.md` | 2026-12-29 |
| E11 | Probe cost: about 10 input and 1 output token (assumed, never run) × `deepseek-flash` $0.30 / $1.20 and `deepseek-v4-pro` $1.32 / $3.96 per million, ₹93.50 = $1: ₹0.0004 and ₹0.0016 a call; 9 rows ≤ ₹0.015 a round. With C4's retries, an hour's outage is 8 rounds (at 0, 1, 3, 7, 15, 30, 45, 60 minutes), ≤ ₹0.12 even if every failed call were billed. `UNVERIFIED` | arithmetic by this card; ADR 0004 E8, E9 | 2026-12-31 |
| E12 | Two processes: the web (quotes, payments) and the worker (every long job, so every `write` and `judge` call), one Postgres; the worker may run off Vercel (H2); each process reads its settings at its start-up | ADR 0002 Decision 1 and §Hosting H2; SPEC C1 (Next.js on Vercel); ADR 0004 §Settings | 2026-12-31 |

## Revisit when

- `p4-measure-quality-check-cost` measures the new judge's cost per order, or a first real sample run records its cost
  (both `UNVERIFIED` above): restate [What the sample costs](#what-the-sample-costs), and decide whether the sample's
  cost, run per fingerprint and per 90 days, is acceptable per tier.
- The owner adds a second company's key: the tier ADR names the judge's company (C7); reconsider rejected (a).
- A real run shows a provider's reported id is an alias (E3), or one that never changes: drop or keep the 90-day age.
- Judge edits close a tier more than a few times a quarter: reconsider rejected (f), a narrower fingerprint.
- A provider reports no model id, or the same weights under two ids, in a way `AI_SAME_MODEL` cannot express.
- A labelled picture sample is wanted (ADR 0005 Decision 7), or the sample's per-kind misses show a kind collapsing
  while the total passes (rejected (j)).
- Routing settings move into the database, or web and worker become one process: reconsider rejected (k) and (l).
- The first worker runs meter the probes (E11) and time a restart's closed window (C4): restate both; tune 30 s, 2 min.
- Phase 7's launch check, at the latest: the sample is run again with N7's.
