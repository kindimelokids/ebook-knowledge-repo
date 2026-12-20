---
id: p0f-18-no-gate-for-process-docs
title: Add a definition-of-done gate for factory and process documents
phase: 0
agent: spec-writer
status: done
modules: []
depends_on: []
repo: knowledge-repo
severity: Medium
source: review of p0h-02 round 1, 2026-12-19 (finding 9)
created: 2026-12-19
claimed_by: s-Prashants-MacBook-Pro-312bee73
claimed_at: 2026-12-20T09:48:12+0530
branch: 
review_round: 1
---

# p0f-18 — Add a definition-of-done gate for factory and process documents

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

`definition-of-done.md` requires that "the universal gate **and** its artifact gate
are both fully satisfied" before a card reaches `done/`, but the gate list covers
only research, spec, design, architecture, plan and code. Nothing covers a card
whose artifact is a **factory standard, agent file, skill, template, or script** —
which is what every `p0f-*`, `p0h-*` and `p0-00` card actually produced.

The gap was pre-existing, but the new framing ("apply the gate for the kind of
card") makes it load-bearing: a reviewer looking for the applicable gate now finds
none, and the done-clause is unevaluable for that whole class of card.

## Acceptance criteria

- [x] AC1 — A gate exists for a factory/process-document card, and a reviewer
      grading `p0h-02` or any `p0f-*` card can name which gate applies.
- [x] AC2 — It covers at minimum: the rule is enforced rather than only described;
      every file that cites it agrees with it; the change is verified by reading
      the file rather than a record of the change.
- [x] AC3 — A gate exists, or is explicitly pointed at, for a **script** card —
      scripts are tested differently from prose and `syntax OK` is not a gate.
- [x] AC4 — The three governing rules still hold: no circular gate, a gate applies
      only to what the card produced, and a card producing several kinds satisfies
      several gates.
- [x] AC5 — No card kind in use anywhere on the board is left with no applicable gate;
      enumerate the board and show the mapping.

## Files to load

| Path | Why |
|---|---|
| `factory/standards/definition-of-done.md` | the gate list and the three rules |
| `factory/standards/index-first.md` | what a document gate should require |
| `projects/ebook-generator/board/todo/` | the card kinds actually in use |

## Out of scope

- Re-reviewing cards already closed under the universal gate alone.
- The gate splits delivered by `p0h-02`.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-spec.md`'s checklist on 2026-12-20, 0 items fixed.

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

**What changed, per criterion**

| AC | Change | Checked by |
|---|---|---|
| 1 | `definition-of-done.md` has "Factory — a document card", and a table from card kind to gate | `p0h-02` and the `p0f-*` cards find their row |
| 2 | All three are items of that gate | Read |
| 3 | "Factory — a script card"; "`bash -n` is not a test" | Read |
| 4 | The three rules are unchanged, with one named exception to rule 3 (`p0f-20`) | Each new gate checked against the three rules |
| 5 | See the table below | Every card on the board, by kind |

**AC5: every kind on the board**

| Cards | Kind | Gate |
|---|---|---|
| `p1-01` to `p1-06`, `p1-09` to `p1-17` | Research claims, and corrections to them | Research — a domain card |
| `p1-07` | Verification log | Research — the verification card |
| `p1-08` | Index | Research — an index or synthesis card |
| `p0f-02`, `04`, `09`, `14`, `15`, `17`, `25`, `27` | Script | Factory — a script card |
| `p0h-02`; `p0f-03`, `07`, `10`, `12`, `18` to `22`, `24`, `26` | Standard, agent, guide, card or record | Factory — a document card |
| `p0-00`, `p0h-01`, `p0f-01`, `05`, `06`, `11`, `13`, `16`, `23`, `28` to `30`, the `p0h-02` fix card | Both of the above | Both, each for its part (rule 3) |
| `p0f-34`, `p0f-37` | Document | Factory — a document card |
| `p0f-31`, `32`, `33` and its two fix cards, `35`, `36`, `38`, `39` | Both: a script, and the standard, template or skill that describes it | Both |
| `p0f-08` | One link in the app repo | Code — an implementation card; the items about tests and modules are `n/a` (rule 2) |

(Corrected 2026-12-20, under `p0f-34`: the table first listed `p0f-13`, `p0f-29` and the `p0h-02`
fix card as documents only. Each also delivered a script. `p0f-31` to `p0f-39` did not exist yet.
Corrected again under `p0f-37`: `p0f-31` to `33` were listed as scripts only; and under
`p0f-40`: so were `p0f-01`, `06`, `23` and `30`; and under `p0f-41`: so was `p0h-01`.)

- Reviewer agent: `reviewer-spec`
- Round 1: 2026-12-20, independent `reviewer-spec` agent

```
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|---|---|---|---|
| 1 | Medium | this card, AC5 table | `p0f-13`, `p0f-29` and the p0h-02 fix card are listed as document only; all three also delivered a factory script | `p0f-29` closes without the script gate's check that fails without the fix |
| 2 | Medium | definition-of-done.md:115 | The gate asks that the card names the search used; `p0f-12`, `18`, `21`, `28`, `29` name none | These five do not meet their gate yet, and README.md:36-38 was missed |
| 3 | Medium | definition-of-done.md:69-82 | The table names a gate but not the reviewer whose checklist matches it | `p0f-03`, `13`, `05`, `16`, `20`, `24` name a reviewer without the matching factory checklist |
| 4 | Low | agents/reviewer-spec.md:35-42, 61-62 | "What you load" lists only spec files and ends "Nothing else" | A reviewer who obeys it cannot do the factory checklist |
| 5 | Low | definition-of-done.md:71 | The document row omits indexes and the router | An author changing factory/INDEX.md lands on the research index gate |

Notes: both gates exist, none is circular, the three rules hold.
```

- Round 2: pending

Search for text that cites this change (asked for by finding 2 of `p0f-18`), run 2026-12-20: `grep -rnE "definition-of-done|Which gate applies|Per-card-kind"` over `CLAUDE.md`, `README.md`, `factory/` and the project and board documents.

Medium and Low findings are carried by `p0f-34-gates-and-reviewers-leftovers`.

## Handoff log

- 2026-12-19 sess-p0h02: filed from round 1 of `p0h-02`. Medium findings are never
  fixed inside the review loop (standards/review-loop.md).
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: claimed.
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: closed all 5 criteria. `reviewer-spec.md` and `reviewer-code.md` have the matching checklists. Next: independent review by `reviewer-spec`.
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: released to review/ (round 1). all criteria closed
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: released to done/. round 1 PASS
