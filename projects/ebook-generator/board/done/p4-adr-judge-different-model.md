---
id: p4-adr-judge-different-model
title: "Write the ADR that records and extends ADR 0004 Decision 6: a paying tier's judge is a different model from its writer, passes feature-04 AC16c's labelled sample, and the release bar judges accuracy as a list of errors"
phase: 4
agent: architect
reviewer: reviewer-architecture
status: done
modules: [projects/ebook-generator/adr/0015-judge-different-model.md]
depends_on: [p2-q1-judge-lists-every-error]
milestone: side
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-8ed7bbeb
claimed_at: 2026-12-30T22:51:07+0530
branch: 
created: 2026-12-30
review_round: 2
review_lines: 1
---

# p4-adr-judge-different-model — The judge as a different model, with a recall bar

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

feature-04 D11 and D13 (owner-delegated 2026-12-30: recommended option, `p2-q1-judge-lists-every-error`) keep ADR 0004
Decision 6's rule (a paying tier's judge is a different model from its writer, same company allowed) and add to it:
"model" means the model id the provider reports serving; a same-company judge is marked; the judge must pass
feature-04 AC16c's labelled sample of known errors; a live tier whose judge and writer become one model takes no new
orders. feature-04 AC16 (D12) also replaced the accuracy score with a list of errors, which ADR 0004's release bar
still scores 1-5. An accepted ADR is never edited, so after this card a new ADR (proposed) records and extends
Decision 6 and amends the bar, leaving ADR 0004 accepted, as ADR 0009 did for 0004's settings.

## Acceptance criteria

- [ ] AC1 — `adr/0015-judge-different-model.md` exists, index-first, `proposed`, `supersedes` empty with a note that
  it amends ADR 0004 Decision 6 and §The release bar only (take the next free number if 0015 has gone).
- [ ] AC2 — (open: the web/worker settings gap, `p4-adr-judge-different-model.f1-two-process-settings`) It states the routing rule on model ids, not on `AI_PROVIDER` or the API host: for every paying tier the
  `judge` row's model differs from the `write` and `rewrite` rows' models; a same-company judge is allowed and the
  record marks it *same company*; another company's model is preferred once a second key exists; locally one model
  may do all (*same model*, feature-04 AC16b). It names the check that stops a tier taking new orders when the
  rule breaks after a settings change, and says that orders already taken are judged as set and marked.
- [ ] AC3 — The release bar gains feature-04 AC16c: per language, the labelled sample (≥ 10 planted errors of each of
  the five kinds, I2's and I12's items among them; ≥ 20 clean chapters), ≥ 90% of errors listed at their place, every
  I2 and I12 item listed, ≥ 90% of clean chapters with no entry, run before a tier opens and on any judge change. A
  judge that never flags anything therefore fails the bar. The bar's accuracy score becomes feature-04 AC16's list
  (a chapter passes with no entry); N7's labelled sample and the other thresholds are unchanged.
- [ ] AC4 — It cites `p4-measure-quality-check-cost`'s measured cost of the judge and the sample run, or, when that
  card is not done, states it as `UNVERIFIED` and makes that card's result a Revisit-when trigger. It does not choose
  the production model per tier (ADR 0004 Decision 5 leaves that to a measured tier ADR).

## Files to load

| Path | Why |
|---|---|
| `factory/agents/architect.md` | role |
| `factory/templates/adr.md` | the template |
| `projects/ebook-generator/adr/0004-text-ai.md` §Decision, §The release bar | what is extended |
| `projects/ebook-generator/adr/0009-text-ai-schema-mode-and-rupee-rate.md` §Decision | how 0004 was amended before |
| `projects/ebook-generator/specs/features/feature-04-validator.md` AC16, AC16a, AC16b, AC16c, D11, D12, D13 | the requirement |
| `projects/ebook-generator/specs/features/known-issues-f04.md` §p2-q1-judge-lists-every-error round 1 | by the rule (`validator`, `ai-text`) |
| `projects/ebook-generator/prototypes/book-quality-review/README.md` §Issues | I2 and I12, the sample's named items |
| `projects/ebook-generator/architecture/module-map.md` row `ai-text` | the routing table |

