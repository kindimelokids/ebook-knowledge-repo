---
id: p2-04-feature-03-generation
title: "Feature file 03: Generate a book with progress, or return the credits"
phase: 2
agent: spec-writer
status: done
modules: []
depends_on: [p2-01-spec, p2-14-spec-leftovers, p2-16-spec-leftovers-2, p2-17-spec-leftovers-3, p2-18-spec-leftovers-4, p2-19-spec-leftovers-5]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-4a0dce5d
claimed_at: 2026-12-22T10:36:48+0530
branch: 
created: 2026-12-22
review_round: 2
review_lines: 1
---

# p2-04-feature-03-generation — Feature file 03: Generate a book with progress, or return the credits

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

`specs/features/feature-03-generation.md` holds the acceptance criteria for flow F3 of `specs/SPEC.md`, so a
test-writer can write failing tests from it without asking anyone.

## Acceptance criteria

- [ ] AC1 (→ `p2-04-feature-03-generation.f1-retry-after-ended-order`) — The file follows `factory/templates/feature.md`, and covers every step, success state and failure
      mode of F3 in SPEC.md, and every requirement (R-id) and NFR that F3 names.
- [ ] AC2 (→ `p2-04-feature-03-generation.f1-retry-after-ended-order`) — Every criterion is `Given / when / then` and observable; at least one is an error path.
- [x] AC3 — Every criterion traces to SPEC.md's R-ids, KICKOFF, a citable research claim, or an owner answer with
      its date. Anything SPEC.md leaves open is asked of the owner (`spec-interview`), never guessed; no `TBD`.
- [x] AC4 — No implementation choice. SPEC.md and `specs/INDEX.md` are not edited here (`p2-15` does it).
      A gap SPEC.md leaves is asked of the owner and recorded on this card for `p2-15` to carry into SPEC.md.
- [x] AC5 (from `p2-19` review, finding 8, Low) — The feature file settles: R44 (returned allowance credits never expire) is stated only in F9. Ask the owner if it is a choice. Read the other flows it names (F3, F7, F10) in SPEC.md; record the answer for `p2-15` to carry into SPEC.md.

### What changed, per criterion

| AC | Change | Checked by |
|---|---|---|
| AC1 | `specs/features/feature-03-generation.md` (188 lines) from `factory/templates/feature.md`, INDEX first. F3's steps → AC1–AC5, AC7; success → AC6, AC8, AC13; failure modes → AC11–AC17; R12, R17, R18, R32, R40, R44, R45, R48, R49 and N2, N3, N4 each named in an AC and its trace row | Reading SPEC F3 line by line against the AC list; `grep -o 'R[0-9]*\|N[0-9]' ` of F3 vs the file's Traceability |
| AC2 | 19 criteria, all `Given / when / then`; 8 error paths (AC11, AC12, AC14, AC15 marked "Error path"; AC16–AC19 on the failure path) | Read through; every "then" names something a tester can see (page, notice, library, balance, refund) |
| AC3 | Every AC has a Traceability row: R-ids, SPEC F3, `payments-india` C6.1 and `pdf-rendering` C9.6 (both CONFIRMED), owner 2026-12-22 (Q1–Q7), owner 2026-12-23 (Q8), or a stated assumption A1–A5 with its one answer. 8 owner questions asked with `AskUserQuestion`; no `TBD` | `grep -i 'tbd\|to be decided'` returns nothing; verification files checked for C6.1, C9.6 |
| AC4 | No library, framework, schema or API shape; "how generation runs beyond one server request" left to Phase 4. SPEC.md, TRACEABILITY.md, INDEX.md, HANDOFF.md not touched; the 8 owner answers are listed below for `p2-15` | `git diff --stat` shows only the feature file and this card |
| AC5 | R44 has one real answer for F3: its own wording covers allowance credits "returned after a failure", F3's included, so no question was asked. Stated as assumption A2, applied in AC14. For `p2-15` (author's reading, not an owner answer): SPEC F3's failure mode, and by the same wording F7's and F10's, should cite R44 | SPEC F3, F7, F9, F10 and TRACEABILITY R44 read together |

### Fixes before round 2

| Finding | Reproduced? | Change | Verified by |
|---|---|---|---|
| R1 #1 (High) AC12 matches an order already refunded | Yes: AC12's Given ("no book delivered 30 minutes after acceptance") holds for an order refunded at minute 10 after 4 fast failures, and then demands a "will arrive" notice and "attempts go on", against AC14–AC17 | AC12's Given is now an order neither delivered nor ended as in AC14/AC15 at the 30-minute mark; an order ended before then gets no delayed notice and its page shows only that it ended. Same defect found in AC15 while fixing: "attempt 4 fails or 24 hours pass" could fire twice, so it now says "whichever comes first" and "one refund", as AC14 already did. One real answer (SPEC F3, N4: an order ends delivered **or** refunded; A3), so nothing was asked | Re-read AC11–AC19 together in the edited file: every criterion that starts from "not delivered" now excludes an ended order or fires once |

