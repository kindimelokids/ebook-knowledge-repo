# Template: ADR (Architecture Decision Record)

## INDEX
1. [The template](#the-template) — copy this
2. [Rules](#rules) — one decision, rejected alternatives mandatory
3. [Numbering and lifecycle](#numbering-and-lifecycle)

## The template

```markdown
---
id: <NNNN>
title: <decision, as a statement: "Render PDFs in a dedicated service">
status: proposed        # proposed | accepted | superseded-by-NNNN | rejected
date: <YYYY-MM-DD>
deciders: <session-id>, amit
modules: [<modules this constrains>]
supersedes:
---

# ADR-<NNNN> — <title>

## INDEX
1. [Decision](#decision) — read this alone if you only need the outcome
2. [Context](#context) — the forces
3. [Consequences](#consequences) — what this costs us
4. [Alternatives rejected](#alternatives-rejected)
5. [Evidence](#evidence) — measurements and sources
6. [Revisit when](#revisit-when)

## Decision

<2-5 sentences, imperative and specific. A reader should be able to implement
from this section alone.>

## Context

<The forces: the NFR, the constraint, the measurement, the deadline. Cite
verified research with source URLs. Anything unmeasured is tagged UNVERIFIED.>

## Consequences

**Accepted costs**
- <cost we are choosing to pay>

**Constraints this imposes**
- <what future cards may no longer do>

**Follow-ups**
- <card id or "not yet carded">

## Alternatives rejected

| Alternative | Why rejected | What would change our mind |
|---|---|---|
| <option> | <concrete reason, ideally measured> | <the trigger> |

## Evidence

| # | Claim | Source / measurement | Date |
|---|---|---|---|
| 1 | ... | <URL or prototype path + numbers> | <YYYY-MM-DD> |

## Revisit when

- <A named trigger: a cost threshold, a volume, a provider change.>
```

## Rules

- **One decision per ADR.** Two decisions in one record cannot be superseded
  independently, and they will need to be.
- **Alternatives rejected is mandatory and non-empty.** An ADR with no rejected
  alternatives records a reflex, not a decision — a **High** finding at review.
- **Cost and performance claims are measured**, with the measurement committed
  (prototype path, numbers, date). Estimates are tagged `UNVERIFIED`.
- ADRs are **immutable once accepted**. To change your mind, write a new ADR and
  set the old one's status to `superseded-by-NNNN`.
- The ADR says *what and why*. Implementation detail lives in code and the module map.

## Numbering and lifecycle

- Four digits, zero-padded, allocated in order: `adr/0001-*.md`. Numbers are never reused.
- `proposed` → `accepted` happens at the architecture gate, with Amit.
- A superseded ADR stays in the repo, forever, with its pointer.
