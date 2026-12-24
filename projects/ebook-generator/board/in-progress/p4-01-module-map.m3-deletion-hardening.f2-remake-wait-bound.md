---
id: p4-01-module-map.m3-deletion-hardening.f2-remake-wait-bound
title: Fix surviving finding — remake-wait-bound
phase: 4
agent: architect
status: in-progress
modules: [projects/ebook-generator/architecture/module-map.md, projects/ebook-generator/architecture/account-deletion.md, projects/ebook-generator/architecture/INDEX.md]
depends_on: []
repo: knowledge-repo
severity: High
parent: p4-01-module-map.m3-deletion-hardening
depth: 1
source: review of p4-01-module-map.m3-deletion-hardening round 2, 2026-12-24
created: 2026-12-24
claimed_by: s-Prashants-MacBook-Pro-fad310b9
claimed_at: 2026-12-24T15:36:27+0530
branch: 
---

# p4-01-module-map.m3-deletion-hardening.f2-remake-wait-bound — fix surviving finding: remake-wait-bound

## INDEX
1. [The finding, verbatim](#the-finding-verbatim) — the contract
2. [Reproduction](#reproduction)
3. [Acceptance criteria](#acceptance-criteria)
4. [Files to load](#files-to-load)
5. [Out of scope](#out-of-scope)
6. [Pre-flight](#pre-flight)
7. [Review](#review)
8. [Handoff log](#handoff-log)

## The finding, verbatim

Paste the reviewer's row and its concrete failure from `p4-01-module-map.m3-deletion-hardening`'s round-2 verdict,
**unedited**. Rewriting it is how a finding becomes a different, easier problem.

> | 2 | High | account-deletion.md:55-56, :65-69 | Round 1's High is closed for downloads, but erasure now waits for every remake, and remakes started during the wait have no overall bound. Line 56 says "a remake ... ends within 30 minutes (f08 AC23)". That holds for one remake only. f08 AC23 also says "A later request to download the same file starts AC22 again", and AC25 allows downloads, so every request adds another wait of up to 30 minutes. Counting remakes in step 3 is not marked as the author's choice. It goes beyond f01 AC24 ("When the last one ends [order, fix, rewrite, check], the deletion of AC23 happens at once") and AC23 ("deleted at once"). | A user confirms with a rewrite running. The rewrite ends at minute 5. During the wait the user downloads their versions to keep. Stored files are missing (for example after an ADR 0006 restore), so remakes start and fail up to 4 times each. Erasure happens at about minute 35, not minute 5. Downloads started one after another keep `library.running` true, and the account, books and credits stay with no limit. A confirmation with nothing but a remake running enters `waiting` instead of AC23's "at once". |

## Reproduction

```sh
Walk on paper against account-deletion.md step 3 and f01 AC23/AC24, f08 AC22/AC23:
1. Confirm with one rewrite running; it ends at minute 5.
2. During the wait, download versions whose stored files are missing, one after another.
3. Read when erasure happens, and whether a confirmation with only a remake running erases at once.
```

Observed 2026-12-24 at 1c58855: erasure waits for every remake (about minute 35, or unbounded with repeated downloads); a remake alone puts the closure in waiting.

## Acceptance criteria

- [ ] AC1 — Given the input in the reproduction, when it is run, then the defect
      is gone — shown by that same reproduction now showing erasure happening when the last order, fix, rewrite or check ends (AC24), with remakes neither extending it without bound nor blocking AC23's 'at once', and no remake write landing after erasure.
- [ ] AC2 — The **class** is addressed, not only this instance: state where else
      this shape occurs and what was found.
- [ ] AC3 — A regression check fails without the fix.

If the finding is disputed, AC1 becomes "determine whether the finding is real,
with evidence"; closing with "it was not, and here is why" is a valid outcome.

## Files to load

| Path | Why |
|---|---|
| `projects/ebook-generator/architecture/account-deletion.md` | the defect |
| `projects/ebook-generator/architecture/module-map.md` | refusals, edges |
| `factory/agents/architect.md` | role |
| `factory/agents/reviewer-architecture.md` | the module-map checklist |
| `projects/ebook-generator/specs/features/feature-01-accounts.md` | AC23-AC25, Q4, states table |
| `projects/ebook-generator/specs/features/feature-08-library.md` | AC22, AC23 |
| `projects/ebook-generator/board/done/p4-01-module-map.m3-deletion-hardening.md` | the parent's round-2 verdict |

## Out of scope

- The parent card's other scope — it passed and is closed.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-architecture.md`'s checklist (two kinds: name both) on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-architecture`
- Round 1: pending — **not** a reviewer who graded either round of `p4-01-module-map.m3-deletion-hardening`
- Round 2: pending — fresh

## Handoff log

- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: created by split.sh from p4-01-module-map.m3-deletion-hardening round 2 (depth 1).
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: claimed.
