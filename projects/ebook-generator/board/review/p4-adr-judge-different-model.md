---
id: p4-adr-judge-different-model
title: "Write the ADR that records and extends ADR 0004 Decision 6: a paying tier's judge is a different model from its writer, passes feature-04 AC16c's labelled sample, and the release bar judges accuracy as a list of errors"
phase: 4
agent: architect
reviewer: reviewer-architecture
status: review
modules: [projects/ebook-generator/adr/0015-judge-different-model.md]
depends_on: [p2-q1-judge-lists-every-error]
milestone: side
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-8ed7bbeb
claimed_at: 2026-12-30T22:51:07+0530
branch: 
created: 2026-12-30
review_round: 1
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
- [ ] AC2 — It states the routing rule on model ids, not on `AI_PROVIDER` or the API host: for every paying tier the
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
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2026-12-30 `p2-q1-judge-lists-every-error`: seeded by its AC4, as `p4-adr-judge-other-provider`; re-seeded under this
  id after that card's round 1 (Medium 3: D11 redone to a different model, same company allowed; High 1: AC16c's
  sample enters the bar). ADR number 0015 is the next free one on 2026-12-30 (0014 is `p4-adr-drawn-diagrams`').
  Milestone `side` until the owner places it.
- 2026-12-30 s-Prashants-MacBook-Pro-8ed7bbeb: claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-8ed7bbeb: released to review/ (round 1). ADR 0015 written, awaiting reviewer-architecture round 1
