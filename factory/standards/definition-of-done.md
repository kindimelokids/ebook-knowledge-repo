# Standard: Definition of Done

## INDEX
1. [Universal gate](#universal-gate) — applies to every card
2. [Per-artifact gates](#per-artifact-gates) — by **card kind**, not just artifact type; read [the gate rule](#per-artifact-gates) first
3. [Not done](#not-done) — common false positives

A card may only move to `done/` when the universal gate **and** its artifact gate
are both fully satisfied. Partial satisfaction is `review/` or `blocked/`, never `done/`.

## Universal gate

- [ ] The card's **acceptance criteria** are each satisfied, checked off in the card.
- [ ] The output is **committed and pushed** — in both repos, if both changed.
- [ ] Review loop completed with a **PASS** ([review-loop.md](review-loop.md)).
- [ ] Medium/Low findings filed as **new cards in `todo/`**.
- [ ] **Cleanup** done: branch merged and deleted, worktree removed, temp files gone,
      claim released. (`factory/scripts/cleanup.sh`)
- [ ] The card's **handoff log** records what was done and what the next session needs.
- [ ] Any document created opens with a priority-sorted **INDEX** ([index-first.md](index-first.md)).

## Per-artifact gates

Apply the gate for **the kind of card**, not merely the kind of artifact. One
artifact type is often produced by several card kinds, and a gate written for only
one of them is unsatisfiable for the rest.

> **The gate rule.** A gate may never require an artifact that is produced by a
> card which depends on the gated card. Such a gate is circular: the card cannot
> pass until the later card runs, and the later card cannot start until this one
> passes. When a gate needs something a *different* card produces, either that
> card is a dependency of this one, or the requirement belongs to that card's
> gate, not this one's.

A gate that cannot be satisfied by a legitimate card of that kind is a defect in
the gate, not in the card. Say so at review and raise it; do not quietly violate it.

**Research — a domain card** (one sourced domain file)
- [ ] Every claim carries a source URL and a retrieval date, or is tagged `UNVERIFIED`.
- [ ] Claims have stable ids and are grouped into clusters of 3–7 a verifier can check independently.
- [ ] Vendor promises are labelled separately from observed behaviour.
- [ ] Each question the card asked is answered, or listed as open with the measurement that would settle it.
- [ ] No recommendations: facts only.

A domain card is **not** gated on `verification-log.md`. Verification is a
separate card that depends on the domain cards, so gating them on its output
would deadlock the phase — see the gate rule above.

**Research — the verification card** (the independent second pass)
- [ ] One row per claim id in `verification-log.md`: verdict, verifier, date, evidence quote (≤25 words).
- [ ] Every verdict is `CONFIRMED` / `PARTIAL` / `CONTRADICTED` / `UNSOURCED`, each with a quote, never paraphrase alone.
- [ ] Each cluster was checked by an agent that saw only that cluster and its URLs.
- [ ] No claim was verified by the session that wrote it.
- [ ] Every `CONTRADICTED` or `UNSOURCED` claim a spec would rely on is filed as a Critical finding against its domain card.

**Research — an index or synthesis card** (an `INDEX.md`, a cluster map, a phase summary)
- [ ] Lists every file in scope with a "read it when" clause, priority-sorted.
- [ ] Any verdict or count it reports matches the source it came from, checked row by row.
- [ ] Introduces **no new claims**; it points at claims, so the sourcing gate above does not apply to it.
- [ ] States, per open risk in scope, whether it is settled / narrowed / still open, with the claim ids that justify the label.

**Spec / feature file**
- [ ] Every requirement traces to a verified research claim id or an explicit Amit decision with a date.
- [ ] Acceptance criteria are observable: an input, an action, an expected output.
- [ ] At least one error-path criterion per feature.
- [ ] Out-of-scope is stated explicitly, so reviewers cannot flag deferred work.
- [ ] No implementation choices leak into the spec (those belong in ADRs).
- [ ] No `TBD`: open questions were asked with `AskUserQuestion` and answered.

**Design**
- [ ] Every required user action has a path on some screen.
- [ ] Empty, loading, in-progress, recoverable error, fatal error, and success states are specified for each screen.
- [ ] Colours, type, and spacing come from named tokens, not ad-hoc values.
- [ ] Any rendered artifact (a themed document) was produced and the **output** inspected, not just the markup.

**Architecture — an ADR card** (one decision)
- [ ] One decision, stated as an implementable statement.
- [ ] Rejected alternatives is non-empty: each with a concrete reason and a change-our-mind trigger.
- [ ] Every cost, limit, or performance claim is **measured** with committed numbers, or tagged `UNVERIFIED` with a `Revisit when` trigger.
- [ ] Risky assumptions have a prototype, or are listed as open risks.
- [ ] No accepted ADR is silently contradicted.

An ADR card is gated on the module map only if the module map already exists and
is a dependency of this card. Where boundaries follow from the decision, the map
is updated by the card that writes it — not a precondition for this one.

**Architecture — a module map, schema, or cost model card**
- [ ] Each module has one responsibility sentence and one public interface.
- [ ] Boundary test: one user-visible behaviour change touches one module.
- [ ] No vendor SDK type appears in a core module's public interface.
- [ ] A cost model shows the arithmetic and the measured inputs, per tier.

**Plan**
- [ ] A phase table: sequential phases → parallel-safe cards → agent → files to load.
- [ ] No two concurrently-claimable cards touch the same module.
- [ ] Every card is a vertical slice with acceptance criteria and dependencies.
- [ ] Every acceptance criterion in the source feature file is covered by some card.

**Code — a test-first card** (tests written before any implementation exists)
- [ ] One test per acceptance criterion, named after it.
- [ ] The tests **fail**, and the failure message names the missing behaviour — not an import error.
- [ ] Fixtures include the ugly inputs: empty, maximum, malformed, and the realistic middle case.
- [ ] Invariants are stated, not just examples, and the output contract is asserted.
- [ ] The exact command to run them, and the expected failures, are in the handoff log.

A test-first card's deliverable is a **failing** suite. Do not gate it on a
passing one.

**Code — an implementation card**
- [ ] Tests were written **before** the code and failed first — by this card or by the test-first card it depends on.
- [ ] Full test suite passes locally.
- [ ] Every bug fix adds a regression test that fails without the fix.
- [ ] The diff touches only the modules the card declared.
- [ ] Public interfaces match what the module map declares.
- [ ] No dead code, no commented-out code, no `TODO` without a card id.
- [ ] No new dependency without an ADR.

## Not done

- "Works on my machine, tests not run."
- "Reviewed by me." Self-review is not review.
- "Tests pass but I wrote them after the code." That is a check, not a test-first slice.
- "Cost looks about right." Unmeasured numbers are `UNVERIFIED`.
- Branch merged but worktree still on disk, or card still in `in-progress/`.
