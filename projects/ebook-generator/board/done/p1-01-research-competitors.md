---
id: p1-01-research-competitors
title: Research competitor AI ebook generators and their differentiators
phase: 1
agent: researcher
status: done
modules: []
depends_on: []
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-312bee73
claimed_at: 2026-12-19T22:31:38+0530
branch: card/p1-01-research-competitors
created: 2026-12-19
---

# p1-01-research-competitors — Research competitor AI ebook generators and their differentiators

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

Establish what existing AI ebook tools actually do, so the spec can state a differentiator that is true rather than assumed. KICKOFF §10 names Scrivibe, Designrr and ZebraLearn as starting points; find the rest.

## Questions to answer

1. For each competitor: inputs accepted, book types supported, export formats, whether interior layout is controllable, and price.
2. Does any competitor guarantee a page count? How?
3. Does any competitor offer per-book image style consistency? How is it described?
4. Which of them target India, and at what price points?
5. What do their users complain about publicly (and where — cite the thread)?
6. Which feature in KICKOFF §6 does **no** competitor currently offer?

## Acceptance criteria

- [x] AC1 — `projects/ebook-generator/research/competitors.md` exists, opens with a priority-sorted INDEX, and is ≤300 lines (split by question if longer).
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

- Pricing *our* tiers — that is Phase 4, from measured costs.
- Visual inspection of ZebraLearn's book design → `p1-02-research-book-design`.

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
| 1 | High | research/competitors.md:101 (C6.6), :27 | C6.6 says a reader self-assessment section was "not found on any page cited here". That is false. C6.1 cites https://www.inkfluenceai.com/workbook-generator, which says the AI builds study materials with "practice questions, and self-assessment exercises". It also lists "self-assessment tools" in its coaching worksheet pack. The `UNVERIFIED` tag covers absence from the product, not a wrong statement about the cited pages. | The spec lists "how much did you learn" (KICKOFF §6) as a feature rivals lack, and a page this file already cites disproves it. Not Critical only because p1-07 should catch it. |
| 2 | High | research/competitors.md:67 | "No page read describes **how** a page count is met" is contradicted by MakePDFBook pages the file cites. The home page says "The number of words depends on the pages, text size and paper size you choose". The refund page says a short book is corrected, "for example, rebuild or extend the book". The sentence has no claim id or source, and card question 2 asks "How?" directly. | KICKOFF §3's method is words-per-page, then adjust. The spec would present it as something no rival describes, when MakePDFBook describes a similar approach. With no id, p1-07's claim-by-claim check would miss it. |
| 3 | High | research/competitors.md:37-54, :136-144 | Question 1 asks for inputs, book types, exports, layout control and price **for each competitor**. Several cells are missing and not listed as open, which breaks AC4. No layout answer: Inkfluence, Youbooks, InkStantAI. No inputs: Inkfluence, Automateed, KDP Builder, InkStantAI. No book types: Designrr, InkStantAI, MakePDFBook. Some answers are on pages already cited: Youbooks' pricing page says it delivers "a cohesive draft, not a print layout", and InkStantAI's page lists business, self-help, children's and novel. | KICKOFF §10 names interior layout as "our differentiator". A spec writer cannot tell "no layout control" from "not checked" for three of the nine generators, so the claim cannot be made safely. |
| 4 | High | research/competitors.md:26 | "Answers in brief" lists "crashes" as a user complaint and cites C9. No C9 claim mentions a crash. The nearest text I found is one Youbooks review saying the app "kept on glitching", which C9.3 records only as language-detection errors. | This table is marked "read this first", so the spec could cite rival crashes as a known weakness with no claim behind it. A check by claim id would not catch it. |
| 5 | Medium | research/competitors.md:56-65, :23 | C3 omits KDP Builder's page-count choice. A page cited in C4.2 and C8.3 says "Choose age range and page count" and guides users to 24-32 pages for picture books and 48-64 for early readers. | A reader of C3 would conclude that only MakePDFBook lets the buyer choose a page count. |
| 6 | Medium | research/competitors.md:92-101 | C6 does not cover all of KICKOFF §6. "Tips after each chapter", the back cover and versioned downloads are neither found, not found, nor open. The "fixed per-case template" item comes from KICKOFF §3 and §10, not §6. | Question 6 is only partly answered, so a spec writer may read silence on these features as "common" or "unique". |
| 7 | Low | research/competitors.md:23 | The brief says MakePDFBook "refunds below 90%". C3.2 and the source say it corrects first where possible and refunds if it cannot. | The spec could overstate the rival's promise as an automatic refund. |
| 8 | Low | research/competitors.md:133, :44 | Two figures conflict on their own source pages and this is not noted. Inkfluence's AppSumo page shows both 4.0 and 4.1. Youbooks' page gives its minimum as both 15K and 10,000 words. | p1-07 may mark either claim PARTIAL because of the source's own inconsistency. |

