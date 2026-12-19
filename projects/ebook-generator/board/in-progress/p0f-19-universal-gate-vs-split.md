---
id: p0f-19-universal-gate-vs-split
title: Reconcile the universal gate's "review loop completed with a PASS" with split and accepted closures
phase: 0
agent: spec-writer
status: in-progress
modules: []
depends_on: []
repo: knowledge-repo
severity: High
source: review of p0h-02 round 2, 2026-12-19 (reviewer note; attributed to the review-loop change, not to p0h-02)
created: 2026-12-19
claimed_by: s-Prashants-MacBook-Pro-312bee73
claimed_at: 2026-12-19T22:24:47+0530
branch: card/p0f-19-universal-gate-vs-split
---

# p0f-19 — Reconcile the universal gate with split and accepted closures

## INDEX
1. [Goal](#goal) — the contradiction
2. [Reproduction](#reproduction)
3. [Acceptance criteria](#acceptance-criteria)
4. [Files to load](#files-to-load)
5. [Out of scope](#out-of-scope)
6. [Pre-flight](#pre-flight)
7. [Review](#review)
8. [Handoff log](#handoff-log)

## Goal

`definition-of-done.md`'s **universal gate** still requires "Review loop completed
with a **PASS**" before a card may reach `done/`, while `review-loop.md` now closes
a card to `done/` on a **split** or an **accepted limitation** — neither of which
has a PASS. `release.sh` already accepts all three markers, so the scripts and the
standard disagree.

This was introduced by the 2026-12-19 review-loop change ("a review never parks
work"), not by `p0h-02`. The round-2 reviewer of `p0h-02` spotted it and correctly
declined to file it against that card.

It is tagged **High** rather than Medium because the universal gate applies to
*every* card: as written, every card that closes by splitting — which is now the
designed outcome of a round-2 failure — violates the definition of done at the
moment the factory tells it to close.

## Reproduction

```sh
cd ~/projects/ebook/knowledge-repo
grep -n 'PASS' factory/standards/definition-of-done.md | head -3
grep -n 'outcome: SPLIT\|ACCEPTED LIMITATION' factory/scripts/release.sh
ls projects/ebook-generator/board/done/
```

Observed 2026-12-19: `p0-00-factory-build` and `p0h-02-scope-research-dod-gate`
are both in `done/`, both closed on a recorded split, and neither carries a
`VERDICT: PASS`. The universal gate says they should not be there.

## Acceptance criteria

- [ ] AC1 — The universal gate states the three legitimate closures (PASS, split,
      accepted limitation) or points at `review-loop.md` as the authority, and no
      longer requires a PASS unconditionally.
- [ ] AC2 — `release.sh`'s accepted markers and the standard's wording match
      exactly; verified by reading both, not by trusting this card.
- [ ] AC3 — Both cards already in `done/` are legitimate under the corrected gate,
      or are named as grandfathered with the reason.
- [ ] AC4 — **The class:** every other universal-gate item is checked against the
      split and accepted-limitation paths. "Medium/Low findings filed as new cards"
      and "cleanup done" in particular — do they hold for a card that closed by
      splitting? State the result item by item.
- [ ] AC5 — `claim-protocol.md`'s release table and `board/INDEX.md`'s rules agree
      with the corrected gate.

## Files to load

| Path | Why |
|---|---|
| `factory/standards/definition-of-done.md` | the universal gate |
| `factory/standards/review-loop.md` | the three closures |
| `factory/scripts/release.sh` | the markers it accepts |
| `factory/standards/claim-protocol.md` | the release table |

## Out of scope

- Changing the split mechanism itself.
- The per-artifact gates delivered by `p0h-02`.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-spec.md`'s checklist on <date>, <n> items fixed.

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-spec`
- Round 1: pending
- Round 2: pending

## Handoff log

- 2026-12-19 sess-p0h02: filed from the round-2 review of `p0h-02`, which
  attributed it to the review-loop change rather than to that card.
- 2026-12-19 s-Prashants-MacBook-Pro-312bee73: claimed.
