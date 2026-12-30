---
id: p2-q1-judge-lists-every-error
title: "The AI judge names every wrong or unclear statement in a chapter and fails it on any"
phase: 2
agent: spec-writer
reviewer: reviewer-spec
status: done
modules: [projects/ebook-generator/specs/features/feature-04-validator.md, projects/ebook-generator/specs/features/known-issues-f04.md]
depends_on: []
milestone: side
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-54179e75
claimed_at: 2026-12-30T22:05:33+0530
branch: 
created: 2026-12-30
review_round: 2
review_lines: 1
---

# p2-q1-judge-lists-every-error — The AI judge names every wrong or unclear statement

## INDEX
1. [Goal](#goal)
2. [Owner questions](#owner-questions)
3. [Acceptance criteria](#acceptance-criteria)
4. [Files to load](#files-to-load)
5. [Out of scope](#out-of-scope)
6. [Pre-flight](#pre-flight)
7. [Review](#review)
8. [Handoff log](#handoff-log)

## Goal

Today feature-04 AC16 has the judge give each chapter one 1-5 `accuracy` score, passing at 4. A demo book passed
statements that are wrong or incomplete (focus defined only where rays meet; a reason that does not follow; a garbled
question; `prototypes/book-quality-review/README.md` I2, I12). After this card the spec says the judge lists each such
statement with what is wrong and the correct form, a chapter with any listed error fails, and the list is the rewrite's
feedback (AC18).

## Owner questions

Ask with `AskUserQuestion`; never guess. Recommended options first.

1. **Which model judges?** (a) a different provider's model from the writer, so it does not share the writer's blind
   spots (recommended; amends ADR 0004's single-provider choice, cost measured by `p4-measure-quality-check-cost`);
   (b) the writer's model with a stricter prompt.
2. **What fails a chapter?** (a) any factual, formula, unit or sign error, or any question that a reader could take two
   ways; style points stay scores (recommended); (b) only factual errors.

## Acceptance criteria

- [x] AC1 — feature-04 AC16 is rewritten so that, given a chapter with its extras, the judge returns a list of
  statements, each with its place (section or extra item), what is wrong, and the correct statement; any entry of a
  failing kind (owner question 2) fails the chapter; simplicity and repetition stay as scores.
  *Evidence:* feature-04 AC16: entry = place, statement as written, kind, what is wrong, correct statement; five kinds
  (factual, formula, unit, sign, question), every one failing (D12); one entry fails the chapter whatever its scores;
  an entry with a field missing or empty, or a kind not one of the five, makes the answer invalid (AC21, the error
  path; round 1 Medium 4). Topic fit also stays a score: it is not an accuracy matter, and `p2-q3` owns its future.
  After round 1 (High 1): feature-04 AC16c makes catching required: per language, ≥ 10 planted errors of each kind
  (I2's three statements and I12's question among them) and ≥ 20 clean chapters; ≥ 90% of errors listed at their
  place, every I2/I12 item listed, ≥ 90% of clean chapters with no entry, before a tier opens and on any judge change
  (D13); AC16b keeps a tier closed to new orders until its judge has passed it, and the ADR card's AC3 puts it in the bar.
- [x] AC2 — The judge reads each question and its answer as a student would, and an ambiguous or unanswerable question
  is an entry (I12). *Evidence:* feature-04 AC16a (MCQs, QnA, worksheet tasks; two readings, a missing value or
  condition, an MCQ with no or several right options; a wrong marked or model answer is an entry of its own kind).
- [x] AC3 — AC18's regeneration feedback names the listed entries, so a rewrite is told what to fix.
  *Evidence:* feature-04 AC18, last sentence: entries and each score under 4 are the regeneration's feedback; the
  judge judges the new chapter afresh.
- [x] AC4 — The owner's answer to question 1 is in feature-04 (and as a decision line for HANDOFF §Decisions); if it
  departs from ADR 0004, the card names the ADR that must supersede it and seeds that card (an accepted ADR is never edited).
  *Evidence (after round 1, Medium 3):* feature-04 D11 and AC16b; HANDOFF §Decisions row 2026-12-30 "The AI judge
  lists every error, must be shown to catch them, and is a different model from the writer". D11 now keeps ADR 0004
  Decision 6's rule (a different model, by model id, same company allowed and marked *same company*; round 1 Medium 2),
  chosen by the coordinator as owner-delegated 2026-12-30: recommended option, with (a) another company and (b) a
  stricter prompt weighed. It does not depart from Decision 6, but extends it (model ids, the mark, AC16c, a live tier
  closing to new orders; round 1 Medium 5), and AC16's list replaces the accuracy score in 0004's §The release bar.
  ADR 0015 (`adr/0015-judge-different-model.md`, proposed) records and extends Decision 6 and amends the bar, leaving
  0004 accepted; seeded as `board/todo/p4-adr-judge-different-model.md` (it replaces `p4-adr-judge-other-provider`).
- [x] AC5 — No other AC of feature-04 is changed except where AC1-AC3 require it, each such change listed in the card.
  *Evidence:* changes outside AC16/AC16a/AC18: AC16b (new, AC4's answer); AC16c (new, round 1 High 1); AC28 "four
  scores" → three scores, the entries behind each regeneration and both models (else false after AC1, AC4); Data out,
  same; Q1 row, a note that D12 narrows its accuracy part; INDEX item 7 and the delegation paragraph name D11-D13;
  D11, D12, D13 rows; Traceability rows AC16, AC16a, AC16b, AC16c, AC18, AC28. Wording only, no change of meaning, to
  stay at 300 lines: AC18, AC19, AC21, AC28 and Data out re-wrapped; A5 and A9 (both withdrawn) merged into one row;
  Out of scope bullets merged; the "Kept by the owner" line folded into the delegation paragraph, naming D1–D5. Not
  changed: AC5 (its "findings" now carry the entries), AC7, AC17, AC22, AC30.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/spec-writer.md` | role |
| `factory/standards/definition-of-done.md` §Which gate applies | the gate |
| `projects/ebook-generator/prototypes/book-quality-review/README.md` | the evidence |
| `projects/ebook-generator/specs/features/feature-04-validator.md` §C. AI judge, §D. Regeneration and attempts | what changes |
| `projects/ebook-generator/specs/features/known-issues-f04.md` | by the rule (feature-04) |
| `projects/ebook-generator/adr/0004-text-ai.md` §Decision | owner question 1 |

## Out of scope

- Checks across chapters, the solver → `p2-q2-book-wide-checks`. Curriculum → `p2-q3-curriculum-and-region`.
- Code: the planner cards it after this spec passes review.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-spec.md`'s checklist on 2026-12-30, 2 items fixed: AC28 and Data out
  still said "four scores" (fixed); AC16 had no path for a malformed entry (now an invalid answer, AC21). Walked:
  observable (each entry's five fields, the record's two models and *same provider* mark); error path (AC16 → AC21,
  AC20-AC22 unchanged); traced (D11, D12 owner-delegated 2026-12-30, I2, I12); no TBD (grep); no library, schema or
  API shape (provider named by role only); KICKOFF §3 "independent LLM judge" met; ADR 0004 Decision 6 and its bar's
  accuracy score are departed from and handed to the seeded ADR card, not edited. feature-04 is 300 lines (the limit).
- [x] Round 1 fix walked against the same checklist on 2026-12-30: High 1 (AC16c, D13: numbers and a verification
  method, as N7), Mediums 2-5 (model by id; D11 redone with (c) weighed; empty field or unknown kind invalid; a live
  tier closes to new orders), Low 7 (D12 and HANDOFF name every question error). Lows 6, 8 are in known-issues-f04
  §p2-q1-judge-lists-every-error round 1. No TBD; feature-04 is 300 lines with its INDEX.

## Review

- Reviewer agent: `reviewer-spec`, Opus 5.5 at `high`. Author: `spec-writer`, Opus 5.5 at `high`.
- Round 1: FAIL, 2026-12-30

````
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | projects/ebook-generator/specs/features/feature-04-validator.md:106-107 (AC16), :115-120 (AC16a); board/todo/p4-adr-judge-other-provider.md:44-45 (AC3) | Nothing ever requires the judge to catch an error, so the list rule can be met vacuously. AC16 says the judge "lists every *error* it finds". That makes the criterion self-referential: a judge that finds nothing meets it. No AC or NFR gives an input with a known error and the entry it must produce, as N7's labelled sample does for kinds. The seeded ADR card's AC3 makes the release bar "a chapter passes with no entry" and says "N7's labelled sample and the other thresholds are unchanged". `p4-measure-quality-check-cost` AC2 counts which of I1-I12 were caught on one book, but it gates nothing. | A judge model that returns an empty list for every chapter passes AC16, AC16a, AC18 and AC28 as written. It also gets the highest possible pass rate on the release bar (≥90% at the first call, ≥98% after one retry), so a paying tier opens with it. The I2 convex-mirror focus statement and the I12 "two 6 ohm and 3 ohm" question go to buyers again, which is the failure this card exists to fix. The bar does catch a judge that over-flags (pass rates drop), but not one that misses errors. |
| 2 | Medium | feature-04-validator.md:121-122 (AC16b); board/todo/p4-adr-judge-other-provider.md:41-42 (AC2) | Two meanings of "provider". AC16b defines it as "the company whose model it is". ADR 0004 uses provider for the API service: `AI_PROVIDER` may be "any name for an OpenAI-format API". The seeded card's AC2 states the rule on the routing rows' provider. The SPEC glossary does not define the term. | The ADR is written to AC2: the judge row's `AI_PROVIDER` must differ from the write row's. A Premium tier whose judge is a DeepSeek-family model behind an OpenAI-format host, with a DeepSeek writer, passes that check and opens. That breaks AC16b and brings back the shared blind spots D11 was meant to remove. |
| 3 | Medium | feature-04-validator.md:261 (D11) | D11 does not weigh the current rule. ADR 0004 Decision 6 asks for a *different model* for a paying tier, which can come from the same provider (for example `deepseek-v4-pro` judging `deepseek-flash`). D11 weighs only (a) another provider and (b) "the writer's model with a stricter prompt". (b) is not what ADR 0004 asks for. | At bulk review the owner accepts D11 without seeing the one option that keeps a paid launch possible on a single DeepSeek key. The owner's direction is "DeepSeek for now", with no Anthropic budget. Under D11, every paying tier now needs a second provider's account and key before launch. |
| 4 | Medium | feature-04-validator.md:113-114 (AC16) | An entry that "lacks any of the five" fields makes the judge's answer invalid. Two cases are not defined: a field that is present but empty, and a `kind` outside the five kinds (for example a style remark). | A judge lists `{kind: "clarity", what is wrong: ""}`. One implementation treats this as an invalid answer, and under AC21 the whole attempt cannot finish. A second fails only the chapter (AC16: "one entry fails it"). A third ignores the entry, because D12 says style points stay scores. The three give different results for the same book. |
| 5 | Medium | feature-04-validator.md:121-125 (AC16b) | AC16b only stops a tier from *opening* while its judge and writer share a provider. It says nothing for a tier that is already open when a settings change makes them share one. ADR 0004 Decision 3 makes such a change a settings change, never a code change, which fits the owner's "flexible to change provider". | The owner moves a live Premium tier's writer to the judge's provider. One implementation keeps judging and delivering paid books from the same provider, marked or not. Another fails every order at validation and refunds it. Both can claim AC16b. |
| 6 | Low | feature-04-validator.md:121-123 (AC16b) | AC16b compares the judge with "the model that wrote or last rewrote that part". Feature-04 counts an image as a part (line 33), and ADR 0005 Decision 7 routes image checks through the `judge` row. AC16b does not say whether the image model counts as the writer, or what applies to a part the user last edited before a paid "check with AI" (AC5). | A tier whose image model comes from the judge's own company is kept closed, or left open, depending on who reads the AC. |
| 7 | Low | feature-04-validator.md:262 (D12); board/HANDOFF.md:233 | D12's answer, and the HANDOFF row, describe the question error as "any question a reader could take two ways". AC16a, which D12 points to, also includes a question that lacks a value it needs and an MCQ with no correct option or with several. | Someone reading only the decision record at the owner's bulk review sees a narrower rule than the one in force. |
| 8 | Low | board/todo/p4-adr-judge-other-provider.md:52-59 (Files to load) | The ADR card's Files to load does not include ADR 0005 Decision 7, which requires the `judge` row to name a vision-capable model. | The ADR can state the routing rule without the vision requirement. A later tier ADR could then choose a second provider whose judge model cannot check images. |

Notes:
- Checked the card's AC1-AC5; feature-04 AC16, AC16a, AC16b, AC18, AC28, Data out, the Q1 note, D11, D12, Traceability; ADR 0004 Decisions 1, 5, 6 and the release bar; KICKOFF §3; HANDOFF 2026-12-30 row; book-quality-review I2, I12; the seeded card against the template.
- Holds: AC16 has an error path to AC21; no TBD or leakage. Topic fit kept as a score is justified (owner Q1, `p2-q3` owns coverage). Local books allowed and marked; ADR 0004 left unedited.
- feature-04 is exactly 300 lines with its INDEX; `p2-q2` and `p2-q3` will also need room. The seeded card is well formed; 0015 is free.
````

- Round 1 fix (2026-12-30, the coordinator's word): High 1 and Mediums 2-5 fixed, Mediums 4-5 folded as a coordinator
  exception to rule 6; Low 7 fixed; Lows 6 and 8 in `specs/features/known-issues-f04.md` §p2-q1-judge-lists-every-error
  round 1, findings 6 and 8.
- Round 2: PASS, 2026-12-30

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | projects/ebook-generator/specs/features/feature-04-validator.md:129-132 (AC16c), :124-125 (AC16b) | AC16c re-runs only "after any change of its judge model". A change to the judge's prompt or code, with the model id unchanged, triggers no re-run. The only later run is "again in Phase 7". | A later code card shortens the judge prompt to save tokens, and recall on planted errors drops to 50%. The model id is unchanged, so AC16b still treats the judge as having "passed AC16c". The tier keeps selling, and I2-type statements reach buyers again. This is High 1's failure, now arriving through a code change rather than a model change. |
| 2 | Medium | feature-04-validator.md:121-122 (AC16b "a *model* is the model id its provider reports serving") | Model identity now depends on the id the provider reports. ADR 0004 Decision 2 adds "where it reports one", so some providers may report none. The same weights can also carry two ids on two hosts (for example a DeepSeek model under a third-party host's id). | (a) A host reports no id. The record cannot name the judge's or the writer's model, and the different-model check has nothing to compare. (b) The same weights under two ids pass as "a different model". The tier opens and is marked *same company*, not *same model*. Decision 6's rule is met on paper only, and AC16c is the only safeguard left. |
| 3 | Medium | feature-04-validator.md:124-125 (AC16b last sentence) | "orders already taken are judged as set, and marked" does not say which mark applies when the broken condition is "has passed AC16c" (a judge swapped for one not yet tested). The marks defined are *same company* and *same model*, and neither fits. | The owner swaps Premium's judge in settings. Orders already in flight are judged by a judge that has not been tested. One implementation marks them *same model*, another leaves them unmarked, and a third invents a mark. An admin cannot find the books judged by a judge that never passed AC16c. |
| 4 | Medium | feature-04-validator.md:33 vs :109-114, :119 | "kind" is defined at line 33 as medical, legal or financial (used again in AC17, AC24-AC26, AC28 "any kind found", and Data out "the kinds found"). AC16 and AC16a now also use "kind" for the error type of an entry (factual, formula, unit, sign, question). | A planner reads AC28's "any kind found" or AC24's "finds a kind" across the same section and links entry kinds to the disclaimer logic, or the record mixes the two. No failure demonstrated beyond the confusion. The terms drift inside one file. |
| 5 | Low | feature-04-validator.md:230 (Out of scope) | The card lists this merge as "wording only, no change of meaning". Before the merge, readability limits went to "Phase 4 (SPEC 'Left to Phase 4')" and the wordings to "Phase 4 and the owner". After it, both go to "Phase 4 and the owner", and the SPEC citation is gone. | A Phase 4 author reads the readability numbers as an owner decision to wait for, though D9 derives them from measurements. |
| 6 | Low | board/todo/p4-adr-judge-different-model.md:53-55 (AC4) vs board/todo/p4-measure-quality-check-cost.md:38-43 | ADR card AC4 asks to cite p4-measure's measured cost "of the judge and the sample run". p4-measure's ACs never run the AC16c sample. The `UNVERIFIED` escape applies only when that card is "not done". | p4-measure finishes without a sample-run figure. The ADR author can neither cite one nor use the escape as written. |
| 7 | Low | feature-04-validator.md:259 (D11); p4-adr-judge-different-model.md:45 (AC2) | "another company's model is preferred once a second key exists" cannot be observed or tested. | A tier ADR keeps a same-company judge after a second key exists, and nobody can say whether it broke the rule. |

Notes:
- Round 1 fixes resolved: High 1 (AC16c recall sample, gating AC16b, in the ADR card's release bar; a judge that never flags fails); Mediums 2-5; Low 7; Lows 6 and 8 in known-issues-f04 §11.
- AC16, AC16a, AC16b, AC16c, AC18, AC21 and AC28 agree. Compaction edits keep their meaning except Out of scope (finding 5).
- feature-04 is exactly 300 lines with its INDEX; no TBD. The new ADR card matches the template; 0015 is free; the old card is gone.
- Not verified: KICKOFF §3 itself. No card yet covers building the AC16c sample (about 70 human-checked chapters per language per tier); the ADR card places that with the planner.
````

- Closure: Passed (round 2 `VERDICT: PASS`, 4 Mediums, 3 Lows), 2026-12-30. All 7 findings copied verbatim into
  `specs/features/known-issues-f04.md` §p2-q1-judge-lists-every-error round 2, findings 1-7 (a product document:
  `review-loop.md` §Follow-up cards). No merge: a knowledge-repo spec card. Follow-up seeded in round 1:
  `p4-adr-judge-different-model`.

## Handoff log

- 2026-12-30 coordinator session: seeded at the owner's request from the blind review in
  `prototypes/book-quality-review/README.md`. Milestone `side` until the owner places it.
- 2026-12-30 s-Prashants-MacBook-Pro-54179e75: claimed.
- 2026-12-30 spec-writer (Opus 5.5 `high`): owner autopilot, both owner questions not asked: each took the recommended
  option, recorded as "owner-delegated 2026-12-30: recommended option" (feature-04 D11 = question 1 (a), D12 =
  question 2 (a)). Seeded `p4-adr-judge-other-provider`. No known-issues-f04 entry is touched by this change (the
  `p6-f03-07` `kinds` backstop is about AC17, unchanged). For the planner after review: `plans/feature-04-validator.md`,
  `plans/feature-03-generation.md`, `architecture/module-map*.md` and the built judge (`p6-f03-07`) still use an
  accuracy score; `specs/ANSWERS-F01-F06.md` Q1 still reads "accuracy ≥ 4" (an owner record, not edited here).
- 2026-12-30 s-Prashants-MacBook-Pro-54179e75: released to review/ (round 1). spec written; owner-delegated choices D11, D12
- 2026-12-30 spec-writer (Opus 5.5 `high`), round 1 fix, files only (the coordinator commits and moves the card):
  feature-04 AC16 (an empty field or unknown kind is invalid), AC16b (rewritten: a model by id, different from the writer
  for a paying tier, same company allowed and marked, a live tier closes to new orders, taken orders judged as set),
  AC16c (new: the labelled sample, 90% recall, every I2/I12 item, 90% clean pass), D11 redone (coordinator's choice (c)),
  D12 wording, D13 (new); compacted to 300 lines. Re-seeded the ADR card as `p4-adr-judge-different-model`;
  **`board/todo/p4-adr-judge-other-provider.md` is superseded by it and must be deleted (`git rm`) by the coordinator**
  (no shell here). HANDOFF row rewritten. Lows 6, 8 → known-issues-f04. The planner note above still holds.
- 2026-12-30 s-Prashants-MacBook-Pro-54179e75: released to in-progress/. round 1 FAIL; fixed
- 2026-12-30 s-Prashants-MacBook-Pro-54179e75: released to review/ (round 2). round 1 fixes in
- 2026-12-30 spec-writer (Opus 5.5 `high`), closing, files only (the coordinator commits and moves the card): round 2
  verdict pasted, closure line added, its 7 findings copied into known-issues-f04 (§12). AC1-AC5 were already ticked
  and their evidence holds. For the planner: known-issues-f04 §12 Medium 1 (no re-run on a judge prompt change) and
  Medium 3 (no mark for a judge not yet tested) bear on the code cards for AC16b-AC16c; round 2's note that no card
  builds the AC16c sample (≈ 70 checked chapters per language per tier) is left to the planner after the ADR.
- 2026-12-30 s-Prashants-MacBook-Pro-54179e75: released to done/. round 2 PASS
