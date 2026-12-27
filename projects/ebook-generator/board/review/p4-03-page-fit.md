---
id: p4-03-page-fit
title: "Prototype: how many words fit a page, and how many renders hit the ordered page count"
phase: 4
agent: architect
reviewer: reviewer-architecture
status: review
modules: [projects/ebook-generator/prototypes/page-fit]
depends_on: []
repo: both
claimed_by: s-bench-deepseek
claimed_at: 2026-12-27T19:20:51+0530
branch: card/p4-03-page-fit
created: 2026-12-23
review_round: 1
review_lines: 1
---

# p4-03-page-fit — Prototype: how many words fit a page, and how many renders hit the ordered page count

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Research rows 4, 5 and 6 (P4-g): a book must land on the page count the user paid for. This measures it with the Phase 3 themes in headless Chrome, which is installed. Prototype code goes in `../ebook-app` on branch `card/<id>` in its own worktree (`factory/scripts/worktree.sh`); the measured results, the commands that produced them and the raw numbers go in `projects/ebook-generator/prototypes/<name>/README.md` with an INDEX. A prototype is thrown away after Phase 4: no app code builds on it.

## Acceptance criteria

- [x] AC1 — For each of the four themes and the Hindi and Urdu samples: measured words per page for body text, and pages taken by each extra, from rendered PDFs (the numbers and the script that counts them). Done: `prototypes/page-fit/README.md` §Q1, `measure_samples.py` + `pdftext.py`, raw `results/samples.json`/`samples.csv`: course 177.5, how-to 147.5, case 164.3, picture 19.1, Hindi 189.5, Urdu 19.5 body words/page; extras pages per sample recorded (Urdu excerpt has none).
- [x] AC2 — A fit loop (write, render, count, adjust) reaches the ordered page count for 24, 60 and 120-page books of each type; the README reports renders needed per book, the time each took, and the misses. Done: 12/12 books reach N..N+2 in at most 2 renders (9 first-render misses, all fixed in one adjustment; 0 overflow pages); `fit_prototype.py`, raw `results/fit.json`/`fit.csv`.
- [x] AC3 — Long case pages: what happens when a case's text exceeds one page, measured, with the rule the writer must follow. Done: per-part caps measured (total ≤190 words; 30/20/20/50/30/20/20), baseline 183 words fits, 1.5×/2×/3× overflow and clip in one page (PDF page count unchanged: 4 cases→4 pages, 5 at 2×→5 pages); writer rule in README §Q3; raw `results/case-overflow.json`.
- [x] AC4 — Every number is measured on this machine and says so; nothing is projected to Vercel (that is `p4-07`). Done: README header names this machine (macOS 15.7.9 arm64, Chrome 159.0.8154.113, Python 3.10.6); scripts record the machine and Chrome; no Vercel number appears.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/architect.md` | role |
| `factory/standards/definition-of-done.md` | §the four Architecture gates |
| `factory/agents/reviewer-architecture.md` | the checklist this card is graded against |
| `projects/ebook-generator/board/HANDOFF.md` | §Decisions made since KICKOFF: individual seller, core first, current usage limit |
| `projects/ebook-generator/research/INDEX.md` | which claims may be cited, KICKOFF §9 risks, the open questions this card settles |
| `projects/ebook-generator/design/book-themes/INDEX.md` | the themes to measure |
| `projects/ebook-generator/research/book-design.md` | the conventions to compare with |

## Out of scope

- Other renderers (`p4-04`); any AI call.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-architecture.md`'s checklist (Prototype or investigation card) and `factory/standards/definition-of-done.md`'s Prototype card gate on 2026-12-27, 3 items fixed.

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-architecture`
- Round 1: pending
- Round 2: pending (only after a round-1 FAIL; a fresh reviewer)

## Handoff log

- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: filed by the Phase 4 plan (`board/HANDOFF.md` §Next action), started beside the Phase 3 gate by the owner's speed-up decision of 2026-12-23.
- 2026-12-27 s-bench-deepseek: claimed.
- 2026-12-27 s-bench-deepseek: did the prototype. Pre-registered `QUESTION.md` in commit 93bf93f before any result existed; measured in headless Chrome on this machine (macOS 15.7.9, Chrome 159.0.8154.113, Python 3.10.6): `measure_samples.py` + `pdftext.py` (Q1), `fit_prototype.py` (Q2), `measure_case_overflow.py` (Q3). Results, scripts, copied sample HTML fixtures and raw JSON/CSV are in `projects/ebook-generator/prototypes/page-fit/` with `README.md` (201 lines, INDEX-first) and `INDEX.md`; the same prototype source is on `card/p4-03-page-fit` in `ebook-app-wt/knowledge-repo/p4-03-page-fit/prototype/page-fit/`. Q1: body words/page course 177.5 (166–194), how-to 147.5 (133–168), case 164.3 (152–175), picture 19.1 (12–25), Hindi 189.5 (189–190), Urdu 19.5 (18–23); extras pages per sample tabulated (Urdu excerpt has none). Q2: all 12 books (4 types × 24/60/120) reached N..N+2 in ≤2 renders (bar ≤3), 9 first-render misses fixed in one adjustment, 0 overflow boxes. Q3: case caps 30/20/20/50/30/20/20 body words (sum 190; same for the non-medical heading set), baseline 183 fits, 1.5×/2×/3× clip in one page with unchanged PDF page count; writer rule recorded. Pre-flight fixed: template overflow in course/how-to/picture generators (content budgets and contents pagination), duplicate fit-loop code, stale contents placeholder; worked and repeated the whole run in a temp copy of the folder, matching counts.
- 2026-12-27 s-bench-deepseek: decisions made without the owner (each also in README §Pre-registration, raw results and choices): (1) "ordered page count" means N to N+2, per SPEC N3 / feature-05 AC27; (2) Q1 words are PDF text-layer tokens on body pages named by the theme style specs, including headings/captions/running head/folio, joining wrap hyphens; (3) the Urdu 9-page excerpt has no extras pages, so its extras are reported absent and the picture-book theme's extras page counts shown; (4) the fit loop uses each theme's CSS with synthetic prose and simplified throwaway page assembly, measuring page arithmetic/template budgets, not visual design or prose quality; (5) all extras are ordered in every fit-loop book (as in the Phase 3 samples) and the case-book keeps its disclaimer page; (6) Q3 caps come from the medical and non-medical heading sets (identical caps), with a generated baseline mirroring the sample's longest case (183 words vs sample max 175). No ADR decision taken; renderer/fonts/production template remain for ADR cards. Not tested: Hindi/Urdu fit loop, Vercel or other renderer, real prose/images/fonts, D3 user-edit continuation, cover/back-cover overflow. Next: independent `reviewer-architecture` round 1 in `review/`.
- 2026-12-27 s-bench-deepseek: released to review/ (round 1). 
