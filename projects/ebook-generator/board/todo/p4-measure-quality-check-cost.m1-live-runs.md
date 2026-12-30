---
id: p4-measure-quality-check-cost.m1-live-runs
title: "Run the quality checks live on the 24, 60 and 120-page physics books and replace the modelled figures"
phase: 4
agent: architect
reviewer: reviewer-architecture
status: todo
modules: [projects/ebook-generator/prototypes/quality-check-cost, projects/ebook-generator/architecture/cost-model-quality-checks.md]
depends_on: [p4-measure-quality-check-cost]
milestone: side
repo: both
severity: Medium
source: p4-measure-quality-check-cost round 1, finding 3 (2026-12-31)
claimed_by:
claimed_at:
branch:
created: 2026-12-31
---

# p4-measure-quality-check-cost.m1-live-runs — The quality checks, measured on DeepSeek

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

**Run only once the owner has topped up DeepSeek** (≈ $0.30 more; the balance was $0.43 on 2026-12-29, the runs need
≈ $0.61 off-peak). Before claiming, read the balance with no tokens spent; if it is under $0.65, stop and ask the owner.
`p4-measure-quality-check-cost` modelled what feature-04's checks add per Course book. This card runs its L1-L3 and
replaces the modelled figures with measured ones: tokens, ₹, seconds and rewrites per check, and which of I1-I12 each
check catches on the reviewed physics book.

## Acceptance criteria

- [ ] AC1 — L1: every check of feature-04 (AC16, AC31-AC34, §I) runs on the demo physics book as it is, with the
  rewrites it causes; the README states which of I1-I12 each check caught and which none caught, with the entries.
- [ ] AC2 — L2 and L3: a 24-page and a 120-page physics Course book are written and checked; per check and per book,
  tokens in and out, ₹ at the listed price (URL and date), seconds and rewrites are measured from each reply's `usage`.
- [ ] AC3 — Each modelled figure in `prototypes/quality-check-cost/README.md` and `architecture/cost-model-quality-checks.md`
  is replaced or confirmed, and the difference from the model is stated; N1, C8, ₹23 and ₹122 are re-judged.
- [ ] AC4 — Spend is stated before the first call, calls run off-peak only, and the run stops at $0.70 billed.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/architect.md` | role |
| `projects/ebook-generator/prototypes/quality-check-cost/README.md` §Live runs, §Method | what to run, and the model to compare with |
| `projects/ebook-generator/architecture/cost-model-quality-checks.md` | what changes |
| `projects/ebook-generator/prototypes/book-quality-review/README.md` §Issues | I1-I12 |

## Out of scope

- L4 (a Premium book, ≈ $2.10) and L5 (AC16c and AC36's planted samples): not before `p2-quality-checks-within-price`.
- Building the checks in the app: a throwaway prototype on branch `card/<id>` is enough.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-architecture.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-architecture`, Opus 5.5 at `high`. Author: `architect`, Opus 5.5 at `high`.
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2026-12-31 architect (`p4-measure-quality-check-cost` round 2): filed on the coordinator's instruction, from round 1
  finding 3. Waits on the owner's top-up.
