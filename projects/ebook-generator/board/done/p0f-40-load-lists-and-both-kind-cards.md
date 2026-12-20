---
id: p0f-40-load-lists-and-both-kind-cards
title: Load lists that miss a file, and cards of two kinds
phase: 0
agent: implementer
status: done
modules: []
depends_on: []
repo: knowledge-repo
severity: Medium
source: review of p0f-37 round 1, 2026-12-20 (findings 1 to 7, 10, 11)
claimed_by: s-Prashants-MacBook-Pro-312bee73
claimed_at: 2026-12-20T14:53:53+0530
branch: 
created: 2026-12-20
review_round: 2
---

# p0f-40 — Load lists that miss a file, and cards of two kinds

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

What the review of `p0f-37` left over. The second criterion should be met before `p1-07` goes to review.

## Acceptance criteria

- [x] AC1 — A card with any part that can be run, not only a factory script, names a reviewer with a shell, and the pre-flight line names every checklist that was walked.
- [x] AC2 — Every item in the checklists of `reviewer-research`, `reviewer-spec`, `reviewer-code` (document part) and `reviewer-architecture` can be checked with the files in its load list.
- [x] AC3 — `board/INDEX.md` says what a card needs to leave `review/`, and the cleanup skill asks for the names of what was removed.
- [x] AC4 — The kind table on `p0f-18` is right for `p0f-01`, `06`, `23` and `30`.

## Files to load

| Path | Why |
|---|---|
| `factory/standards/definition-of-done.md` | §Which gate applies |
| `factory/agents/reviewer-*.md` | load lists against checklists |
| `projects/ebook-generator/board/INDEX.md` | the moves |
| `factory/skills/cleanup/SKILL.md` | §Report |
| `projects/ebook-generator/board/done/p0f-18-*.md` | the kind table |

## Out of scope

- Cards that are closed: their pre-flight lines stay as they are.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-spec.md`'s checklist on 2026-12-20, 0 items fixed.

## Review

**What changed, per criterion**

| AC | Change | Checked by |
|---|---|---|
| 1 | The rule covers everything that can be run. The pre-flight line names every checklist walked and the reviewer reports one that is missing; `task-card.md` asks for both | Read `definition-of-done.md` with the six agent files: each allows the second list for a card of two kinds |
| 2 | `reviewer-research`: the domain files and cards, the board titles, KICKOFF §9. `reviewer-spec`: KICKOFF §3, the gate, `index-first.md`. `reviewer-code`: every file that cites the document. `reviewer-architecture`: the other ADRs and the fixture | Walked each checklist item by item against its list |
| 3 | Both say so; the board index also names BLOCKED | Compared with `review-loop.md#the-loop` and `release.sh`; the gate in `definition-of-done.md` |
| 4 | Four cards moved to "Both", dated | The change tables of those four cards, and of the other eight script cards: `p0f-15` points to a line in `claim-protocol.md`, the rest name no document |

- Reviewer agent: `reviewer-spec`
- Round 1: 2026-12-20, independent `reviewer-spec` agent