## Out of scope

- Choosing a second company's model, or the production model per tier → a measured tier ADR after the owner adds keys
  (ADR 0004 B5, B6).
- Building the labelled sample, and code → the planner, after the ADR is accepted.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-architecture.md`'s checklist on 2026-12-30, 3 items fixed (an "all five"
  list that held four conditions, a mis-attributed D11/D13 claim, a vague reproduce line for E4).

| AC | Evidence | Met |
|---|---|---|
| AC1 | `adr/0015-judge-different-model.md`, 242 lines, INDEX first, `proposed`, `supersedes` empty with the note "extends Decision 6, amends §The release bar only"; row added to `adr/INDEX.md`; 0014 is not yet on master, 0015 was free | yes |
| AC2 | Decision C1 (identity on the id the provider reports, not `AI_PROVIDER` or host; same company allowed and marked *same company*; local *same model*); C4 (the open check, five reasons, read at the quote and payment start, never at confirmation); C3 (orders already taken judged as set and marked). C7 makes "another company preferred" a tier-ADR duty | yes |
| AC3 | §The release bar, read with this ADR: AC16c's sample (≥ 10 of five kinds, I2 and I12, ≥ 20 clean, ≥ 90% / every I2 and I12 item / ≥ 90% clean), run before opening, on every fingerprint (C5), and in Phase 7; accuracy becomes the list of errors; N7 and the other thresholds unchanged; "a judge that never flags fails" stated | yes |
| AC4 | §What the sample costs: `p4-measure-quality-check-cost` is in `todo/`, so the new judge's cost is `UNVERIFIED` and its result is a Revisit trigger; measured inputs from `prototypes/ai-cost/calls.csv` (313 judge calls, ₹0.098 each); no production model chosen | yes |
| §12 findings 1-3 | C5 fingerprint (prompt, schema, parameters, judge files, id; any change needs a new pass); C2 (no id: fails closed for a paying tier; one model under two ids: owner's `AI_SAME_MODEL`, residual risk recorded); C3 (`judgeTested`, mark `untested judge`) | yes |
| Other findings | §11 findings 6 and 8 by C8 and C4(d); §12 finding 7 by C7; findings 4 and 5 left to feature-04's wording (Consequences, Open) | yes |


## Review

- Reviewer agent: `reviewer-architecture`, Opus 5.5 at `high`. Author: `architect`, Opus 5.5 at `high`.
- Round 1: FAIL, 2026-12-30

````
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | projects/ebook-generator/adr/0015-judge-different-model.md:72-81 (C4), :84-86 (C5), :171-172 (Consequences) | The open check and the fingerprint both use "the last reported ids". The ADR never says what a row's "last reported id" is after its model **setting** changes, or for a row with no call yet. The fingerprint hashes "the model id the judge last reported". Its parameters are thinking, schema mode and sampling, not the configured model or base URL. So swapping models in settings changes nothing the check reads until a live call reports the new id. The Consequences accept a lag only for a change on the provider's side. AC2 and feature-04 AC16b require that "If a settings change breaks either condition for an open tier, it takes no new orders". AC16c requires a re-run "after any change of its judge model". | (a) The owner sets `AI_WRITE_PREMIUM_MODEL` to the judge's model. C4(b) still compares the old reported writer id, so Premium keeps quoting and starting payments until a write call reports the new id. Every order taken in that window is judged by the writer's own model. (b) The owner swaps `AI_JUDGE_PREMIUM_MODEL` to an untested model. The fingerprint is unchanged, so the old pass still counts and Premium sells. Each book judged by the new model gets the `untested judge` mark afterwards, which AC16b/AC16c say must not happen before a pass. (c) If instead the planner reads "last reported" as reset by a restart or a settings change, a `rewrite` row that is only called on a paid order never reports an id. C4(a) then keeps the tier closed with no way to open it. The two readings give opposite behaviour, and the ADR picks neither. |
| 2 | Medium | adr/0015-judge-different-model.md:84-91 (C5), :167-168 | C5 covers only "`validator`'s judge files, listed by the code card", plus the prompt text "built from an empty fixture". Some code that shapes what the judge receives, or how its answer is read, lives elsewhere: `book-model`'s `strictSchema` and `schemaProblem` (module map: `ai-text` uses `book-model`'s), the `ai-text` adapter's request wrapping, and any shared code that turns a chapter into text. An empty fixture never runs that last kind of code. The ADR does not say whether "the answer schema" is hashed before or after `strictSchema`. The ADR says "no later card can shorten the prompt ... and leave a tier selling on the old pass", but that holds only for code inside the listed files. | A `book-model` card changes `strictSchema`, which the writer also uses, or a shared chapter-to-text helper stops sending worksheet tasks. What DeepSeek receives for the judge changes. The fingerprint and the judge files are unchanged, so the tier keeps selling on the old pass, and recall can drop (the §12 finding 1 failure, by another route). |
| 3 | Medium | adr/0015-judge-different-model.md:92-98 (C6), :84 (C5) | A pass is keyed by fingerprint and language only. A run's record keeps "date, fingerprint, counts and cost" but nothing that identifies the sample the run used. | Someone edits the Hindi sample: removes hard items (still ≥ 10 per kind) or fixes mislabelled translations, then re-runs. The record shows two runs on one fingerprint, and the admin cannot tell they used different samples. A pass on the old sample also stays valid after the sample changes. |
| 4 | Low | adr/0015-judge-different-model.md:125 | "one kind can fall to zero while the total passes (5 of 50 missed)" is wrong for the 50-item minimum. A kind falls to zero only with 10 misses, which is 40/50 = 80% and fails. With 5 misses allowed, one kind can fall to 50%. It reaches zero only when the sample totals ≥ 100. The 79% and 70% Wilson bounds are correct (recomputed: 0.786, 0.699, 0.596). | A planner sizing the sample, or reading rejected alternative (j), weighs a worst case that the minimum sample cannot produce. The error is in the cautious direction. |
| 5 | Low | adr/0015-judge-different-model.md:167 (Consequences), :143 | The accepted cost "₹62 to ₹616 a run" has no `UNVERIFIED` tag. Its lower end is the old-prompt judge, which AC16 replaces. The new judge's range is ₹170-616, and all of it is `UNVERIFIED`. Retries on invalid answers are not counted. | A gate reader takes ₹62 as a measured floor for re-running the sample after each judge edit. |
| 6 | Low | adr/0015-judge-different-model.md:84-98 | Leaving the writer's prompt out of the fingerprint is right: it does not change the judge's recall on the fixed sample. But no trigger checks that the sample still looks like what the writer produces. No failure shown beyond this scenario. | A writer card adds an extra type, or changes chapter length (ADR 0004 B3). The judge receives content the sample never tested, with no re-run and no review of the sample. |
| 7 | Low | adr/0015-judge-different-model.md:183-185 | The Open section calls `known-issues-f04` §12 findings 1-3 "met". feature-04 AC16b, AC16c and AC28 still say "after any change of its judge model" and list no `independence` or `judgeTested` fields or 90-day expiry. No matching edit to the spec is named. | A planner builds from AC16c's text and the ADR's C5/C6. The two disagree on when a re-run is needed until someone edits the spec. |

Notes:
- AC1, AC3, AC4 met; AC2 met except the settings-change gap (finding 1). ADR is 242 lines, INDEX first, `proposed`; ADR 0004 unedited.
- Recomputed: calls.csv 313 judge rows, ₹0.0982 a call (matches E4); cost table rows match; Wilson bounds match; DeepSeek's `model` field is required (E2).
- The rest of C4 holds: four conditions, fail-closed `id-unreported`, `AI_SAME_MODEL` residual risk recorded, vision check, read at quote and payment start.
- Closing on a comment-only edit is acceptable (fails closed, recorded), though every judge-file deploy closes all paying tiers until a ~630-call run passes.
````

- Round 2: FAIL, 2026-12-30

````
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | projects/ebook-generator/adr/0015-judge-different-model.md:73-79, :82-84, :95-98, :202; with adr/0002-hosting-and-jobs.md:32-38 and adr/0004-text-ai.md:117 | Round 1 High 1 scenario (a) is still open in the two-process design that is already accepted. The fix assumes a single process: "settings are read then [at start-up] ... a change takes effect at the restart", there is one probe, and the "**current** setting" is compared. ADR 0002 runs two processes, each reading settings at its own start-up (ADR 0004 §Settings). The **web** process quotes and starts payments, so it is where C4 is read. The **worker** makes every `write`/`judge` call. ADR 0015 never says which process probes, whose "current setting" the open check compares, or how the web learns the worker's settings. So "No order is taken in between" (:97-98) and "A **settings** change has no such lag" (:202) hold only if both processes restart together with the same settings. | The owner sets `AI_WRITE_PREMIUM_MODEL` to the judge's model and restarts only the worker. In production the worker's host env may also be changed without redeploying the web on Vercel (SPEC C1, ADR 0002 H2). The web process's check still sees its own old write setting, with a matching probe, so Premium keeps quoting and starting payments. The worker writes with the judge's model, and every order in that window is judged by the writer's own model. C3 marks it afterwards. This is the same failure as round 1 (a), by another route. |
| 2 | Medium | 0015:77-79, :83-84, :105 | The probe is "the cheapest request ... (a one-token completion)". It does not have to send the row's own parameters (thinking, schema mode), and nothing says what happens when its reported id differs from a real call's. The fingerprint (i) contains "the id reported", and a live call's id replaces the probe's. The tier fails closed, so this is not High. | Suppose a provider reports a different id for the one-token probe (Y) than for real judge calls (X). That is possible by thinking mode or by echoing the alias, and E3 is untested. The pass is recorded on F(X). After each restart the probe gives F(Y), so every paying tier answers `no-pass`. It reopens only after a sample run (₹170-616 `UNVERIFIED`) or some incidental judge call. Each deploy closes sales. |
| 3 | Medium | 0015:102-103, :75-77 | "If the provider is down at the probe, the tier stays `identity-unknown` and opens at the next successful probe". But the only triggers for a probe are start-up and a setting change (and settings change only at a restart). No retry is defined. | A DeepSeek outage of a few minutes during a deploy leaves every paying tier closed until someone restarts the app. Nothing tells the admin. |
| 4 | Medium | 0015:111-116, :196-197, :209 | C5 (ii) and (v) now hash code outside the judge files (`strictSchema`, the adapter, the shared chapter-to-text path, which the writer also uses). That is right, but the duty to re-run the sample (:209) and the accepted cost (:196) still name only "the judge's files". | An `ai-text` adapter card or a `book-model` `strictSchema` card for the writer deploys. Every paying tier closes with `no-pass` in every language, and no card's criteria say to re-run the sample or who runs it. The tiers stay closed until someone notices. Fingerprint churn arrives from deploys that never touched the judge. |
| 5 | Medium | 0015:75-77 (with ADR 0002 / SPEC C1: web on Vercel) | "At start-up" in a serverless web process means at each cold start. The ADR does not say whether probe records are shared, or whether a fresh instance answers `identity-unknown` until its own probe returns. No failure is certain: the planner can persist the records. | If records are per instance, quotes on a cold instance fail intermittently. The nine probes also repeat on every cold start, which is outside the "each start-up" cost (:203). |
| 6 | Low | 0015:98-100 vs :105 | Case (b) says `no-pass` comes "at once, before any probe". But the fingerprint's part (i) includes the reported id, which is unknown before the probe, so `identity-unknown` also applies. Both close the tier. | The planner has to choose which of the two reasons to show. The result is the same. |

Notes:
- Round 1 resolved for a single process: probe at start-up and on setting change, `identity-unknown`, model name and base URL in the fingerprint, cases (a)-(c). Mediums 2 and 3, Lows 4 and 5 fixed; Lows 6 and 7 in known-issues-adr.md; Open says "answered here, not closed".
- E11 probe cost recomputed: ₹0.0144 for nine v4-pro probes; matches. ADR 282 lines, INDEX first, `proposed`; ADR 0004 unedited.
- Not verified: whether DeepSeek reports the same id for a one-token probe as for a thinking or schema-mode call. Finding 1 rests on ADR 0002's web/worker split and SPEC C1.
````

## Handoff log

- 2026-12-30 `p2-q1-judge-lists-every-error`: seeded by its AC4, as `p4-adr-judge-other-provider`; re-seeded under this
  id after that card's round 1 (Medium 3: D11 redone to a different model, same company allowed; High 1: AC16c's
  sample enters the bar). ADR number 0015 is the next free one on 2026-12-30 (0014 is `p4-adr-drawn-diagrams`').
  Milestone `side` until the owner places it.
- 2026-12-30 s-Prashants-MacBook-Pro-8ed7bbeb: claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-8ed7bbeb: released to review/ (round 1). ADR 0015 written, awaiting reviewer-architecture round 1
- 2026-12-30 s-Prashants-MacBook-Pro-8ed7bbeb: released to in-progress/. round 1 FAIL (1 High), fixing
- 2026-12-30 s-Prashants-MacBook-Pro-8ed7bbeb: released to review/ (round 2). round 1 fixed (High 1, Mediums 2-3, Lows 4-7), awaiting round 2
- 2026-12-30 s-Prashants-MacBook-Pro-8ed7bbeb, round 1 fix (owner-delegated 2026-12-30: recommended option): High 1 by
  an identity probe per row at start-up and on a setting change (C4: a changed row has no known id until probed; the
  tier answers `identity-unknown`), the judge row's model name and base URL in the fingerprint, and scenarios (a), (b),
  (c) with outcomes. Mediums 2-3 folded as a coordinator exception to rule 6: the fingerprint hashes the exact request
  (post-`strictSchema` schema, a fixed non-empty fixture chapter with every extra kind through the real chapter-to-text
  path) and the answer reader's output on canned answers (C5); a pass is keyed by fingerprint, language and sample
  hash (C6). Lows 4-5 folded (per-kind arithmetic; ₹62-616 tagged `UNVERIFIED`, floor = old-prompt judge). Lows 6-7 in
  `adr/known-issues-adr.md` §ADR 0015; Open no longer says "met"; the spec edit of feature-04 AC16b, AC16c, AC28 is a
  follow-up. ADR now 282 lines.

## Review — round 2 outcome: SPLIT

VERDICT: FAIL (round 2). The surviving finding(s) were moved to their own
cards with fresh review loops. This card's remaining scope passed and is
closed — it is **not** parked.

| Surviving finding | Fix card |
|---|---|
| two-process-settings | `p4-adr-judge-different-model.f1-two-process-settings` |

See standards/review-loop.md#the-split.
- 2026-12-30 s-Prashants-MacBook-Pro-8ed7bbeb: round 2 FAIL; split into 1 fix card(s). Remaining scope closed, not parked.
- 2026-12-30 s-Prashants-MacBook-Pro-8ed7bbeb: round 2 FAIL on High 1 (web and worker may hold different settings); split to `p4-adr-judge-different-model.f1-two-process-settings`. Mediums 2-5 and Low 6 are in `adr/known-issues-adr.md` §ADR 0015 round 2, findings 2-6.
- 2026-12-30 s-Prashants-MacBook-Pro-8ed7bbeb: released to done/. round 2 split into 1 fix card(s)
