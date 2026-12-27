---
id: p0h-02-scope-research-dod-gate.f1-stale-ac4-record
title: Correct the stale AC4 sweep record on p0h-02 so it matches the files
phase: 0
agent: spec-writer
status: done
modules: []
depends_on: []
repo: knowledge-repo
severity: High
parent: p0h-02-scope-research-dod-gate
depth: 1
source: review of p0h-02-scope-research-dod-gate round 2, 2026-12-19
created: 2026-12-19
claimed_by: s-Prashants-MacBook-Pro-312bee73
claimed_at: 2026-12-20T09:31:41+0530
branch: card/p0h-02-scope-research-dod-gate.f1-stale-ac4-record
---

# p0h-02-scope-research-dod-gate.f1-stale-ac4-record — fix surviving finding: stale-ac4-record

## INDEX
1. [The finding, verbatim](#the-finding-verbatim) — the contract
2. [Reproduction](#reproduction)
3. [Why it happened](#why-it-happened)
4. [Acceptance criteria](#acceptance-criteria)
5. [Files to load](#files-to-load)
6. [Out of scope](#out-of-scope)
7. [Pre-flight](#pre-flight)
8. [Review](#review)
9. [Handoff log](#handoff-log)

## The finding, verbatim

> **High** — `p0h-02-scope-research-dod-gate.md:167,170,173,196-198`
>
> AC4's required record — the gate-by-gate sweep and the handoff-log entry — still
> describes the pre-round-1 state and now contradicts both the file and the card's
> own round-1 table. §AC4 reports **"Design | clean"** (round-1 High 1 established
> it was unsatisfiable for a themed-document card, and `definition-of-done.md:82-97`
> now splits it in two); reports Architecture as **"split into ADR card /
> module-map-schema-cost card; the ADR gate applies the map requirement only when
> the card produces or updates it"** (the file has four Architecture gates and says
> the ADR card is *never* gated on the map, DoD:106 / `reviewer-architecture.md:60`);
> says "three of the four defects" when five gates were defective; the handoff log
> says "Research x3, Architecture x2, Code x2" when the file is Research x3,
> Design x2, Architecture x4, Code x2. AC4 is checked `[x]`.
>
> **Concrete failure:** The `p0f-18` author (card explicitly about gates, citing
> "the three governing rules") reads §AC4 as the record of what was swept and what
> the gates now say. They take "Design — clean" as evidence the Design gate was
> verified satisfiable for `design/book-themes/` cards — it was not, it was
> defective and only fixed after round 1 — and they restate a *conditional*
> ADR→module-map requirement from the Architecture row, reviving the exact
> standard-vs-`reviewer-architecture.md` disagreement round 1 raised as High 4. On
> the one card whose thesis is "verify by reading the file, not a record of the
> change", the record disagrees with the file.

## Reproduction

```sh
cd ~/projects/ebook/knowledge-repo
# what the record claims:
sed -n '/^## AC4/,/^## AC5/p' projects/ebook-generator/board/done/p0h-02-scope-research-dod-gate.md
# what the files actually say:
grep '^\*\*' factory/standards/definition-of-done.md
```

Observed 2026-12-19: the record says Design is "clean" and Architecture was split
two ways; the file shows `Design — an app screen card`, `Design — a themed document
card`, and four `Architecture — ...` gates. The record also says "three of the four
defects" and "Architecture x2".

## Why it happened

Round 1 was fixed by rewriting the gates and adding a new §"Round 1 findings and
fixes" table — but the **original** §AC4 sweep table, written before round 1, was
never corrected. The card ended up carrying two accounts of the same thing, the
older one checked `[x]` and wrong.

The general lesson, which AC2 is about: when a review forces a rework, every record
the card already carries about the old state is suspect — not just the section the
finding names.

## Acceptance criteria

- [x] AC1 — Given the reproduction above, when it is run, then the record and the
      files agree: §AC4 reports Design as **defective and fixed** (not clean), the
      Architecture row describes the **four-way** split and that an ADR card is
      *never* gated on the module map, the defect count matches, and the handoff
      log reads Research x3, Design x2, Architecture x4, Code x2.
- [x] AC2 — **The class, not the instance.** Every other record on `p0h-02`, on
      `p0-00-factory-build`, and in `factory-review.md` that describes a pre-rework
      state is checked against the files and corrected or dated. State what was checked.
- [x] AC3 — Any `[x]` acceptance criterion whose evidence section was later
      invalidated is re-verified or un-ticked. A ticked AC pointing at a wrong
      record is worse than an unticked one.
- [x] AC4 — A cheap check exists that would have caught this — for example, the
      gate headings in `definition-of-done.md` compared against any card that
      enumerates them — and it is run.

If the finding is disputed, AC1 becomes "determine whether the finding is real,
with evidence"; closing with "it was not, and here is why" is a valid outcome.

## Files to load

| Path | Why |
|---|---|
| `projects/ebook-generator/board/done/p0h-02-scope-research-dod-gate.md` | the stale §AC4 record and handoff log |
| `factory/standards/definition-of-done.md` | the gate headings the record must match |
| `factory/agents/reviewer-architecture.md` | the ADR/module-map condition the record misstates |
| `projects/ebook-generator/board/factory-review.md` | the other record of the same work (AC2) |
| `projects/ebook-generator/board/done/p0h-02-scope-research-dod-gate.md` | the parent's round-2 verdict |

## Out of scope

- **The gate fix itself.** Round 2 verified all four round-1 High fixes are present
  in the files and that the Phase 1 deadlock is genuinely broken. Do not re-open the
  gates — only the record of them is wrong.
- `p0f-18`, `p0f-16`, and the Medium/Low findings from round 2, each carded separately.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-spec.md`'s checklist on 2026-12-20, 0 items fixed.

## Review

**What changed, per criterion**

| AC | Change | Checked by |
|---|---|---|
| 1 | `p0h-02` §AC4: Design is defective and fixed, Architecture is four gates with an ADR card never gated on the map, and five rows are counted. The log reads Research ×3, Design ×2, Architecture ×4, Code ×2 | The reproduction, re-run: the gate headings in `definition-of-done.md` match the record |
| 2 | **`p0h-02`:** §AC5 "sit in `todo/`" dated. **`p0-00`:** the counts in AC2, AC3 and AC6 dated, the superseded closing plan marked as history, "still deadlocks" dated. **`factory-review.md`:** the closure added, the two "escalated" rows, the `p0h-01` "not started" row, the `p0f-19` row, the `blocked/` path, the "three further gates" count and the missing INDEX entries corrected | Read all three files from top to bottom against the files, the board columns and git history. Findings quoted from a review were left as they were |
| 3 | `p0h-02` AC4 was the one ticked criterion whose evidence had been invalidated. It was checked again and stays ticked, with a dated note. `p0-00` AC1 to AC7 and `p0h-02` AC1 to AC6 were each re-read | AC4: every gate heading compared with the table. AC1 to AC3, AC5: `definition-of-done.md`, `reviewer-research.md`, and the Phase 1 cards, six of which have since closed through these gates |
| 4 | New `factory/scripts/tests/gate-records.sh`, listed in `factory/INDEX.md` | Fails with 3 findings on the old `p0h-02` (from git), passes on all 52 board files now |

- Reviewer agent: `reviewer-spec`
- Round 1: 2026-12-20, independent `reviewer-spec` agent

```
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | done/p0-00-factory-build.md:87-91 | The author's triage text under H1 still describes the old session identity as current ("The default is `hostname-$$`"); H2 was dated, H1 was not | A session reading H1 believes it must export `FACTORY_SESSION` or its card will wedge |
| 2 | Medium | factory/INDEX.md:49; scripts/tests/gate-records.sh:4,44 | The INDEX row claims more than the script does: it compares only `Gate ×N` counts and "clean" rows, and reports a missing gate only when three or more are named | Someone renames a heading so the count is unchanged, runs the script and gets "ok" while cards still describe the old gate |
| 3 | Low | done/p0h-02-scope-research-dod-gate.md:38-42, 71-72, 161-166 | Undated present-tense text about the old gate in the Goal and the round 2 summary | A reader who opens only the Goal takes the deadlock as live |
| 4 | Low | factory-review.md:28, 102, 113-114, 173, 192 | Corrections made there are not dated and do not show what they replaced | A reader of that file alone cannot tell that the sweep count was corrected on 2026-12-20 |
| 5 | Low | this card's handoff log | Says "Next: independent review by `reviewer-research`"; the card names `reviewer-spec` | A session resuming from the log loads the wrong checklist |

Notes: all four criteria met. The reviewer has no shell, so it read the check and did not run it.
```

- Round 2: pending — fresh

All five findings are in `p0f-29-record-correction-leftovers`.

## Handoff log

- 2026-12-19 sess-p0h02: created by split.sh from p0h-02-scope-research-dod-gate round 2 (depth 1).
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: claimed.
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: closed all 4 criteria. Next: independent review by `reviewer-research`.
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: released to review/. all 4 criteria closed; ready for round 1
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: released to done/. round 1 PASS
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: correction: the reviewer named in the entry that closed the 4 criteria should read `reviewer-spec`, as in §Review. It did the review. (`p0f-29`)
