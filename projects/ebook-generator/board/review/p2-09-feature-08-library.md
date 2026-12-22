---
id: p2-09-feature-08-library
title: "Feature file 08: Keep every version and download its three files"
phase: 2
agent: spec-writer
status: review
modules: []
depends_on: [p2-01-spec, p2-14-spec-leftovers, p2-16-spec-leftovers-2, p2-17-spec-leftovers-3, p2-18-spec-leftovers-4, p2-19-spec-leftovers-5]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-5d7be287
claimed_at: 2026-12-22T10:38:12+0530
branch: 
created: 2026-12-22
review_round: 1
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
- [x] AC3 — Every criterion traces to SPEC.md's R-ids, KICKOFF, a citable research claim, or an owner answer with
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
- Round 1: pending
- Round 2: pending

## Handoff log

- 2026-12-22 s-Prashants-MacBook-Pro-fad310b9: filed by `p2-01-spec` (AC5).
- 2026-12-22 s-Prashants-MacBook-Pro-fad310b9: load list and AC4 changed by `p2-14` (round 1 finding 13 of `p2-01`).
- 2026-12-22 s-Prashants-MacBook-Pro-5d7be287: claimed.
- 2026-12-22 s-Prashants-MacBook-Pro-5d7be287: feature file written; released to review.

### Owner answers for p2-15

All given by the owner on 2026-12-22, in this card's interview; numbered as in the feature file's Open questions.

| # | Answer | Changes in SPEC.md / TRACEABILITY.md |
|---|---|---|
| Q1 | Print-ready = an interior PDF plus a separate wrap-cover PDF (back, spine, front) sized to the page count | R9, F8, glossary "Version" and Scope: four files per version, not three; N3's "print-ready PDF" reads as the interior plus the wrap cover's front and back |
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
- 2026-12-22 s-Prashants-MacBook-Pro-5d7be287: released to review/ (round 1). AC1: feature file covers every F8 step, success, failure, R9/R14/R20/R21/R48, N3/N5; AC2: 28 G/W/T, 8 error paths; AC3: all traced, 16 owner answers, no TBD; AC4: no implementation, SPEC untouched, gaps listed for p2-15
