# Template: SPEC

## INDEX
1. [The template](#the-template) — copy this
2. [Rules](#rules) — traceability, no implementation
3. [Relationship to feature files](#relationship-to-feature-files)

## The template

```markdown
# SPEC — <product>

> The single source of truth for what v1 is. Behaviour only; no implementation.
> Status: <draft | signed-off <date> by amit>
> Last updated: <YYYY-MM-DD> by <session-id>

## INDEX
1. [Scope](#scope) — what v1 is and is not; read first
2. [Users and roles](#users-and-roles)
3. [Core flows](#core-flows) — the behaviours, in priority order
4. [Feature index](#feature-index) — pointers to feature files
5. [Non-functional requirements](#non-functional-requirements)
6. [Constraints and decisions](#constraints-and-decisions)
7. [Glossary](#glossary)
8. [Traceability](#traceability) — requirement -> source

## Scope

**In v1:** <bulleted, specific>

**Explicitly not in v1:** <bulleted> — reviewers may not flag these as gaps.

## Users and roles

| Role | Can do | Cannot do |
|---|---|---|

## Core flows

Priority-ordered. Each flow names its feature file.

### F1 — <flow name>  → `features/feature-01-<slug>.md`
- **Trigger:** <what starts it>
- **Steps:** <observable steps, numbered>
- **Success:** <the observable end state>
- **Failure modes:** <what the user sees when it goes wrong>

## Feature index

| # | Feature file | Flow | Priority | Status |
|---|---|---|---|---|
| 01 | features/feature-01-<slug>.md | F1 | must | draft |

## Non-functional requirements

| # | NFR | Measurable target | How it will be verified |
|---|---|---|---|
| N1 | <e.g. cost per unit> | <number + unit> | <measurement method> |

Every NFR needs a number and a verification method, or it is not an NFR.

## Constraints and decisions

| # | Constraint | Source |
|---|---|---|
| C1 | <locked decision> | KICKOFF.md section <n> / ADR-<nnnn> / amit <date> |

## Glossary

| Term | Means exactly |
|---|---|

## Traceability

<!-- If this table would take SPEC.md past 300 lines, move it to specs/TRACEABILITY.md with its own INDEX and
     leave a one-line link here. -->

| Requirement | Source | Verified? |
|---|---|---|
| <R id> | research/<file>#<claim> / amit decision <date> | yes / UNVERIFIED |
```

## Rules

- **Behaviour only.** No frameworks, no schemas, no API shapes. Those are ADRs.
- **Every requirement traces** to verified research or an explicit decision by
  Amit, in the traceability table. Untraceable requirements are **Critical**.
- **Out-of-scope is explicit**, so review cannot flag deferred work as a gap.
- Written through the `spec-interview` skill: open questions are asked of
  the owner (spec-interview §The one rule), never guessed and never left as "TBD" in the final doc.
- Target ≤ 300 lines. The SPEC is an index over feature files, not a container
  for them.

## Relationship to feature files

The SPEC owns scope, roles, NFRs, constraints, and the feature index. Each
feature file owns the detailed acceptance criteria for one flow. If a detail
appears in both, the feature file wins and the SPEC line gets deleted.
