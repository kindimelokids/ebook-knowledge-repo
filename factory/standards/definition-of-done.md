# Standard: Definition of Done

## INDEX
1. [Universal gate](#universal-gate) — applies to every card
2. [The three closures](#the-three-closures) — passed, split, accepted; what each must leave behind
3. [Per-artifact gates](#per-artifact-gates) — by **card kind**, not just artifact type; read [the gate rule](#per-artifact-gates) first
4. [Not done](#not-done) — common false positives

A card may only move to `done/` when the universal gate **and** its artifact gate
are both fully satisfied. Until then it stays in the column it is in. The only
allowance is for [a finding that survived round 2](#the-three-closures).

## Universal gate

- [ ] The card's **acceptance criteria** are each satisfied, checked off in the card.
- [ ] The output is **committed and pushed** — in both repos, if both changed.
- [ ] The review loop ended in one of [the three closures](#the-three-closures), and
      the card carries that closure's marker.
- [ ] Medium/Low findings filed as **new cards in `todo/`**.
- [ ] **Cleanup** done: branch merged and deleted, worktree removed, temp files gone,
      claim released. (`factory/scripts/cleanup.sh`)
- [ ] The card's **handoff log** records what was done and what the next session needs.
- [ ] Any document created opens with a priority-sorted **INDEX** ([index-first.md](index-first.md)).

## The three closures

[review-loop.md](review-loop.md) decides which closure applies. `release.sh` checks
only that a marker is present; the last column is yours to check.

| Closure | When | Marker on the card, exactly | Before `done/`, also |
|---|---|---|---|
| Passed | A review found no Critical or High | `VERDICT: PASS` | — |
| Split | A Critical/High survived round 2 | `round 2 outcome: SPLIT` | Each surviving finding has its own fix card, with the finding verbatim, its reproduction, and acceptance criteria filled in |
| Accepted limitation | The same, at the [depth guard](review-loop.md#depth-guard) | `round 2 outcome: ACCEPTED LIMITATION` | Each surviving finding has its own `risk-` card, filled in, and is listed in `board/HANDOFF.md` under Known gaps |

`split.sh` writes the last two markers. Never add one by hand to get a card closed.

**Items a surviving finding breaks.** On a split or accepted closure, an acceptance
criterion or gate item that fails *only* because of a surviving finding does not
hold the card back. Leave it unticked and write the id of the card that now carries
it beside it. Every other item in both gates applies to all three closures unchanged.

## Per-artifact gates

Apply the gate for **the kind of card**, not merely the kind of artifact. One
artifact type is often produced by several card kinds, and a gate written for only
one of them is unsatisfiable for the rest.

> **Rule 1 — no circular gate.** A gate may never require an artifact that is
> produced by a card which depends on the gated card. Such a gate is circular: the
> card cannot pass until the later card runs, and the later card cannot start until
> this one passes. When a gate needs something a *different* card produces, either
> that card is a dependency of this one, or the requirement belongs to that card's
> gate, not this one's.

> **Rule 2 — a gate applies only to what the card produced.** An item that asks
> about an artifact this card did not produce is **not applicable**, and its
> absence is not a finding. Mark it `n/a` and say why.

> **Rule 3 — a card producing several kinds satisfies several gates.** Each gate
> applies to the part it governs, and only that part. A research card that writes a
> domain file *and* adds rows to an index meets the domain gate for its claims and
> the index gate for its rows; neither gate judges the other's part.

Together these mean the gate list below never has to enumerate every card shape
that exists. If a gate seems unsatisfiable for a legitimate card, apply rule 2
before concluding the card is wrong — and if the gate genuinely demands something
no card of that kind can produce, that is a defect in the gate. Raise it at
review; do not quietly violate it.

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

**Design — an app screen card** (mockups of interactive surfaces)
- [ ] Every required user action has a path on some screen.
- [ ] Empty, loading, in-progress, recoverable error, fatal error, and success states are specified for each screen.
- [ ] Colours, type, and spacing come from named tokens, not ad-hoc values.
- [ ] Mockups are self-contained: no external fonts, scripts, or CDNs.

**Design — a themed document card** (sample rendered documents per document type)
- [ ] The artifact was **rendered** and the output inspected, not just the markup.
- [ ] Every section the document type's template requires is present, in order, and non-empty.
- [ ] Consistency holds across the whole artifact — type, spacing, headers, margins — not only the first page.
- [ ] Any page the content requires by law or policy (a disclaimer) is present, checked by content.
- [ ] Colours, type, and spacing come from named tokens, not ad-hoc values.
- [ ] The rendered sample is committed as evidence.

A themed-document card produces no screens. By rule 2, the screen-card items above
do not apply to it.

**Architecture — an ADR card** (one decision)
- [ ] One decision, stated as an implementable statement.
- [ ] Rejected alternatives is non-empty: each with a concrete reason and a change-our-mind trigger.
- [ ] Every cost, limit, or performance claim is **measured** with committed numbers, or tagged `UNVERIFIED` with a `Revisit when` trigger.
- [ ] Risky assumptions have a prototype, or are listed as open risks.
- [ ] No accepted ADR is silently contradicted.

An ADR card is **never** gated on the module map. If the decision changes a
boundary and this card also updates the map, the module-map gate below applies to
that part as well, by rule 3 — otherwise the map update is a follow-up card.

**Architecture — a module map card**
- [ ] Each module has one responsibility sentence and one public interface.
- [ ] Boundary test: one user-visible behaviour change touches one module.
- [ ] No vendor SDK type appears in a core module's public interface.
- [ ] Every module an accepted ADR requires is present.

**Architecture — a schema card**
- [ ] Every field has a type, and required versus optional is explicit.
- [ ] The schema validates against at least one realistic fixture, committed.
- [ ] Versioning is stated: what a consumer may rely on, and what may change.

**Architecture — a cost model card**
- [ ] The arithmetic is shown, per tier, from named inputs to the final figure.
- [ ] Every input is **measured**, with the measurement committed — or tagged `UNVERIFIED` with what would settle it.
- [ ] The currency and any conversion assumption is stated with its source and date.

A cost model produces no modules and a schema produces no responsibilities. By
rule 2, the module-map items do not apply to either.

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
