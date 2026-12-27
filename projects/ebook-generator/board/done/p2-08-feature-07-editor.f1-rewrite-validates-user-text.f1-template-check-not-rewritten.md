---
id: p2-08-feature-07-editor.f1-rewrite-validates-user-text.f1-template-check-not-rewritten
title: Fix surviving finding — template-check-not-rewritten
phase: 2
agent: spec-writer
status: done
modules: []
depends_on: []
repo: knowledge-repo
severity: High
parent: p2-08-feature-07-editor.f1-rewrite-validates-user-text
depth: 2
source: review of p2-08-feature-07-editor.f1-rewrite-validates-user-text round 2, 2026-12-22
created: 2026-12-22
claimed_by: s-Prashants-MacBook-Pro-2e1539d7
claimed_at: 2026-12-22T12:32:04+0530
branch: 
review_round: 1
review_lines: 1
---

# p2-08-feature-07-editor.f1-rewrite-validates-user-text.f1-template-check-not-rewritten — fix surviving finding: template-check-not-rewritten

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

Paste the reviewer's row and its concrete failure from `p2-08-feature-07-editor.f1-rewrite-validates-user-text`'s round-2 verdict,
**unedited**. Rewriting it is how a finding becomes a different, easier problem.

> | 1 | High | specs/features/feature-07-editor.md:110-114 (AC21), 117-121 (AC38), 266, 283 (traces); against specs/features/feature-04-validator.md:40-45 (AC2), 159 (A9), 209 (D1), 212 (D4) | The round-1 fix made a template difference (feature-04 AC14) on any page decide a rewrite. AC21 adds "a page failing a page or file check on any page (its template, or a character it cannot show)", and AC38 says the rewrite "succeeds or fails on ... the page and file checks on every page (AC21), as feature-04 AC2 and A9 say". feature-04 in this copy no longer says that. A9 is withdrawn ("it was a choice, now D4"). AC2 now says "an AC14 difference on a page not rewritten is a warning (D1, D4)", and the delegated choice D4 keeps only the page count and unshowable characters as deciding. So feature-07 contradicts a delegated owner decision and cites a withdrawn assumption. It also takes D4's rejected option (b), "all three decide", credited to no one. AC38 also contradicts itself: its first sentence makes a free check that fails only on the user's part a warning that "does not fail the attempt". AC14 is a free check, yet its last sentence makes template checks on every page decide. Round-1 finding 1 is fixed for AC13 and AC15 (page count, characters), and AC21 agrees with feature-12 AC21. For AC14 it was over-corrected. | (a) The user rewrites chapter 5. In the new files, a page of chapter 7 (not rewritten) differs in spacing from the template. Under feature-04 AC2/D4 this is a warning and the rewrite is delivered. Under feature-07 AC21/AC38 chapter 5 is regenerated twice, the attempt fails, all 4 attempts fail and the credits come back. A test-writer gets opposite expected results for one input. (b) This is the original finding again, in the template check. The user saves chapter 3 past an AC14 warning (feature-07 AC13 allows saving past "any other free check"; R28 does too; D4's rationale names exactly this). Then they pay to rewrite chapter 5. AC21 cannot fix chapter 3's page by regenerating chapter 5, and AC16/AC38 forbid changing chapter 3. So every attempt fails, and no rewrite of that book can ever succeed. The card's AC2 (class walk) does not list this case. |

## Reproduction

```sh
sed -n 108,122p projects/ebook-generator/specs/features/feature-07-editor.md   # AC21, AC38
grep -n "^| D4" projects/ebook-generator/specs/features/feature-04-validator.md
```

Observed 2026-12-22: AC21/AC38 make a template difference on a page not rewritten fail the rewrite; feature-04 AC2 and D4 make it a warning.

## Acceptance criteria

- [x] AC1 — Given the input in the reproduction, when it is run, then the defect
      is gone — shown by AC21 and AC38 saying what feature-04 D4 says: page count and unshowable characters decide on any page; a template difference on a page not rewritten is a warning. Q13 names the D4 limit (round 2 finding 2, Medium).
- [x] AC2 — The **class** is addressed, not only this instance: state where else
      this shape occurs and what was found.
- [x] AC3 — A regression check fails without the fix.

If the finding is disputed, AC1 becomes "determine whether the finding is real,
with evidence"; closing with "it was not, and here is why" is a valid outcome.

### What changed, per criterion

| AC | Change | Checked by |
|---|---|---|
| AC1 | feature-07 AC21: a template difference decides only on the rewritten part's own pages; the page count and a character that cannot be shown decide on any page. AC38: a template difference on a page not rewritten is a warning, like any free check failing only there; the result rests on the rewritten part, the page count and unshowable characters, "as feature-04 AC2, D1 and D4 say". Q13 states D4's limit (round 2 finding 2 of the parent, Medium). Traces cite D4, not the withdrawn A9. No new choice: D4 is feature-04's delegated decision (`p2-05-…f1`) | Read feature-04 AC2 and D4 on `master` (2026-12-22) against AC21, AC38 and Q13: same three deciding causes |
| AC2 | The class: the finding's scenario (b), chapter 3 saved past a template warning, then a chapter 5 rewrite: chapter 3's page is now a warning, so the rewrite can succeed. The same shape in a one-chapter fix is feature-10's (AC13, D1), carried to p2-15 below, not edited here | Walked scenarios (a) and (b) of the finding |
| AC3 | AC38's test "a chapter 7 page off the template after a chapter 5 rewrite: delivered with a warning" fails on the parent's text and passes now | Read the parent's round-2 text of AC21/AC38 (in its verdict) |

## Files to load

| Path | Why |
|---|---|
| `projects/ebook-generator/specs/features/feature-07-editor.md` | the defect |
| `projects/ebook-generator/specs/features/feature-04-validator.md` AC2, D1, D4 | what it must agree with |
| `projects/ebook-generator/board/done/p2-08-feature-07-editor.f1-rewrite-validates-user-text.md` | the parent's round-2 verdict |

## Out of scope

- The parent card's other scope — it passed and is closed.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-spec.md`'s checklist on 2026-12-22, 1 item fixed (AC38's trace still named N5 and A9).

## Review

- Reviewer agent: `reviewer-spec`
- Round 1: 2026-12-22, independent `reviewer-spec` agent, on a pinned copy at 563b6bc

```
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Low | specs/features/feature-07-editor.md:117-122 (AC38); card "What changed" AC3 row | AC38's template clause and its last sentence sit under a Given that needs "V with a part the user wrote that fails a free check ... or that the AI judge would score low". The finding's scenario (a) has no such part: an AI-made chapter 7 page is shifted off its template by a chapter 5 rewrite. The card files its regression test for (a) under AC38. The file still gives one result for (a): AC21 does not fire, and AC18 points to feature-04 AC2, which makes it a warning. | No failure scenario identified. A test-writer may file the scenario (a) test under AC38 with a precondition AC38 does not state. The expected result (delivered with a warning) is the same either way. |
| 2 | Low | specs/features/feature-07-editor.md:224-225, 241 (Q13) | Both places say Q13 was settled "in `p2-05`". The prose at 224-225 names only D1. D4, which narrows D1, was delegated in `p2-05-…f1`, not `p2-05`. The Q13 answer cell does name D4, so the credit is correct. Only the provenance is imprecise. | p2-15 tracing the delegation looks for D4's options in p2-05's handoff log and finds only D1's (answer 5). D4's options are in p2-05-…f1's log, entry 8. |
| 3 | Low | specs/features/feature-07-editor.md:284 | AC38's trace lists R28 twice. | None. This is wording only. |

Notes: I read the card, feature-07 in full (284 lines, INDEX first, no TBD or UNVERIFIED, no implementation choice), and feature-04 in full. I also read the parent card's round 1 and round 2 verdicts, feature-12 AC18-AC24, SPEC F4/F5/F7/F12/N3/N5/N6 and the glossary, TRACEABILITY R28/R47/R49, KICKOFF §3/NFRs, the m1/m2 cards, and p2-05-…f1's D4 record (options a/b/c, "Touches F7, F10, N5", carried to p2-15).
The finding is gone. In scenario (a), AC21 regenerates only on the rewritten part's own template failures, the page count or an unshowable character. AC38 and feature-04 AC2/D4 make the chapter 7 template difference a warning, so the rewrite is delivered. In scenario (b), chapter 3's AC14 difference is on a page not rewritten, so it is a warning, and the chapter 5 rewrite can succeed. AC16, AC18, AC21, AC36 and AC38 give one behaviour. Q13 now states D4's limit, which covers the parent's round-2 Medium.
Card AC1 holds. AC2 holds: scenario (b) is walked, and feature-10's same shape is routed to p2-15 as instructed. AC3 holds: the test fails on the parent's round-2 text ("page and file checks on every page") and passes now. No author choice is credited to the owner or the delegation. The fix follows feature-04 D4 (delegated), and Q13 stays separate from the owner's picks Q1-Q11.
Not new, already carded: (i) AC38's first clause makes a free check failing only on the user's part a warning. Its last sentence makes an unshowable character on any page decide. Feature-04 AC2 uses the same rule-then-exception wording, and the case is reachable only through AC13 vs feature-12 AC23, which is card m2. (ii) Feature-04 AC7 vs AC2/D4 for a previewed chapter 1 that was not rewritten is card p2-05-…f1.f1-previewed-vs-not-rewritten (todo). Feature-07 now follows AC2/D4 and will have to track that card's answer.
(iii) D4's conflict with SPEC N5 ("0 pages differ") and F5's success line is D4's to resolve, and is recorded for p2-15.
Not checked: git history, and whether p2-05-…f1 (which holds D4) has closed on master.
```
- Round 2: pending — fresh

## Handoff log

- 2026-12-22 s-Prashants-MacBook-Pro-2e1539d7: created by split.sh from p2-08-feature-07-editor.f1-rewrite-validates-user-text round 2 (depth 2).
- 2026-12-22 s-Prashants-MacBook-Pro-2e1539d7: claimed.
- 2026-12-22 s-Prashants-MacBook-Pro-2e1539d7: claimed; AC21, AC38, Q13 now follow feature-04 D4. No delegated choice of mine.
  **For p2-15:** Q13 (delegated, p2-05's D1 narrowed by D4) as feature-07 now words it. feature-10 AC13 and its D1 still let
  "every page matching the type's template" decide a one-chapter fix, against feature-04 AC3/D4 (the parent's round-2
  reviewer's note); feature-10 is another session's file, not edited here.
- 2026-12-22 s-Prashants-MacBook-Pro-2e1539d7: released to review/ (round 1). AC1 AC21/AC38/Q13 = feature-04 D4; AC2 scenarios a and b; AC3 AC38 test
- 2026-12-22 s-Prashants-MacBook-Pro-2e1539d7: round 1 PASS (3 Low, filed as m1-m3). Feature-07 must track card `p2-05-…f1.f1-previewed-vs-not-rewritten` (reviewer note ii); D4 vs SPEC N5/F5 is for p2-15 (note iii).
- 2026-12-22 s-Prashants-MacBook-Pro-2e1539d7: released to done/. round 1 PASS
