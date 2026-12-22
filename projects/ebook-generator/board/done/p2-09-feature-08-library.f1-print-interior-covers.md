---
id: p2-09-feature-08-library.f1-print-interior-covers
title: "Feature 08: whether the front and back covers are also inside the print interior"
phase: 2
agent: spec-writer
status: done
modules: []
depends_on: [p2-09-feature-08-library]
repo: knowledge-repo
severity: High
parent: p2-09-feature-08-library
depth: 1
source: review of p2-09-feature-08-library round 2, 2026-12-22
created: 2026-12-22
claimed_by: s-Prashants-MacBook-Pro-5d7be287
claimed_at: 2026-12-22T11:09:37+0530
branch: 
review_round: 1
review_lines: 1
---

# p2-09-feature-08-library.f1-print-interior-covers — fix surviving finding: print-interior-covers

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

Paste the reviewer's row and its concrete failure from `p2-09-feature-08-library`'s round-2 verdict,
**unedited**. Rewriting it is how a finding becomes a different, easier problem.

> | 1 | High | projects/ebook-generator/specs/features/feature-08-library.md:75-78, 157, 164 (card :57) | The fix for round-1 finding 1 puts the front and back covers inside the print interior, so they are also on the wrap cover (AC15: "the wrap cover repeats the front and back covers"). This is a product choice that has alternatives. The card's own fix row names one: padding with blank pages. Another is changing N3 for the interior, through p2-15. Still, A4 files it under "Assumptions — points with one real answer, stated by the writer, not the owner". It is neither an owner answer nor an owner-delegated choice with the options weighed, as D1 is. It also cites owner Q1 as support. Q1 makes the wrap cover the PDF that holds "back, spine, front" and says nothing about covers inside the interior. This breaks card AC3 ("Anything SPEC.md leaves open is asked of the owner … never guessed") and the router's "Never guess an answer a spec needs". | A user prints a 24-page picture book through KDP. The paperback has the wrap cover outside, then the same front-cover art again as inside page 1, and the back cover with its blurb again as the last inside page. Every printed book from the app has two of each cover, and the owner never chose this. p2-15 then writes "N3's print-ready PDF is the print interior" into SPEC as settled, and feature-05 builds the covers into the interior. If the owner wants covers only on the wrap, the interior layout, N3 and the spine counts all have to be redone. |

## Reproduction

```sh
cd <your clone> && grep -n "A4\|repeats the front and back" projects/ebook-generator/specs/features/feature-08-library.md
```

Observed 2026-12-22: AC15 says the print interior holds every page of the screen PDF, the front and back
covers included, and that "the wrap cover repeats the front and back covers"; A4, under "Assumptions — points
with one real answer", gives that as the writer's assumption. It has alternatives (blank pages to reach
N3's N to N+2 and KDP's 24-page minimum; or changing N3 for the interior through `p2-15`, with R11's 24-page floor
then applying to the interior), none asked of the owner or taken as an owner-delegated choice.

## Acceptance criteria

- [x] AC1 — Given the input in the reproduction, when it is run, then the defect
      is gone — shown by that same reproduction now producing a rule for the covers in the print interior
      traced to an owner answer (`AskUserQuestion`), or, if the owner has delegated, an "owner-delegated
      <date>: recommended option" with the options weighed; A4 is no longer in Assumptions, and AC15, AC18 and
      the file's "For `p2-15`" paragraph agree with the answer (interior page count, KDP's 24-page minimum, N3).
- [x] AC2 — The **class** is addressed, not only this instance: every other writer's assumption in the
      file (A1–A6) is checked for having more than one real answer; any that does is asked (or delegated) the
      same way; state what was found.
- [x] AC3 — A regression check fails without the fix: the reproduction's grep, run on the parent's
      version of the file, shows A4 as an assumption; run on the fixed file, it shows a sourced rule.

If the finding is disputed, AC1 becomes "determine whether the finding is real,
with evidence"; closing with "it was not, and here is why" is a valid outcome.

### What changed, per criterion

