# Template: Plan Table

## INDEX
1. [The template](#the-template) — copy this
2. [Rules](#rules) — prose plans are rejected
3. [Parallel-safety check](#parallel-safety-check) — the one thing reviewers verify first

## The template

```markdown
# Plan — <feature-NN-slug>

## INDEX
1. [Phase table](#phase-table)
2. [Module exclusivity map](#module-exclusivity-map)
3. [Cards produced](#cards-produced)
4. [Risks and open questions](#risks-and-open-questions)

Source spec: `specs/features/feature-NN-<slug>.md`
Planned: <YYYY-MM-DD> by <session-id>

## Phase table

| Phase | Card id | Behaviour (one line) | Agent | Modules touched | Depends on | Files to load |
|---|---|---|---|---|---|---|
| 1 | f03-01-... | ... | test-writer | billing/credits | — | spec §3, adr/0007 |
| 1 | f03-02-... | ... | implementer | pdf/render | — | adr/0004, module-map |
| 2 | f03-03-... | ... | implementer | billing/credits | f03-01 | ... |
| 3 | f03-04-... | ... | e2e-tester | — | f03-02, f03-03 | ... |

Cards in the **same phase row group are parallel-safe** and may be claimed
simultaneously. Cards in a later phase may not start until every card in every
earlier phase is in `done/`.

## Module exclusivity map

| Module | Cards that touch it | Phases | Collision? |
|---|---|---|---|
| billing/credits | f03-01, f03-03 | 1, 2 | No — different phases |
| pdf/render | f03-02 | 1 | No — single card |

## Cards produced

- `board/todo/f03-01-....md`
- `board/todo/f03-02-....md`

## Risks and open questions

| # | Risk | Affects card | Mitigation / who decides |
|---|---|---|---|
| 1 | ... | f03-02 | prototype first / Amit |
```

## Rules

- **Prose plans are rejected.** The phase table is the plan. Narrative may only
  appear under Risks.
- **One feature file = one planning session.** Do not plan two features at once.
- The planner **writes cards and never code**. If the planning session starts
  editing the app, stop, save state, and split the feature (`feature-N.1` / `N.2`).
- Every row must name a real agent from `factory/agents/` and real files.
- A phase with one card is fine. A phase with eight cards touching eight modules
  is a sign the feature should have been split.

## Parallel-safety check

A plan reviewer checks this before anything else, because it is the only error
that corrupts other sessions' work:

> For every module, list the cards that touch it. If two of them share a phase,
> the plan is **Critical**-failed.

The module exclusivity map exists so this check takes thirty seconds and cannot
be fudged. A card with `modules: []` that is not a research/docs card is itself a
High finding — it is hiding from the check.
