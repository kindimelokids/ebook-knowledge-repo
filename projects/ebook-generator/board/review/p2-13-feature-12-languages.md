---
id: p2-13-feature-12-languages
title: "Feature file 12: Use the app and its books in nine languages"
phase: 2
agent: spec-writer
status: review
modules: []
depends_on: [p2-01-spec, p2-14-spec-leftovers, p2-16-spec-leftovers-2, p2-17-spec-leftovers-3, p2-18-spec-leftovers-4, p2-19-spec-leftovers-5]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-80319b02
claimed_at: 2026-12-22T10:39:19+0530
branch: 
created: 2026-12-22
review_round: 1
review_lines: 1
---

# p2-13-feature-12-languages — Feature file 12: Use the app and its books in nine languages

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
   - [What changed, per criterion](#what-changed-per-criterion)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

`specs/features/feature-12-languages.md` holds the acceptance criteria for flow F12 of `specs/SPEC.md`, so a
test-writer can write failing tests from it without asking anyone.

## Acceptance criteria

- [x] AC1 — The file follows `factory/templates/feature.md`, and covers every step, success state and failure
      mode of F12 in SPEC.md, and every requirement (R-id) and NFR that F12 names.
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
| `specs/SPEC.md` | F12, its R-ids, NFRs and constraints |
| `specs/TRACEABILITY.md` | the R-ids the flow cites, with their sources |
| `KICKOFF.md` §3, §6 | settled decisions the criteria trace to |
| `research/competitors.md` C5.2 | the research rows F12 cites; read the matching `verification-*.md` verdicts |

## Out of scope

- Other flows' feature files; prices as numbers (Phase 4).

## What changed, per criterion

| AC | Change | Checked by |
|---|---|---|
| AC1 | `specs/features/feature-12-languages.md` (235 lines) from `factory/templates/feature.md`: INDEX, user story, 29 criteria, states, data, out of scope, open questions, traceability. Covers F12's trigger (AC1–AC4, AC11), steps (AC5–AC9, AC14, AC17), success (AC7, AC18, AC19) and failure mode (AC21), R4 (AC11–AC17), R5 (AC1–AC8, AC27) and N5 (AC19); also N3 (AC20), N1 (AC28), N6 (AC29) | reading F12 in SPEC.md line by line against the file |
| AC2 | Every criterion is Given / when / then; error paths AC21–AC24 | grep of `- **AC` lines |
| AC3 | Traceability table maps every AC to R-ids, SPEC flows, `competitors` C5.2/C5.4 (CONFIRMED in `verification-competitors.md`), `book-design` C7.2, or owner 2026-12-22; ten owner answers asked with `AskUserQuestion` (below); points with one real answer marked "Assumption"; no `TBD` | `grep -n TBD` empty; Open questions table |
| AC4 | No library, schema or API named; fonts, checks and storage left to Phase 4 ADRs (Out of scope). SPEC.md, TRACEABILITY.md, specs/INDEX.md not edited; the gaps for `p2-15` are listed in the handoff log | `git diff --stat` shows only the feature file and this card |

## Pre-flight

- [x] Checked against `factory/agents/reviewer-spec.md`'s checklist on 2026-12-22, 4 items fixed (status set back to
      `draft`; AC21's fix path named R39/R41/R50; AC24's trace marked as an assumption; AC17's page order made observable).

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-spec`
- Round 1: pending
- Round 2: pending

## Handoff log

- 2026-12-22 s-Prashants-MacBook-Pro-fad310b9: filed by `p2-01-spec` (AC5).
- 2026-12-22 s-Prashants-MacBook-Pro-fad310b9: load list and AC4 changed by `p2-14` (round 1 finding 13 of `p2-01`).
- 2026-12-22 s-Prashants-MacBook-Pro-80319b02: claimed.
- 2026-12-22 s-Prashants-MacBook-Pro-80319b02: wrote `specs/features/feature-12-languages.md`; to review.

  **Owner answers for p2-15** (all "owner 2026-12-22", asked by this card; carry into SPEC.md and TRACEABILITY.md):
  1. Urdu books are fully right to left: text, mirrored layout and page order; binding on the right in the
     print-ready PDF; the EPUB turns pages right to left (feature AC17; F12, R4).
  2. A user's edit holding characters the book's language cannot show cannot be saved; the editor names them.
     Narrows R28 (AC23; F7, F12).
  3. Books in the eight Indian languages write technical terms in the book's script, the English term optionally
     in brackets; a whole sentence or paragraph in English fails the free checks (AC15, AC22; F4).
  4. Digits 0 to 9 in every language, in books and on screens (AC9).
  5. A visitor's language is the browser's if one of the nine, else English; a switcher on every page; the choice
     carries into sign-up and stays changeable (AC1–AC4; F1, R5).
  6. Disclaimer wording: the admin writes it once, the app translates it into the other eight, the admin approves
     or edits each; used only once approved (AC25, AC26; R13, F11, N7).
  7. Screens and emails: one fluent reader per language reads them all and signs off before launch (AC27; R5).
  8. A book's price does not depend on its language (AC12; R7, F2).
  9. Urdu books use the Nastaliq style (AC17).
  10. N1's ≤ ₹10 for a 50-page Basic book holds in each of the nine languages, measured in each in Phase 4 (AC28;
      N1, R34).

  Also for `p2-15`: the glossary may want "app language" and "book language" (defined at the top of the feature file).
- 2026-12-22 s-Prashants-MacBook-Pro-80319b02: released to review/ (round 1). AC1: feature-12-languages.md covers F12 trigger/steps/success/failure, R4, R5, N5; AC2: 29 Given/when/then, error paths AC21-AC24; AC3: traceability per AC, ten owner answers 2026-12-22, no TBD; AC4: no implementation, SPEC not edited, owner answers listed for p2-15
