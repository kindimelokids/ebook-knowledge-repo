---
id: p2-07-feature-06-images
title: "Feature file 06: Make and place images in one style"
phase: 2
agent: spec-writer
status: review
modules: []
depends_on: [p2-01-spec, p2-14-spec-leftovers, p2-16-spec-leftovers-2, p2-17-spec-leftovers-3, p2-18-spec-leftovers-4, p2-19-spec-leftovers-5]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-41ad84a8
claimed_at: 2026-12-22T10:37:37+0530
branch: 
created: 2026-12-22
review_round: 1
review_lines: 1
---

# p2-07-feature-06-images — Feature file 06: Make and place images in one style

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

`specs/features/feature-06-images.md` holds the acceptance criteria for flow F6 of `specs/SPEC.md`, so a
test-writer can write failing tests from it without asking anyone.

## Acceptance criteria

- [x] AC1 — The file follows `factory/templates/feature.md`, and covers every step, success state and failure
      mode of F6 in SPEC.md, and every requirement (R-id) and NFR that F6 names.
- [x] AC2 — Every criterion is `Given / when / then` and observable; at least one is an error path.
- [x] AC3 — Every criterion traces to SPEC.md's R-ids, KICKOFF, a citable research claim, or an owner answer with
      its date. Anything SPEC.md leaves open is asked of the owner (`spec-interview`), never guessed; no `TBD`.
- [x] AC4 — No implementation choice. SPEC.md and `specs/INDEX.md` are not edited here (`p2-15` does it).
      A gap SPEC.md leaves is asked of the owner and recorded on this card for `p2-15` to carry into SPEC.md.

### What changed, per criterion

| AC | Change | Checked by |
|---|---|---|
| AC1 | `specs/features/feature-06-images.md` (255 lines, INDEX first) from `factory/templates/feature.md`: SPEC F6's trigger (generation, rewrite, upload, swap), steps (one style guide C4, restyle or "keep original" R19, tier count and quality R6), success (every image in its template place, in style or "keep original") and both failure modes (image cannot be made → R49 then F3/F10; unreadable or refused upload → refused before any charge, R16) are AC2–AC3, AC18–AC19, AC7–AC8, AC21–AC23, AC12–AC13 | Read SPEC F6 line by line against the AC list; R6, R16, R19, C4 each cited in Traceability |
| AC2 | 35 criteria, each Given / when / then; 7 marked error paths (AC9, AC12, AC13, AC21, AC22, AC33, AC34), plus the warning AC14 and the degraded AC17 | `grep -c "Given"`; error paths marked *Error path* |
| AC3 | Every AC has a row in Traceability: an R-id, SPEC C4/C5/F7, KICKOFF §3, `image-consistency` C7.1 (Calc, High) or C5.2 (PARTIAL, weakened form), or an owner answer O1–O18 with its date; points with one real answer are under Assumptions, not credited to the owner; no TBD | `grep -i tbd` empty; Traceability has AC1–AC35 |
| AC4 | No library, model, schema or API named; SPEC.md, TRACEABILITY.md, specs/INDEX.md, HANDOFF.md untouched; the gaps SPEC leaves are recorded below under "Owner answers for p2-15" | `git diff --stat` shows only the feature file and this card |

## Files to load

| Path | Why |
|---|---|
| `factory/agents/spec-writer.md` | role |
| `factory/templates/feature.md` | the shape |
| `specs/SPEC.md` | F6, its R-ids, NFRs and constraints |
| `specs/TRACEABILITY.md` | the R-ids the flow cites, with their sources |
| `KICKOFF.md` §3, §6 | settled decisions the criteria trace to |
| `research/image-consistency.md` C5.2 | the research rows F6 cites; read the matching `verification-*.md` verdicts |

## Out of scope

- Other flows' feature files; prices as numbers (Phase 4).

## Pre-flight

