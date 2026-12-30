---
id: p4-adr-judge-other-provider
title: "Write the ADR that supersedes ADR 0004 Decision 6: the AI judge is another provider's model than the writer's, and the release bar judges accuracy as a list of errors"
phase: 4
agent: architect
reviewer: reviewer-architecture
status: todo
modules: [projects/ebook-generator/adr/0015-judge-other-provider.md]
depends_on: [p2-q1-judge-lists-every-error]
milestone: side
repo: knowledge-repo
claimed_by:
claimed_at:
branch:
created: 2026-12-30
---

# p4-adr-judge-other-provider — The judge on another provider

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

feature-04 D11 (owner-delegated 2026-12-30: recommended option, `p2-q1-judge-lists-every-error`) makes the AI judge a
model from a different provider from the writer's (feature-04 AC16b). ADR 0004 Decision 6 asks only for "a different
model" for a paying tier, and its release bar scores accuracy 1-5, which feature-04 AC16 (D12) replaced by a list of
errors. An accepted ADR is never edited, so after this card a new ADR (proposed) supersedes Decision 6 and the bar's
accuracy check, and leaves the rest of ADR 0004 standing.

## Acceptance criteria

- [ ] AC1 — `adr/0015-judge-other-provider.md` exists, index-first, `proposed`, its `supersedes` naming ADR 0004
  Decision 6 and the accuracy part of §The release bar only (take the next free number if 0015 has gone).
- [ ] AC2 — It states the routing rule: for every paying tier the `judge` row names a provider other than the `write`
  and `rewrite` rows' provider; locally, with one provider's key, the judge stays on that provider and the record marks
  it same-provider (feature-04 AC16b); and the check that keeps a tier with a same-provider judge closed.
- [ ] AC3 — The release bar's accuracy check becomes feature-04 AC16's list: a chapter passes with no entry; N7's
  labelled sample and the other thresholds are unchanged.
- [ ] AC4 — It cites `p4-measure-quality-check-cost`'s measured cost for the second provider, or, when that card is not
  done, states the cost as `UNVERIFIED` and makes that card's result a Revisit-when trigger. It does not choose the
  production provider per tier (ADR 0004 Decision 5 leaves that to a measured tier ADR).

## Files to load

| Path | Why |
|---|---|
| `factory/agents/architect.md` | role |
| `factory/templates/adr.md` | the template |
| `projects/ebook-generator/adr/0004-text-ai.md` §Decision, §The release bar | what is superseded |
| `projects/ebook-generator/adr/0009-text-ai-schema-mode-and-rupee-rate.md` §Decision | how 0004 was amended before |
| `projects/ebook-generator/specs/features/feature-04-validator.md` AC16, AC16a, AC16b, D11, D12 | the requirement |
| `projects/ebook-generator/architecture/module-map.md` row `ai-text` | the routing table |

## Out of scope

- Choosing a second provider or model → a measured tier ADR after the owner adds keys (ADR 0004 B5, B6).
- Code → the planner, after the ADR is accepted.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-architecture.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-architecture`, Opus 5.5 at `high`. Author: `architect`, Opus 5.5 at `high`.
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2026-12-30 `p2-q1-judge-lists-every-error`: seeded by its AC4 (D11 departs from ADR 0004 Decision 6). ADR number
  0015 is the next free one on 2026-12-30 (0014 is `p4-adr-drawn-diagrams`'). Milestone `side` until the owner places it.
