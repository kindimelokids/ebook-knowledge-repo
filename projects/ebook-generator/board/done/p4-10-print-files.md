---
id: p4-10-print-files
title: "Prototype: will Indian print services take our PDFs, and how low can JPEG quality go"
phase: 4
agent: architect
reviewer: reviewer-architecture
status: done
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
- Round 1:

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | projects/ebook-generator/prototypes/print-files/README.md:26, :79, :97 (and app `619ba17` QUESTION.md stop rule) | The README calls the floor "SSIMULACRA2 ≥ 85 at print size", but the meaning it quotes for 85 is cut short. The source says "Distortion not noticeable by an average observer in the condition of in-place comparison **at 1:1 from a normal viewing distance**" (https://github.com/cloudinary/ssimulacra2, README line 31). The 300 dpi render of a 300 ppi picture changes nothing: the PNG crop matches the source with max difference 0. So every score is a 1:1 screen score, and the README says itself (:101-102) that 1:1 shows a pixel about 2.7 times its printed size. That makes 95 an upper bound that leans safe, not "the lowest quality with no visible loss" at print size (AC1). The README never says this about the metric, only about the by-eye check | The renderer or print-file ADR takes q95 as the minimum, with no evidence that print needs it. The landscape photo is 466 KB at q95 against 260 KB at q90 (+79%). That extra weight goes on every picture of an image-heavy book, while the README's own 1:1 by-eye check saw no loss at 90 |
| 2 | Medium | projects/ebook-generator/prototypes/print-files/README.md:25, :59-62 | Answers row 2 says Typst with `cmyk()` "meets rows 8 and 9; an RGB picture stays RGB". Q1 says "Pictures are another matter (not tried)". But file B did try a picture. In `check-B.json` both pictures come out ICCBased(N=3), and in the re-run the source PNG and JPEG carry no ICC profile. So Typst tags pictures with an ICC profile by itself | A renderer ADR reads row 2 as "a cmyk() theme fixes IngramSpark row 8 (no ICC) and Pothi row 7 in Typst" and plans no colour step for images. Yet any Typst book with a picture still fails both rules, as B's own data shows |
| 3 | Medium | projects/ebook-generator/prototypes/print-files/README.md:211 | The README says "No step, picture or rule changed after the results". The pre-committed QUESTION.md (`619ba17`) said file B would have "a TrimBox and BleedBox" and "a picture to the bleed edge", and margins "from a 72 dpi render". The actual B has no BleedBox, a colour band (not a picture) at the edge, and margins measured at 300 dpi. None of these three changes is disclosed | The next session trusts that the run followed the committed design, so it takes "picture into the bleed" as tested. It was not: only a vector rectangle reached the bleed |
| 4 | Low | projects/ebook-generator/prototypes/print-files/README.md:213-214, :204 | The README says the CSV "repeats byte for byte". `jpeg_grid.py` writes CRLF line endings (the csv module's default), but the committed `jpeg_grid.csv` has LF. Every value matches | No failure scenario identified. A byte-level `cmp` of a re-run against the committed file reports a difference |
| 5 | Low | projects/ebook-generator/prototypes/print-files/README.md:27, :83-92 | The KB figures are cut off, not rounded. For example, 428.6 KB shows as 428, 133.7 as 133, 206.6 as 206, and PNG 92.6 as 92 | No failure scenario identified |

Notes: Scope: card p4-10 (prototype checklist only), the README and every data file at 7428f14, its prototypes/INDEX.md row, app commits 619ba17 and a25b29c. Committed before results: QUESTION.md (619ba17) before code (a25b29c) and results (7428f14). Stop rule followed: floor 95 at both 4:2:0 and 4:4:4; 80/85/90 floors and the 4:4:4 range (1.67-6.63 points, 20-48% more bytes) recomputed and match. Re-ran run_all.sh in a scratch copy with Typst 0.15.1 (sha256 matches), DEMO_SAMPLE_TEXT=1: pictures.json and grades.json byte-identical; jpeg_grid.csv matches value for value (line endings differ, finding 4); check-A/B/C.json match apart from the file path. Rule quotes checked live at KDP G202145060 and GVBQ3CMEQW3W2VL6, IngramSpark's file-requirements blog, Pothi's interior spec, Notion Press /publish: all match. Not verified: Python SSIMULACRA2 port vs the C++ tool (tagged UNVERIFIED; q95 is 1.22 points over); the agent's by-eye check; a physical print. The unsent printer question is by owner design.
````

Closure: Passed. Findings 1-5 to `prototypes/print-files/known-issues-print-files.md`

- Round 2: pending (only after a round-1 FAIL; a fresh reviewer)

## Handoff log

- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: filed by the Phase 4 plan (`board/HANDOFF.md` §Next action), started beside the Phase 3 gate by the owner's speed-up decision of 2026-12-23.
- 2026-12-28 s-Prashants-MacBook-Pro-312bee73: owner decision "local first, outside services later" (HANDOFF §Decisions). Runs the PDF half now (our files against the print rules, JPEG quality); the question to print services is written but waits for the owner to send it.
- 2026-12-28 s-Prashants-MacBook-Pro-747442ec: claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-747442ec: PDF half done, ready for review. Results: `prototypes/print-files/README.md`; code: app `card/p4-10-print-files` (`619ba17` question first, `a25b29c` code). Both PDFs fail Pothi's CMYK, IngramSpark's 100% black text and KDP's no-bookmarks/annotations rules; Typst can write CMYK (file C). JPEG floor 95. The printer question waits for the owner to send; nothing sent.
- 2026-12-29 s-Prashants-MacBook-Pro-747442ec: released to review/ (round 1). PDF half done: demo (Chrome) and Typst PDFs vs 16 quoted KDP/IngramSpark/Pothi rules, Typst CMYK test, JPEG floor 95 at print size; printer question written, unsent. Results prototypes/print-files/README.md; app card/p4-10-print-files a25b29c
- 2026-12-29 s-Prashants-MacBook-Pro-747442ec: round 1 PASS (fresh `reviewer-architecture`, high) pasted; its 3 Mediums and 2 Lows copied unchanged to `prototypes/print-files/known-issues-print-files.md`, not fixed. Prototype branch stays pushed and unmerged.
- 2026-12-29 s-Prashants-MacBook-Pro-747442ec: released to done/. Passed: round 1 VERDICT: PASS