```
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|---|---|---|---|
| 1 | High | reviewer-spec.md:56 against 35-45 | The checklist asks for no contradiction with an accepted ADR, but no ADR is in the load list. The row was missing before; the ticked criterion is this card's | A feature split after Phase 4 contradicts an ADR and passes |
| 2 | High | reviewer-research.md:40 against 87 | The list gives only titles in `board/todo/`; severity and the domain card are in the frontmatter, and a filed card may have left `todo/` | `p1-07` files a CONTRADICTED cost claim as Medium, or against the wrong card; the reviewer passes AC5 |
| 3 | Medium | reviewer-research.md:86; research-verifier.md:56 | "Graded in isolation" has no evidence in any listed file: the log names a verifier and a date only (older) | A verifier is given a whole file; the log looks the same |
| 4 | Medium | reviewer-research.md:37,41 | `board/HANDOFF.md`, an output of `p1-08`, is not in the index row (older) | AC5 of `p1-08` cannot be judged |
| 5 | Medium | review-loop.md:68-71; fix-card.md:88; split.sh:146,259 | Still describe a pre-flight against one checklist | A fix card of two kinds reaches review half checked |
| 6 | Medium | split.sh:46,150,263 | Copies the parent's reviewer, though a fix card has the kind of what it changes (older) | A document fix stamped `reviewer-code` |
| 7 | Medium | pre-flight of `p0f-36`, `38`, `39` and the two `p0f-33` fix cards | Name only the code checklist, and are still open | A finding under the new rule on each |
| 8 | Medium | p0f-40 card:61-68 | Does not name the search for files that cite the changed text | It would have shown finding 5 |
| 9 | Low | definition-of-done.md:85-87 | No tie-break for two parts that can be run, or equal parts | A schema with a script fits two reviewers |
| 10 | Low | reviewer-research.md:40,84 | Does not say that `p1-09` to `p1-17` count as authors (older) | Authorship compared with six cards only |
| 11 | Low | done/p0f-18:96 | `p0h-01` also changed documents (older) | The kind table is wrong for it |
| 12 | Low | board/HANDOFF.md:41,43 | Snapshot is behind: `p0f-37` and `p0f-40` | Looks for a card in the wrong column |

Notes: AC1, AC3 and AC4 hold. AC2 does not (1, 2, and 3 in part). Read without a shell.
```

**Fixes after round 1**

| Finding | Reproduced? | Change | Verified by |
|---|---|---|---|
| 1 | Yes: "ADR" stood in the checklist and nowhere in the list | Every accepted ADR is in the list, beside the KICKOFF decisions | Walked the list again, item by item |
| 2 | Yes: a title shows neither severity nor domain card | The reviewer loads every card that was filed, in any column, and every card that wrote or corrected the claims (with it finding 10) | AC5 of `p1-07`: severity and source are in the frontmatter of a filed card |
| 3, because AC2 says "every item" | Yes: no file named in the list shows what a verifier was given | The log has to quote the prompt and list what each verifier got: in the gate, the research skill and the checklist | AC3 of `p1-07` can be judged from the log. Searched `factory/` and the board for `verification-log`: the other mentions do not describe its contents |

Findings 4 to 9, 11: carried by `p0f-41-pre-flight-and-kinds-in-split`. Finding 12: the final HANDOFF.

- Round 2: 2026-12-20, independent `reviewer-spec` agent

```
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|---|---|---|---|
| 1 | Medium | research-verifier.md:4, 25-27; research-with-verification/SKILL.md:81-83 | The log records what a verifier was given; the gate and `p1-07` ask what it saw. Verifiers have Read, Grep and Glob, and nothing forbids them to open the research files (older) | A verifier opens a research file for context; the log says "nothing" extra and the item passes |
| 2 | Medium | research-verifier.md:52-60; p1-07:54 | The head of the log is described in §Output files, but `p1-07` loads §Pass-2. The verifier is told to append to the log and has no tool to write (older) | The prompt has to be recovered after some 51 verifiers have run |
| 3 | Low | reviewer-research.md:84-85 | The item still names only the domain card, not every card that corrected the claims | `p1-09` to `p1-17` are not compared |
| 4 | Low | reviewer-code.md:42 | "the document-card row" is now two rows | The second one is skipped |
| 5 | Medium | definition-of-done.md:153; p1-07:37; index-first.md:49 | 308 claims, one row each in one file, pass the 300-line limit (mostly older) | `p1-07` breaks the limit, or splits the log and the load lists miss a part |
| 6 | Low | bug-card.md:74 | Pre-flight names only `reviewer-code` (older) | A bug fix that changes a guide is half checked |

Notes: round 1 findings 1, 2, 3 and 10 are fixed; all four criteria hold. Read without a shell.
```

Leftovers of round 2: carried by `p0f-42-verifier-isolation-and-log-size`.

## Handoff log

- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: filed from the reviews of `p0f-31` to `p0f-35`.
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: claimed.
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: closed all 4 criteria. Next: independent review by `reviewer-spec`.
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: released to review/ (round 1). all criteria closed
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: released to in-progress/. round 1 FAIL: two High
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: fixed findings 1 to 3 and 10. Next: round 2, a fresh `reviewer-spec`.
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: released to review/ (round 2). round 1 findings fixed
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: released to done/. round 2 PASS
