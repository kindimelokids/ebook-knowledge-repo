---
name: plan-feature
description: Turn one reviewed feature file into a phase table and a set of parallel-safe task cards. Use when a card asks for planning. Enforces the manager pattern (plan, never code), module exclusivity, and vertical slices.
---

# Skill: Plan a Feature

## INDEX
1. [The manager pattern](#the-manager-pattern) — read first; the failure mode
2. [The sequence](#the-sequence)
3. [Cutting cards](#cutting-cards)
4. [Module exclusivity](#module-exclusivity)
5. [Drift protocol](#drift-protocol) — what to do when you start coding
6. [Done when](#done-when)

## The manager pattern

**The planning session delegates. It never writes code.** Not a scaffold, not a
"quick stub", not a type definition. The moment a planning session edits the app
repo, it has stopped planning and the plan it produces will be shaped by what it
already built.

One feature file = one planning session. Do not plan two features at once.

## The sequence

1. Load **only**: the feature file, `specs/SPEC.md` (scope + NFRs),
   `architecture/module-map.md`, the relevant ADRs,
   `factory/standards/task-sizing.md`, and the known-issues lists found by
   [review-loop.md §Finding every list](../../standards/review-loop.md#finding-every-list): every
   `known-issues-*.md` under the project, each one's INDEX, and in full what that rule selects
   for the feature and the modules the plan touches. Nothing else.
2. List the **behaviours** in the feature's acceptance criteria. One behaviour is
   one candidate card.
3. **Account for every known-issues entry** step 1 loaded (the rule's step 4 names every
   list found and what was loaded of it). Each becomes exactly one of: an acceptance criterion of a named code card; an
   edit this planning card makes to the document the list is about (a spec or feature file;
   the gate packet, for the plans list), listed in the plan; or a dropped
   entry with a one-line reason in the plan. None is left unrecorded.
4. For each behaviour, name the **modules** it touches, using the module map. If
   a behaviour touches a module that does not exist yet, that module's creation
   belongs in the same card as the behaviour — never as its own layer card.
5. Order behaviours into **phases**: a behaviour depends on another only if it
   cannot be tested without it.
6. Build the **phase table** from `factory/templates/plan-table.md`, with the
   known-issues accounting from step 3 beside it.
7. Build the **module exclusivity map** and run the collision check.
8. Write one card per row from `factory/templates/task-card.md` into `board/todo/`.
9. Send the plan to `reviewer-plan`.

## Cutting cards

Cut by behaviour → data path → surface. Never by layer.

Each card is a vertical slice with:
- one user-visible behaviour (or an explicitly-labelled research/prototype/cleanup card),
- ≤5 acceptance criteria in `Given / when / then` form,
- an exact `Files to load` list,
- `Modules touched` and `Depends on` filled in.

Pair a `test-writer` card before the `implementer` card for any behaviour with
non-obvious invariants; the implementer card then depends on it. Without such a pair, the
implementer card writes its own failing tests first and is still **an implementation
card**: only that Code gate applies to it.

## Module exclusivity

> For every module, list the cards that touch it. If two of them share a phase,
> the plan is wrong.

Fix a collision by moving one card to a later phase with a `Depends on`, or by
re-cutting the behaviours so they do not overlap. Never by hoping the sessions
will not collide.

Cards with `modules: []` are only legitimate for research, docs, and planning.

## Drift protocol

If the session finds itself designing implementation details, or if the feature
turns out to be bigger than one planning session:

1. Stop immediately.
2. Write what is decided so far into the plan file and the card handoff logs.
3. Split the feature into `feature-N.1` / `feature-N.2` in `specs/features/`.
4. Release the planning card to `todo/` with the split recorded.
5. Start a fresh session on `feature-N.1`.

This is a normal outcome, not a failure. A drifting session that pushes on
produces a plan nobody can execute in parallel.

## Done when

- The phase table exists and has no prose plan anywhere near it.
- The exclusivity check passes.
- Every known-issues list the rule finds is named in the plan, and every entry loaded is accounted for (step 3).
- Every card in `todo/` has all required fields.
- `reviewer-plan` returned PASS.
