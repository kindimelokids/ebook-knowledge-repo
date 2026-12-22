---
id: p2-12-feature-11-admin
title: "Feature file 11: Run the app from the admin view"
phase: 2
agent: spec-writer
status: review
modules: []
depends_on: [p2-01-spec, p2-14-spec-leftovers, p2-16-spec-leftovers-2, p2-17-spec-leftovers-3, p2-18-spec-leftovers-4, p2-19-spec-leftovers-5]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-6c0b6972
claimed_at: 2026-12-22T10:39:03+0530
branch: 
created: 2026-12-22
review_round: 1
review_lines: 1
---

# p2-12-feature-11-admin — Feature file 11: Run the app from the admin view

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

`specs/features/feature-11-admin.md` holds the acceptance criteria for flow F11 of `specs/SPEC.md`, so a
test-writer can write failing tests from it without asking anyone.

## Acceptance criteria

- [x] AC1 — The file follows `factory/templates/feature.md`, and covers every step, success state and failure
      mode of F11 in SPEC.md, and every requirement (R-id) and NFR that F11 names.
- [x] AC2 — Every criterion is `Given / when / then` and observable; at least one is an error path.
- [x] AC3 — Every criterion traces to SPEC.md's R-ids, KICKOFF, a citable research claim, or an owner answer with
      its date. Anything SPEC.md leaves open is asked of the owner (`spec-interview`), never guessed; no `TBD`.
- [x] AC4 — No implementation choice. SPEC.md and `specs/INDEX.md` are not edited here (`p2-15` does it).
      A gap SPEC.md leaves is asked of the owner and recorded on this card for `p2-15` to carry into SPEC.md.

### What changed, per criterion

| AC | Change | Checked by |
|---|---|---|
| AC1 | `specs/features/feature-11-admin.md` (234 lines, INDEX first) from `factory/templates/feature.md`: AC1-AC32 cover F11's trigger, its four steps (prices; seeing users, books, payments, costs, overdue orders and fixes, R36 findings; credits, refunds, fixes; disclaimer wording), its success (a change applies to later orders, the price seen is charged) and its failure mode (anyone but the admin refused), and R7, R8, R12, R13, R15, R22-R24, R36, R40 and N1, N4, N7 | Read F11 in SPEC.md line by line against the AC groups |
| AC2 | Every AC is Given / when / then; 9 are marked error paths (AC1-AC3, AC7, AC12, AC21, AC25, AC27, AC30) | `grep -c 'Given'` and read each |
| AC3 | Traceability table: every AC to SPEC flow/step, R-ids, `payments-india` C6.1/C6.4 (both CONFIRMED), owner 2026-12-22 (Q1-Q11), or an assumption A1-A8 with its source. 11 questions asked with AskUserQuestion; no TBD | `grep -i tbd` finds nothing; Open questions table all answered |
| AC4 | No library, schema or API named; SPEC.md, TRACEABILITY.md, specs/INDEX.md untouched; owner answers listed below for p2-15 | `git diff --stat` shows only the feature file and this card |

## Files to load

| Path | Why |
|---|---|
| `factory/agents/spec-writer.md` | role |
| `factory/templates/feature.md` | the shape |
| `specs/SPEC.md` | F11, its R-ids, NFRs and constraints |
| `specs/TRACEABILITY.md` | the R-ids the flow cites, with their sources |
| `KICKOFF.md` §3, §6 | settled decisions the criteria trace to |

## Out of scope

- Other flows' feature files; prices as numbers (Phase 4).

## Pre-flight

- [x] Checked against `factory/agents/reviewer-spec.md`'s checklist on 2026-12-22, 2 items fixed (AC17 said "accepted"
      for a fix, which is requested; "watch lists" was an undefined term, now the overdue and findings lists).

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-spec`
- Round 1: pending
- Round 2: pending

## Handoff log

- 2026-12-22 s-Prashants-MacBook-Pro-fad310b9: filed by `p2-01-spec` (AC5).
- 2026-12-22 s-Prashants-MacBook-Pro-fad310b9: load list and AC4 changed by `p2-14` (round 1 finding 13 of `p2-01`).
- 2026-12-22 s-Prashants-MacBook-Pro-6c0b6972: claimed.
- 2026-12-22 s-Prashants-MacBook-Pro-6c0b6972: 11 questions asked of the owner; feature file written; pre-flight done.

### Owner answers for p2-15

All owner 2026-12-22, asked by this card; SPEC.md F11 and TRACEABILITY.md (R23 or new R-ids) should carry them.

1. An admin refund outside F10 returns exactly one book's cost (its credits, or its per-book payment), at any time; the user keeps the book (AC23).
2. An admin-triggered fix, even after the book's 7 days, follows F10: if the book cannot be fixed, what was paid returns automatically (AC26).
3. Credits the admin grants never expire, and the user is told the amount and the admin's note (AC20).
4. A change to a plan's price or allowance applies to new subscriptions only; existing subscribers keep their terms until they cancel (AC9).
5. The admin sets each topic's disclaimer wording in each of the nine languages (27 texts); a book uses its language's; never machine-translated (AC28).
6. The admin sets every price in rupees and in dollars, separately (AC5).
7. The admin's own orders, rewrites and checks are free (no credits, no payment, no free-preview limit); their cost is recorded (AC19).
8. An R36 finding in a confirmed-not book is shown to the admin only; no action is offered; the user's choice stands (AC18).
9. A book's cost in the admin view is every AI, image and rendering cost tied to it (preview, attempts, fixes, rewrites, checks), per item and totalled, next to what the user paid (AC16).
10. A per-book payment the provider can no longer refund is returned as credits (what the book would cost in credits that day), the user told why (AC24).
11. The admin may open any version of any user's book and download its files, read-only (AC14).
- 2026-12-22 s-Prashants-MacBook-Pro-6c0b6972: released to review/ (round 1). AC1: F11 steps, success, failure, R-ids and NFRs covered by AC1-AC32; AC2: G/W/T, 9 error paths; AC3: every AC traced, 11 owner answers, no TBD; AC4: no implementation, SPEC untouched, answers listed for p2-15
