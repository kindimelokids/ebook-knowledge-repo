---
id: p4-01-module-map.m3-deletion-hardening.f1-read-only-edits
title: Fix surviving finding — read-only-edits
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
claimed_at: 2026-12-24T15:28:44+0530
branch: 
---

# p4-01-module-map.m3-deletion-hardening.f1-read-only-edits — fix surviving finding: read-only-edits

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

> | 1 | High | account-deletion.md:56-57 (and module-map.md:53, :87) | The fix's sweep now lets text edits and image swaps through while a deletion waits, and calls the spec silent on them. It is not silent. The owner's Q4 says "Between confirming and the deletion, the account is read-only: sign in, watch running work, download, cancel the deletion" (ANSWERS-F01-F06.md:37; feature-01:205 "Read-only ... nothing new"; the states table at feature-01:160 says "read-only"; AC24's assumption at :132 says the same). At round 1, `edits` refused all new work. This contradiction is new in round 2. | A user with a waiting deletion saves a text edit: `edits.saveEdit` then `library.addVersion` creates a new version V3. Or they pay for an image swap: credits are spent and the image AI runs at the owner's cost. The spec says the account cannot be written to. Phase 5 builds `edits` with no refusal, as the map says, so a test of f01 Q4/AC25 ("nothing new") fails. A swap is also not one of the things `edits.running` counts (account-deletion.md:65-67), so step 3 does not wait for it. |

## Reproduction

```sh
grep -n 'silent' projects/ebook-generator/architecture/account-deletion.md   # must not call text edits or image swaps spec-silent
grep -n 'read-only' projects/ebook-generator/architecture/account-deletion.md  # must cite Q4's read-only rule
```

Observed 2026-12-24 at 1c58855: account-deletion.md:56-57 allows text edits and image swaps while a deletion waits and calls the spec silent.

## Acceptance criteria

- [ ] AC1 — Given the input in the reproduction, when it is run, then the defect
      is gone — shown by that same reproduction now showing every new write (text edit, image swap, and anything else not on Q4's allowed list) refused while a deletion waits, citing Q4, feature-01:160, :205.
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
| `projects/ebook-generator/specs/ANSWERS-F01-F06.md` | Q4 (line 37) |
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
