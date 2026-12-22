---
id: p2-09-feature-08-library
title: "Feature file 08: Keep every version and download its three files"
phase: 2
agent: spec-writer
status: done
modules: []
depends_on: [p2-01-spec, p2-14-spec-leftovers, p2-16-spec-leftovers-2, p2-17-spec-leftovers-3, p2-18-spec-leftovers-4, p2-19-spec-leftovers-5]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-5d7be287
claimed_at: 2026-12-22T10:38:12+0530
branch: 
created: 2026-12-22
review_round: 2
review_lines: 1
---

# p2-09-feature-08-library — Feature file 08: Keep every version and download its three files

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

`specs/features/feature-08-library.md` holds the acceptance criteria for flow F8 of `specs/SPEC.md`, so a
test-writer can write failing tests from it without asking anyone.

## Acceptance criteria

- [x] AC1 — The file follows `factory/templates/feature.md`, and covers every step, success state and failure
      mode of F8 in SPEC.md, and every requirement (R-id) and NFR that F8 names.
- [x] AC2 — Every criterion is `Given / when / then` and observable; at least one is an error path.
- [ ] AC3 — (broken by round 2 finding 1, moved to `p2-09-feature-08-library.f1-print-interior-covers`: A4, the covers inside the print interior, is a choice stated as an assumption) Every criterion traces to SPEC.md's R-ids, KICKOFF, a citable research claim, or an owner answer with
      its date. Anything SPEC.md leaves open is asked of the owner (`spec-interview`), never guessed; no `TBD`.
- [x] AC4 — No implementation choice. SPEC.md and `specs/INDEX.md` are not edited here (`p2-15` does it).
      A gap SPEC.md leaves is asked of the owner and recorded on this card for `p2-15` to carry into SPEC.md.

### What changed, per criterion

| AC | Change | Checked by |
|---|---|---|
| AC1 | `specs/features/feature-08-library.md` (234 lines, INDEX first) from `factory/templates/feature.md`: 28 criteria for F8's trigger, steps (every version kept, three formats, reflowing and fixed EPUB, ownership), success and both failure modes (file not served, account deletion), with R9, R14, R20, R21, R48, N3, N5 | each F8 sentence of SPEC.md mapped to AC1–AC28 in the file's Traceability table |
| AC2 | Every criterion is Given / when / then; 8 error paths (AC10–AC12, AC20, AC22, AC23, AC26, AC27) | read through the Acceptance criteria section |
| AC3 | Traceability table: every AC to SPEC R-ids, KICKOFF §3, `book-design` C6.2, C6.4, C6.5, C6.7, C7.1, C7.2 (safe form) or an owner answer of 2026-12-22 (Q1–Q16, 16 questions in 5 `AskUserQuestion` calls); 6 writer's assumptions stated as such (A1–A6); no `TBD` | `grep -i tbd` empty; claims checked in `research/INDEX.md` (citable list) and `verification-book-design.md` |
| AC4 | No library, schema or API named; SPEC.md, TRACEABILITY.md and `specs/INDEX.md` untouched; the gaps the answers open in SPEC.md (R9's file count, N3's print rule, F11, F1, roles) listed in the file's "For `p2-15`" paragraph and below | `git diff --stat` shows only the feature file and this card |

### Fixes before round 2

| Finding | Reproduced? | Change | Verified by |
|---|---|---|---|
| 1 (High) interior N-2 pages, under KDP's 24 | Yes: old A4 took both covers out of the interior, so a 24-page order gave a 22-page interior, and AC18 had no page minimum | A4 and AC15: the print interior holds every page of the screen PDF, covers included (N3 already gives the print-ready PDF N to N+2 pages, so this is an assumption from SPEC, not a new choice; padding with blank pages was the only alternative that also keeps N3, and adds pages nobody ordered); AC18 adds "at least 24 pages (KDP's minimum)"; AC19's spine uses the interior's page count | AC15, AC18, A4 read against SPEC N3, R11 and `book-design` C6.1; AC18's 301-page margin note now agrees with A4 |
| 2 (High) p2-15 list misses F3 and F7 | Yes: `grep -n "three files" specs/SPEC.md` gives Scope (l.30), F3 step 4 (l.82), F7 Success (l.131) and the glossary (l.256); only some were listed | The file's "For `p2-15`" paragraph and Q1's row below now list Scope, R9, F3 step 4, F7 Success, F8 and the glossary | the same grep, every hit listed |
| 3 (High) spine text not ruled | Yes: AC19 cited C6.4 but said nothing about spine text, and F5 knows only a front and back cover | AC19: title and author on the spine from 80 interior pages, no spine text below (owner-delegated 2026-12-22, D1); F5's gain of the wrap cover and spine listed for `p2-15` | AC19 against `book-design` C6.4 (79 / more than 79 / Cover Creator 80); D1 recorded in the file and below |