| AC | Change | Checked by |
|---|---|---|
| AC1 | `feature-08-library.md` AC15: the print interior has the screen PDF's page count (N to N+2, never under 24), page for page the same except a title page (title, subtitle, author, no cover art) in the front cover's place and a blank page in the back cover's; the covers are printed only on the wrap cover. Recorded as owner-delegated D3 with the options weighed; A4 removed; the "For `p2-15`" paragraph says what N3's print-ready PDF and F5 gain. AC18's 24-page minimum and 301-page margin note agree (the interior's count is the screen PDF's) | the reproduction's grep (no "repeats the front and back", no A4 row); AC15, AC18 and the p2-15 paragraph read together against N3, R11, `book-design` C6.1, C6.7, and feature-04 AC13 on `master` (print-ready PDF N to N+2, unchanged by D3) |
| AC2 | A1–A6 checked. A2 (a remade file needs no AI call: C2, C3) and A3 (a version saved with warnings downloads: R28, F8 "every version … any time") have one answer and stay. A1 (free, unlimited downloads), A5 (a later request restarts the remake) and A6 (what a version shows) had alternatives: now delegated D2, D4, D5, with options weighed; traceability rows AC1, AC8, AC23 cite them | `grep -n "\bA[1456]\b"` finds only the note saying where they went |
| AC3 | Regression: `git show <parent commit>:…/feature-08-library.md \| grep -n "A4\|repeats the front and back"` gives 4 hits (AC15, the A4 row, the p2-15 paragraph, AC15's trace); the same grep on the fixed file gives only the note line naming A4's move | both greps run 2026-12-22 |

**Needs a different feature file (for `p2-15`, not edited here):** feature-05 defines the print title page and
the blank last page that D3 puts in the covers' places, and the wrap cover with its spine (D1). Feature-12's
Urdu books (binding on the right) should say which side of the wrap cover the front is on.

## Files to load

| Path | Why |
|---|---|
| `projects/ebook-generator/specs/features/feature-08-library.md` | the defect |
| `factory/agents/spec-writer.md`, `factory/skills/spec-interview/SKILL.md` | role, the interview rules |
| `projects/ebook-generator/specs/SPEC.md` N3, F5, F8; `specs/TRACEABILITY.md` R9, R11 | what the answer must agree with |
| `projects/ebook-generator/research/book-design.md` C6.1, C6.7 | KDP's page minimum; the cover as its own PDF |
| `projects/ebook-generator/board/done/p2-09-feature-08-library.md` | the parent's round-2 verdict |

## Out of scope

- The parent card's other scope — it passed and is closed.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-spec.md`'s checklist on 2026-12-22, 0 items fixed.

## Review

- Reviewer agent: `reviewer-spec`
- Round 1: PASS (2026-12-22, a fresh `reviewer-spec`, pinned copy at 38f9545)

```
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | projects/ebook-generator/specs/features/feature-12-languages.md:81-85 (vs feature-08-library.md:75-80; card :77-79) | Under D3 the print interior no longer holds a front or back cover; it has a title page and a blank page in their places. Feature-12 AC14 still names "front cover, back cover" among the pages of the print-ready PDF that must be in the book's language. The card's "Needs a different feature file" note lists feature-12 only for which side of the wrap cover the Urdu front goes on, not for this. | A feature-12 test writer opens the print-ready PDF to check that the front cover is in Telugu and finds no cover. Either the test fails on every book, or the builder puts the covers back into the interior and brings back the double covers that D3 removed. The test writer would most likely notice and ask, which is why this is Medium and not a contradiction. |
| 2 | Medium | projects/ebook-generator/specs/features/feature-08-library.md:77 | "Page for page it is the screen PDF, except two" reads as the pages being identical. AC18 gives the print interior bleed (0.125 in on the outer edges) and inner margins sized by page count, and feature-12 AC17 mirrors the inner margin for Urdu. The screen PDF is not required to have either. | A test writer compares each interior page with the matching screen-PDF page and fails every full-bleed page because the page sizes differ. Or the builder adds bleed and gutters to the screen PDF too. The parent's wording "holds every page" had a milder form of the same ambiguity. |
| 3 | Medium | projects/ebook-generator/board/done/p2-09-feature-08-library.md:133, 149; board/todo/p2-15-spec-index.md:8 | The parent's closed p2-15 record still says "N3's print-ready PDF is the print interior, covers included (A4)" in its Q1 row. Only the "A4 (OPEN)" row below it, plus D3 on this card, overrides that. p2-15's `depends_on` does not include this fix card. | A p2-15 author who reads the Q1 row of the parent card, and not the row below it, writes "covers included" into N3, the opposite of D3. Or p2-15 is claimed before this card closes. |

Notes: The finding is gone. AC15 is now traced to "owner-delegated 2026-12-22: recommended option, D3", and its options are weighed in the file (:210) and on the card. A4 is out of Assumptions, and the reproduction grep returns only the note at :166.
AC15, AC18 (at least 24 pages; 301 pages at N+2), AC19 (the spine uses the interior's page count) and the p2-15 paragraph (:217-219) agree with N3, R11, feature-04 AC13 and `book-design` C6.1/C6.4/C6.7, all of which are citable.
AC2 is met: A1, A5 and A6 became D2, D4 and D5, each with its options weighed and traced at AC8, AC23 and AC1. A2 and A3 have one real answer. The SPEC changes are listed on the card for p2-15.
Not checked: the AC3 regression on the parent's version of the file (I had no shell for `git show`); KDP's rules on blank pages, which are not in research. Matters filed as m1-m4 and l1 were not re-raised.
```

- Round 2: pending — fresh

## Handoff log

- 2026-12-22 s-Prashants-MacBook-Pro-5d7be287: created by split.sh from p2-09-feature-08-library round 2 (depth 1).
- 2026-12-22 s-Prashants-MacBook-Pro-5d7be287: claimed.
- 2026-12-22 s-Prashants-MacBook-Pro-5d7be287: fixed (D3), A1/A5/A6 delegated as D2/D4/D5; released to review.

### Owner answers for p2-15

All owner-delegated 2026-12-22 (the owner asked for the recommended option, without waiting); the owner reviews them at the Phase 2 sign-off.

| # | Answer | Options weighed, and why this one | Changes in SPEC.md / TRACEABILITY.md |
|---|---|---|---|
| D3 (delegated) | The print interior has the screen PDF's page count; a title page (title, subtitle, author, no art) replaces the front cover's page and a blank page the back cover's; covers only on the wrap cover | Covers repeated inside (each cover printed twice); covers left out (interior N-2 to N pages, under KDP's 24 at N = 24; N3 and feature-04 AC13 change). Recommended: keeps N3, R11 and KDP's minimum, prints like an ordinary book | N3 ("print-ready PDF" = this interior); F5 gains the print title page and blank last page |
| D2 (delegated) | Downloads are free and unlimited | Per-download charge (against "downloadable any time"); daily cap (may refuse a user their own book). Recommended: matches KICKOFF §3 Book storage | F8 |
| D4 (delegated) | After "not available yet", a later download request starts the remake again | Wait for the admin (the user depends on a person); retry after a set wait (one more timer). Recommended: nothing stays out of reach, no new rule | F8 failure modes |
| D5 (delegated) | Each version shows when it was made and what made it (order, edit, rewrite with AI, fix) | Date only (versions hard to tell apart); user-named versions (an extra field). Recommended: tells versions apart with no new input | F8 steps |
- 2026-12-22 s-Prashants-MacBook-Pro-5d7be287: released to review/ (round 1). AC1: D3 in AC15, A4 gone; AC2: A1/A5/A6 delegated as D2/D4/D5, A2/A3 kept; AC3: grep regression
- 2026-12-22 s-Prashants-MacBook-Pro-5d7be287: round 1 PASS; Mediums 1-3 filed as `p2-09-feature-08-library.f1-print-interior-covers.m1-feature-12-print-covers`, `.m2-interior-vs-screen-pages`, `.m3-p2-15-reads-d3`.
- 2026-12-22 s-Prashants-MacBook-Pro-5d7be287: released to done/. round 1 PASS
