---
id: p0f-63-test-first-branches-merge-with-implementer
title: "A test-first card's branch is not merged at its closure: the implementer card starts from it and merges both together"
phase: 0
agent: implementer
reviewer: reviewer-code
status: todo
modules: [factory/standards/definition-of-done.md, factory/agents/test-writer.md]
depends_on: []
repo: knowledge-repo
claimed_by:
claimed_at:
branch:
created: 2026-12-29
---

# p0f-63-test-first-branches-merge-with-implementer — A test-first card's branch is not merged at its closure

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Coordinator decision 2026-12-29, owner-delegated: recommended option (HANDOFF §Decisions made since KICKOFF). A test-first
card delivers a failing suite. If its branch is merged to master when the card closes, `npm test` on master is red until the
implementer card lands, and no other card can meet "Full test suite passes locally" (found in `p6-f02-01-order-form.m1-gathered`
round 1, finding 5, with the `tests/f02-quote` and `tests/f02-pay` branches: 97 failures). The rule: the test-first branch is
pushed and not merged; the implementer card that makes it pass starts its branch from the test branch and merges both together.

## Acceptance criteria

- [ ] AC1 — `definition-of-done.md`, universal gate "Ready to clean up": a test-first code card is closed with its branch pushed
  and **not merged**, like the chain card the line already excepts; the handoff log names the branch and the card that will
  merge it.
- [ ] AC2 — `definition-of-done.md`, gate "Code — an implementation card": when it depends on a test-first card, its branch
  starts at the tip of that card's branch (`git checkout -b card/<id> card/<test-card>`; several test cards: merge the others
  in first), and its closing merge brings the test commits with it. "Tests were written before the code" is then read from
  the history of that branch.
- [ ] AC3 — `definition-of-done.md`, gate "Code — a test-first card": the line about the exact command and expected failures
  also names the branch, and says it is not merged at closure.
- [ ] AC4 — `factory/agents/test-writer.md`: Method and Never say the same: push the branch, do not merge it, record the branch
  in the handoff log, and never edit `package.json` or a shared helper to make a failing suite pass.
- [ ] AC5 — A test the repository's own check (`factory/scripts/tests/`) would catch is added only if a script in the two
  declared files' reach needs it; a script change (`cleanup.sh` or `claim.sh` treating the unmerged test branch) is not in this
  card's modules: file it as a card and name it in the handoff log.
- [ ] AC6 — *(coordinator edit 2026-12-29, m1 round 2 finding 5)* One test-first branch made to pass by several implementer cards. Finding 5, word for word: "The decision assumes each test-first branch has one implementer card. f02-03's suite is made to pass by two cards: f02-06 (the quote) and f02-09 ("the orders-level hold tests", f02-09 card line 37). AC2 only covers several test cards feeding one implementer ("merge the others in first")." Concrete failure, word for word: "f02-06 starts from `card/p6-f02-03-quote-tests` and merges the whole branch, as the rule says. Master is then red on the hold tests until f02-09 lands, which is round 1's Medium 5 failure again." Rule to write into `definition-of-done.md` and `test-writer.md`: when one test-first branch is made to pass by several implementer cards, the branch merges with the **last** of them; the earlier ones branch from it and do **not** merge it (they close pushed and unmerged, like a chain card); the planner names the last card in the test card's handoff log. The f02-03 case: f02-06 and f02-09 both branch from `card/p6-f02-03-quote-tests`; f02-06 closes unmerged; f02-09 merges the branch with both.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `factory/standards/definition-of-done.md` §Universal gate, §Per-card-kind gates (the two code gates) | AC1-AC3 |
| `factory/agents/test-writer.md` | AC4 |
| `factory/standards/split-code-cards.md` §Closing a chain card | the existing unmerged-closure wording to match |

## Out of scope

- Scripts (`claim.sh`, `cleanup.sh`, `chain.sh`): AC5.
- Cards `p6-f02-03-quote-tests` and `p6-f02-04-pay-tests`: they carry the coordinator note already; their branches stay unmerged.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist (factory document card: also `reviewer-spec.md`) on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`, Opus at `high`
- Round 1: pending

## Handoff log

- 2026-12-29 coordinator (via the implementer of `p6-f02-01-order-form.m1-gathered`): seeded. Implementer Sonnet `high`; reviewer-code Opus `high`. Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: coordinator note (p6-f02-03 chain closed unmerged): the rule this card writes must also reconcile with split-code-cards rules 4-5 ("some closer always merges", "any session that finds a chain closed and unmerged merges it first"), with AGENTS.md's Taking work step ("first: merge a closed, unmerged split-code chain") and with `claim.sh`'s chain guard (`chain_claim_refusal` / `chain_unmerged` in `lib.sh`): today `claim.sh p6-f02-06-catalog-quote` and `p6-f02-09-price-shown-and-held`, whose `depends_on` names `p6-f02-03-quote-tests`, exit 3 HELD while the chain stays off master, and the advice printed is to merge it. Chain `p6-f02-03-quote-tests` (closed, `--may-merge` exit 0, `--merged` exit 2, tip `card/p6-f02-03-quote-tests.f1-suite-matches-map`) is the first case.
