---
id: p1-03-research-pdf-rendering
title: Research PDF rendering options under serverless constraints
phase: 1
agent: researcher
status: review
modules: []
depends_on: []
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-312bee73
claimed_at: 2026-12-19T22:45:27+0530
branch: card/p1-03-research-pdf-rendering
created: 2026-12-19
---

# p1-03-research-pdf-rendering — Research PDF rendering options under serverless constraints

## INDEX
1. [Goal](#goal)
2. [Questions to answer](#questions-to-answer)
3. [Acceptance criteria](#acceptance-criteria)
4. [Files to load](#files-to-load)
5. [Out of scope](#out-of-scope)
6. [Pre-flight](#pre-flight)
7. [Review](#review)
8. [Handoff log](#handoff-log)

## Goal

Settle, with sources, how a multi-page designed PDF can be produced from structured JSON in a Vercel-hosted app — and whether it can be produced inside a serverless function at all. KICKOFF §9 risks 1 and 2 both live here.

## Questions to answer

1. What are Vercel's current function time, memory, and bundle-size limits, per plan? Cite the docs with a retrieval date.
2. Can headless Chrome run inside a Vercel function today? What does it cost in bundle size and cold start?
3. What are the alternatives — a dedicated render service, a server-side PDF library, a print API — and what does each cost per 1000 pages?
4. Which approaches support: precise page breaks, repeating headers/footers, accurate page counting, embedded fonts, print-quality images?
5. How is a page count obtained reliably *after* render, so the generator can adjust and re-render?
6. What does a long-running generation need: a queue, a background worker, polling, or streaming? What do the limits force?

## Acceptance criteria

- [x] AC1 — `projects/ebook-generator/research/pdf-rendering.md` exists, opens with a priority-sorted INDEX, and is ≤300 lines (split by question if longer).
- [x] AC2 — Every claim carries a source URL **and** a retrieval date, or a visible `UNVERIFIED` tag with a note on how it could be verified.
- [x] AC3 — Claims are grouped into clusters of 3–7 with stable ids (`C1.1`…), so one verifier can check one cluster independently.
- [x] AC4 — Each question above is answered, or explicitly listed under "Open questions / needs measurement" with the prototype that would settle it.
- [x] AC5 — Vendor promises are labelled separately from observed behaviour, and the file contains **no recommendations** — facts only.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/researcher.md` | role |
| `factory/skills/research-with-verification/SKILL.md` | method |
| `factory/standards/index-first.md` | document shape |
| `projects/ebook-generator/research/INDEX.md` | what already exists; do not duplicate |
| `KICKOFF.md` §9, §10 | the open risks and the reference links |

## Out of scope

- Choosing the renderer → Phase 4 ADR, after a prototype.
- Image generation cost → `p1-05-research-ai-cost`.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-research.md`'s checklist on 2026-12-19, 0 items fixed.

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-research`
- Round 1: 2026-12-19, independent `reviewer-research` agent

```
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | pdf-rendering.md:151-152 | The note says "the 200-page photo book used more than Hobby's 2 GB", and that the 400-page book came close to Pro's 4 GB. The setup (lines 134-135) says the memory figure sums all Chrome processes, counts shared memory more than once and "overstates the true figure". An overstated 2.4 GB does not show that use exceeded 2 GB. The overstatement caveat is not repeated here. | A spec reads this as measured fact. It rules out 2 GB (Hobby, and the Pro default), or mandates 4 GB or chunked rendering, when the true peak may be under 2 GB. |
| 2 | High | pdf-rendering.md:120 (lookup rule at 116) | The Chrome row of the question 4 table gives flat "Yes"/"No" answers resting on C7.2, C7.4 and C7.5, all `UNVERIFIED`. Neither the table nor its intro says so, although the brief and the C5 basis do. Precise breaks, page count, embedded fonts and image quality have no other cited support in that row. | A spec author using the table as the lookup takes "Precise breaks: Yes" and "Embedded fonts: Yes" as sourced. The only evidence is one unrepeated laptop test, and specs may cite only verified claims. |
| 3 | High | pdf-rendering.md:124 | react-pdf "Embedded fonts: Yes (C6.7)" is not supported. C6.7 says only that fonts must be TTF or WOFF. The extract of the cited fonts page gives formats and sources and says nothing about fonts being embedded in the output PDF. | react-pdf passes an embedded-font print requirement (Pothi asks for this, `book-design C6.6`) on evidence that does not address it. By the table's own rule the cell should read "Not checked". |
| 4 | High | pdf-rendering.md:29 and :172 | Vercel Queues is in beta, and the file never says so. The cited page states "Vercel Queues are available in Beta on all plans". The brief lists "workflows, queues and always-on workers (beta)", which marks only the workers. The file labels its other Vercel betas. | An architecture decision picks Queues as the job backbone believing it is generally available. C9.4 is true as worded, so `p1-07` could confirm it and miss the omission. |
| 5 | Medium | pdf-rendering.md:26, 86-100, 182-189 | Question 3 is only partly answered. The cost range covers seven options, but the brief puts it beside "five hosted services and six engines" without saying which are priced. Self-run Prince, WeasyPrint, Typst and react-pdf have no cost per 1000 pages. The open questions cover speed for the last three, not cost, and do not cover Prince. The card's "print API" option is never mentioned. | A reader takes $0.01-$1.71 as the range for every option listed, and nobody picks up the missing costs because they are not listed as open. |
| 6 | Medium | pdf-rendering.md:122 | Prince "Embedded fonts: Not checked" is wrong under the table's definition ("no page read for this file settles it"). The page cited for C6.5, `/doc/prince-output/`, says "Prince embeds fonts in its PDF output". It also covers image resolution. | Prince and DocRaptor look unproven on a print requirement that an already cited page settles. |
| 7 | Medium | pdf-rendering.md:110 | C6.3 says Vivliostyle converts to CMYK "with stated limits" but does not name the main one: raster images (JPEG, PNG) are not converted and must be supplied as CMYK. | For a photo book, a reader assumes this step solves Chrome's RGB output, but every photo stays RGB. |
| 8 | Low | pdf-rendering.md:99 | C5.6 uses Cloud Run's instance-based/jobs rates ($0.000018 and $0.000002) without saying so. Request-based rates are $0.000024 and $0.0000025, which gives about $0.006, not $0.004. | A request-driven render service is under-priced by about a quarter. The amount is trivial. |
| 9 | Low | pdf-rendering.md:96 | C5.3 prices Api2Pdf at the base rate, which gives 2 GB per request (C3.6). It does not note that the test book's 2.4 GB (overstated) might need the dearer XL size. | The $0.49 could be low if the book does not fit. |
| 10 | Low | pdf-rendering.md:46, 170 | Two conditions are missing. The 20 MiB request beta needs the 4 GB setting, so Pro or Enterprise. The 25,000-event cap applies to the default Node.js runtime; QuickJS with snapshotting has no cap. | A Hobby design assumes 20 MiB uploads, or a workflow is split when it did not need to be. |

Notes:
- Opened: every URL cited in C1-C6, C8 and C9. The main Vercel docs pages came back as full text. The Vercel terms page and nearly all non-Vercel pages came back as model extracts. Apart from the findings above, I found no contradiction in C1, C2.1-C2.7, the C3 prices, C6.1-C6.7, C8 or C9.
- Arithmetic: I redid every C5 row from its stated basis and all match. Only the rate choice in #8 and the size assumption in #9 are in question.
- Structure: 9 clusters of 5-7 claims, 56 in total, and 198 lines, matching `INDEX.md`. I found no recommendations. Questions 1, 2, 5 and 6 are answered or listed as open. Question 4 is answered subject to #2, #3 and #6; question 3 is #5.
- Could not check: C7 (laptop test; its rows are honestly tagged, and the problems are in how lines 120 and 151 use it), anything on a real Vercel deployment, and the line 127 statement that PDFShift's pages do not name its engine.
- Severity judgement: #1 is the clearest High. #4 is the closest call between High and Medium; I chose High because the brief's wording misleads and claim-by-claim verification would probably miss it.
```

**Fixes after round 1** (Critical and High only)

| Finding | Reproduced? | Change | Verified by |
|---|---|---|---|
| 1 | Yes: the setup calls the figure overstated, then the note treats it as exact | The note now says the figures do not show whether a book fits in 2 GB or 4 GB | Read every line that mentions 2 GB, 4 GB or 2.4 GB |
| 2 | Yes: three cells had only C7 behind them, with no tag | Such cells are marked † and the intro says † means `UNVERIFIED`. Headers and page count now cite C6.1 instead | Checked each Chrome cell against its claims |
| 3 | Yes: the fonts page mentions embedding only for emoji images | Cell now says "Not checked" | Searched the fonts page for "embed" and "subset" |
| 4 | Yes: the Queues page says "available in Beta on all plans" | C9.4 and brief row 6 say beta | Searched the Queues, Workflows, background workers and daemons pages for "beta": only Queues was unlabelled |

Findings 5 to 10 are in `p1-11-pdf-rendering-follow-ups`.

- Round 2: pending

## Handoff log

- 2026-12-19 phase-0-setup: card created.
- 2026-12-19 s-Prashants-MacBook-Pro-312bee73: claimed.
- 2026-12-19 s-Prashants-MacBook-Pro-312bee73: wrote research/pdf-rendering.md (9 clusters, 56 claims), plus one laptop test of Chrome printing books of 1 to 400 pages. Nothing was run on Vercel: that is the first open question. Next: independent review by `reviewer-research`.
- 2026-12-19 s-Prashants-MacBook-Pro-312bee73: released to review/. pdf-rendering.md ready for round 1
- 2026-12-19 s-Prashants-MacBook-Pro-312bee73: released to in-progress/. round 1 FAIL: fixing four High findings
- 2026-12-19 s-Prashants-MacBook-Pro-312bee73: fixed the four High findings from round 1; the rest are in p1-11. Next: round 2 by a fresh `reviewer-research`.
- 2026-12-19 s-Prashants-MacBook-Pro-312bee73: released to review/. round 1 High findings fixed; ready for round 2
