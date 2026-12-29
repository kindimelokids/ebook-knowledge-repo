# Standard: Severity Rubric

## INDEX
1. [The four levels](#the-four-levels) — definitions and routing
2. [Deciding](#deciding) — the two questions
3. [Per-artifact examples](#per-artifact-examples) — research, spec, design, architecture, plan, code
4. [Anti-inflation rules](#anti-inflation-rules) — what is not a finding

## The four levels

| Level | Definition | Routing |
|---|---|---|
| **Critical** | The output is wrong or unusable as-is. Shipping it causes data loss, money loss, legal exposure, or makes downstream work build on a false premise. | Fix in this round. If it survives round 2, it becomes its own fix card — it never parks the parent. |
| **High** | A real defect that will cost significant rework or break a stated requirement, but is contained and recoverable. | Fix in this round. If it survives round 2, it becomes its own fix card. |
| **Medium** | Works, but violates a standard, duplicates existing work, or will confuse the next session. | On a product document card, an entry in its known-issues list; on any other card (code, a factory script or document), a new card in `todo/` ([review-loop.md](review-loop.md#follow-up-cards)). **Never** fixed inside the review loop. |
| **Low** | Style, wording, naming, optional polish. | As Medium (the known-issues list on a product document card, a card on any other), or dropped. |

A severity is a statement about the defect, never about whether work may continue.
Nothing in this rubric parks a card: a surviving Critical or High splits into a
narrower card with a fresh loop ([review-loop.md](review-loop.md#the-split)), and
at the decomposition limit it is accepted and recorded, so no card waits. On a code card the scope
that passed stays off main until its `risk-` card passes ([split-code-cards.md](split-code-cards.md)).

Only **Critical and High** are ever fixed inside the review loop
(see [review-loop.md](review-loop.md)). This is the single most important
property of the rubric: it is what stops reviews from becoming infinite.

Severity decides **what happens to the finding**, not whether the card stops.
Work always proceeds.

## Deciding

Ask two questions, in order:

1. **Can I state a concrete failure?** Name the input, state, or reader, and the
   wrong outcome. If you cannot, it is Medium at most — you have a preference,
   not a defect.
2. **Does the failure survive the next step?** If the next phase would catch it
   anyway at low cost, it is not Critical.

A finding without a concrete failure scenario is not a finding. Write it as
Medium with the words "no failure scenario identified" or do not write it.

## Per-artifact examples

| Artifact | Critical | High | Medium |
|---|---|---|---|
| Research | A claim presented as fact with no source, that a spec would then rely on | A source that does not actually support the claim it is cited for | Index not priority-sorted |
| Spec | A required behaviour is absent, or two requirements contradict | Acceptance criteria not testable ("should be fast") | Terminology drifts between sections |
| Design | A screen has no path to a required user action | A state (empty/loading/error) is unspecified | Spacing values not tokenised |
| Architecture | Chosen approach cannot meet a stated NFR, and the ADR does not say so | A module boundary leaks: two modules must change together for one behaviour | ADR lacks the rejected alternatives |
| Plan | Two parallel-safe cards touch the same module | A card has no acceptance criteria, or is clearly >1 day | Cards not numbered consistently |
| Code | Wrong behaviour on a realistic input; unhandled error that loses user work | Missing test for the behaviour the card added; N+1 or unbounded loop on a real path | Duplication that a helper would remove |

## Anti-inflation rules

These are **not** findings at any level:

- "I would have structured it differently." Taste is not a defect.
- Missing work the card explicitly deferred or placed out of scope.
- Hypothetical inputs the system cannot receive.
- Anything already recorded as a known limitation in the output itself.

Inflating severity to force a fix is a process violation. The escape hatch for a
reviewer who is certain something matters but cannot justify Critical/High is to
say so in the verdict notes and let the orchestrator judge.
