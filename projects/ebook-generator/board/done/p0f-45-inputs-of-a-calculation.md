---
id: p0f-45-inputs-of-a-calculation
title: What a calculation may rest on, and which findings are Critical
phase: 0
agent: spec-writer
status: done
modules: []
depends_on: []
repo: knowledge-repo
severity: Medium
source: review of p0f-43 round 2, 2026-12-20 (findings 1 to 6)
claimed_by: s-Prashants-MacBook-Pro-312bee73
claimed_at: 2026-12-20T19:05:23+0530
branch: 
created: 2026-12-20
review_round: 2
review_lines: 1
---

# p0f-45 — What a calculation may rest on, and which findings are Critical

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

What round 2 of `p0f-43` left over. Do it before `p1-07`: it decides which numbers the spec may use.

## Acceptance criteria

- [x] AC1 — For every number in a calculation the research skill says who checks it and which verdict it counts as: another claim, a number from a cited page, a stated example, an estimate of ours. Two sessions give `payments-india` C2.7, `ai-cost` C4.4, C5.4, C5.5 and `pdf-rendering` C5.6, C5.7 the same verdict.
- [x] AC2 — The skill, the verifier's file, the gate, `reviewer-research` and AC5 of `p1-07` say the same about which finding is Critical, also for a claim that is tagged `UNVERIFIED`, and where the tag may stand.
- [x] AC3 — The list on `p1-07` has all 23 claims marked `Calc` and says which `pdf-rendering` claims rest on C7.3.
- [x] AC4 — `KICKOFF.md` §3 is in the load lists of whoever needs it for `ai-cost` C4.1.

## Files to load

| Path | Why |
|---|---|
| `factory/skills/research-with-verification/SKILL.md` | §Pass 2 |
| `factory/agents/research-verifier.md`, `factory/agents/reviewer-research.md` | method, verdicts, checklist, load list |
| `factory/standards/definition-of-done.md` | the gate of the verification card |
| `projects/ebook-generator/board/todo/p1-07-verification-pass.md` | AC5, the list, the load list |
| `projects/ebook-generator/research/`: the claims named above | to walk the rules |

## Out of scope

- The research itself stays as it is; `p1-07` judges it.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-spec.md`'s checklist on 2026-12-20, 0 items fixed.

## Review

**What changed, per criterion**

| AC | Change | Checked by |
|---|---|---|
| 1 | A table in the skill, §Claims without a page: what a number counts as, by where it comes from. A statement that holds without the weak number gives PARTIAL. The verifier quotes what a calculation takes from its own URL | Walked the six claims. `payments-india` C2.7: weakest of C2.1, C2.3 and the quoted GST rate. `ai-cost` C4.4: examples only, CONFIRMED if right. C5.4: PARTIAL, all but the inferred batch price. C5.5: weakest of the prices and C7.1, its 1,000 tokens are an example. `pdf-rendering` C5.6: UNSOURCED through C7.3, no finding because the tag stands above the table. C5.7: PARTIAL, the prices hold, the $0.03 does not |
| 2 | Untagged: Critical. Tagged: UNSOURCED is no finding, CONTRADICTED is Medium. The tag may stand on the claim or above its table | Read the five places side by side |
| 3 | C4.5 added; "C5.2 to C5.7" | Searched the six files for `Calc` in the Kind column, alone or with another kind: 23, all on the list |
| 4 | In the list of `p1-07` and of `reviewer-research` | Read |

- Reviewer agent: `reviewer-spec`
- Round 1: 2026-12-20, independent `reviewer-spec` agent

```
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|---|---|---|---|
| 1 | High | SKILL.md:82-83, 92-97; definition-of-done.md:156-157; reviewer-research.md:84-85 | The new PARTIAL rule conflicts with its neighbours: PARTIAL if a statement holds without the weak number; the weaker verdict if the claim also says something a page shows; and gate and reviewer allow no calculation a stronger verdict than its weakest number. No text says which wins | `ai-cost` C5.4: PARTIAL or UNSOURCED, so no finding or a false Critical. `pdf-rendering` C5.6 and C5.7: either. A session that follows the first rule fails its own gate |
| 2 | Medium | SKILL.md:85-90 | No row for a definition or standard size | `image-consistency` C7.1 uses A5 = 148 × 210 mm: CONFIRMED, PARTIAL or a false Critical |
| 3 | Medium | SKILL.md:66-69 | "The tag counts if it stands on the claim" covers the whole claim, even if it is on one sentence | `payments-india` C7.4 tags one sentence; if its sourced part is contradicted, that is filed as Medium or not at all |
| 4 | Medium | SKILL.md:66-67 against 92-93, 142; spec-writer.md:35; p1-08:38 | No spec may cite a tagged claim, but a tagged calculation can be PARTIAL, and specs may cite every PARTIAL | `ai-cost` C6.6: listed as safe by `p1-08`, forbidden by the skill |
| 5 | Low | p1-07:107-112 | The log of the card has no line for this change | Nobody can tell why AC5 differs |
| 6 | Low (looks older) | research-verifier.md:63 | PARTIAL is "High if the gap matters" only here | High findings for them, or none |