Medium and Low findings 4 to 8 are cards in `board/todo/`: `p2-09-feature-08-library.m1-small-text-black-vs-template`,
`.m2-bleed-whole-file`, `.m3-kdp-ink-for-spine`, `.m4-wrap-cover-stored-or-made`, `.l1-link-expiry-mid-download`.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/spec-writer.md` | role |
| `factory/templates/feature.md` | the shape |
| `specs/SPEC.md` | F8, its R-ids, NFRs and constraints |
| `specs/TRACEABILITY.md` | the R-ids the flow cites, with their sources |
| `KICKOFF.md` §3, §6 | settled decisions the criteria trace to |
| `research/book-design.md` C6.1, C6.5, C7.1, C7.2 | the research rows F8 cites; read the matching `verification-*.md` verdicts |

## Out of scope

- Other flows' feature files; prices as numbers (Phase 4).

## Pre-flight

- [x] Checked against `factory/agents/reviewer-spec.md`'s checklist on 2026-12-22, 1 item fixed (AC18's inner margin missed KDP's 0.625 in for a 300-page order delivered at 301 or 302 pages).

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-spec`
- Round 1: FAIL (2026-12-22, `reviewer-spec`, pinned copy at 4a9c913)

```
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | projects/ebook-generator/specs/features/feature-08-library.md:75-77, 85-90, 161 | AC15 and A4 take the front and back covers out of the print interior, so a version of N to N+2 pages has an interior of N-2 to N pages. R11's 24-page floor comes from KDP's 24-page minimum (C6.1, the source TRACEABILITY.md gives for R11). AC18's list of rules has no page-count minimum, but the file says the print files meet KDP's rules (Q2). This interior page count is not listed for p2-15 (R11, N3). AC18's own note ("a 300-page order can reach [301] at N+2") counts the interior as N+2, which A4 contradicts. | A user orders a 24-page picture book and it is delivered at 24 pages. Its print interior has 22 pages, under KDP's 24-page minimum, so KDP refuses the upload. Every AC18 test still passes because no listed check covers the page count. |
| 2 | High | projects/ebook-generator/specs/features/feature-08-library.md:198-201 (and the card's "Owner answers for p2-15", Q1) | The list of divergences for p2-15 is incomplete. It names R9, F8, the glossary "Version" and Scope (in the card) for the change from three files to four. It leaves out SPEC.md F3 step 4 ("All three files are made (F8)", SPEC.md:82) and F7 Success ("a new version, with its three files", SPEC.md:131). | p2-15 edits only what is listed, and the signed-off SPEC still says three files in F3 and F7 but four in R9 and F8. The feature-03 writer follows F3 and makes three files at generation, with no wrap cover. Every first wrap-cover download then fails to be served and falls into AC22's remake path. |
| 3 | High | projects/ebook-generator/specs/features/feature-08-library.md:91-94, 167-168 | AC19 cites `book-design` C6.4 but leaves out its spine-text rule: KDP prints spine text only on books of more than 79 pages (or at least 79). Nothing assigns what goes on the spine. Out of scope sends layout to feature-05, but SPEC F5 knows only a front and a back cover, and F5 is not on the p2-15 list. | Basic books have at most 50 pages. If the wrap cover carries the title on the spine, as covers usually do, KDP refuses the cover of every Basic book. AC19's tests (spine width, bleed, CMYK, fonts, ppi) still pass, so the defect ships. |
| 4 | Medium | projects/ebook-generator/specs/features/feature-08-library.md:85-88 | "All text of 24 pt or below in 100% black" applies C6.5 to colour-only print files (Q15). N5 requires the PDFs to match the type template's colours, and AC14 and AC15 require the same pages in every file. This limit on feature-05's templates is not flagged to feature-05 or to p2-15. | A template with coloured 10 to 18 pt text (tip labels, picture-book text) either fails AC18 in the print interior or fails N5 and AC15 if the colour is dropped from the print file only. |
| 5 | Medium | projects/ebook-generator/specs/features/feature-08-library.md:88-90 | Bleed applies "where art reaches the page edge" on each page, and the margins apply "on every side". KDP advises bleed on the whole file when any page has art to the edge (C6.3, safe form), and the text does not say whether the margin applies to art at the edge. | A test writer either requires bleed only on full-bleed pages, which gives mixed page sizes that KDP refuses, or fails every full-bleed picture-book page on the 0.5 in margin. |
| 6 | Medium | projects/ebook-generator/specs/features/feature-08-library.md:91-94, 194 | "Colour on white paper" does not settle KDP's rule, because KDP offers both standard colour and premium colour (C6.1). Whether their spine rules differ is UNVERIFIED in research. The text also does not say which count the spine uses: the version's pages or the interior's (N-2). | The builder and the test writer pick different inks or page counts, and a user who uploads to KDP gets a spine width that does not match their KDP setup. |
| 7 | Medium | projects/ebook-generator/specs/features/feature-08-library.md:91, 146-149; card Q1 | The printer is chosen at download, so each version can have two wrap covers (KDP and IngramSpark). The file says "four files", and the text does not say whether both covers are stored, or whether a cover is made when it is asked for. | The feature-03 or feature-08 builder cannot tell which files generation must make and store. AC22's "stored file of a format" is ambiguous for the cover. |
| 8 | Low | projects/ebook-generator/specs/features/feature-08-library.md:58-60 | "Downloads the file for 15 minutes" does not say whether a download that starts before the 15 minutes end but finishes after them must complete. | A large colour PDF started at minute 14 may be cut off, and the tests cannot tell whether that is right. |

Notes: I reviewed the feature file (AC1 to AC28, states, data, A1 to A6, out of scope, Q1 to Q16, traceability) against SPEC F8, R9/R14/R20/R21/R48, N3, N5, TRACEABILITY.md, KICKOFF §3 and §6, `book-design` C6.1 to C6.7, C7.1 and C7.2, its verification file and the citable list in research/INDEX.md. Every criterion is Given/When/Then, there are 8 error paths, I found no TBD and no implementation choice, every citation is to a CONFIRMED claim or to C7.2's safe form, and every F8 step, success state and failure mode is covered. The owner answers are treated as decisions. Findings 1 to 3 are about consequences of those answers (and of assumption A4) that are neither handled nor listed for p2-15. I could not check KDP's actual spine and ink rules, which are outside research. Finding 6 is Medium for that reason.
```

