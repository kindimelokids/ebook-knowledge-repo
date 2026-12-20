---
id: p0f-37-reviewer-inputs-and-handoff
title: Reviewers can load and run what their checklists ask for
phase: 0
agent: spec-writer
status: done
modules: []
depends_on: []
repo: knowledge-repo
severity: Medium
source: reviews of p0f-34 and p0f-35 round 1, 2026-12-20
claimed_by: s-Prashants-MacBook-Pro-312bee73
claimed_at: 2026-12-20T14:32:44+0530
branch: 
created: 2026-12-20
review_round: 1
---

# p0f-37 — Reviewers can load and run what their checklists ask for

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

What the round 1 reviews left over in the documents.

## Acceptance criteria

- [x] AC1 — On a card that delivers a script and something else, somebody with a shell runs the script tests before it closes, and `definition-of-done.md` says who.
- [x] AC2 — `reviewer-architecture.md` may load the card and an investigation's results. The operations items in `reviewer-plan.md` can be checked with what it may load.
- [x] AC3 — `bug-card.md` names the gate and the reviewer of an investigation card.
- [x] AC4 — The kind table on `p0f-18` lists `p0f-31` to `p0f-37` by what they changed.
- [x] AC5 — `HANDOFF.md` says what each card in `review/` needs, puts them before new work, and counts the templates right.

## Files to load

| Path | Why |
|---|---|
| `factory/standards/definition-of-done.md` | §Which gate applies |
| `factory/agents/reviewer-architecture.md`, `reviewer-plan.md` | what they load |
| `factory/templates/bug-card.md` | rules and review lines |
| `board/done/p0f-18-no-gate-for-process-docs.md` | the kind table |
| `board/HANDOFF.md` | state and next action |

## Out of scope

- The scripts → `p0f-36`.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-spec.md`'s checklist on 2026-12-20, 0 items fixed.

## Review

**What changed, per criterion**

| AC | Change | Checked by |
|---|---|---|
| 1 | A card with a script part names `reviewer-code`, who also walks the document list | Read `definition-of-done.md` and `reviewer-code.md` together |
| 2 | Both files may load the card and the results. The operations item asks for what the report names, and gate and janitor ask the report to name it | Read; search for `removed` over `factory/` |
| 3 | Gate and reviewer named in the rules of the template | Read |
| 4 | Corrected and dated; also `p0f-38`, `p0f-39` and the two fix cards | `git log` of each card's files |
| 5 | Rewritten with the review queue as step 1; eight templates | Compared with the board and `ls factory/templates` |

- Reviewer agent: `reviewer-spec`
- Round 1: 2026-12-20, independent `reviewer-spec` agent

```
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|---|---|---|---|
| 1 | Medium | definition-of-done.md:85-87 | The exception for a card with two kinds covers only a script. App code, a schema or a prototype beside a larger document still goes to `spec`, which has no shell | A small app fix with a large guide names `reviewer-spec`; nobody independent runs the app's tests |
| 2 | Medium | reviewer-code.md:42,45 | For the document part it may load "those files" and the checklist, "Nothing else", but that checklist asks for every file that cites the changed text | A script card changes a standard; the reviewer may not open a template that still states the old rule |
| 3 | Medium | definition-of-done.md:87; pre-flight of `p0f-36`, `38`, `39` and the two `p0f-33` fix cards | A card of both kinds walks both checklists before review, but these five name only the code one, and nothing checks it | The document part of `p0f-38` reached review with no recorded check against the document list |
| 4 | Medium | reviewer-spec.md:41,43 | For a document card the load row replaces the rows above, which removes `KICKOFF.md`; `definition-of-done.md` and `index-first.md` are missing too (older) | A standard that contradicts a decision in KICKOFF §3 passes |
| 5 | Medium | reviewer-research.md:4,37-41,81-89 | Verification and index cards need the domain cards, the board and KICKOFF §9, none of them in the load list (older) | AC3 and AC5 of `p1-07`, the next work card, cannot be checked |
| 6 | Low | board/INDEX.md:22,38,47-63 | Does not mention the verdict a card needs to leave `review/`, `--ungraded` or BLOCKED (older) | `release.sh <id> todo` on an ungraded card is refused |
| 7 | Low | skills/cleanup/SKILL.md:81-85 | §Report does not ask for the names of what was removed; the gate does | A sweep written from the skill gets a finding |
| 8 | Low | HANDOFF.md:28 | "Only the checkout that claimed them" ignores stale claims and does not say how to recognise it | Another clone believes the queue cannot move |
| 9 | Low | HANDOFF.md:57-70 | The rule on leaving `review/` is missing from the decisions | Met only as a refusal |
| 10 | Low | done/p0f-18:96 | `p0f-01`, `06`, `23` and `30` also changed documents (older) | The kind table is wrong for closed cards |
| 11 | Low | reviewer-architecture.md:38,61,72,77 | Other accepted ADRs and the schema fixture are not in the load list (older) | A new ADR cannot be checked against accepted ones |

Notes: read without a shell, so no script was run. All five criteria hold; HANDOFF counts match the board.
```

- Round 2: pending (must be a **fresh** reviewer)

Leftovers: carried by `p0f-40-load-lists-and-both-kind-cards`, except 8 and 9, which the final HANDOFF covers.

## Handoff log

- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: filed from the reviews of `p0f-31` to `p0f-35`.
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: claimed.
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: closed all 5 criteria. Next: independent review by `reviewer-spec`.
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: released to review/ (round 1). all criteria closed
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: released to done/. round 1 PASS
