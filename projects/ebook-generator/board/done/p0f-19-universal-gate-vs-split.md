---
id: p0f-19-universal-gate-vs-split
title: Reconcile the universal gate's "review loop completed with a PASS" with split and accepted closures
phase: 0
agent: spec-writer
status: done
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
6. [Evidence](#evidence) — AC2, AC3 and the AC4 item-by-item result
7. [Pre-flight](#pre-flight)
8. [Review](#review)
9. [Handoff log](#handoff-log)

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

- [x] AC1 — The universal gate states the three legitimate closures (PASS, split,
      accepted limitation) or points at `review-loop.md` as the authority, and no
      longer requires a PASS unconditionally.
- [x] AC2 — `release.sh`'s accepted markers and the standard's wording match
      exactly; verified by reading both, not by trusting this card.
- [x] AC3 — Both cards already in `done/` are legitimate under the corrected gate,
      or are named as grandfathered with the reason.
- [x] AC4 — **The class:** every other universal-gate item is checked against the
      split and accepted-limitation paths. "Medium/Low findings filed as new cards"
      and "cleanup done" in particular — do they hold for a card that closed by
      splitting? State the result item by item.
- [x] AC5 — `claim-protocol.md`'s release table and `board/INDEX.md`'s rules agree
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

## Evidence

**AC2 — markers.** `release.sh` greps for `VERDICT: PASS`, `round 2 outcome: SPLIT`
and `round 2 outcome: ACCEPTED LIMITATION`. `split.sh` writes the last two. The
table in `definition-of-done.md#the-three-closures` uses the same three strings.

**AC3 — the two split-closed cards.** Both carry the split marker and name their fix
cards, and neither needs a PASS. Two details are grandfathered, because both cards
closed before this gate existed:

- `p0-00-factory-build`: its fix cards were made by hand (it records that; it does not say who
  wrote its marker, which this line first claimed; corrected 2026-12-20, `p0f-28`), because
  `split.sh` did not exist yet. The card says so.
- `p0h-02-scope-research-dod-gate`: its AC4 is ticked although the surviving finding
  is about AC4's record. Correcting that belongs to
  `p0h-02-scope-research-dod-gate.f1-stale-ac4-record` (its AC3).

**AC4 — every universal-gate item, on the split and accepted paths.**

| Item | Holds? |
|---|---|
| Acceptance criteria satisfied | Not as written: the surviving finding may break one. Now left unticked, naming the card that carries it |
| Committed and pushed | Yes, unchanged |
| Review loop ended | Not as written: this was the contradiction. Fixed |
| Medium/Low filed as new cards | Yes, and still the author's job: `split.sh` files only the surviving Critical/High |
| Cleanup done | Yes for cards with no branch, which is every card so far. For a code card, "branch merged" means merging a known Critical/High: undecided, filed as `p0f-26`. When cleanup runs relative to `done/` is already `p0f-03` |
| Handoff log | Yes: `split.sh` and `release.sh` both append to it |
| Documents open with an INDEX | Yes, unchanged; the generated cards have one |

The same contradiction was also in this standard's opening paragraph (incomplete
cards could go to `blocked/`), `standards/INDEX.md` rule 4 ("then it escalates"),
`factory/INDEX.md`, `review-loop.md#the-verdict` and two `release.sh` comments. All
now agree.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-spec.md`'s checklist on 2026-12-19, 0 items fixed.
      Feature, NFR, glossary and research-claim items are n/a: this is a process standard.

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-spec`
- Round 1: **PASS**, 2026-12-19, independent `reviewer-spec` agent
- Round 2: not needed

```
VERDICT: PASS

| # | Severity | File:line | Finding | Filed as |
|---|----------|-----------|---------|----------|
| 1 | Medium | definition-of-done.md:33-34 vs review-loop.md:131-157, split.sh:123-124,241 | Gate wants fix cards filled in before done/; the documented split path does it after | p0f-28 |
| 2 | Medium | review-loop.md:134-135,153,157 | Says split.sh closes the card and updates HANDOFF.md; it does neither | p0f-28 |
| 3 | Medium | claim-protocol.md:76 vs :74 | Split row names only its closure, not the whole definition of done | p0f-28 |
| 4 | Medium | definition-of-done.md:10 | "Stays in the column it is in" is false for abandoned or failed cards | p0f-28 |
| 5 | Low | p0f-26:41-42 | AC2 omits the cleanup skill, which also requires a merge | p0f-26 (AC2 extended) |
| 6 | Low | this card:101-102 | Evidence credits p0-00 with saying its marker was hand-written; it says so only of the fix cards | p0f-28 |
```

AC1-AC5 were checked against the files and met. The reviewer has no shell, so it did
not confirm that the `release.sh` change is comment-only; the diff in 21edc96 shows it.

## Handoff log

- 2026-12-19 sess-p0h02: filed from the round-2 review of `p0h-02`, which
  attributed it to the review-loop change rather than to that card.
- 2026-12-19 s-Prashants-MacBook-Pro-312bee73: claimed.
- 2026-12-19 s-Prashants-MacBook-Pro-312bee73: gate now names three closures, and
  says what happens to an item a surviving finding breaks. Filed `p0f-26` and
  `p0f-27`. Next: independent review by `reviewer-spec`.
- 2026-12-19 s-Prashants-MacBook-Pro-312bee73: released to review/. gate and related documents reconciled; ready for round 1
- 2026-12-19 s-Prashants-MacBook-Pro-312bee73: released to done/. round 1 PASS; follow-ups p0f-26, p0f-27, p0f-28