- Round 2: FAIL (2026-12-22, a fresh `reviewer-spec`, pinned copy at 84cb233)

```
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | projects/ebook-generator/specs/features/feature-08-library.md:75-78, 157, 164 (card :57) | The fix for round-1 finding 1 puts the front and back covers inside the print interior, so they are also on the wrap cover (AC15: "the wrap cover repeats the front and back covers"). This is a product choice that has alternatives. The card's own fix row names one: padding with blank pages. Another is changing N3 for the interior, through p2-15. Still, A4 files it under "Assumptions — points with one real answer, stated by the writer, not the owner". It is neither an owner answer nor an owner-delegated choice with the options weighed, as D1 is. It also cites owner Q1 as support. Q1 makes the wrap cover the PDF that holds "back, spine, front" and says nothing about covers inside the interior. This breaks card AC3 ("Anything SPEC.md leaves open is asked of the owner … never guessed") and the router's "Never guess an answer a spec needs". | A user prints a 24-page picture book through KDP. The paperback has the wrap cover outside, then the same front-cover art again as inside page 1, and the back cover with its blurb again as the last inside page. Every printed book from the app has two of each cover, and the owner never chose this. p2-15 then writes "N3's print-ready PDF is the print interior" into SPEC as settled, and feature-05 builds the covers into the interior. If the owner wants covers only on the wrap, the interior layout, N3 and the spine counts all have to be redone. |

Notes: Round-1 finding 1 is fixed as a page-count defect: the interior is now N to N+2 pages and never under 24 (AC15, and AC18 adds the 24-page minimum). But the way it was fixed brings in finding 1 above.
Round-1 finding 2 is fixed. The file's "For p2-15" paragraph (lines 207-212) and card Q1 list Scope l.30, F3 step 4 l.82, F7 Success l.131, F8 and the glossary's "Version" l.256, which is every "three files" hit in SPEC.md. Card Q2 covers the glossary's "print-ready PDF" entry.
Round-1 finding 3 is fixed. AC19 puts the title and author on the spine from 80 interior pages and no spine text below 80. D1 is marked owner-delegated, with the options weighed in the file (line 205) and on the card (line 134), and F5 is listed for p2-15.
Medium and Low cards m1-m4 and l1 were not re-raised. Every citation (C6.1, C6.2, C6.4, C6.5, C6.7, C7.1, and C7.2 in its safe form) is citable, and I found no TBD.
Not verified: IngramSpark's own spine-text threshold is not in research, so whether D1's 80 pages also meets IngramSpark's rule (Q2) cannot be checked.
```


## Handoff log

### Owner answers for p2-15

