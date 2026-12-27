# Standard: Design Principles

## INDEX
1. [Tests first](#tests-first) — the one rule with no exceptions
2. [Module boundaries](#module-boundaries) — the cheap-change mechanism
3. [SOLID, applied](#solid-applied) — what each letter means here
4. [No premature abstraction](#no-premature-abstraction)
5. [Verify specs per component](#verify-specs-per-component)
6. [Determinism over cleverness](#determinism-over-cleverness)
7. [Error handling](#error-handling)

## Tests first

Write the test, watch it fail, then write the code. A test written after the code
proves the code does what it does; it does not prove the code does what the card
asked for.

- Every bug fix starts with a regression test that fails without the fix.
- A card whose tests were written after its code does not meet the
  [definition of done](definition-of-done.md).

## Module boundaries

A module is a directory with:

- **one responsibility**, stated in one sentence in the module map;
- an **explicit public interface** — one entry file; everything else is internal;
- **no reach-through** — callers never import a module's internal files.

The test of a good boundary: *one user-visible behaviour change touches one
module*. If a behaviour change forces edits in three modules, the boundary is in
the wrong place — raise it as a High finding, not as a workaround.

This is what makes change cheap, and it is what makes parallel sessions possible:
`Modules touched` is only a useful exclusivity key if modules are real.

## SOLID, applied

- **S** — one reason to change per module. A module that changes for both
  "the PDF layout changed" and "the payment provider changed" is two modules.
- **O** — extend by adding a new implementation of an existing interface
  (a new book-type template, a new provider), not by editing a switch in core.
- **L** — any implementation of an interface is substitutable in tests. If a
  fake cannot stand in for the real thing, the interface is leaking.
- **I** — small interfaces. A consumer should not depend on methods it never calls.
- **D** — core logic depends on interfaces; adapters depend on vendors. Vendor
  SDK types never appear in core module signatures.

## No premature abstraction

Two call sites are a coincidence; three are a pattern. Do not introduce a
framework, a plugin system, or a generic base class for a single use.

The exception is where an ADR explicitly names a seam as a known extension point
(for example, book-type templates). Then the abstraction is a decision, with
rejected alternatives recorded — not a guess.

## Verify specs per component

Every non-trivial component ships a verify spec next to it, with:

- **fixtures** — the realistic inputs, including the ugly ones;
- **invariants** — what must hold for every input, not just the examples;
- **a DOM / output contract** — the observable surface a consumer may rely on.

(Pattern from `cwc-workshops/how-we-claude-code/phase-3-verify`.)
A component with no invariants listed has no verify spec, only examples.

## Determinism over cleverness

Where output must be consistent, generate it deterministically from data.
Non-deterministic producers (models, network, time, randomness) are confined to
adapter modules and are always injectable, so tests never depend on them.

Prefer the boring construction that cannot drift over the clever one that usually
does not.

## Error handling

- Fail loudly at boundaries, degrade gracefully in the middle.
- Never swallow an error to keep a flow alive; never log-and-continue past data loss.
- Any state a user has typed must survive a failure of anything downstream of it.
- Every error path a card introduces needs a test, or it is not covered.