Findings 2–9 (Medium/Low) are filed as `p2-04-feature-03-generation.m1` to `.m8` in `board/todo/`, not fixed here.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/spec-writer.md` | role |
| `factory/templates/feature.md` | the shape |
| `specs/SPEC.md` | F3, its R-ids, NFRs and constraints |
| `specs/TRACEABILITY.md` | the R-ids the flow cites, with their sources |
| `KICKOFF.md` §3, §6 | settled decisions the criteria trace to |
| `research/payments-india.md` C6.1 | refund times in F3's failure message (R40); read its verification verdict |
| `research/pdf-rendering.md` C1.1, C9.2 | the research rows F3 cites; read the matching `verification-*.md` verdicts |

## Out of scope

- Other flows' feature files; prices as numbers (Phase 4).

## Pre-flight

- [x] Checked against `factory/agents/reviewer-spec.md`'s checklist on 2026-12-23, 2 items fixed (the reflowing EPUB's N3 rule added to AC6; notice timing had no bound, asked of the owner as Q8).

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-spec`
- Round 1: FAIL (independent `reviewer-spec` subagent, pinned copy at `ed1524b`, 2026-12-23)

```
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | projects/ebook-generator/specs/features/feature-03-generation.md:76-78 | AC12's Given ("an accepted order with no book delivered 30 minutes after acceptance") also matches an order that has already ended by refund. For that order AC12 requires a "delayed, will arrive or be refunded within 24 hours" notice, a progress page that says the same, and "attempts go on". That contradicts AC14/AC15, AC16 (the page shows the order ended) and AC17 (it ends delivered or refunded, never both). | Take AC18's own test case, where every attempt is forced to fail, and let all 4 attempts fail fast (for example, the AI provider is down). The order is refunded at minute 10. At minute 30, AC12 read literally requires a "your book is delayed and will arrive" email to a user who was already refunded. Either the implementation sends that misleading notice, or the test-writer's AC12 test conflicts with the AC14/AC16 tests. |
| 2 | Medium | projects/ebook-generator/specs/features/feature-03-generation.md:54-58, 79-80 | F3's success state (three files in the library, N to N+2 pages) is asserted only when the first attempt passes (AC6) or when a delayed order is delivered (AC13). A book delivered on attempt 2-4 before the 30-minute mark is covered by no criterion. | A book delivered on attempt 2 at minute 20 with no EPUB passes every F3 criterion. AC7's validator pass and F8 probably catch it later, which is why this is not High. |
| 3 | Medium | projects/ebook-generator/specs/features/feature-03-generation.md:41-42, 73-75 | Nothing says what the progress page shows when a new attempt starts: whether stages and counts reset, and whether a previewed order's contents and chapter 1 still show done (AC5). AC2 only covers "a count goes up". | A tester cannot write the assertion for the page right after "attempt 2 of 4" appears. One build resets chapters to "0 of n" and another keeps them, and both pass. |
| 4 | Medium | projects/ebook-generator/specs/features/feature-03-generation.md:67-69, 161, 179 | The Q4 answer (a previewed chapter 1 that fails the validator is regenerated) narrows R45 / SPEC F2 step 4 ("the paid book keeps them as previewed"). The file cites R45 as a source for AC10 and does not say it narrows R45. The card records Q4 for p2-15, but the file does not. Previewed *contents* that fail the validator are not covered at all. | Until p2-15 lands, a test-writer reading SPEC F2 and AC10 sees two rules for the same chapter. A case where the validator fails the previewed contents page (for example, a repeated chapter title) has no expected outcome. |
| 5 | Medium | projects/ebook-generator/specs/features/feature-03-generation.md:93-95, 187 | AC16's "nothing that existed before the order, a free preview included, is changed or removed" is traced only to Q2, which answers what the user keeps *from the failed run*. Whether the preview survives a failed order is a product choice, and it affects R45's limit of 3 previews a month. | A user whose previewed order fails orders again from the same preview without using a new preview. Nobody chose that. |
| 6 | Medium | projects/ebook-generator/specs/features/feature-03-generation.md:137, 84-86 | A2 treats "credits return as the kind they were spent as" as having one answer from R44. R44's "like pack credits" could equally mean they come back as pack credits. This is a product choice presented as the author's assumption. | A user whose plan is paused (R37) gets allowance credits back from a failed order. Whether those credits show and spend as allowance or as pack credits differs between the two readings. |
| 7 | Medium | projects/ebook-generator/specs/features/feature-03-generation.md:171 | AC2 also cites `pdf-rendering` C9.6 (CONFIRMED, but about idle HTTP connections being closed). C9.6 does not support "within 10 seconds", and it points toward streaming, which is an implementation choice. The owner answer Q7 already traces AC2. | An architect reads the trace as a spec requirement to stream progress. No failure scenario for a user. |
| 8 | Low | projects/ebook-generator/specs/features/feature-03-generation.md:40, 43-45 | AC1's "a book with m = 0 shows no images stage" is untraced and not listed as an assumption. AC3's "did not ... slow because the user left" cannot be observed as written. | A tester has no measurable threshold for "slow". |
| 9 | Low | projects/ebook-generator/specs/features/feature-03-generation.md:93-95 | After a final failure, the library holds nothing from the order (AC16), so the AC3 "being made" entry is gone. Yet the progress page "shows that the order ended", and no criterion says how the user reaches it. No notice is required to link to it (AC14/AC15). | A user who misses the email has no path in the app to see what was returned. |

Notes: I reviewed the whole feature file (189 lines, INDEX first, no TBD) against card ACs 1-5, SPEC F1-F4/F8/F9, N2-N4, the glossary, Left to Phase 4, TRACEABILITY R5-R49, KICKOFF §3 and §6, and HANDOFF's decisions. Every step, success state and failure mode of F3 maps to a criterion, and there are error paths. The research cited is valid: C6.1, C1.1, C9.2 and C9.6 are all CONFIRMED.
I could not check that the owner answers say exactly what the file records. In particular, the "ready notice says chapter 1 differs" part of Q4 is visible only as an option label, so I took those answers as given.
Card AC5 (R44) holds: R44 is already an owner decision, and the author's reading is recorded on the card for p2-15 and labelled as not an owner answer.
The only High is finding 1. Findings 2-9 are Medium or Low and go to new cards under the review loop.
```
- Round 2: FAIL (fresh independent `reviewer-spec` subagent, pinned copy at `789c412`, 2026-12-23)

