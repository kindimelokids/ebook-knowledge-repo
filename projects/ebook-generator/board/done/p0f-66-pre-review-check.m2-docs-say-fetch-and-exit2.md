---
id: p0f-66-pre-review-check.m2-docs-say-fetch-and-exit2
title: "pre-review.sh docs: INDEX.md and reviewer-code.md say it fetches on a chain card and exits 2 when the tip cannot be named"
phase: 0
agent: spec-writer
reviewer: reviewer-spec
status: done
modules: [factory/INDEX.md, factory/agents/reviewer-code.md]
depends_on: [p0f-66-pre-review-check.m1-gathered, p0f-67-faster-card-cycle.m1-index-and-claim-rows]
milestone: side
repo: knowledge-repo
severity: Low
source: review of p0f-66-pre-review-check.m1-gathered round 1, 2026-12-31 (finding 1)
claimed_by: s-Prashants-MacBook-Pro-b97dc851
claimed_at: 2026-12-31T02:17:11+0530
branch: 
created: 2026-12-31
review_round: 1
review_lines: 1
---

# p0f-66-pre-review-check.m2-docs-say-fetch-and-exit2 — pre-review.sh docs: fetch and exit 2

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Filed from `p0f-66-pre-review-check.m1-gathered` round 1 (PASS), finding 1, word for word in AC1. That card made
`pre-review.sh` read a split-code chain card's diff from `chain.sh --tip`, which fetches, and exit 2 when the tip
cannot be named; the script's header says so, but two documents still describe it as before. `factory/INDEX.md` is
also in `p0f-67-faster-card-cycle.m1-index-and-claim-rows`, so this card waits for it.

## Acceptance criteria

- [ ] AC1 — Round 1 finding 1 (Low) of `p0f-66-pre-review-check.m1-gathered`, word for word, below. Done when
  `factory/INDEX.md`'s `pre-review.sh` row and `factory/agents/reviewer-code.md`'s line about it agree with the
  script's header: it fetches origin only on a split-code chain card (`chain.sh --tip`), it writes nothing but the
  card with `--write`, and exit 2 also means a chain whose tip `chain.sh --tip` cannot name (a board fault such as
  a dangling `parent:`, not only bad usage).

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Low | factory/INDEX.md:85; factory/agents/reviewer-code.md:38 | These two docs describe `pre-review.sh` as before the change. INDEX says "2 bad use. Read-only" and reviewer-code.md says "it writes nothing". On a chain card the script now runs `chain.sh --tip`, which does `fetch --prune` into the worktree's repo, and it exits 2 when the tip cannot be named. The script's own header (lines 12-16, 54-56) is correct. | A dangling `parent:` in the card's chain gives exit 2. Someone who reads INDEX's "2 bad use" looks for a typo in the command instead of the board fault. |

## Files to load

| Path | Why |
|---|---|
| `factory/agents/spec-writer.md` | role |
| `factory/scripts/pre-review.sh` lines 1-60 (the header) | what is true |
| `factory/INDEX.md` (the `pre-review.sh` row) | AC1 |
| `factory/agents/reviewer-code.md` (the `pre-review.sh` line) | AC1 |

## Out of scope

- `pre-review.sh` itself and its tests.
- Any other row of `factory/INDEX.md` or line of `reviewer-code.md`.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-spec.md`'s checklist on 2026-12-31, 0 items fixed.
- AC1 met: `factory/INDEX.md` row now says a chain card reads from `chain.sh --tip` (fetches origin, the only fetch), exit 2 also means a tip that cannot be named (board fault, full chain.sh message shown), writes nothing without `--write`; `factory/agents/reviewer-code.md` line says the same. Checked against `pre-review.sh` lines 12-16, 54-56, 93-97.
- Evidence: INDEX.md 117 lines, reviewer-code.md 192 lines; `/bin/bash factory/scripts/tests/any-tool.sh` exit 0; `/bin/bash factory/scripts/tests/pre-review.sh` 0 failure(s).

## Review

- Round 1:

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Low | factory/INDEX.md:85 | The row says "bad use" for exit 2. The script's header (line 13) also covers a missing card, a non-worktree and a missing main branch. The row's added clause covers the chain-tip case, and the script's own header lists the rest. | None that blocks. A reader who gets exit 2 for a missing main branch finds the cause in the error message, not in the row. |

Notes:
- **Three claims.** All three agree with `pre-review.sh`. The fetch claim holds: `chain.sh --tip` runs `chain_fetch_or_die`, and the header (lines 54-56) says it fetches only on a chain card. Exit 2 holds: lines 93-98 send every `chain.sh` exit other than 0 or 3 to `bad`, which exits 2. "Full message" holds: line 97 prints the whole stderr and drops only the leading `FAIL `. Nothing is written without `--write` (lines 356-370).
- **Wording.** "Fetches origin (the only fetch)" and "which fetches origin" are slightly broader than the code. A chain card reads only the tip's branch, and a non-chain card (`chain.sh` exit 3) is told not to fetch.
- **Line counts.** `factory/INDEX.md` is 118 lines and `reviewer-code.md` is 193, both under 300. I counted them from the files directly. I did not run the card's two test scripts.
- **INDEX check.** I did not verify the INDEX of `factory/INDEX.md` or `reviewer-code.md` entry by entry. I only confirmed the edits didn't touch it, and `reviewer-code.md`'s INDEX entries still match its headings.
````

- Closure: Passed (round 1, `VERDICT: PASS`, one Low), 2026-12-31. The Low and the wording note folded on this card (coordinator exception to rule 6, 2026-12-31): exit 2 names its causes (bad use, missing card or worktree or main, a chain tip it cannot name) and "fetches origin" became "fetches the chain tip's branch", in INDEX.md and reviewer-code.md. `any-tool.sh` ok under /bin/bash 3.2. Document card, no merge.

## Handoff log

- 2026-12-31 s-Prashants-MacBook-Pro-b97dc851: filed from `p0f-66-pre-review-check.m1-gathered` round 1, finding 1, on the coordinator's instruction. Not claimed.
- 2026-12-31 s-Prashants-MacBook-Pro-b97dc851: claimed.
- 2026-12-31 s-Prashants-MacBook-Pro-b97dc851: released to review/ (round 1). 
- 2026-12-31 s-Prashants-MacBook-Pro-b97dc851: released to done/. round 1 PASS; Low folded
