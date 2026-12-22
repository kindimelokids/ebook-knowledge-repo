---
id: p2-10-feature-09-payments
title: "Feature file 09: Pay per book, by pack or by monthly plan"
phase: 2
agent: spec-writer
status: review
modules: []
depends_on: [p2-01-spec, p2-14-spec-leftovers, p2-16-spec-leftovers-2, p2-17-spec-leftovers-3, p2-18-spec-leftovers-4, p2-19-spec-leftovers-5]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-f2b0a3e7
claimed_at: 2026-12-22T10:38:30+0530
branch: 
created: 2026-12-22
review_round: 1
review_lines: 1
---

# p2-10-feature-09-payments — Feature file 09: Pay per book, by pack or by monthly plan

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

`specs/features/feature-09-payments.md` holds the acceptance criteria for flow F9 of `specs/SPEC.md`, so a
test-writer can write failing tests from it without asking anyone.

## Acceptance criteria

- [x] AC1 — The file follows `factory/templates/feature.md`, and covers every step, success state and failure
      mode of F9 in SPEC.md, and every requirement (R-id) and NFR that F9 names.
- [x] AC2 — Every criterion is `Given / when / then` and observable; at least one is an error path.
- [x] AC3 — Every criterion traces to SPEC.md's R-ids, KICKOFF, a citable research claim, or an owner answer with
      its date. Anything SPEC.md leaves open is asked of the owner (`spec-interview`), never guessed; no `TBD`.
- [x] AC4 — No implementation choice. SPEC.md and `specs/INDEX.md` are not edited here (`p2-15` does it).
      A gap SPEC.md leaves is asked of the owner and recorded on this card for `p2-15` to carry into SPEC.md.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/spec-writer.md` | role |
| `factory/templates/feature.md` | the shape |
| `specs/SPEC.md` | F9, its R-ids, NFRs and constraints |
| `specs/TRACEABILITY.md` | the R-ids the flow cites, with their sources |
| `KICKOFF.md` §3, §6 | settled decisions the criteria trace to |
| `research/payments-india.md` C4.1, C4.2, C6.1 | the research rows F9 cites; read the matching `verification-*.md` verdicts |
| `research/competitors.md` C3.2 | the research rows F9 cites; read the matching `verification-*.md` verdicts |

## Out of scope

- Other flows' feature files; prices as numbers (Phase 4).

## Pre-flight

- [x] Checked against `factory/agents/reviewer-spec.md`'s checklist on 2026-12-22, 1 item fixed.

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

**What changed, per criterion**

Owner asked 2026-12-22 (12 questions, three calls; one asked again because two of the day's answers disagreed).

| AC | Change | Checked by |
|---|---|---|
| 1 | `specs/features/feature-09-payments.md` (244 lines, INDEX first) from `factory/templates/feature.md`: AC1–AC27 cover F9's three ways to pay (AC5–AC19), its success state with a receipt (AC5–AC7, AC13, AC25), both failure modes (AC20–AC26), R7, R8, R22, R37, R44 and C7; F9 names no NFR | Read F9 line by line against the Traceability table |
| 2 | Every AC is Given / when / then; AC20–AC23 and AC26 are error paths | Read each AC |
| 3 | Each AC traced to an R-id, C7, a `payments-india` claim (C4.1, C4.3–C4.5 CONFIRMED; C4.2 and C8.1 PARTIAL, cited in their weak form), an owner answer Q1–Q11, or an assumption A1–A10 stated as this file's; no TBD | Traceability table; `grep TBD` |
| 4 | No provider, library or schema named; SPEC.md, TRACEABILITY.md and specs/INDEX.md untouched; the gaps SPEC leaves are in the handoff log below for `p2-15` | `grep -i` for provider names; `git diff --stat` |

Pre-flight fix: the file used terms SPEC's glossary lacks (balance, allowance, billing country, mandate,
renewal, pending, active / ending / paused); they are now defined at the top of the file.

- Reviewer agent: `reviewer-spec`
- Round 1: pending
- Round 2: pending

## Handoff log

- 2026-12-22 s-Prashants-MacBook-Pro-fad310b9: filed by `p2-01-spec` (AC5).
- 2026-12-22 s-Prashants-MacBook-Pro-fad310b9: load list and AC4 changed by `p2-14` (round 1 finding 13 of `p2-01`).
- 2026-12-22 s-Prashants-MacBook-Pro-f2b0a3e7: claimed.
- 2026-12-22 s-Prashants-MacBook-Pro-f2b0a3e7: wrote `specs/features/feature-09-payments.md`; released to review.

  **Owner answers for p2-15** (owner 2026-12-22; Q-numbers are the feature file's Open questions). Each is a gap
  SPEC.md leaves, to carry into SPEC.md F9 (and F11 where named) and TRACEABILITY.md:
  1. Q1 — The plan's allowance is spent before the credits that never expire.
  2. Q2 — A user may cancel the plan: no further debits, mandate cancelled; the allowance stays usable to the end
     of the paid month; nothing refunded.
  3. Q3 — A paused plan stays paused until paid or cancelled; when paid, a new month starts that day and the
     renewal date moves to it.
  4. Q4 — There is one monthly plan (F11's "plans" should read "the plan").
  5. Q5 — The user's billing country (India or not), picked once, sets rupees or dollars for every payment on the
     account; only the admin can change it (a new F11 power).
  6. Q6 — The admin sets every price in rupees and in dollars separately (also p2-12's answer).
  7. Q7 — The admin changing the plan's price or allowance: current subscribers keep their terms until they
     cancel; new subscribers get the new ones. First answered the other way here; asked again because it
     contradicted p2-12's answer, and the owner chose p2-12's.
  8. Q8 — A payment confirmed late shows as pending, is applied when confirmed, and the user is told by email
     and in the app; a second payment for the same thing is refunded in full.
  9. Q9 — Visitors see prices in both currencies; a signed-in user is asked the billing country the first time
     a price is shown to them.
  10. Q10 — A cancelled plan still running may have its cancellation undone before its end date, with no payment.
  11. Q11 — A failed renewal debit is retried once a day for up to 3 days; then the plan waits for the user.
  Also for p2-15's glossary: balance, allowance, billing country, mandate, renewal, pending, active / ending /
  paused (defined in the feature file).
- 2026-12-22 s-Prashants-MacBook-Pro-f2b0a3e7: released to review/ (round 1). AC1: F9 steps, success, both failure modes, R7/R8/R22/R37/R44/C7 in AC1-AC27; AC2: Given/when/then, error paths AC20-AC23, AC26; AC3: traceability table, owner Q1-Q11, assumptions A1-A10, no TBD; AC4: no provider named, SPEC untouched, gaps for p2-15 in handoff log
