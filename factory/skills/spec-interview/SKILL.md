---
name: spec-interview
description: Turn verified research plus the owner's intent into a SPEC and feature files, asking the owner every open question and never guessing. Use when a card asks for a spec, a feature file, or scope clarification.
---

# Skill: Spec Interview

## INDEX
1. [The one rule](#the-one-rule) — ask the owner, never guess; what "ask" means in any tool
2. [Before you ask anything](#before-you-ask-anything)
3. [Question design](#question-design)
4. [Batching and order](#batching-and-order)
5. [Writing the spec](#writing-the-spec)
6. [What not to ask](#what-not-to-ask)

## The one rule

**Every open question goes to Amit as a question that waits for the answer.** Not
questions buried in a long message, not a list at the end of a document, not a `TBD`
in the spec, and never a guess dressed as a default.

What that means in any tool:

- **One way to do it, in Claude Code:** `AskUserQuestion`, up to 4 questions per call.
- **Any other tool:** its own form for asking the user, if it has one. Otherwise end the
  turn with the questions alone: each with its header and numbered options, as in
  [Question design](#question-design), and nothing written until Amit answers.
- **A session with nobody to answer** (a script, a scheduled run) asks nothing: it records
  the questions in the card's handoff log, releases the card to `todo/`, and stops.

A `TBD` surviving into a reviewed spec or feature file is a **Critical** finding.

## Before you ask anything

1. Read `KICKOFF.md` section 3 (Decisions log) and section 6 (Product
   requirements). **Anything settled there is never asked again.**
2. Read the verified research (`CONFIRMED`/`PARTIAL` claims only) and the
   existing SPEC, if any.
3. Write the list of genuinely open questions. For each, write what *changes in
   the spec* depending on the answer. If nothing changes, delete the question.

## Question design

Each question must have:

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
3. Record every answer in the **Traceability** table as `amit <date>` — in SPEC.md, or in
   `specs/TRACEABILITY.md` when the table lives there.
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