Notes: AC3 and AC4 hold, AC1 does not, AC2 in part. 11 calculations walked; 4 of them can end two ways. Read without a shell.
```

**Fixes after round 1**

| Finding | Reproduced? | Change | Verified by |
|---|---|---|---|
| 1 | Yes: C5.4 came out as PARTIAL by one sentence and UNSOURCED by the next | One rule: only the results of the sum are judged, never what goes in; each counts as the weakest number it rests on; PARTIAL if some hold and some do not. Gate and reviewer speak of results too | The claims of the review again. `ai-cost` C5.4: PARTIAL, all but ₹61.8. `pdf-rendering` C5.6 and C5.7: every result uses C7.3, so UNSOURCED, and no finding, because the text above the table names C7.3. `ai-cost` C5.6: UNSOURCED through C3.4, tagged. This replaces what the table above says for C5.7 |
| 2 | Yes | A row for units and standards | `image-consistency` C7.1: verdict of the 300 DPI, `book-design` C6.4 |
| 3 | Yes | A tag inside a claim covers its own sentence | `payments-india` C7.4: the sourced part is judged as untagged |
| 4 | Yes | After the pass the log decides what a spec may cite, as `spec-writer`, `p1-08` and the hard rule already said | `ai-cost` C6.6: PARTIAL, all but the totals from C5.2; may be cited in that form |
| 5 | Yes | A dated line on `p1-07` | Read |
| 6 | Yes | One table for every verdict, tagged or not, in the skill. Gate, reviewer and AC5 point to it, and the verifier gives no severity | Searched `factory/` and the board for each verdict beside a severity: the table and AC5 only |

2 to 6 are Medium or Low. They are fixed here because AC1 and AC2 do not hold without them.

- Round 2: 2026-12-20, independent `reviewer-spec` agent

```
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|---|---|---|---|
| 1 | Medium | SKILL.md:89-91, 103-104 | A claim marked just `Calc` can also state a fact that is neither result nor input; no rule covers it | `payments-india` C2.7: "Neither provider's price list shows a fixed amount per payment" reaches the log as CONFIRMED, checked by nobody |
| 2 | Medium (older text) | reviewer-research.md:106-108 against SKILL.md:69-71, research-verifier.md:43-44 | "Critical by default" keeps severities of its own, also for a changed source and for claims no spec needs | The session files High or nothing, the reviewer calls it Critical |
| 3 | Medium | SKILL.md:95 | A result takes the verdict of the whole input claim, also if the part it uses holds | One wrong statement in `payments-india` C2.1 makes the supported ₹2.36 in C2.7 count as weak |
| 4 | Low | SKILL.md:91, 97, 99 | A number of ours that equals a sourced one: estimate or sourced claim? | `ai-cost` C5.6: 29,000 words |
| 5 | Low | SKILL.md:91 | A number that cancels out is not excluded | `ai-cost` C4.4: "rests on C3.4" would be a false Critical |

Notes: all four criteria hold; the six findings of round 1 are fixed. 12 claims taken through the rules, 8 sums redone. Read without a shell.
```

All five findings are carried by `p0f-44-rare-board-and-cleanup-cases` (AC7).

## Handoff log

- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: filed from round 2 of `p0f-43`.
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: claimed.
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: closed all 4 criteria. Next: independent review by `reviewer-spec`.
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: released to review/ (round 1). all criteria closed
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: released to in-progress/. round 1 FAIL
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: fixed findings 1 to 6. Next: round 2, a fresh `reviewer-spec`.
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: released to review/ (round 2). round 1 findings fixed
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: released to done/. round 2 PASS
