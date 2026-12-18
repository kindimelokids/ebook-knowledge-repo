# Standard: Review Loop (max 2 rounds)

## INDEX
1. [The loop](#the-loop) — the only sequence
2. [Reviewer constraints](#reviewer-constraints) — independence rules
3. [The verdict](#the-verdict) — required output shape
4. [What the author may fix](#what-the-author-may-fix)
5. [Escalation](#escalation) — what blocked actually means
6. [Follow-up cards](#follow-up-cards)

Source of truth: KICKOFF.md section 5. This file is the operational form of it.

## The loop

1. **Round 1.** An independent reviewer grades the output. Every finding is
   tagged Critical / High / Medium / Low per [severity-rubric.md](severity-rubric.md).
2. **Fix.** In the same session, the author fixes **only Critical and High**.
   The author records what was fixed in the card's handoff log.
3. **Round 2.** A **fresh** reviewer — not the round-1 reviewer — grades again.
   - No Critical or High → **PASS**. Card goes to `done/`.
   - Any Critical or High remains → card goes to `blocked/`, escalated to Amit.
     **There is no round 3.**
4. Medium and Low findings from either round become new cards in `todo/`.
   They are never fixed inside the loop.

## Reviewer constraints

A reviewer:

- sees **the output and the spec/card it was written against**, and nothing else;
- never sees the author's reasoning, drafts, chat, or intermediate notes;
- never edits any file — review agents have read-only tool sets;
- does not propose an implementation, only names the defect and its consequence;
- grades round 1 or round 2 of a given card, never both.

If a reviewer cannot evaluate the output because a required input is missing
(no spec, no acceptance criteria), the verdict is **BLOCKED**, not FAIL.

## The verdict

Exactly one of **PASS** / **FAIL** / **BLOCKED**, then the findings table:

```
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Critical | specs/SPEC.md:88 | Page-count guarantee has no tolerance band | Renderer cannot satisfy "exactly N pages"; every book fails validation |

Notes: <= 5 lines. Scope reviewed, and anything you could not check.
```

- **PASS** = zero Critical and zero High. Mediums and Lows may still be listed.
- **FAIL** = one or more Critical/High.
- **BLOCKED** = cannot grade; say exactly what is missing.

## What the author may fix

Only findings tagged Critical or High, and only what the finding names. An author
who disagrees with a finding does not silently ignore it: they reply in the card
with the reason, and the round-2 reviewer judges the output as it stands.

Using the fix step to refactor, rename, or extend scope invalidates the review —
round 2 is then grading something round 1 never saw.

## Escalation

`blocked/` is a real stop, not a parking lot. The card must state:

- the surviving Critical/High findings, verbatim;
- what the author tried;
- the specific decision Amit must make to unblock it.

The orchestrator does not reassign a blocked card to a new author to try again.
That would be round 3 wearing a disguise.

## Follow-up cards

One card per Medium/Low finding, or one card per coherent cluster. Each follow-up
card cites the review it came from (`Source: review of <card-id> round <n>`), so
the trail from finding to fix survives.