```
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | projects/ebook-generator/specs/features/feature-03-generation.md:73-75 (with :98-99, :140) | This is the round-1 finding 1 defect again, in AC11. AC11's Given is just "an accepted order", and a refunded order is still one. So when an attempt fails after the order has ended at the 24-hour mark, AC11 still requires a new attempt to start, with "attempt k of 4" on the progress page. AC17 only stops delivery and the ready notice. A3 ("no later attempt delivers it") assumes later attempts may still run. The fix table says AC11–AC19 were re-read so that "every criterion that starts from 'not delivered' now excludes an ended order". AC11 starts from "an accepted order" instead, so that check missed it. | Attempt 2 of an order hangs. At hour 24, AC14/AC15 refund the order. At 24:05 attempt 2 errors out. Read literally, AC11 starts attempt 3 and the page shows "attempt 3 of 4". That contradicts AC16 (the page "shows that the order ended"), and the app pays for up to two more full AI runs on an order it has already refunded (the N1 cost). A test-writer's AC11 test and AC16 test disagree for this order. |
| 2 | Medium | projects/ebook-generator/specs/features/feature-03-generation.md:76-80 | AC12 decides at the 30-minute mark whether a delayed notice is due, and allows 1 minute to send it. It does not say what happens if the order ends by AC14/AC15 inside that minute. The new exclusion only covers orders that ended "before the 30-minute mark". | Attempt 4 fails at 30:20 and the refund is issued. The delayed email ("will arrive or be refunded within 24 hours"), due by 31:00, goes out at 30:50, after the "could not be made" notice. For those 40 seconds AC12's "the page says the same" and AC16's "the page shows it ended" both apply. |
| 3 | Low | projects/ebook-generator/specs/features/feature-03-generation.md:76-80 | The fix explicitly forbids a delayed notice only for an order refunded before minute 30. No criterion forbids one for a book delivered before minute 30. | Book delivered at minute 25, and a "delayed" email still goes out at minute 30. Every criterion still passes. A careful tester would probably infer the rule from N4, so this is Low. |
| 4 | Low | projects/ebook-generator/specs/features/feature-03-generation.md:76, 95 | AC12 and AC16 have no "when" clause, but card AC2 says every criterion is Given / when / then. | No failure for a user; it is a form gap against card AC2. Both criteria can still be tested. |

Notes: Round-1 finding 1 is fixed in AC12 itself: the Given now leaves out delivered and ended orders, and an order that ended earlier gets no delayed notice. The AC15 "whichever comes first / one refund" change is applied and correct. The fix did not reach AC11, though, so finding 1 above survives as the same defect class.
I re-checked F3's trigger, steps 1–4, success state and failure modes, and R12/R17/R18/R32/R40/R44/R45/R48/R49 with N2/N3/N4. All are covered, there are error paths, every criterion is traced, there is no TBD and no implementation choice. The file is 191 lines with the INDEX first. C6.1, C1.1, C9.2 and C9.6 are all CONFIRMED.
Q1–Q8 were taken as given. The Q4 narrowing of R45 is already filed as .m3 and is not re-raised. Round-1 findings 2–9 are all filed as .m1–.m8.
I could not verify the owner answers beyond what the file and card record.
```

