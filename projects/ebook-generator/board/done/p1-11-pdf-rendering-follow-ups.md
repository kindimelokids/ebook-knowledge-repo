---
id: p1-11-pdf-rendering-follow-ups
title: Close the Medium and Low gaps left in the PDF rendering research
phase: 1
agent: researcher
status: done
modules: []
depends_on: []
repo: knowledge-repo
severity: Medium
source: review of p1-03-research-pdf-rendering rounds 1 and 2, 2026-12-19
created: 2026-12-19
claimed_by: s-Prashants-MacBook-Pro-312bee73
claimed_at: 2026-12-20T09:06:18+0530
branch: card/p1-11-pdf-rendering-follow-ups
---

# p1-11-pdf-rendering-follow-ups — Close the Medium and Low gaps left in the PDF rendering research

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

`research/pdf-rendering.md` had smaller gaps left after both rounds of its review. Closing them
**before `p1-07` verifies the file** saves verifying the same clusters twice.

## Acceptance criteria

- [x] AC1 — Brief row 3 says which options the cost range covers. The cost of running
      Prince, WeasyPrint, Typst and react-pdf ourselves is calculated or listed as open, and
      the card's "print API" option is answered or listed as open.
- [x] AC2 — The Prince and DocRaptor row says what https://www.princexml.com/doc/prince-output/
      says on embedded fonts and image resolution.
- [x] AC3 — C6.3 says that Vivliostyle's step does not convert photos (JPEG, PNG), which
      must be supplied in CMYK.
- [x] AC4 — C5.6 names the Cloud Run billing type it uses, or uses the request-based rate.
- [x] AC5 — C5.3 says that the price assumes the book fits Api2Pdf's 2 GB size.
- [x] AC6 — C1.5 gives the condition on 20 MiB requests, and C9.2 says that the event limit
      is for the default Node.js runtime. Both are checked on Vercel's pages.
- [x] AC7 — Brief row 4 marks Chrome's page breaks as `UNVERIFIED` (C7.2), and "All" covers
      only the engines in the C6 table.
- [x] AC8 — Row 2 and the open questions use the Vercel figures in the dev.to article already
      cited in C4.2 (3–6 s cold start, 400–600 MB), and say the article gives no method.
- [x] AC9 — C9.5 gives the Hobby monthly quota for daemons and how soon it runs out.
- [x] AC10 — C9.2 says that each workflow step keeps the normal function time limit, and C9.3
      gives the prices for data written and kept.
- [x] AC11 — The table separates DocRaptor's page count from Prince's, and WeasyPrint's image
      cell cites the page that supports it.

## Files to load

| Path | Why |
|---|---|
| `projects/ebook-generator/research/pdf-rendering.md` | the file to correct |
| the `p1-03-research-pdf-rendering` card, in `board/review/` or `board/done/` | §Review holds the verdict |

## Out of scope

- Deploying anything to Vercel, and choosing a renderer.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-research.md`'s checklist on 2026-12-20, 0 items fixed.

## Review

**What changed, per criterion**

| AC | Change | Checked by |
|---|---|---|
| 1 | Brief row 3 names what the range covers; the server cost of Prince, WeasyPrint, Typst and react-pdf is an open question, with the licence part of Prince worked out in C4.5; C3.7 answers "print API" | Read Lulu's API specification; recomputed $2,000 over 1,000 and 10,000 books |
| 2 | C6.5 and the table say what the Prince page says on fonts and resolution | Re-read the Prince output page |
| 3 | C6.3 says photos are not converted and must be supplied in CMYK | Re-read the Vivliostyle guide |
| 4 | C5.6 gives both Cloud Run billing types, $0.006 and $0.004 | Re-read the price table, recomputed both |
| 5 | C5.3 states the 2 GB and 90 s assumption | Re-read the pricing page |
| 6 | C1.5 gives the 4 GB and fluid compute conditions; C9.2 names the runtime | Re-read both Vercel pages |
| 7 | Brief row 4 tags Chrome's page breaks and covers only the five engines in the table | Compared with the C6 table |
| 8 | Brief row 2, C4.2 and the open question use the article's Vercel figures and say it gives no method | Re-read the article |
| 9 | C9.5 gives the quota and the 9 days | Re-read the Daemons limits page; 420 ÷ 2 ÷ 24 = 8.75 |
| 10 | C9.2 and C9.3 | Re-read the Workflows pricing page |
| 11 | The page-count cell separates Prince (C8.6, new) from DocRaptor (C8.4); C6.4 cites the WeasyPrint guide | Read Prince's scripting page and WeasyPrint's guide |

- Reviewer agent: `reviewer-research`
- Round 1: 2026-12-20, independent `reviewer-research` agent

```
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | pdf-rendering.md:84 | C4.5 gives Prince as "$2,000 a year for start-ups". The purchase page says fees "start around USD $2000 per year for startups" and are "based on the type and volume of documents that you generate". The file drops "start around", then divides the same fee over 10,000 books to get $1 per 1000 pages, so both $10 and $1 are minimums. | A pricing spec takes $1 per 1000 pages as Prince's licence cost at 10,000 books, when the quote at that volume may be higher. |
| 2 | Medium | pdf-rendering.md:113, 124 | C6.5 quotes "with the highest resolution possible" without its context, and the table turns it into "Print-quality images: Yes, documented for Prince". The setting affects media queries, `srcset` choices and filter resolution. The page does not say whether an ordinary JPEG keeps its full pixels. | A reader takes it as documented that Prince keeps photos at full resolution. |
| 3 | Low | pdf-rendering.md:74, :26 | C3.7 says "A print API does not render" as a general fact, but the only source is Lulu's specification. | Someone assumes every print API needs a finished PDF without checking the vendor. |
| 4 | Low | pdf-rendering.md:177 | C9.5 lists both Hobby quotas, then says one 2 GiB instance "uses that up in about 9 days". The 9 days is for memory only; daemons stop when either quota is reached. | A busy daemon could use its 5 CPU-hours well before day 9. |

Notes: All 11 criteria are met; AC2 on wording, subject to #2. All arithmetic redone and matches. Apart from the findings, C1.5, C4.2, C5.3, C5.6, C6.3, C6.4, C8.6, C9.2 and C9.3 match their pages. Structure passes: 202 lines, clusters of 5-7. Not checked: the end of the Cloud Run page, the C7 laptop test, anything on a real Vercel deployment.
```

- Round 2: pending (must be a **fresh** reviewer)

All four findings are in `p1-15-correction-leftovers`.

## Handoff log

- 2026-12-19 s-Prashants-MacBook-Pro-312bee73: filed from rounds 1 and 2 of p1-03.
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: claimed.
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: closed all 11 criteria. Next: independent review by `reviewer-research`.
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: released to review/. all 11 criteria closed; ready for round 1
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: released to done/. round 1 PASS
