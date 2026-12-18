---
name: spec-interview
description: Turn verified research plus the owner's intent into a SPEC and feature files, asking every open question with AskUserQuestion and never guessing. Use when a card asks for a spec, a feature file, or scope clarification.
---

# Skill: Spec Interview

## INDEX
1. [The one rule](#the-one-rule) — AskUserQuestion only
2. [Before you ask anything](#before-you-ask-anything)
3. [Question design](#question-design)
4. [Batching and order](#batching-and-order)
5. [Writing the spec](#writing-the-spec)
6. [What not to ask](#what-not-to-ask)

## The one rule

**Every open question goes to Amit through `AskUserQuestion`.** Not prose
questions in a message, not a list at the end of a document, not a `TBD` in the
spec, and never a guess dressed as a default.

A `TBD` surviving into a reviewed spec or feature file is a **Critical** finding.

## Before you ask anything

1. Read `KICKOFF.md` section 3 (Decisions log) and section 6 (Product
   requirements). **Anything settled there is never asked again.**
2. Read the verified research (`CONFIRMED`/`PARTIAL` claims only) and the
   existing SPEC, if any.
3. Write the list of genuinely open questions. For each, write what *changes in
   the spec* depending on the answer. If nothing changes, delete the question.

## Question design

Each `AskUserQuestion` question must have:

- a **header** of ≤12 characters naming the decision ("Page limit", "Refunds");
- 2–4 **mutually exclusive options**, each with a consequence in its description
  ("cheaper per book, but caps at 40 pages");
- the **recommended option first**, marked `(Recommended)`, when research supports one.

Options are concrete choices, not "yes/no/maybe". If you cannot write two
concrete options, you do not yet understand the question — go back to research.

## Batching and order

- Ask **up to 4 questions per call**, grouped so the answers are independent.
- Ask **blocking questions first**: ones where either answer changes the shape of
  the spec. Ask polish questions last, or not at all.
- Never ask a question whose answer you could determine by reading a file.

## Writing the spec

1. Copy `factory/templates/spec.md` → `specs/SPEC.md` and
   `factory/templates/feature.md` → `specs/features/feature-NN-<slug>.md`.
2. Fill scope, roles, flows, NFRs. Every NFR gets a number and a verification method.
3. Record every answer in the **Traceability** table as `amit <date>`.
4. Acceptance criteria use the `Given / when / then` shape and include at least
   one error path per feature.
5. Keep implementation out. If you catch yourself naming a library, stop and
   raise an ADR card instead.

## What not to ask

| Do not ask | Because |
|---|---|
| Anything in the KICKOFF Decisions log | It is locked; re-asking burns trust |
| "Is this spec okay?" | Sign-off is a gate, not an interview question |
| Implementation preferences | That is the architect's job, with an ADR |
| Questions with one real answer | Decide it, state the assumption in the spec, move on |
| More than 4 at once | Decision fatigue produces bad answers |