Q1–Q16 given by the owner on 2026-12-22 in this card's interview, numbered as in the feature file's Open questions; D1 owner-delegated (the recommended option, taken after the owner's delegation of 2026-12-22).

| # | Answer | Changes in SPEC.md / TRACEABILITY.md |
|---|---|---|
| Q1 | Print-ready = an interior PDF plus a separate wrap-cover PDF (back, spine, front) sized to the page count | Scope, R9, F3 step 4, F7 Success, F8, glossary "Version": four files per version, not three; N3's "print-ready PDF" is the print interior, covers included (A4); F5 gains the wrap cover and its spine |
| Q2 | The print files meet both KDP's and IngramSpark's file rules (not Pothi's) | R9's sources; glossary "Screen PDF / print-ready PDF" |
| Q3 | A book refunded as unfixable stays in My Library, every version downloadable, marked "refunded" | F8, F10 / R12 |
| Q4 | A user may delete a whole book (all versions and files) after confirming it cannot be undone; never a single version | F8; Users and roles (User); R14 |
| Q5 | My Library also lists orders being made (link to progress), refunded failed orders (nothing to download) and free previews (screen PDF only) | F8 Steps |
| Q6 | A file that cannot be served is made again within 5 minutes, in-app notice, no email, no charge; up to 3 more attempts; then the user is told it is not available and the admin view lists it | F8 Failure modes; F11 (a new admin list) |
| Q7 | No file mentions the app: no watermark, logo, "made with" line or copy protection | R21 |
| Q8 | Deleting a book while a fix, rewrite or check with AI runs is refused until it ends by its own rules | F8 |
| Q9 | Only the signed-in owner starts a download; the link it gives expires | F8 |
| Q10 | An order still being generated cannot be deleted until delivered or refunded | F8 |
| Q11 | Deleting a delivered book returns nothing, and its open fix windows end (as R48) | F8; R48 |
| Q12 | A download link lasts 15 minutes | F8 |
| Q13 | A remade file ends, ready or reported, at the latest 30 minutes after the request | F8; N4 could name it |
| Q14 | The wrap cover's spine: the user picks KDP or IngramSpark at download; that printer's rule, colour on white paper | F8 |
| Q15 | Print files are for colour printing only | F8; Scope |
| Q16 | The admin may download any user's version files from the admin view, with the same 15-minute links | F11 / R23 |
| A4 (OPEN) | Not an answer: whether the front and back covers are also inside the print interior is open on `p2-09-feature-08-library.f1-print-interior-covers`. `p2-15` must not carry A4 or "N3's print-ready PDF is the print interior" into SPEC.md until that card closes | N3, F5, F8 |
| D1 (delegated) | Wrap-cover spine: title and author when the print interior has 80 pages or more, no spine text below 80. Weighed: no spine text ever (simplest, thick books look bare); spine text from 79 pages (refused under KDP's "more than 79" wording). Recommended because 80 meets every KDP wording and its Cover Creator (`book-design` C6.4). Taken as "owner-delegated 2026-12-22: recommended option" after the owner's delegation relayed by the coordinating session | F5 (the cover), F8 |

- 2026-12-22 s-Prashants-MacBook-Pro-fad310b9: filed by `p2-01-spec` (AC5).
- 2026-12-22 s-Prashants-MacBook-Pro-fad310b9: load list and AC4 changed by `p2-14` (round 1 finding 13 of `p2-01`).
- 2026-12-22 s-Prashants-MacBook-Pro-5d7be287: claimed.
- 2026-12-22 s-Prashants-MacBook-Pro-5d7be287: feature file written; released to review.
- 2026-12-22 s-Prashants-MacBook-Pro-5d7be287: released to review/ (round 1). AC1: feature file covers every F8 step, success, failure, R9/R14/R20/R21/R48, N3/N5; AC2: 28 G/W/T, 8 error paths; AC3: all traced, 16 owner answers, no TBD; AC4: no implementation, SPEC untouched, gaps listed for p2-15
- 2026-12-22 s-Prashants-MacBook-Pro-5d7be287: released to in-progress/. round 1 FAIL: fixing 3 High
- 2026-12-22 s-Prashants-MacBook-Pro-5d7be287: round 1 FAIL (3 High); fixed, 5 Medium/Low cards filed; released for round 2.
- 2026-12-22 s-Prashants-MacBook-Pro-5d7be287: released to review/ (round 2). round 1 findings 1-3 fixed (Fixes before round 2); Medium/Low filed as 5 cards

## Review — round 2 outcome: SPLIT

VERDICT: FAIL (round 2). The surviving finding(s) were moved to their own
cards with fresh review loops. This card's remaining scope passed and is
closed — it is **not** parked.

| Surviving finding | Fix card |
|---|---|
| print-interior-covers | `p2-09-feature-08-library.f1-print-interior-covers` |

See standards/review-loop.md#the-split.
- 2026-12-22 s-Prashants-MacBook-Pro-5d7be287: round 2 FAIL; split into 1 fix card(s). Remaining scope closed, not parked.
- 2026-12-22 s-Prashants-MacBook-Pro-5d7be287: released to done/. round 2 split into 1 fix card(s)
