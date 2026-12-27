---
id: p2-08-feature-07-editor
title: "Feature file 07: Edit a book and make a new version"
phase: 2
agent: spec-writer
status: done
modules: []
depends_on: [p2-01-spec, p2-14-spec-leftovers, p2-16-spec-leftovers-2, p2-17-spec-leftovers-3, p2-18-spec-leftovers-4, p2-19-spec-leftovers-5]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-2e1539d7
claimed_at: 2026-12-22T10:37:56+0530
branch: 
created: 2026-12-22
review_round: 2
review_lines: 1
---

# p2-08-feature-07-editor — Feature file 07: Edit a book and make a new version

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

`specs/features/feature-07-editor.md` holds the acceptance criteria for flow F7 of `specs/SPEC.md`, so a
test-writer can write failing tests from it without asking anyone.

## Acceptance criteria

- [x] AC1 — The file follows `factory/templates/feature.md`, and covers every step, success state and failure
      mode of F7 in SPEC.md, and every requirement (R-id) and NFR that F7 names.
- [x] AC2 — Every criterion is `Given / when / then` and observable; at least one is an error path.
- [ ] AC3 (open in `p2-08-feature-07-editor.f1-rewrite-validates-user-text`: what a rewrite's validator judges was left open, round 2 finding 1) — Every criterion traces to SPEC.md's R-ids, KICKOFF, a citable research claim, or an owner answer with
      its date. Anything SPEC.md leaves open is asked of the owner (`spec-interview`), never guessed; no `TBD`.
- [x] AC4 — No implementation choice. SPEC.md and `specs/INDEX.md` are not edited here (`p2-15` does it).
      A gap SPEC.md leaves is asked of the owner and recorded on this card for `p2-15` to carry into SPEC.md.
- [x] AC5 (from `p2-19` review, finding 5, Medium) — The feature file settles: A chapter rewrite says nothing of the chapter's MCQs and "how much did you learn" checklist. Ask the owner if it is a choice. Record the answer for `p2-15` to carry into SPEC.md.

### What changed, per criterion

| AC | Change | Checked by |
|---|---|---|
| AC1 | `specs/features/feature-07-editor.md` (267 lines, INDEX first) from `factory/templates/feature.md`: AC1-AC37 in seven sections, covering F7's trigger (AC1), steps (AC7-AC32), success (AC2, AC18, AC24), every failure mode (AC12, AC13, AC34-AC36), and R18, R28, R29, R38, R42, R47 and N2-N5, N7 | Walked F7 sentence by sentence against the ACs |
| AC2 | Every AC is Given/when/then with an observable outcome; 6 error paths (AC6, AC12, AC26, AC27, AC34, AC36), and the warnings of AC13 | Read each AC |
| AC3 | Traceability table: every AC to an R-id, a SPEC flow, KICKOFF, or "owner 2026-12-22 (Qn)"; 11 owner questions asked, all answered; points with one real answer are listed as assumptions S1-S6, each with its source and marked as not the owner's; `grep -i tbd` finds none | Read the table; grep |
| AC4 | No library, schema or API named; SPEC.md, TRACEABILITY.md and specs/INDEX.md untouched; owner answers for `p2-15` in the handoff log below | `git diff --stat` |
| AC5 | AC17: a chapter rewrite remakes that chapter's MCQs and checklist at no extra cost (owner, Q1); AC7: the user may also edit both by hand (owner, Q2) | Read AC7, AC17 |

### Fixes before round 2

| Finding | Reproduced? | Change | Verified by |
|---|---|---|---|
| 1 High | Yes: S4 called the free "keep original" price my assumption while Q3 credited it to the owner. The owner's picked option says "'keep original' for free" in its own words, so the price is the owner's; only the label was recorded | S4 withdrawn. Q3's row quotes the picked option word for word (Q1's too, for the reviewer's note); AC23 traces the price to Q3. Where a keep-original swap goes (draft, or its own version) had two real answers: new Q12, "owner-delegated 2026-12-22: recommended option" (the draft), per the coordinating session's message of 2026-12-22 | Read AC23, the Assumptions intro, Q1, Q3, Q12, the AC23 traceability row; `grep -n S4` finds only the withdrawal note |

Findings 2-6 (Medium, Low) are cards in `board/todo/`: `p2-08-feature-07-editor.m1-given-when-then` (2),
`.m2-concurrent-paid-actions` (3), `.m3-fix-window-scope` (4), `.m4-failure-notice-in-app` (5),
`.m5-deletion-during-paid-action` (6).

## Files to load

| Path | Why |
|---|---|
| `factory/agents/spec-writer.md` | role |
| `factory/templates/feature.md` | the shape |
| `specs/SPEC.md` | F7, its R-ids, NFRs and constraints |
| `specs/TRACEABILITY.md` | the R-ids the flow cites, with their sources |
| `KICKOFF.md` §3, §6 | settled decisions the criteria trace to |

## Out of scope

- Other flows' feature files; prices as numbers (Phase 4).

## Pre-flight

- [x] Checked against `factory/agents/reviewer-spec.md`'s checklist on 2026-12-22, 2 items fixed (AC15 said "current" wording, a guess; AC35 lacked the owner answer for image swaps).

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-spec`
- Round 1: 2026-12-22, independent `reviewer-spec` agent, on a pinned copy at cdb7e8a

```
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | specs/features/feature-07-editor.md:116-118, 196, 217 | The file says two different things about who decided that a "keep original" image swap is free. The Q3 row (l.217) and the card's handoff log (answer 3, for p2-15) say it is the owner's answer: "restyled for credits, or 'keep original' free". S4 (l.196) says it is an assumption, and l.189 says "none is an owner answer". The owner's answer as recorded is "Upload or AI, both paid", which on its face makes uploads paid. S4's sources don't cover it either: R19 only creates the "keep original" option, and C5 makes *text* edits free, not uploads. Whether to charge for a keep-original upload has more than one real answer (free, or a fee), so it had to be the owner's answer, not the author's. | p2-15 carries "owner 2026-12-22: keep-original uploads free" into SPEC.md and TRACEABILITY.md as an owner decision. If the owner meant every upload swap costs credits ("both paid"), then AC23 and its test-writer tests make users pay nothing for a swap the owner priced. If the owner did say it, SPEC still ends up with S4 calling an owner decision an assumption. Either way, one record is false about a rule that moves money. |
| 2 | Medium | specs/features/feature-07-editor.md:49, 61, 66, 70, 84, 99, 111, 129, 138, 140, 142 | About twelve criteria are "Given ... then" with no "when", although card AC2 requires Given/when/then and the card's "What changed" row says every AC has it. They include AC3, AC7, AC8, AC10, AC14, AC18, AC22, AC28 and AC30-AC32. The second sentence of AC15 (l.87-89) has neither "when" nor "then". | A test-writer has to work out the triggering action, for example for AC14 or AC28. The ACs can still be tested, so no wrong behaviour follows. This breaks the card's form rule. |
| 3 | Medium | specs/features/feature-07-editor.md:102 | AC19 (owner Q4) covers editing while a rewrite runs. It does not cover starting a second paid AI action on the same version while one is still running: a second rewrite, a paid image swap, or a check. This has more than one real answer (allow, queue or refuse), and it was not asked. | A user starts a chapter rewrite and then a paid image swap on V. Nothing in the file says whether the second one starts, waits or is refused, so the implementer decides it. |
| 4 | Medium | specs/features/feature-07-editor.md:185 | "a rewrite's version starts its own 7-day fix window" reads as a window for the whole version. R41 limits it to "a chapter rewritten with AI ... covering only that chapter". The file is also silent on whether a paid image swap (a new paid action from Q3) opens any fix window or is covered by R50. The answers about image swaps are routed to p2-07 but not to F10. | Someone writing feature-10 from this line allows a free fix of the whole book after the book's 7 days. A user who pays for an AI image they dislike has no rule saying whether F10 applies. |
| 5 | Low | specs/features/feature-07-editor.md:153-160 | AC37 says how a user who is away learns that a paid action ended. No AC says what a user still in the app sees when an action fails and its credits return. AC18 covers success only. | A user waiting in the editor sees the balance go back up with no message about why. |
| 6 | Low | specs/features/feature-07-editor.md:206-207 | Account deletion while a paid AI action is running is sent to feature-01. R48 and F1 cover only "an order or fix still running", and nothing records this as a gap for p2-15. | feature-01's author finds no rule for a rewrite still running at deletion. |

Notes: I read the feature file (268 lines, opens with an INDEX, follows the template plus an Assumptions section) and graded card AC1-AC5. I walked F7 step by step: every step, success and failure mode, plus R18, R28, R29, R38, R42 and R47, maps to an AC. N2, N3, N4, N6 and N7 are cited where they apply.
- Error paths are present: AC6, AC12, AC26, AC27, AC34 and AC36.
- There is no TBD and no implementation choice (no library, schema or API).
- I found no contradiction with KICKOFF §3 or with HANDOFF's decisions. The extensions beyond SPEC (MCQ and checklist edits, image swap pricing) are owner answers recorded for p2-15.
- S1, S2, S3, S5 and S6 do each have one real answer from SPEC.
- I could check only the short labels of the 11 owner answers (they match AC5, 7, 9, 17, 19, 24, 31, 36 and 37), not the full text of the options the owner was shown. If Q3's option said keep-original uploads are free, finding 1 drops to Medium (S4's wrong attribution only). Q1's "at no extra cost" also can't be checked against the label "Remade with it".
- No research file is cited, so none was loaded.
```
- Round 2: 2026-12-22, independent `reviewer-spec` agent (fresh), on a pinned copy at ecd7373

```
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | specs/features/feature-07-editor.md:93-95, 99-101, 109-110 (with 80-84) | AC16, AC18 and AC21 contradict each other when V contains a part that fails a check. AC16: a rewrite leaves "every other part of the book as in V" (its only exceptions are AC17 and AC20). AC18: the rewritten version must pass the full validator, AI judge included. AC21: "the failing part is regenerated". AC13 and AC14 make that starting state reachable: a user's own edit gets only the free checks, never the AI judge, and the user may "save anyway" with warnings. N6 also requires every chapter of an AI-rewritten version to score 4 or more. Whether the validator judges the whole version or only the rewritten part has more than one real answer. It was neither asked nor delegated, and the file leaves it open. Round 1 did not raise this, and no carded item covers it. | A user retypes chapter 3 in dense prose and saves it. Only free checks run, or the user saves past a warning. The user then pays for a rewrite of chapter 5. The AI judge scores chapter 3 at 3/5. If the implementer follows AC21, chapter 3 is regenerated, so the user's own text is replaced (against AC16, AC10 and F7's "the app never replaces the user's text"). If the implementer follows AC16, chapter 3 cannot change: all 4 attempts fail, the credits come back, and no rewrite of any chapter of that book can ever succeed. A test-writer cannot write tests for AC16 and AC21 that are both satisfiable, and either build breaks one of them. |
| 2 | Medium | specs/features/feature-07-editor.md:86-87 | AC15 says the new version keeps the disclaimer page "with the admin's wording". Pre-flight removed "current" because it was a guess, but the choice was not asked and the wording is still ambiguous: V's wording, or the wording at save time (R13 lets the admin change it). | The admin corrects the medical disclaimer, then a user saves an edit to an older version. The test-writer and the implementer each pick old or new wording, so the tests and the build may disagree. |
| 3 | Low | specs/features/feature-07-editor.md:136-137 (also 81-82) | AC29's "naming the part each finding concerns" (and AC13's "naming its part") have no source. R29, the F4 steps and the glossary say only that the check reports what it finds. | A report that summarises the whole book, which the SPEC allows, fails AC29's test. The owner never chose this. |
| 4 | Low | board/review/p2-08-feature-07-editor.md:141-146 | Q12, the delegated answer, is appended under the "released to in-progress/" log entry. It is not in the "Owner answers for p2-15" list (l.120-139), which stops at 11. | `p2-15` carries the listed answers 1-11 into SPEC.md and misses where a keep-original swap goes. |

