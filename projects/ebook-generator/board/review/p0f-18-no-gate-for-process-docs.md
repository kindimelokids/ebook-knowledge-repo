---
id: p0f-18-no-gate-for-process-docs
title: Add a definition-of-done gate for factory and process documents
phase: 0
agent: spec-writer
status: review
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
| `p0h-01`; `p0f-01`, `02`, `04`, `06`, `09`, `14`, `15`, `17`, `23`, `25`, `27`, `30` | Script | Factory — a script card |
| `p0h-02` and its fix card; `p0f-03`, `07`, `10`, `12`, `13`, `18` to `22`, `24`, `26`, `29` | Standard, agent, guide, card or record | Factory — a document card |
| `p0-00`, `p0f-05`, `11`, `16`, `28` | Both of the above | Both, each for its part (rule 3) |
| `p0f-08` | One link in the app repo | Code — an implementation card; the items about tests and modules are `n/a` (rule 2) |

- Reviewer agent: `reviewer-spec`
- Round 1: pending
- Round 2: pending

## Handoff log

- 2026-12-19 sess-p0h02: filed from round 1 of `p0h-02`. Medium findings are never
  fixed inside the review loop (standards/review-loop.md).
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: claimed.
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: closed all 5 criteria. `reviewer-spec.md` and `reviewer-code.md` have the matching checklists. Next: independent review by `reviewer-spec`.
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: released to review/ (round 1). all criteria closed
