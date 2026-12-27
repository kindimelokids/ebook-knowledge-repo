---
name: write-adr
description: Record one architecture decision with measured evidence and rejected alternatives. Use when a card requires choosing between technical options, or when an implementer hits a decision the spec does not settle.
---

# Skill: Write an ADR

## INDEX
1. [When an ADR is required](#when-an-adr-is-required)
2. [The sequence](#the-sequence)
3. [Evidence standard](#evidence-standard) — measured, not estimated
4. [Rejected alternatives](#rejected-alternatives) — mandatory
5. [After acceptance](#after-acceptance)

## When an ADR is required

Write one when a choice:

- constrains future cards (a module boundary, a schema, a provider);
- is expensive to reverse (data model, hosting shape, payment provider);
- trades off a stated NFR (cost vs quality, latency vs consistency);
- an implementer is about to make silently inside one card.

Do **not** write one for a reversible local choice inside a single module. That
is just code.

## The sequence

1. **Name the decision as a statement**, not a question:
   "Render PDFs in a dedicated service", not "How should we render PDFs?".
2. **Collect forces**: the NFR, the constraint, the verified research claims
   (`CONFIRMED`/`PARTIAL` only), the measurements.
3. **List alternatives** — at least two real ones you would have been willing to pick.
4. **Measure the risky part.** If the decision rests on "will X fit in the limit",
   prototype it and commit the numbers before deciding.
5. Copy `factory/templates/adr.md` → `adr/<NNNN>-<slug>.md`, status `proposed`.
6. Fill Decision, Context, Consequences, Alternatives rejected, Evidence, Revisit when.
7. Send it to `reviewer-architecture`. On PASS and Amit's agreement, set `accepted`.

## Evidence standard

| Claim type | Acceptable evidence |
|---|---|
| Cost | A measured run with inputs, outputs, and the arithmetic, committed |
| Limit / timeout | Vendor doc URL + retrieval date, **and** a prototype where feasible |
| Quality | A sample set with a stated pass criterion, not an impression |
| Performance | Numbers from a run, with the environment named |

Anything estimated is tagged `UNVERIFIED` in the Evidence table, and the ADR says
what would make it verified. An ADR may be accepted with `UNVERIFIED` evidence
only if `Revisit when` names the trigger that forces re-measurement.

## Rejected alternatives

Non-empty, always. Each row: the alternative, the **concrete** reason it lost,
and **what would change our mind**.

"Too complex" and "not a good fit" are not reasons. "Adds a second deploy target
and ₹X/month for a 400ms gain we do not need" is a reason.

An ADR with no rejected alternatives is a **High** finding: it records a reflex,
not a decision.

## After acceptance

- The ADR is **immutable**. Changing your mind means a new ADR plus
  `status: superseded-by-NNNN` on the old one. The old one is never deleted.
- Update `architecture/module-map.md` if the decision changes a boundary.
- File follow-up cards for anything the decision now requires.
