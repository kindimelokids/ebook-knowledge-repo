# Template: Feature File

## INDEX
1. [The template](#the-template) — copy this
2. [Rules](#rules) — acceptance criteria are the whole point
3. [Writing good criteria](#writing-good-criteria)

One feature file = one flow from the SPEC = one planning session.

## The template

```markdown
---
id: feature-<NN>-<slug>
title: <the user-visible capability>
flow: <F-n from SPEC>
priority: must          # must | should | could
status: draft           # draft | reviewed | planned | built | verified
spec: ../SPEC.md
created: <YYYY-MM-DD>
---

# feature-<NN> — <title>

## INDEX
1. [User story](#user-story)
2. [Acceptance criteria](#acceptance-criteria) — the contract; read first
3. [States and edge cases](#states-and-edge-cases)
4. [Data in / data out](#data-in--data-out)
5. [Out of scope](#out-of-scope)
6. [Open questions](#open-questions)
7. [Traceability](#traceability)

## User story

As a <role>, I want <capability>, so that <outcome>.

## Acceptance criteria

Numbered, observable, independently checkable. These become the test names.

- **AC1** — Given <input/state>, when <action>, then <observable outcome>.
- **AC2** — Given <input/state>, when <action>, then <observable outcome>.
- **AC3** — <error path>: Given <bad input>, when <action>, then <specific message/state>.

## States and edge cases

| State | What the user sees | Notes |
|---|---|---|
| empty | | |
| loading | | |
| partial / in progress | | |
| error (recoverable) | | |
| error (fatal) | | |
| success | | |

## Data in / data out

**In:** <fields, types, required/optional, validation rules>
**Out:** <what is produced, where it is stored, what the user can retrieve later>
**Persisted:** <what survives a reload, what is versioned>

## Out of scope

- <deferred> → feature-<NN> / card <id> / not yet carded

## Open questions

| # | Question | Blocks | Asked of Amit on <date> | Answer |
|---|---|---|---|---|

An open question still unanswered at review time means status stays `draft`.

## Traceability

| AC | Source |
|---|---|
| AC1 | SPEC §<n> / research/<file> / amit <date> |
```

## Rules

- **The acceptance criteria are the deliverable.** Everything else is context.
- Each AC must be checkable by a stranger with the app in front of them.
- **At least one AC must be an error path.** A feature with only a happy path is
  a High finding.
- No implementation choices. "Stores the draft" is behaviour; "stores the draft
  in Postgres" is an ADR.
- Open questions are asked of Amit during the spec interview (spec-interview §The one rule), not
  guessed. A `TBD` surviving into a reviewed feature file is **Critical**.

## Writing good criteria

| Rejected | Accepted |
|---|---|
| "Generation is fast" | "Given a 30-page request, when generation starts, then the progress UI updates at least every 10s and completes within 15 min or reports a specific failure" |
| "Handles errors" | "Given the image provider returns 429, when generation is running, then the book completes with placeholder images and the user is told which pages to regenerate" |
| "User can edit the book" | "Given a saved book, when the user changes chapter 2's text and saves, then the PDF re-renders with no AI call and the previous version remains downloadable" |