- [x] Checked against `factory/agents/reviewer-spec.md`'s checklist on 2026-12-23, 4 items fixed (AC23's Given was not a state; AC6 listed "numbers", which the owner did not; AC33 cited remakes R49 does not give a swap; AC35 invented what fills a moved upload's place, now asked as O18).

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-spec`
- Round 1: pending
- Round 2: pending

## Handoff log

- 2026-12-22 s-Prashants-MacBook-Pro-fad310b9: filed by `p2-01-spec` (AC5).
- 2026-12-22 s-Prashants-MacBook-Pro-fad310b9: load list and AC4 changed by `p2-14` (round 1 finding 13 of `p2-01`).
- 2026-12-22 s-Prashants-MacBook-Pro-41ad84a8: claimed.
- 2026-12-23 s-Prashants-MacBook-Pro-41ad84a8: wrote `feature-06-images.md` after an interview of 18 questions in 7 `AskUserQuestion` calls.

  **Owner answers for p2-15** (O1–O13 owner 2026-12-22, O14–O18 owner 2026-12-23; each is in the feature file's
  Open questions table). What each changes outside this file:
  - O1, O13 — The order form offers 4 to 6 preset image styles (designed in Phase 3), each with a sample, with a default per book type; the admin may add or retire one, and a retired one stays on its books. → SPEC F2 step 1 (a style field), F11 steps, glossary ("Style guide", "Preset style"), a new R-id.
  - O2, O16, O17 — The user attaches each upload to a chapter or the cover: from the free preview's contents if taken, else in a few words; extra uploads for one chapter go to the nearest chapter with a free image place, and the user is told. → SPEC F2 step 2, a new R-id.
  - O3 — Uploads count within the tier's image count; each replaces one AI image; the tier's count is the most uploads allowed. → R6, F2 failure modes.
  - O4, O11 — An editor swap may use an upload (restyled) or a new AI image from the user's description, each for credits; a "keep original" upload is free. A paid swap follows the rewrite's rules: 5 minutes, "taking longer", up to 3 more attempts, credits back when used up or at 30 minutes, version unchanged. → SPEC F7 steps and failure modes, R38/R42 (extend to paid swaps), N2/N4, glossary ("Paid swap"), F11 (its price).
  - O5, O14 — The AI judge checks each AI image (refused content, fit to place and caption, stray text, broken figures) and each restyled upload (refused content, broken figures or faces; carried-over lettering allowed). → SPEC F4 steps, R10, glossary "AI judge".
  - O6 — In picture books each main character has one reference picture used in every image it appears in; the judge checks it. → SPEC F6 steps, new R-id.
  - O7 — An upload under 300 DPI at its printed size: warned, the user decides; nothing refused. → SPEC F6 / F2.
  - O8 — A rewrite with AI leaves the chapter's images as they were. → SPEC F6 trigger (drop "rewritten with AI"), R47.
  - O9 — AI images carry no lettering; words go in captions in the book's language. → SPEC F6, F12.
  - O10 — The user ticks that they own or may use each upload; recorded with the book. → SPEC F2, new R-id.
  - O12 — Uploads: JPEG, PNG, WebP or HEIC, up to 20 MB each. → SPEC F6 failure modes.
  - O15 — In an order or fix, a restyled upload still failing after its 2 remakes goes in unrestyled ("keep original" treatment) and the user is told; the attempt does not fail. → SPEC F6 failure modes (an exception to "an image that cannot be made → the failure path").
  - O18 — Moving an upload in the editor onto a place holding an AI image makes the two trade places, free. → SPEC F7 steps.
- 2026-12-23 s-Prashants-MacBook-Pro-41ad84a8: released to review/ (round 1). AC1: F6 trigger/steps/success/failures and R6, R16, R19, C4 covered by AC1-AC35; AC2: all GWT, 7 error paths; AC3: Traceability row per AC, owner O1-O18 dated, assumptions separate, no TBD; AC4: no implementation, SPEC untouched, gaps recorded for p2-15
