---
id: p2-03-feature-02-order
title: "Feature file 02: Order a book, with its price shown first"
phase: 2
agent: spec-writer
status: done
modules: []
depends_on: [p2-01-spec, p2-14-spec-leftovers, p2-16-spec-leftovers-2, p2-17-spec-leftovers-3, p2-18-spec-leftovers-4, p2-19-spec-leftovers-5]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-81d7f14d
claimed_at: 2026-12-22T10:36:34+0530
branch: 
created: 2026-12-22
review_round: 2
review_lines: 1
---

# p2-03-feature-02-order — Feature file 02: Order a book, with its price shown first

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [What changed, per criterion](#what-changed-per-criterion)
6. [Fixes before round 2](#fixes-before-round-2)
7. [Pre-flight](#pre-flight)
8. [Review](#review)
9. [Handoff log](#handoff-log)

## Goal

`specs/features/feature-02-order.md` holds the acceptance criteria for flow F2 of `specs/SPEC.md`, so a
test-writer can write failing tests from it without asking anyone.

## Acceptance criteria

- [x] AC1 — The file follows `factory/templates/feature.md`, and covers every step, success state and failure
      mode of F2 in SPEC.md, and every requirement (R-id) and NFR that F2 names.
- [x] AC2 — Every criterion is `Given / when / then` and observable; at least one is an error path.
- [x] AC3 — Every criterion traces to SPEC.md's R-ids, KICKOFF, a citable research claim, or an owner answer with
      its date. Anything SPEC.md leaves open is asked of the owner (`spec-interview`), never guessed; no `TBD`.
- [x] AC4 — No implementation choice. SPEC.md and `specs/INDEX.md` are not edited here (`p2-15` does it).
      A gap SPEC.md leaves is asked of the owner and recorded on this card for `p2-15` to carry into SPEC.md.
- [x] AC5 (from `p2-19` review, finding 3, Medium) — The feature file settles: The paid book "keeps the preview" with no precedence over F4 regenerating a failing part or F5 fitting N to N+2; nothing for a preview whose order is changed before paying; no failure path for the preview. Ask the owner if it is a choice. Read the other flows it names (F2, F4, F5) in SPEC.md; record the answer for `p2-15` to carry into SPEC.md.
- [x] AC6 (from `p2-19` review, finding 6, Low) — The feature file settles: The checklist is "not in picture books" but F2 offers it on every order. Ask the owner if it is a choice. Record the answer for `p2-15` to carry into SPEC.md.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/spec-writer.md` | role |
| `factory/templates/feature.md` | the shape |
| `specs/SPEC.md` | F2, its R-ids, NFRs and constraints |
| `specs/TRACEABILITY.md` | the R-ids the flow cites, with their sources |
| `KICKOFF.md` §3, §6 | settled decisions the criteria trace to |

## Out of scope

- Other flows' feature files; prices as numbers (Phase 4).

## What changed, per criterion

File: `specs/features/feature-02-order.md` (242 lines at round 1).

| AC | Change | Checked by |
|---|---|---|
| AC1 | Written from `factory/templates/feature.md`: INDEX, 29 criteria in 7 groups covering F2's trigger, steps 1-5, success and the three failure modes; R2, R3, R4, R6, R7, R8, R11, R15, R16, R24, R25, R27, R33, R35, R45, R46 and N2, N3, N4, N7 each appear in an AC | Traceability table: every F2 step and failure mode maps to an AC (trigger AC1-AC2; step 1 AC3-AC5; step 2 AC6-AC13; step 3 AC14-AC17; step 4 AC18-AC24; step 5 and success AC25-AC26, AC29; failures AC10, AC27, AC5) |
| AC2 | Every AC is Given / when / then; 10 are error paths (AC2, AC3, AC5, AC9, AC10, AC11, AC19, AC21, AC27, AC28) | `grep -c "(error)"` on the file |
| AC3 | Traceability table: each AC to SPEC, an R-id, N-id, KICKOFF, or owner 2026-12-22 / 2026-12-23 (Q1-Q9); points with one real answer are assumptions A1-A7; no TBD | `grep -n "TBD"` finds none |
| AC4 | No library, schema or API shape; SPEC.md, TRACEABILITY.md and specs/INDEX.md not edited; the owner answers are listed below for `p2-15` | `git diff --stat` shows only the feature file and this card |
| AC5 | AC22-AC24 (preview kept unless a previewed part fails the validator; any order change drops it; told before paying), AC20-AC21 (a late or failed preview) | Owner answers Q1-Q3, Q8, Q9 |
| AC6 | AC7: the checklist is not offered on picture-book orders, and is dropped when the type switches to it | Owner answer Q4 |

## Fixes before round 2

| Finding | Reproduced? | Change | Verified by |
|---|---|---|---|
| 1 (High): the sensitive tick after a preview counted as a change that drops it | Yes: AC6 lists the tick among the extras, AC24 drops the preview on any extra changed, AC11 asks for the tick only at payment | AC24: ticking the box, or AC11's confirmation, is not a change; the order keeps its preview. Delegated choice D1 | Feature file AC24; Open questions D1; Traceability AC24 |
| 2 (High): previews still being made were not counted, so the cap of 3 could be passed | Yes: AC18 checked "taken", AC20 counted only a shown preview | AC18: a preview counts from when it is asked for; AC19: 3 counted, shown or still being made, refuses another in any order or tab; AC20/AC21: a failed one is given back. Delegated choice D2 | Feature file AC18-AC21; Open questions D2; Traceability AC18, AC19, AC21 |

Findings 3-8 (Medium, Low) are filed as cards `p2-03-feature-02-order.m1` to `.m6` in `board/todo/`.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-spec.md`'s checklist on 2026-12-23, 1 item fixed (AC18's 5-minute promise contradicted AC20's late preview; AC18 now points to AC20).

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-spec`
- Round 1:

```
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | projects/ebook-generator/specs/features/feature-02-order.md:111 (with :52-55, :70-72, :174) | A1-A3 and AC11 ask for the sensitive tick only at payment, after any preview. AC6 lists that tick among the options a user "may add", and AC7 calls the AC6 list "extras". AC24 drops the preview on any change to "an extra" before paying. So every previewed, unticked order whose topic the check judges sensitive is forced into a change that drops the preview. Nothing in the file says the tick (or the "not sensitive" confirmation) does not count as a change, and owner answer Q2 does not mention the tick. | A user orders "managing type 2 diabetes" unticked and takes a preview (1 of 3 used). At payment, AC11 makes them tick or confirm. If they tick honestly, AC24 tells them the book will not keep the preview. The preview is wasted, and the only way to keep it is to falsely confirm the book is not medical, which works against N7. Read the other way (the tick is not an extra), AC24's "any field" is wrong. A test-writer cannot tell which outcome to test. |
| 2 | High | projects/ebook-generator/specs/features/feature-02-order.md:94-95, :101-102 | AC18 lets a preview start whenever fewer than 3 previews are "taken". AC20 counts a preview only once it is shown, and AC21 never counts a failed one. Nothing says whether a preview still running counts toward the 3, so the R45 cap of "up to 3 a month" is not enforced as written. | An account with 2 previews counted asks for previews of 3 orders at once, in 3 tabs. Each request meets AC18's "fewer than 3 taken". All 3 finish and count, so the account gets 5 free previews this month. Each one includes tier-quality images (Q9), so the cost is real money. No test can be written for "2 counted and 1 running: ask again" because no outcome is given. |
| 3 | Medium | projects/ebook-generator/specs/features/feature-02-order.md:103, :189 | The file never says what a "failed" preview is, or whether a failed attempt is tried again. Owner answer Q3 is recorded as "like a rewrite", and a rewrite (F7) gets up to 3 more attempts within 30 minutes. AC21 ends the preview on any failure. Line 189 sends "what the validator checks in a preview" to feature-04, but SPEC F4's trigger does not include previews, so feature-04 will not cover it. | The first preview attempt crashes at minute 1. One test expects "could not be made" at once; another expects a retry with the preview shown at minute 4. A preview whose chapter 1 has an MCQ with no answer may be shown, with no criterion anywhere saying whether that is allowed. |
| 4 | Medium | projects/ebook-generator/specs/features/feature-02-order.md:176 | A4 ("wholly in credits or wholly by the per-book price") is a pricing choice that needed the owner, not a point with one real answer. SPEC's failure mode lists the options offered; it does not rule out paying part in credits and part in money. | A user with 40 credits orders a 50-credit book. AC27 forces them to buy a pack or pay the full per-book price, with the 40 credits unused. If the owner intended part-payment, AC25-AC27 are wrong and the payment tests are rewritten. |
| 5 | Medium | projects/ebook-generator/specs/features/feature-02-order.md:67-72 | Nothing says what happens when the topic check itself cannot run (it errors or times out). The check gates the price, the preview and payment. | The check is unavailable. One build refuses the order and another lets it through to payment without screening for refused topics (R16) or the sensitive tick (N7). No AC says which is correct. |
| 6 | Medium | projects/ebook-generator/specs/features/feature-02-order.md:111 | AC24 covers an order changed after a preview is shown, not one changed while its preview is still being made. | The user changes the tier at minute 2 of a preview. It is unclear whether the preview is still shown, whether it counts, and whether the paid book keeps it. |
| 7 | Low | projects/ebook-generator/specs/features/feature-02-order.md:13-21, :166 | Departs from factory/templates/feature.md: the INDEX puts Acceptance criteria before User story and adds an "Assumptions" section; the Open questions header reads "owner" instead of "Amit". Card AC1 says the file follows the template. | A script or reader that expects the template's section order or headers finds a different layout. |
| 8 | Low | projects/ebook-generator/specs/features/feature-02-order.md:44-48 | AC5 covers counts outside 24 to the tier's maximum, but not input that is not a whole number. "Data in" says whole number, but no AC tests it. | An entry of "30.5" or "abc" has no specified outcome. |

Notes: Reviewed the card's AC1-AC6, the feature file (242 lines, INDEX present, no TBD, no implementation choice found), SPEC F2/F4/F5/F9/F11, NFRs and glossary, TRACEABILITY R1-R50, KICKOFF §3/§6, HANDOFF decisions and the template. Every F2 step, success state and failure mode, and R7/R15/R16/R24/R25/R33/R45/R46 and N2, map to ACs. Card AC5 and AC6 are addressed (AC7, AC20-AC24).
Not verifiable: the interview itself. The answer labels copied into my context say "Tier and page count" (Q5), "Until they leave the form" (Q6) and "Calendar month" (Q7). The card records "page range" set by the admin, "open and unchanged", and "India time". These may come from the option descriptions; if they do not, AC15 and AC17-AC19 rest on the author's own choices.
No research claims are cited, so the verification files were not loaded.
```
- Round 2:

```
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Low | projects/ebook-generator/specs/features/feature-02-order.md:96-98, :106-107 | Since D2, a preview counts from the moment it is asked for and is given back if it fails (AC21). Nothing says which month gets the preview back when the request and the failure fall in different calendar months (India time). | A preview asked for at 23:58 IST on 31 January fails at 00:28 on 1 February. One test expects February to show 3 previews left; another expects 2, with the give-back applied to February's count. |
| 2 | Low | projects/ebook-generator/specs/features/feature-02-order.md:101-102, :239 | AC19 tells a user who has used all 3 previews that "previews reset on the 1st of next month", but under D2 a preview still being made that fails is given back earlier (AC21). Also, AC20's traceability row cites only N2 and Q3, while its "stays counted" rests on D2. | An account has 2 previews shown and 1 still being made, and asks for a fourth. It is told to wait until the 1st. Ten minutes later the running preview fails and a slot opens, so the message was wrong. A reader following AC20's source cannot find where counting from the request was decided. |

Notes: I checked both round-1 High fixes in the file itself. Finding 1 is fixed: AC24 (lines 117-118) says ticking the box, or giving AC11's confirmation, is not a change. Finding 2 is fixed: AC18-AC21 count a preview from the moment it is asked for, include previews still being made in the cap across orders and tabs, and give a failed one back. D1 and D2 are marked as owner-delegated in Open questions and Traceability, and neither fix introduces a new contradiction.
Also re-checked: every F2 step, success state and failure mode; R7, R11, R15, R16, R24, R25, R33, R45, R46 and N2, N3, N4, N7; card AC5 and AC6; no TBD; no implementation choice; 249 lines with an INDEX; nothing contradicts KICKOFF §3/§6 or HANDOFF's decisions (C6 and R24 narrow the "mandatory" disclaimer).
I did not re-raise round 1's findings 3-8 (cards .m1-.m6).
Not verifiable: the interview, and the delegation itself. D1 and D2 are dated 2026-12-22, but they answer round-1 findings raised on 2026-12-23. I accepted them as the standing delegation your brief describes.
```

## Handoff log

- 2026-12-22 s-Prashants-MacBook-Pro-fad310b9: filed by `p2-01-spec` (AC5).
- 2026-12-22 s-Prashants-MacBook-Pro-fad310b9: load list and AC4 changed by `p2-14` (round 1 finding 13 of `p2-01`).
- 2026-12-22 s-Prashants-MacBook-Pro-fad310b9: AC5 added from `p2-19`'s review (finding 3), as HANDOFF's decision of 2026-12-22 says.
- 2026-12-22 s-Prashants-MacBook-Pro-fad310b9: AC6 added from `p2-19`'s review (finding 6), as HANDOFF's decision of 2026-12-22 says.
- 2026-12-22 s-Prashants-MacBook-Pro-81d7f14d: claimed.
- 2026-12-23 s-Prashants-MacBook-Pro-81d7f14d: `specs/features/feature-02-order.md` written; 9 questions asked of the owner.

### Owner answers for p2-15

To carry into SPEC.md (F2, F11, Glossary) and TRACEABILITY.md; asked with `AskUserQuestion` in this card's interview.

| # | Date | Question | Answer | Touches |
|---|---|---|---|---|
| Q1 | 2026-12-22 | When F4 or F5 would change a previewed part, which wins? | The previewed contents and chapter 1 are kept; page fitting changes only other chapters; only a previewed part that itself fails the validator is regenerated, and the user is told which part changed and why | F2 step 4, F4, F5, R45 |
| Q2 | 2026-12-22 | A previewed order changed before paying | Any change drops the preview: the user is told before paying, the paid book is made whole, the preview taken still counts toward the 3, and a new preview counts as another | F2 step 4, R45 |
| Q3 | 2026-12-22 | A preview that fails or is late | "Taking longer" after 5 minutes; one that fails or is not done at 30 minutes ends, the user is told, and it does not count toward the 3 | F2 step 4, N2, N4 |
| Q4 | 2026-12-22 | The checklist on picture-book orders | Not offered, and dropped if the user switches to that type; R46 stands | F2 step 2, R46 |
| Q5 | 2026-12-22 | What the per-book price depends on | Tier and page range: the admin sets a price per tier per page range; extras and language do not change it | F2 step 3, F11, R7 |
| Q6 | 2026-12-22 | How long a price the user saw holds | While the order is open and unchanged; if the user changes the order or comes back later, the current price is shown again before paying | F2 step 3, F11 success, R7 |
| Q7 | 2026-12-22 | "3 free previews a month": which month | Calendar month, India time | F2 step 4, R45 |
| Q8 | 2026-12-23 | Does the preview's chapter 1 include its extras? | Yes, and the paid book keeps them | F2 step 4, R45 |
| Q9 | 2026-12-23 | Does the preview's chapter 1 include its images? | Yes, at the tier's quality, and the paid book keeps them | F2 step 4, R45, N1 cost |
| D1 (delegated) | 2026-12-22 | After a preview, does ticking the sensitive box, or confirming the book is not sensitive, drop the preview? | owner-delegated 2026-12-22: recommended option: neither is a change; the order keeps its preview. Weighed: (a) not a change (recommended); (b) ask the tick-or-confirm before any preview; (c) the tick drops the preview. Why (a): the tick adds only the disclaimer page, which changes neither the chapter titles nor chapter 1, and a user never gains by confirming falsely (N7); (b) would move SPEC's "before paying" earlier for every order | F2 step 4, R24, R45, N7 |
| D2 (delegated) | 2026-12-22 | When does a preview count toward the 3 a month? | owner-delegated 2026-12-22: recommended option: from when it is asked for; one that fails or is not done at 30 minutes is given back. Weighed: (a) counts on request, failed ones given back (recommended); (b) one preview at a time per account; (c) counts only once shown. Why (a): it holds the cap of R45 against previews asked for side by side, keeps Q3's "a failed one is not counted", and does not make a user wait for one preview to ask for another order's | F2 step 4, R45 |

Wording of Q5-Q7: "page range set by the admin" (Q5), "while the order is open and unchanged" (Q6) and "India time" (Q7)
are from the description of the option the owner chose, shown with it in the question.

- 2026-12-23 s-Prashants-MacBook-Pro-81d7f14d: released to review/ (round 1). AC1-AC4: feature-02-order.md from the template, 29 Given/when/then ACs, 10 error paths, traced, no TBD, SPEC untouched; AC5: AC20-AC24; AC6: AC7; owner answers Q1-Q9 in the handoff log
- 2026-12-23 s-Prashants-MacBook-Pro-81d7f14d: released to in-progress/. round 1 FAIL: fixing findings 1-2 (High)
- 2026-12-23 s-Prashants-MacBook-Pro-81d7f14d: round 1 FAIL; findings 1-2 fixed by delegated choices D1-D2 (the owner's delegation, relayed by the coordinating session); findings 3-8 filed as `.m1`-`.m6`.
- 2026-12-23 s-Prashants-MacBook-Pro-81d7f14d: released to review/ (round 2). round 2: finding 1 fixed in AC24 (D1), finding 2 in AC18-AC21 (D2); Medium/Low filed as m1-m6
- 2026-12-23 s-Prashants-MacBook-Pro-81d7f14d: round 2 PASS; its two Lows filed as `.m7`, `.m8`. D1-D2 are dated 2026-12-22, the day the owner gave the delegation; they were applied on 2026-12-23.
- 2026-12-23 s-Prashants-MacBook-Pro-81d7f14d: released to done/. round 2 PASS