Notes: Scope was competitors.md (domain gate) and its rows in research/INDEX.md (index gate). The INDEX rows pass. All 47 claims have stable ids in clusters of 3-7. Opened and supporting except as listed: makepdfbook.com (home, /refund, /english, /terms); inkfluenceai.com (children's book, workbook, pricing); aiwritebook.com (/en, /pricing); automateed.com (home, /pricing); kdpbuilder.com (children's book, workbook, /pricing); scrivibe.com (home, /docs, /buy-tokens); inkstantai.com; youbooks.com/pricing; designrr.io/pricing; AppSumo reviews; builtwritten.com. C5.1-C5.5 and C4.1-C4.4 hold up. Pages were read through a summarising fetch tool; AppSumo showed only 5 reviews per product. Not opened: zebralearn.com (C2.5), designrr.io home (part of C1.3). The other three C6.6 absences were not tested exhaustively.
```

### Round 1 fixes

| Finding | Reproduced? | Change | Verified by |
|---|---|---|---|
| 1 | Yes: searched the cited Inkfluence workbook page for "self-assess", 3 passages | Removed from C6.6; added C6.7 | Searched every page the file cites for the remaining C6.6 items |
| 2 | Yes: both quoted MakePDFBook passages are on the pages | Uncited sentence removed; added C3.7; brief row 2 says how | Text compared with the two pages |
| 3 | Yes: the cells were empty | Added C1.7, C10 (7 claims) and a table giving the claim for each tool and question | Every cell names a claim or says "none" or "not seen" |
| 4 | Yes: no C9 claim says "crash", nor do the AppSumo pages cited | Brief row 5 now says only what C9.3 says | Searched the three AppSumo pages for "crash": 0 |

**Two more errors of the same kind as finding 1, found by the author during that search
and not by the reviewer.** C6.6 also said no page shows uploaded images being restyled;
Inkfluence does this for characters (added C4.6, narrowed C6.6). The closing note of C4 said
no page covers non-fiction; AIWriteBook has such an option (added C4.5, brief row 3).

Findings 5 to 8 (Medium, Low) are left for a follow-up card, as the loop requires.
KDP Builder's page-count input appears in C10.5 only because finding 3 asked for inputs.

- Round 2: 2026-12-19, independent `reviewer-research` agent

```
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | research/competitors.md:132 (C6.6) | C6.6 says restyling uploaded photos or diagrams was "not found on any page cited here" and gives no near match. https://kdpbuilder.com/ai-workbook-creator (cited in C6.2, C6.4, C10.5) lets users "Bring an existing PDF, image or manuscript into the editors" and lists "Move, resize and restyle text and image elements". Not High: the same page says a flattened import "cannot be edited underneath", and it never offers to convert an upload to the book's art style. | The spec calls upload restyling absent from rivals. A p1-07 verifier finds "restyle ... image elements" on a cited page and marks the claim PARTIAL. |
| 2 | Medium | research/competitors.md:75, :39 | Scrivibe's "Book types" cell points to C1.1, which says only that a content-type field exists. No types are named, and the gap is not under Open questions. | A spec writer comparing book types with Scrivibe finds no answer behind a cell that looks answered. |
| 3 | Medium | research/competitors.md:23, :85-97 | Round 1 finding 5 is still open and I do not regrade it. C10.5 now records KDP Builder's page-count input, but C3 and brief row 2 do not. | A reader who loads only C3 concludes that MakePDFBook alone lets the buyer choose a page count. |
| 4 | Medium | research/competitors.md:123-133 | Round 1 finding 6 is still open and I do not regrade it. Tips after each chapter, the back cover and versioned downloads (KICKOFF §6) are neither found, not found nor open. | A spec writer may read the silence as "common" or "unique". |
| 5 | Low | research/competitors.md:24, :107 (C4.5) | Brief row 3 counts AIWriteBook's illustrated non-fiction option as per-book image consistency for non-fiction. The link to C4.3's reference sheets is the author's inference. | The spec could say a rival promises consistent non-fiction images, which the source does not say. |
| 6 | Low | research/competitors.md:165, :44 | Round 1 finding 8 is still open: source pages that contradict themselves are not noted. Re-confirmed only for Youbooks ("15k–300k" and "10,000–300,000" words). | p1-07 may mark C1.6 PARTIAL because of the source's own inconsistency. |

Notes: Scope was competitors.md (domain gate) and its rows in research/INDEX.md (index gate, passes). Round 1's four High fixes hold in the file and at source; finding 7 is also resolved. Opened 20+ cited pages, listed in the reviewer's report: aiwritebook, makepdfbook, inkfluenceai, kdpbuilder, inkstantai, youbooks, automateed, designrr, scrivibe, zebralearn, AppSumo. Not certain: C10.7's "12 kinds" (could be 11, the labels run together in the fetched text). Not opened, so C7.3, C7.5, C8.2, C9.4, C9.5 and the dollar pricing in C5.6 were not re-checked this round.
```


## Handoff log

- 2026-12-19 phase-0-setup: card created.
- 2026-12-19 s-Prashants-MacBook-Pro-312bee73: claimed.
- 2026-12-19 s-Prashants-MacBook-Pro-312bee73: wrote research/competitors.md (9 clusters, 47 claims) and started research/INDEX.md. Nothing was bought or run; Reddit and Trustpilot blocked automated reading. Next: independent review by `reviewer-research`.
- 2026-12-19 s-Prashants-MacBook-Pro-312bee73: released to review/. competitors.md ready for round 1
- 2026-12-19 s-Prashants-MacBook-Pro-312bee73: released to in-progress/. round 1 FAIL; fixing the four High findings
- 2026-12-19 s-Prashants-MacBook-Pro-312bee73: released to review/. four High findings fixed; ready for round 2 with a fresh reviewer
- 2026-12-19 s-Prashants-MacBook-Pro-312bee73: released to done/. round 2 PASS; leftovers in p1-09
