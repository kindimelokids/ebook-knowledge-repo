---
id: p2-08-feature-07-editor.f1-rewrite-validates-user-text
title: "Fix surviving finding — a rewrite's validator and the user's own text"
phase: 2
agent: spec-writer
status: done
modules: []
depends_on: []
repo: knowledge-repo
severity: High
parent: p2-08-feature-07-editor
depth: 1
source: review of p2-08-feature-07-editor round 2, 2026-12-22
created: 2026-12-22
claimed_by: s-Prashants-MacBook-Pro-2e1539d7
claimed_at: 2026-12-22T11:08:28+0530
branch: 
review_round: 2
review_lines: 1
---

# p2-08-feature-07-editor.f1-rewrite-validates-user-text — fix surviving finding: rewrite-validates-user-text

## INDEX
1. [The finding, verbatim](#the-finding-verbatim) — the contract
2. [Reproduction](#reproduction)
3. [Acceptance criteria](#acceptance-criteria)
4. [Files to load](#files-to-load)
5. [Out of scope](#out-of-scope)
6. [Pre-flight](#pre-flight)
7. [Review](#review)
8. [Handoff log](#handoff-log)

## The finding, verbatim

Paste the reviewer's row and its concrete failure from `p2-08-feature-07-editor`'s round-2 verdict,
**unedited**. Rewriting it is how a finding becomes a different, easier problem.

> | 1 | High | specs/features/feature-07-editor.md:93-95, 99-101, 109-110 (with 80-84) | AC16, AC18 and AC21 contradict each other when V contains a part that fails a check. AC16: a rewrite leaves "every other part of the book as in V" (its only exceptions are AC17 and AC20). AC18: the rewritten version must pass the full validator, AI judge included. AC21: "the failing part is regenerated". AC13 and AC14 make that starting state reachable: a user's own edit gets only the free checks, never the AI judge, and the user may "save anyway" with warnings. N6 also requires every chapter of an AI-rewritten version to score 4 or more. Whether the validator judges the whole version or only the rewritten part has more than one real answer. It was neither asked nor delegated, and the file leaves it open. Round 1 did not raise this, and no carded item covers it. | A user retypes chapter 3 in dense prose and saves it. Only free checks run, or the user saves past a warning. The user then pays for a rewrite of chapter 5. The AI judge scores chapter 3 at 3/5. If the implementer follows AC21, chapter 3 is regenerated, so the user's own text is replaced (against AC16, AC10 and F7's "the app never replaces the user's text"). If the implementer follows AC16, chapter 3 cannot change: all 4 attempts fail, the credits come back, and no rewrite of any chapter of that book can ever succeed. A test-writer cannot write tests for AC16 and AC21 that are both satisfiable, and either build breaks one of them. |

## Reproduction

```sh
sed -n 80,90p projects/ebook-generator/specs/features/feature-07-editor.md    # AC13, AC14: own edits get free checks only, may save past warnings
sed -n 93,112p projects/ebook-generator/specs/features/feature-07-editor.md   # AC16, AC18, AC21
```

Then walk the scenario: V has chapter 3 typed by the user, saved past a readability warning; the user pays
to rewrite chapter 5; the AI judge, run on the whole new version (AC18, N6), scores chapter 3 at 3/5.

Observed 2026-12-22: AC21 regenerates chapter 3 (replacing the user's text, against AC10, AC16 and F7), while
AC16 keeps it as in V, so every attempt fails and no rewrite of that book can succeed. No criterion says
which part of a rewritten version the validator judges.

## Acceptance criteria

- [x] AC1 — Given the reproduction's scenario, when the feature file is read, then it says one behaviour:
      what a rewrite's validator judges (the whole version, or the rewritten part and what AC17 remakes) and
      what happens to a part the user wrote that fails it. It is the owner's choice (spec-interview), or
      "owner-delegated 2026-12-22: recommended option" if the owner's delegation still holds, recorded on this
      card for `p2-15`; AC16, AC18 and AC21 can then all be met at once.
- [ ] AC2 (open in `p2-08-feature-07-editor.f1-rewrite-validates-user-text.f1-template-check-not-rewritten`: the template-check case, round 2 finding 1) — The **class** is addressed, not only this instance: say where else an AI step meets text the user
      wrote that only the free checks saw (a fix of a user-edited version, F10; a paid image swap, AC28; the
      disclaimer page added by AC20), and what was found.
- [x] AC3 — A regression check fails without the fix: a criterion, traced to the answer, whose test passes
      on the reproduction's scenario only under the chosen behaviour.

If the finding is disputed, AC1 becomes "determine whether the finding is real,
with evidence"; closing with "it was not, and here is why" is a valid outcome.

### What changed, per criterion

| AC | Change | Checked by |
|---|---|---|
| AC1 | `specs/features/feature-07-editor.md`: AC18 now says what a rewrite's validator judges (free checks on the whole version, AI judge on the rewritten part and what AC17 remakes); AC21 regenerates only the rewritten part; new AC38 says a part the user wrote is neither judged, regenerated nor changed, and its free-check failure is a warning that does not fail the attempt; AC36 points at AC38. Not a new choice: feature-04's AC2 and D1 ("owner-delegated 2026-12-22: recommended option", made in `p2-05`, on `master` at 158f6ba) already decided it, and this file follows it as Q13 | The reproduction's scenario now has one answer: chapter 3 stays as the user wrote it, the AI judge does not score it, a free readability failure there is a warning, and the chapter 5 rewrite succeeds or fails on chapter 5 and the page count; AC16, AC18, AC21 and AC38 all hold together |
| AC2 | The class, everywhere an AI step meets text only the free checks saw: (1) a fix of a user-edited version (F10): feature-10's answer 5 and D1 leave untouched parts unjudged and unchanged unless the request names them, while whole-book checks (template, disclaimer page) still decide, the same rule as AC21 and AC38 after round 1's fix; (2) a paid image swap (AC28): free checks only, no text is judged or regenerated; (3) a disclaimer page added by the AI judge (AC20): it adds a page and changes no user text; if it pushes the book past N+2, AC21 shortens only the rewritten part; (4) a chapter rewrite remakes that chapter's MCQs and checklist even if the user hand-edited them (Q1, Q2): the user asked for that chapter, so it is the rewritten part, not text the app replaces unasked; (5) check with AI: reports only (AC30). No other instance found | Read feature-04 AC2-AC4, feature-10's owner answers (shared notes, p2-11), feature-07 AC17, AC20, AC28, AC30 |
| AC3 | AC38 is the regression criterion: its test (the reproduction) fails on the round-2 file, where AC21 regenerated "the failing part" of any kind, and passes only under the chosen behaviour | Read AC38 against the round-2 text of AC21 (in the parent's verdict) |

### Fixes before round 2

| Finding | Reproduced? | Change | Verified by |
|---|---|---|---|
| 1 High | Yes: AC38 ended "on its own part and the page count alone", while feature-04 AC2 and A9 (as `p2-05-…f1` left them) make every page or file check on any page decide, and AC18 points at feature-04 AC2: a chapter 7 page off its template, or a character that cannot show, would pass under AC38 and fail under feature-04 | AC38 now ends: the rewrite succeeds or fails on its own part, the page count, and the page and file checks on every page (AC21), as feature-04 AC2 and A9 say. AC21 adds those checks as a cause to regenerate the rewritten part, and "no file with such a page is delivered" (feature-12 AC21). Traceability for AC21 and AC38 cites N3, N5, F12, feature-04 AC13-AC15 and A9. The card's AC2 row (1) names the whole-book checks. No choice: feature-04 already decided it | Walked the finding's scenario: chapter 3 stays as typed (warning only); a chapter 7 page off its template makes AC21 regenerate chapter 5, then the attempt fails, as feature-04 AC2/A9 and feature-12 AC21 say; AC18, AC21 and AC38 agree |

Finding 2 (Medium) is card `p2-08-feature-07-editor.f1-rewrite-validates-user-text.m1-extras-rewrite-chapter-unit`.
The reviewer's note on AC13 against feature-12 AC23 (characters the book cannot show) is card `.m2-unshowable-characters-on-save`.

## Files to load

| Path | Why |
|---|---|
| `projects/ebook-generator/specs/features/feature-07-editor.md` | the defect |
| `projects/ebook-generator/specs/SPEC.md` F4, F7, N6; `specs/TRACEABILITY.md` R28, R29, R49 | the rules it must agree with |
| `projects/ebook-generator/board/done/p2-08-feature-07-editor.md` | the parent's round-2 verdict |

## Out of scope

- The parent card's other scope — it passed and is closed.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-spec.md`'s checklist on 2026-12-22, 1 item fixed (AC36 still said "does not pass the validator" without AC38's limit).

## Review

- Reviewer agent: `reviewer-spec`
- Round 1: 2026-12-22, independent `reviewer-spec` agent, on a pinned copy at e2163ae (an earlier reviewer stopped at the usage limit without a verdict; its partial output does not count)

```
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | specs/features/feature-07-editor.md:115-119 (with 99-102; feature-04-validator.md:40-45, 159; feature-12-languages.md:119-125; feature-10-fixes-refunds.md:71-79) | AC38 is new text from this fix. It ends: "the rewrite succeeds or fails on its own part and the page count alone". feature-04 AC2 says otherwise: "The page count, every failure in the rewritten part, and every page or file check (AC13 to AC15) on any page decide the result". Its A9 says the same: a page or file check failing on a page that was not rewritten "fails a rewrite's ... attempt, not a warning". feature-07's own AC18 says the version "has passed the validator as feature-04 AC2 says", so the file now contradicts itself. feature-10 AC13 lets the whole-book checks (template, disclaimer page) decide. The card's AC2 calls that "the same rule", but AC38 drops those checks. N5 and F12 apply to 100% of versions, and feature-12 AC21 says the user "is never delivered a file with such a page". | Take the reproduction's V: chapter 3 typed by the user and saved past a readability warning. The user pays to rewrite chapter 5. In the new version's files, a page of chapter 7 (shifted by the longer chapter 5) has spacing that differs from the template, or a character that will not show in the fixed-layout EPUB. Under feature-04 AC2/A9 and feature-12 AC21 the attempt fails, the attempts run out and the credits come back. Under feature-07 AC38 the rewrite succeeds, because only "its own part and the page count" decide, and a file breaking N5 or F12 is delivered. A test-writer gets opposite expected results for one input, and whichever way the build goes, it breaks one spec. |
| 2 | Medium | specs/features/feature-07-editor.md:115-119 (with feature-04-validator.md:92-94, 157) | The card's AC2 lists five places where an AI step meets the user's text. It leaves out a rewrite of one chapter's tips, worksheet or QnA when the user typed that chapter's text. AC38 calls the chapter text "a different part", so it is not judged. But feature-04 AC16 and A7 score per chapter, with the extras judged as part of their chapter. | The user retypes chapter 3's text (scored 3/5 if judged), then pays to rewrite chapter 3's tips. If the implementer scores the chapter-with-extras unit (feature-04 AC16, A7), the tips are regenerated with no effect, all 4 attempts fail, and no rewrite of that chapter's extras can ever succeed. This is the original finding again, in a smaller place. feature-07 AC38 text can be read the right way, so Medium. |

Notes: What I read: the fix card, feature-07 in full (281 lines, INDEX first, no TBD, no implementation choices), feature-04, feature-10 AC11-AC13/AC33/D1, feature-12 AC18-AC24, SPEC F4/F5/F7/N3/N5/N6/glossary, TRACEABILITY R28/R29/R47/R49, p2-05's D1 record, and p2-15.
Finding gone for the reproduction itself: yes. I walked the scenario through AC16, AC18, AC21 and AC38. Chapter 3 is kept as typed, the AI judge does not score it, its readability failure is a warning, and only chapter 5 is regenerated. These four criteria now give one behaviour. AC3 holds: AC38's test fails on the round-2 text of AC21 and passes only under this behaviour.
Q13 is credited correctly. p2-05's handoff log answer 5 has (a), (b) and (c), with (a) recommended, and the record keeps the delegation apart from the owner's picks Q1-Q11. No author decision is credited to the owner.
Finding 1's feature-04 text (AC2's page/file clause and A9) comes from `p2-05-…f1`. That card is still in review, but its text is in this pinned copy, and AC18 depends on it.
Not new: SPEC N6 ("each chapter ... on every AI-rewritten version") and F7 ("validated as in F4") still read as judging the whole version. That conflict already came in with feature-04's D1, and the card routes it to p2-15 under that card's AC2.
Outside this fix: feature-07 AC13 ("any other free check" may be saved past) against feature-12 AC23 (an edit with characters the book cannot show cannot be saved).
Not checked: git history and commit 158f6ba, and KICKOFF §3 beyond what the feature files quote.
```
- Round 2: 2026-12-22, independent `reviewer-spec` agent (fresh), on a pinned copy at 74cd1b2

```
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | specs/features/feature-07-editor.md:110-114 (AC21), 117-121 (AC38), 266, 283 (traces); against specs/features/feature-04-validator.md:40-45 (AC2), 159 (A9), 209 (D1), 212 (D4) | The round-1 fix made a template difference (feature-04 AC14) on any page decide a rewrite. AC21 adds "a page failing a page or file check on any page (its template, or a character it cannot show)", and AC38 says the rewrite "succeeds or fails on ... the page and file checks on every page (AC21), as feature-04 AC2 and A9 say". feature-04 in this copy no longer says that. A9 is withdrawn ("it was a choice, now D4"). AC2 now says "an AC14 difference on a page not rewritten is a warning (D1, D4)", and the delegated choice D4 keeps only the page count and unshowable characters as deciding. So feature-07 contradicts a delegated owner decision and cites a withdrawn assumption. It also takes D4's rejected option (b), "all three decide", credited to no one. AC38 also contradicts itself: its first sentence makes a free check that fails only on the user's part a warning that "does not fail the attempt". AC14 is a free check, yet its last sentence makes template checks on every page decide. Round-1 finding 1 is fixed for AC13 and AC15 (page count, characters), and AC21 agrees with feature-12 AC21. For AC14 it was over-corrected. | (a) The user rewrites chapter 5. In the new files, a page of chapter 7 (not rewritten) differs in spacing from the template. Under feature-04 AC2/D4 this is a warning and the rewrite is delivered. Under feature-07 AC21/AC38 chapter 5 is regenerated twice, the attempt fails, all 4 attempts fail and the credits come back. A test-writer gets opposite expected results for one input. (b) This is the original finding again, in the template check. The user saves chapter 3 past an AC14 warning (feature-07 AC13 allows saving past "any other free check"; R28 does too; D4's rationale names exactly this). Then they pay to rewrite chapter 5. AC21 cannot fix chapter 3's page by regenerating chapter 5, and AC16/AC38 forbid changing chapter 3. So every attempt fails, and no rewrite of that book can ever succeed. The card's AC2 (class walk) does not list this case. |
| 2 | Medium | specs/features/feature-07-editor.md:240 (Q13 answer) | Q13's answer still says, with no limit, "a check failing only elsewhere is a warning". AC21 and AC38 make the page count and unshowable characters on any page decide. feature-04's D1 row says "Narrowed by D4", but Q13 leaves that out. The criteria take precedence, so this is Medium. | A test-writer or p2-15 reads Q13 and expects a rewrite with a broken character on a page of chapter 7 to be delivered with a warning. AC21 and feature-12 AC21 fail it. p2-15 carries the unlimited wording into SPEC F7. |

Notes: I read the card in full, feature-07 in full (284 lines, INDEX first, no TBD, no implementation choices), feature-04 in full, feature-12 AC18-AC24, feature-10 AC11-AC13/AC33/D1, SPEC F4/F5/F7/F12/N3/N5/N6 and the glossary, TRACEABILITY R28/R29/R47/R49, p2-05's D1 record, the p2-05-…f1 card (where A9 was withdrawn and D4 delegated), and the m1/m2 cards and p2-15. None of them covers finding 1.
Original finding, with the reproduction's readability scenario: it is gone. AC16, AC18, AC21 and AC38 give one behaviour. Chapter 3 stays as typed, it gets a warning and is not judged, and only chapter 5 is regenerated. AC3 (the regression criterion) holds for that scenario.
Q13 is credited correctly to the delegation through p2-05's D1 (answer 5, options weighed), and kept apart from the owner's picks Q1-Q11. The one choice not credited is the AC14 behaviour in finding 1.
Finding 1 comes from feature-04 changing after this card's round-1 fix: p2-05-…f1 is itself in review, round 2. The pinned copy holds D4, so the file contradicts it as it stands. If p2-05-…f1 were reverted, my grade of finding 1 would change.
Outside this card: feature-10 AC13 (lines 76-79) and D1 also say "every page matching the type's template" decides a one-chapter fix, which conflicts with feature-04 AC3/D4. No card covers this; it should get one.
Not checked: git history (commits 158f6ba, e2163ae), and KICKOFF §3 beyond what the feature files quote.
```

## Handoff log

- 2026-12-22 s-Prashants-MacBook-Pro-2e1539d7: created by split.sh from p2-08-feature-07-editor round 2 (depth 1).
- 2026-12-22 s-Prashants-MacBook-Pro-2e1539d7: claimed.
- 2026-12-22 s-Prashants-MacBook-Pro-2e1539d7: claimed; fixed in feature-07 (AC18, AC21, AC36, new AC38, Q13). Next: review.
  **Owner answers for p2-15:**
  13. Q13 (delegated, not made here): in a rewrite, only the rewritten part (with what a chapter rewrite remakes)
     is judged by the AI judge and may be regenerated; a check failing only on another part, the user's own text
     included, is a warning and does not fail the attempt. "owner-delegated 2026-12-22: recommended option",
     decided in `p2-05` as feature-04's D1. Options weighed there (p2-05's handoff log, answer 5): (a) a warning,
     recommended; (b) regenerate that part too; (c) the rewrite fails. Why (a), as p2-05 gives it: (b) replaces
     the user's own text, which F7 forbids; (c) blocks every later rewrite of a book saved with a warning (R28
     allows that). feature-07 follows it; no new choice was made on this card.
  **Needs for p2-15 (not edited here):** SPEC N6's "on every generated or AI-rewritten version" reads as every
  chapter of a rewritten version; for a rewrite it should be the rewritten part (feature-04 AC2, D1). SPEC F7's
  "validated as in F4" likewise. No other feature file needs a change: feature-04 AC2 and feature-10's D1 agree.
  feature-04's D2 (disclaimer wording in force when the book was ordered) also answers card
  `p2-08-feature-07-editor.m6-disclaimer-wording-version`; feature-07's AC15 should then say so.
- 2026-12-22 s-Prashants-MacBook-Pro-2e1539d7: released to review/ (round 1). AC1 AC18/AC21/AC38 follow feature-04 D1; AC2 class walked (F10, swap, disclaimer, AC17, check); AC3 AC38 regression criterion
- 2026-12-22 s-Prashants-MacBook-Pro-2e1539d7: released to in-progress/. round 1 FAIL: fix finding 1 (High)
- 2026-12-22 s-Prashants-MacBook-Pro-2e1539d7: round 1 FAIL (1 High); fixed AC21, AC38; finding 2 and a note filed as m1, m2.
- 2026-12-22 s-Prashants-MacBook-Pro-2e1539d7: released to review/ (round 2). round 2: finding 1 fixed (AC21, AC38 with feature-04 AC2/A9)

## Review — round 2 outcome: SPLIT

VERDICT: FAIL (round 2). The surviving finding(s) were moved to their own
cards with fresh review loops. This card's remaining scope passed and is
closed — it is **not** parked.

| Surviving finding | Fix card |
|---|---|
| template-check-not-rewritten | `p2-08-feature-07-editor.f1-rewrite-validates-user-text.f1-template-check-not-rewritten` |

See standards/review-loop.md#the-split.
- 2026-12-22 s-Prashants-MacBook-Pro-2e1539d7: round 2 FAIL; split into 1 fix card(s). Remaining scope closed, not parked.
- 2026-12-22 s-Prashants-MacBook-Pro-2e1539d7: round 2 FAIL; split into f1 (depth 2). Round 2 finding 2 (Medium, Q13 lacks the D4 limit) is folded into the split card's AC1, not a separate card. Not carded (another file): feature-10 AC13/D1 vs feature-04 AC3/D4, per the reviewer's note, for p2-15 and the p2-11 session.
- 2026-12-22 s-Prashants-MacBook-Pro-2e1539d7: released to done/. round 2 split into 1 fix card(s)
