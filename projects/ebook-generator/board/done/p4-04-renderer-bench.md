---
id: p4-04-renderer-bench
title: "Prototype: Chrome against the other PDF renderers on a 200-page illustrated book"
phase: 4
agent: architect
reviewer: reviewer-architecture
status: done
modules: [projects/ebook-generator/prototypes/renderer-bench, projects/ebook-generator/prototypes/INDEX.md]
depends_on: [p4-03-page-fit]
repo: both
claimed_by: s-Prashants-MacBook-Pro-fad310b9
claimed_at: 2026-12-25T14:00:30+0530
branch: card/p4-04-renderer-bench
created: 2026-12-23
review_round: 1
review_lines: 1
---

# p4-04-renderer-bench — Prototype: Chrome against the other PDF renderers on a 200-page illustrated book

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Research row 7 (P4-b). Chrome is installed; the others must be installed first. Prototype code goes in `../ebook-app` on branch `card/<id>` in its own worktree (`factory/scripts/worktree.sh`); the measured results, the commands that produced them and the raw numbers go in `projects/ebook-generator/prototypes/<name>/README.md` with an INDEX. A prototype is thrown away after Phase 4: no app code builds on it. **Needs from the owner before it can run:** a yes to install each free renderer (WeasyPrint, Typst, react-pdf) from its official source, which the orchestrator asks for when the card is claimed; Prince is paid, so its numbers come from its own pages or a trial only with the owner's yes.

## Acceptance criteria

- [x] AC1 — The same 200-page illustrated sample (from `p4-03`'s Course workbook theme, Hindi and Urdu chapters included) is rendered by each renderer installed: wall time, peak memory and output size, three runs each.
- [x] AC2 — Each output is checked for the things the themes need: Devanagari and Nastaliq shaping, right-to-left pages, page numbers, running heads, image placement, print sizes with bleed.
- [x] AC3 — The README ranks them with the measured numbers and states each one's licence and cost from its own pages (URL and date).

## Files to load

| Path | Why |
|---|---|
| `factory/agents/architect.md` | role |
| `factory/standards/definition-of-done.md` | §the four Architecture gates |
| `factory/agents/reviewer-architecture.md` | the checklist this card is graded against |
| `projects/ebook-generator/board/HANDOFF.md` | §Decisions made since KICKOFF: individual seller, core first, current usage limit |
| `projects/ebook-generator/research/INDEX.md` | which claims may be cited, KICKOFF §9 risks, the open questions this card settles |
| `projects/ebook-generator/research/pdf-rendering.md` | claims to compare with |

## Out of scope

- Vercel (`p4-07`).

## Pre-flight

- [x] Checked against `factory/agents/reviewer-architecture.md`'s checklist on 2026-12-25 (Prototype or investigation; Cost model, for the cost section; ADR, module map and schema n/a), 3 items fixed.

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-architecture`
- Round 1: PASS (reviewer-architecture, high, 2026-12-27)

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | projects/ebook-generator/prototypes/renderer-bench/README.md:30, :106 | Typst's cost range "$0.0004 to $0.0010" starts from 0.96 laptop wall seconds billed as 2 busy vCPUs (1.92 CPU-s), but the measured run used 4.38 CPU-s (runs.csv), and README:25 itself says a 2-vCPU run takes "at least 2.2 s". | An ADR or cost model quoting the lower bound puts Typst's server cost about 2.3x too low; tagged `UNVERIFIED`; the ranking is unchanged (Typst cheapest either way). |
| 2 | Medium | README.md:139, :28 | Typst set the weight-800 headings in Avenir Next Bold ("embedded no Heavy face"); the README does not say whether Typst or the port caused it; AC2 grading does not count it, yet the Answers row says "all seven features natively". Chrome has a similar ungraded gap: Devanagari Sangam MN where the tokens name Kohinoor (README:138). | If the ADR picks Typst and the cause is Typst's font matching, the theme's heavy headings cannot be reproduced; the ADR inherits a theme-fidelity gap the rank-1 summary omits. |
| 3 | Low | README.md:70-72, :91 | The react-pdf port lays out a different book (194 pages vs 201, page breaks not traced, margins not mirrored, one `<Page>` per chapter); its time is compared on a different layout. | A reader comparing react-pdf's 9.72 s with Chrome's 9.79 s compares different outputs; the per-page note partly covers it. |
| 4 | Low | README.md:29 | The Answers table says only Prince was not tested; WeasyPrint's open status appears only in §Not tested. | A reader of the Answers table alone may think the ranking covers WeasyPrint, which research row 7 names. |
| 5 | Low | projects/ebook-generator/board/review/p4-04-renderer-bench.md:73 | A handoff-log entry dated 2026-12-24 describes 2026-12-25 work (app ab859de, 18:16 on 12-25) and sits after the 12-25 entries. | The board history shows the wrong order of events. |

Notes: Prototype checklist and DoD Prototype gate; cost-model items for the cost section only. Verified: QUESTION.md (d985b85, 14:05) and the ports (7c9a518, 18:04) committed before the timed runs (18:07-18:09); later commits abafbe4, ab859de touch only pdftool, summarize.py, make_pages.sh and one run_all.sh line, no port. All medians, CPU sums, bytes over pictures, per-page times, the $0.3264/h rate (matches research C1.3, C1.6, C5.5) and the four per-1000-page costs recompute from runs.csv and summary.json. pdfinfo.json: page boxes (only Typst writes TrimBox), embedded fonts, 125 DCTDecode streams in each of three books. Evidence images: Nastaliq broken in react-pdf, readable in Chrome and Typst; running heads, folios, bleed as claimed. Prince prices and Chrome terms date match live pages today; Typst, react-pdf, WeasyPrint licence lines not fetched. Not repeated: the timed run (Typst binary not on the machine; a download is an install). No native Hindi/Urdu reader has checked shaping (README says so).
````
- Round 2: pending (only after a round-1 FAIL; a fresh reviewer)

## Handoff log

- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: filed by the Phase 4 plan (`board/HANDOFF.md` §Next action), started beside the Phase 3 gate by the owner's speed-up decision of 2026-12-23.
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: claimed.
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: bench run (app `card/p4-04-renderer-bench` at `ab859de`; question `d985b85`, ports `7c9a518`, both before the timed run). Chrome 159, Typst 0.15.1 (release binary, sha256 checked), react-pdf 4.9.2 on one 201-page workbook with Hindi and Urdu: rank 1 Typst (0.96 s, 823 MB), 2 Chrome (9.79 s, 955 MB, 1,773 MB summed), 3 react-pdf (9.72 s, 672 MB; Nastaliq fails). WeasyPrint not tested (Homebrew refuses this Intel Mac; owner: no other source), Prince not tested (paid). README 201 lines, raw numbers beside it.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: written by a architect agent, for review. app ab859de pushed. Typst 0.15.1 ranks first (0.96 s laptop, all 7 AC2 features); Chrome second (2 workarounds); react-pdf third (Nastaliq fails). WeasyPrint and Prince not tested (Intel Mac, paid). Two Mediums reported for cards.
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 1). for review
- 2026-12-27 s-Prashants-MacBook-Pro-312bee73: round 1 PASS recorded; findings 1-5 gathered on `p4-04-renderer-bench.m1-gathered`.
- 2026-12-27 s-Prashants-MacBook-Pro-312bee73: released to done/, claimed as 's-Prashants-MacBook-Pro-fad310b9'. 