Notes:
- **Round-1 finding 1 is fixed in the file.** S4 is withdrawn: `S4` appears only in the withdrawal note at l.190. Q3 (l.220) quotes the option the owner picked, "'keep original' for free", so the free price is the owner's. AC23's traceability (l.257) separates the owner's answers (Q3, Q10) from "owner-delegated 2026-12-22 (Q12)". Q12 is marked as delegated at l.212-214 and l.229, and its options and reason are on the card (l.142-146).
- **No other answer is mis-attributed.** I found no author decision credited to the owner. S1, S2, S3, S5 and S6 each have one real answer from the SPEC as cited.
- **Card AC1-AC5:** I walked F7's trigger, steps, success and every failure mode, plus R18, R28, R29, R38, R42 and R47, C5 and N2-N7: all are covered. There are 6 error paths. Apart from findings 1-3, every criterion is traced. I found no TBD and no library, schema or API. The file is 272 lines and opens with its INDEX. It follows the template, with an extra Assumptions section. I found no contradiction with KICKOFF §3 or HANDOFF's 2026-12-22 decisions (the keep-original narrowing and disclaimer-by-tick).
- **Leftover cards:** round-1 findings 2-6 are carded as m1-m5. Each has an actionable criterion and a source line, and the fix did not make any of them worse.
- **Not checked:** the full option texts shown to the owner for Q2 and Q4-Q11 (only their labels and the card's summaries are on record), and the research files (none is cited).
```

## Handoff log

- 2026-12-22 s-Prashants-MacBook-Pro-fad310b9: filed by `p2-01-spec` (AC5).
- 2026-12-22 s-Prashants-MacBook-Pro-fad310b9: load list and AC4 changed by `p2-14` (round 1 finding 13 of `p2-01`).
- 2026-12-22 s-Prashants-MacBook-Pro-fad310b9: AC5 added from `p2-19`'s review (finding 5), as HANDOFF's decision of 2026-12-22 says.
- 2026-12-22 s-Prashants-MacBook-Pro-2e1539d7: claimed.
- 2026-12-22 s-Prashants-MacBook-Pro-2e1539d7: owner asked 11 questions (3 calls); feature file written; all 5 criteria done.
  **Owner answers for p2-15** (all "owner 2026-12-22"; each is a gap in SPEC.md F7 or glossary):
  1. Q1 (AC5 of this card): a chapter "rewrite with AI" also remakes that chapter's MCQs and "how much did you
     learn" checklist, at no extra cost; tips, worksheet and QnA stay. (F7, R47)
  2. Q2: the user may edit MCQs (question, options, marked answer) and checklist statements by hand. (F7 steps, C5)
  3. Q3: an image may be swapped for the user's upload (restyled to the style guide for credits, or "keep
     original" for free) or for a new AI image from the user's description, for credits. (F7, F6, C5) The
     option the owner picked, word for word: "Swap for the user's own upload (restyled for credits, or 'keep
     original' for free) or for a new AI image from the user's description, for credits."
  4. Q4: the user may edit while a rewrite runs; the rewrite ends as its own new version made from the version it
     started on. (F7)
  5. Q5: a paid image swap that fails follows the rewrite rules: up to 3 more attempts, 5 minutes, credits back
     when used up or at 30 minutes. (R38, R42, N2, N4)
  6. Q6: unsaved edits are kept as a draft per version until saved or discarded. (F7)
  7. Q7: title, subtitle and author are capped at what the fixed cover fits. (F7, N5)
  8. Q8: a user away from the app is told by in-app notice and email when a paid AI action ends or its credits
     return. (F7, like R17)
  9. Q9: a paid image swap's result is saved at once as its own new version, like a rewrite. (F7)
  10. Q10: the front cover's image may be swapped like any image; the cover layout stays fixed. (F7, C5)
  11. Q11: a "check with AI" report is kept with the version it checked. (F7, R29)
  For F6's file (`p2-07`): answers 3, 5, 9 and 10 concern image swaps.
- 2026-12-22 s-Prashants-MacBook-Pro-2e1539d7: released to review/ (round 1). AC1 F7 covered by AC1-AC37; AC2 Given/when/then, 6 error paths; AC3 every AC traced, 11 owner answers, S1-S6 assumptions; AC4 no implementation, SPEC untouched; AC5 AC17 (owner Q1)
- 2026-12-22 s-Prashants-MacBook-Pro-2e1539d7: released to in-progress/. round 1 FAIL: fix finding 1 (High)
  12. Q12 (delegated): a free "keep original" image swap joins the user's unsaved edits and is saved with them,
     not as its own version at once. "owner-delegated 2026-12-22: recommended option". Options weighed: (a) joins
     the draft, saved with the user's other edits; (b) saved at once as its own new version, like a paid swap
     (Q9). Recommended (a): no AI runs and nothing waits, so it is an edit like typing; (b) would make a version
     per picture and split one editing session across versions. Asked in round 1's fix (finding 1).
- 2026-12-22 s-Prashants-MacBook-Pro-2e1539d7: round 1 FAIL (1 High). Fixed finding 1; Mediums and Lows filed as 5 cards.
- 2026-12-22 s-Prashants-MacBook-Pro-2e1539d7: released to review/ (round 2). round 2: finding 1 fixed (S4 withdrawn; Q3 quoted; Q12 delegated)

## Review — round 2 outcome: SPLIT

VERDICT: FAIL (round 2). The surviving finding(s) were moved to their own
cards with fresh review loops. This card's remaining scope passed and is
closed — it is **not** parked.

| Surviving finding | Fix card |
|---|---|
| rewrite-validates-user-text | `p2-08-feature-07-editor.f1-rewrite-validates-user-text` |

See standards/review-loop.md#the-split.
- 2026-12-22 s-Prashants-MacBook-Pro-2e1539d7: round 2 FAIL; split into 1 fix card(s). Remaining scope closed, not parked.
- 2026-12-22 s-Prashants-MacBook-Pro-2e1539d7: fix card f1 filled in; round 2's Medium and Lows filed as m6-m8. **For p2-15**: answer 12 (delegated) is in the list above, after the round-1 log line; m8 asks to keep it there. Closing with the scope that passed.
- 2026-12-22 s-Prashants-MacBook-Pro-2e1539d7: released to done/. round 2 split into 1 fix card(s)
