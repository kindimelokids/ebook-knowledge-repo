# Standard: Definition of Done

## INDEX
1. [Universal gate](#universal-gate) — applies to every card
2. [Per-artifact gates](#per-artifact-gates) — research, spec, design, architecture, plan, code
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

**Research**
- [ ] Every claim carries a source URL, or is tagged `UNVERIFIED`.
- [ ] Claims are grouped into clusters a verifier can check independently.
- [ ] The retrieval date is recorded for every source.
- [ ] An independent verification pass has run and its result is in `verification-log.md`.

**Spec / feature file**
- [ ] Every requirement traces to verified research or an explicit Amit decision.
- [ ] Acceptance criteria are observable: an input, an action, an expected output.
- [ ] Out-of-scope is stated explicitly, so reviewers cannot flag deferred work.
- [ ] No implementation choices leak into the spec (those belong in ADRs).

**Design**
- [ ] Every required user action has a path on some screen.
- [ ] Empty, loading, error, and success states are specified for each screen.
- [ ] Colours, type, and spacing come from named tokens, not ad-hoc values.

**Architecture**
- [ ] One ADR per decision, with rejected alternatives and their reasons.
- [ ] Module map names each module's responsibility and its public interface.
- [ ] Risky assumptions have a prototype or are listed as open risks.
- [ ] Any cost claim is **measured**, not estimated.

**Plan**
- [ ] A phase table: sequential phases → parallel-safe cards → agent → files to load.
- [ ] No two concurrently-claimable cards touch the same module.
- [ ] Every card is a vertical slice with acceptance criteria and dependencies.

**Code**
- [ ] Tests written **before** the code, and they failed first.
- [ ] Full test suite passes locally.
- [ ] Every bug fix adds a regression test that fails without the fix.
- [ ] Public interfaces match what the module map declares.
- [ ] No dead code, no commented-out code, no TODOs without a card id.

## Not done

- "Works on my machine, tests not run."
- "Reviewed by me." Self-review is not review.
- "Tests pass but I wrote them after the code." That is a check, not a test-first slice.
- "Cost looks about right." Unmeasured numbers are `UNVERIFIED`.
- Branch merged but worktree still on disk, or card still in `in-progress/`.
