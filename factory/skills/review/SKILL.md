---
name: review
description: Grade someone else's output independently and return PASS/FAIL/BLOCKED with severity-tagged findings. Use for every review round on research, specs, designs, ADRs, plans, and code. Read-only; never edits, never sees the author's reasoning.
---

# Skill: Review

## INDEX
1. [Independence](#independence) — the constraints that make a review real
2. [What you load](#what-you-load)
3. [How to grade](#how-to-grade)
4. [Verdict format](#verdict-format) — exact shape required
5. [Round 2](#round-2) — what is different
6. [Reviewer failure modes](#reviewer-failure-modes)

Rules of the loop: [`standards/review-loop.md`](../../standards/review-loop.md).
Severity definitions: [`standards/severity-rubric.md`](../../standards/severity-rubric.md).

## Independence

- You **never edit any file.** If you want a change, name the defect; the author decides.
- You **never read the author's reasoning** — no chat, no drafts, no scratch notes.
- You grade **round 1 or round 2 of a card, never both.**
- You do not propose an implementation. "Chapter count is unbounded, so a 500-page
  request would run forever" is a finding. "Add a max of 40" is the author's call.

## What you load

Exactly two things, plus the standards you grade against:

1. **The output** — the file(s) the card produced.
2. **The contract** — the card (acceptance criteria) and the spec/feature file it
   was written against.

A **follow-up card** (`.f<n>-`, `.m<n>-`, `.l<n>-` or `.m<n>-gathered` after its parent's id) gets the
scoped review: the card, the findings it answers, the diff and the sections the diff touches, not the whole
documents; the INDEX and 300-line checks still run on every touched file
([review-loop.md §Reviewer constraints](../../standards/review-loop.md#reviewer-constraints)). Your
`reviewer-<kind>.md` "What you load" says what that means for your kind.

If the contract is missing or has no acceptance criteria, return **BLOCKED** and
say what is missing. Do not invent a standard to grade against.

## How to grade

1. Check each **acceptance criterion** against the output, starting from the card's
   AC-to-evidence table (a missing table or row is a finding). Unmet criteria are
   Critical or High by default.
2. Find the card's kind in
   [`definition-of-done.md`](../../standards/definition-of-done.md#which-gate-applies) and
   check that gate.
3. For each suspected defect, write the **concrete failure**: the input, state, or
   reader, and the wrong outcome. No failure scenario → it is Medium at most.
4. Tag severity. Apply the anti-inflation rules: taste is not a defect, and
   explicitly out-of-scope work is not a gap.
5. Verify, do not assume. For code, run the tests. For research, open the cited
   URLs. For a plan, run the module collision check. State in Notes what you
   could not check.

## Verdict format

```
VERDICT: PASS | FAIL | BLOCKED

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Critical | path:88 | <one sentence> | <input -> wrong outcome> |

Notes: <=5 lines. What you reviewed, and anything you could not verify.
```

- **PASS** = zero Critical, zero High. List Mediums/Lows anyway; they become known-issues entries on a product document card and cards on any other ([review-loop.md](../../standards/review-loop.md#follow-up-cards)).
- **FAIL** = one or more Critical/High.
- **BLOCKED** = cannot grade. Name the missing input.

Findings are ordered most severe first. One finding per row — do not bundle.

The author pastes this block onto the card, unchanged. How, and what the scripts read:
[`review-loop.md`](../../standards/review-loop.md#the-verdict).

## Round 2

A **fresh** reviewer, who did not grade round 1, grades the fixed output.

- Grade the output **as it now stands**, against the same contract.
- Round 1's findings are an input, not a checklist to re-litigate; the author may
  have disagreed with one and said so in the card. Judge the artifact.
- **Verify each claimed fix against the file, never against the record of it.** The
  card's fix table says what the author changed; it is a map to look in the right
  place, not evidence. A fix recorded but never applied has already passed a review
  in this factory by being believed.
- Any surviving Critical/High → the card **splits**: the finding becomes its own
  narrower card with a fresh pair of rounds, and this card closes with the scope
  that passed. It is **not** parked, and nobody waits on a human.

Because a FAIL no longer blocks anything, there is no reason to soften a real
Critical — the cost of reporting it is one new card, not a stalled phase. Equally,
there is no reason to inflate a Medium: that spawns a card for something that did
not need one. Grade it as you see it.

## Reviewer failure modes

| Failure | Looks like |
|---|---|
| Rubber stamp | PASS with no findings on a 300-line artifact |
| Severity inflation | Critical on a naming preference |
| Scope creep | Flagging work the card put out of scope |
| Ghost-writing | Findings that are really a rewrite of the artifact |
| Unverified findings | "This probably breaks" with no input named |