## Handoff log

- 2026-12-22 s-Prashants-MacBook-Pro-fad310b9: filed by `p2-01-spec` (AC5).
- 2026-12-22 s-Prashants-MacBook-Pro-fad310b9: load list and AC4 changed by `p2-14` (round 1 finding 13 of `p2-01`).
- 2026-12-22 s-Prashants-MacBook-Pro-fad310b9: AC5 added from `p2-19`'s review (finding 8), as HANDOFF's decision of 2026-12-22 says.
- 2026-12-22 s-Prashants-MacBook-Pro-4a0dce5d: claimed.
- 2026-12-23 s-Prashants-MacBook-Pro-4a0dce5d: `feature-03-generation.md` written; 8 owner questions asked; to review.

  **Owner answers for p2-15** (to carry into SPEC.md F3 and TRACEABILITY.md):
  1. Q1, owner 2026-12-22: no cancel; a paid order runs to delivery or to the automatic refund.
  2. Q2, owner 2026-12-22: a finally failed order leaves nothing in the library (no partial book).
  3. Q3, owner 2026-12-22: a per-book refund is the full amount paid; the owner bears the provider's kept fee and GST.
  4. Q4, owner 2026-12-22: a previewed chapter 1 that fails the validator in the full book is regenerated like any
     part (R49); the ready notice says it differs from the preview.
  5. Q5, owner 2026-12-22: the progress page shows named stages (contents, chapters k of n, images k of m,
     checking, making files, ready), each done, in progress or to come.
  6. Q6, owner 2026-12-22: a retry shows on the progress page as "attempt k of 4", with no reason.
  7. Q7, owner 2026-12-22: a change on the progress page shows within 10 seconds, without reloading.
  8. Q8, owner 2026-12-23: every F3 notice (ready, delayed, could not be made) is sent within 1 minute of its event.

  Not an owner answer (author's reading, for `p2-15`, AC5): R44 already covers F3's returned allowance credits;
  SPEC F3 (and F7, F10) could cite it.
- 2026-12-23 s-Prashants-MacBook-Pro-4a0dce5d: released to review/ (round 1). AC1 F3 steps/success/failures + R/N ids in AC1-AC19; AC2 G/W/T, 8 error paths; AC3 every AC traced, 8 owner answers, no TBD; AC4 no impl, only feature file + card changed; AC5 R44 applied (A2, AC14), noted for p2-15
- 2026-12-23 s-Prashants-MacBook-Pro-4a0dce5d: released to in-progress/. round 1 FAIL: fix finding 1 (High)
- 2026-12-23 s-Prashants-MacBook-Pro-4a0dce5d: round 1 FAIL; finding 1 fixed (AC12, and the same defect in AC15); findings 2–9 filed as `.m1`–`.m8`; to review for round 2.
- 2026-12-23 s-Prashants-MacBook-Pro-4a0dce5d: released to review/ (round 2). round 1 finding 1 fixed: AC12 excludes ended orders; AC15 fires once

## Review — round 2 outcome: SPLIT

VERDICT: FAIL (round 2). The surviving finding(s) were moved to their own
cards with fresh review loops. This card's remaining scope passed and is
closed — it is **not** parked.

| Surviving finding | Fix card |
|---|---|
| retry-after-ended-order | `p2-04-feature-03-generation.f1-retry-after-ended-order` |

See standards/review-loop.md#the-split.
- 2026-12-23 s-Prashants-MacBook-Pro-4a0dce5d: round 2 FAIL; split into 1 fix card(s). Remaining scope closed, not parked.
- 2026-12-23 s-Prashants-MacBook-Pro-4a0dce5d: AC1 and AC2 unticked for the split: AC11 contradicts AC16 for an order already ended, so F3's failure modes are not yet covered without contradiction (→ `.f1-retry-after-ended-order`). Round 2's Medium/Low findings 2–4 filed as `.m9`–`.m11`. Owner answers for p2-15 are listed in the entry of 2026-12-23 above; no choice was delegated.
- 2026-12-23 s-Prashants-MacBook-Pro-4a0dce5d: released to done/. round 2 split into 1 fix card(s)
