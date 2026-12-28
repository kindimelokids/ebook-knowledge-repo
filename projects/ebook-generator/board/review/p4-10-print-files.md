---
id: p4-10-print-files
title: "Prototype: will Indian print services take our PDFs, and how low can JPEG quality go"
phase: 4
agent: architect
reviewer: reviewer-architecture
status: review
modules: [projects/ebook-generator/prototypes/print-files]
depends_on: [p4-03-page-fit]
repo: both
claimed_by: s-Prashants-MacBook-Pro-747442ec
claimed_at: 2026-12-28T23:49:24+0530
branch: card/p4-10-print-files
created: 2026-12-23
review_round: 1
review_lines: 1
---

# p4-10-print-files — Prototype: will Indian print services take our PDFs, and how low can JPEG quality go

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Research rows 19-20 (P4-e). Prototype code goes in `../ebook-app` on branch `card/<id>` in its own worktree (`factory/scripts/worktree.sh`); the measured results, the commands that produced them and the raw numbers go in `projects/ebook-generator/prototypes/<name>/README.md` with an INDEX. A prototype is thrown away after Phase 4: no app code builds on it. The print-service half is a question for named services: the card writes the question and the owner sends it.

## Acceptance criteria

- [x] AC1 — JPEG quality steps are rendered into the print PDF and compared at print size; the README states the lowest quality with no visible loss, with the files.
- [x] AC2 — The RGB question to two or three Indian print services is written, ready for the owner to send; until answered it stays UNVERIFIED with a Revisit-when.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/architect.md` | role |
| `factory/standards/definition-of-done.md` | §the four Architecture gates |
| `factory/agents/reviewer-architecture.md` | the checklist this card is graded against |
| `projects/ebook-generator/board/HANDOFF.md` | §Decisions made since KICKOFF: individual seller, core first, current usage limit |
| `projects/ebook-generator/research/INDEX.md` | which claims may be cited, KICKOFF §9 risks, the open questions this card settles |
| `projects/ebook-generator/research/pdf-rendering.md` | row 19 |
| `projects/ebook-generator/research/image-consistency.md` | row 20 |

## Out of scope

- Sending anything for the owner.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-architecture.md`'s checklist (Prototype or investigation card; ADR, module
  map, schema and cost model items n/a: none produced) on 2026-12-29, 5 items fixed: (1) "neither renderer writes CMYK"
  was wrong for Typst: measured with file C and corrected; (2) the 4:4:4-over-4:2:0 range (was 1.6-4.4 points, 18-36%;
  now 1.67-6.63, 20-48%); (3) "PNG smaller or equal" was wrong for the diagram (211 vs 206 KB); (4) the by-eye strips
  had no script: `evidence.py` added and the images remade by it; (5) `jpeg_grid.csv` held Python object ids, so it
  did not repeat byte for byte: fixed, scores untouched. Question and stop rule committed first (app `619ba17`); the
  whole run repeated into fresh folders with every number equal; file C and `evidence.py`, added after the results,
  are marked as such in the README.

| AC | Evidence (file:line or command) | Met? |
|---|---|---|
| AC1 | `projects/ebook-generator/prototypes/print-files/README.md`:70-112 (grid at print size: 300 ppi in a Typst A4 page, rendered at 300 dpi, cropped), :26 and :91 (floor **95**, 4:2:0 and 4:4:4, by the committed ≥ 85 rule), :100 (by eye); the files: `jpeg_grid.csv` (76 rows, JPEG sha256), `pages/eye-*.png`; re-run: app `card/p4-10-print-files`, `prototypes/print-files/run_all.sh` | yes |
| AC2 | `projects/ebook-generator/prototypes/print-files/README.md`:114-141 (the question to Pothi, Notion Press and one more, eight points, RGB first), :140 (`UNVERIFIED` until answered, Revisit when: first reply or before Phase 6 builds the print-file module); the PDF half: :30-68 (A and B against 16 quoted rules, file C) | yes |

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-architecture`
- Round 1: pending
- Round 2: pending (only after a round-1 FAIL; a fresh reviewer)

## Handoff log

- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: filed by the Phase 4 plan (`board/HANDOFF.md` §Next action), started beside the Phase 3 gate by the owner's speed-up decision of 2026-12-23.
- 2026-12-28 s-Prashants-MacBook-Pro-312bee73: owner decision "local first, outside services later" (HANDOFF §Decisions). Runs the PDF half now (our files against the print rules, JPEG quality); the question to print services is written but waits for the owner to send it.
- 2026-12-28 s-Prashants-MacBook-Pro-747442ec: claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-747442ec: PDF half done, ready for review. Results: `prototypes/print-files/README.md`; code: app `card/p4-10-print-files` (`619ba17` question first, `a25b29c` code). Both PDFs fail Pothi's CMYK, IngramSpark's 100% black text and KDP's no-bookmarks/annotations rules; Typst can write CMYK (file C). JPEG floor 95. The printer question waits for the owner to send; nothing sent.
- 2026-12-29 s-Prashants-MacBook-Pro-747442ec: released to review/ (round 1). PDF half done: demo (Chrome) and Typst PDFs vs 16 quoted KDP/IngramSpark/Pothi rules, Typst CMYK test, JPEG floor 95 at print size; printer question written, unsent. Results prototypes/print-files/README.md; app card/p4-10-print-files a25b29c
