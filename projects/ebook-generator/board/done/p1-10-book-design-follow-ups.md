---
id: p1-10-book-design-follow-ups
title: Close the Medium and Low gaps left in the book design research
phase: 1
agent: researcher
status: done
modules: []
depends_on: []
repo: knowledge-repo
severity: Medium
source: review of p1-02-research-book-design rounds 1 and 2, 2026-12-19
created: 2026-12-19
claimed_by: s-Prashants-MacBook-Pro-312bee73
claimed_at: 2026-12-20T09:05:20+0530
branch: card/p1-10-book-design-follow-ups
---

# p1-10-book-design-follow-ups — Close the Medium and Low gaps left in the book design research

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

`research/book-design.md` has eight smaller gaps left from its two reviews. Closing them
**before `p1-07` verifies the file** saves verifying the same clusters twice.

## Acceptance criteria

- [x] AC1 — Brief row 4 shows that the sources disagree at 5×8 too (C1.4 gives 200), and
      gives the observed ranges from C1.2.
- [x] AC2 — The note above C1 and brief row 4 no longer say that MakePDFBook's figures are
      for pages full of text. Its page does not say what its pages contain, and its table
      fits about 3 fixed pages plus 100 words per A5 page.
- [x] AC3 — Brief row 1 gives the inner margin as C4.3 does: at least 0.75 in for glued
      workbooks, 0.5 in for wire-bound, from one printer.
- [x] AC4 — C6.4 says that two KDP pages disagree on spine text: "at least 79" and "more
      than 79" pages.
- [x] AC5 — Line 158 (open question on words per page) drops "C1 covers text-only pages",
      for the same reason as AC2.
- [x] AC6 — Brief row 2 says that the Digitotal pages seen differ from its sales page:
      no "Investigations" heading, and tests under "Advice" (C9.3).
- [x] AC7 — Brief row 1 does not present 10–12 pt as a workbook norm. C2.5 is general
      advice; the workbook guide behind C4.1 and C4.5 gives 14–24 pt for children. Add the
      workbook figure as a claim, or list workbook type size as open.
- [x] AC8 — Brief row 3 says no more than C5.5 and C5.6 do: a disclaimer is optional on
      the copyright page, and the case book seen repeats one on every case page.

## Files to load

| Path | Why |
|---|---|
| `projects/ebook-generator/research/book-design.md` | the file to correct |
| the `p1-02-research-book-design` card, in `board/review/` or `board/done/` | §Review holds the verdict |

## Out of scope

- New sources beyond what the eight fixes need, and buying any book.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-research.md`'s checklist on 2026-12-20, 0 items fixed.

## Review

**What changed, per criterion**

| AC | Change | Checked by |
|---|---|---|
| 1 | Brief row 4 gives the averages (200–260 at 5×8, 250–390 at 6×9) and C1.2's common ranges | Recomputed from C1.1 to C1.4 |
| 2 | The note above C1 and brief row 4 say that MakePDFBook does not state what its pages contain; C1.5 adds the 3-page-plus-100-words fit, marked as our reading | Re-read the price table: 33, 53, 103, 153 and 203 pages for 3,000 to 20,000 words |
| 3 | Brief row 1 gives 0.75 in glued and 0.5 in wire-bound, from one printer | Compared with C4.3 |
| 4 | C6.4 gives both wordings, page by page, and the 80-page rule of KDP's cover tools | Re-read the three KDP pages |
| 5 | The open question no longer says "text-only pages"; its "three times" is now "two times", for similar page sizes | Recomputed: about 100 on A5 against 225 to 330 at 5.5×8.5 |
| 6 | Brief row 2 says the pages seen have no "Investigations" heading and put tests under "Advice" | Compared with C9.3 |
| 7 | C4.5 adds the guide's 14–24 pt for children and that it gives no adult size; the brief separates that from C2.5; adult type size is an open question | Re-read the workbook guide |
| 8 | Brief row 3 says no more than C5.5 and C5.6 | Compared with both claims |

- Reviewer agent: `reviewer-research`
- Round 1: 2026-12-20, independent `reviewer-research` agent

```
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|---|---|---|---|
| 1 | Low | book-design.md:38 | The note says "C1.1 to C1.4 are estimates for ordinary text books". Gatekeeper (C1.1) and the UK calculator (C1.4) do not say so; C1.2 and C1.3 do talk about novels. The next sentence is accurate. | The same kind of unsupported attribution that AC2 removed for MakePDFBook. No figure changes. |
| 2 | Low | book-design.md:84 | C4.5 gives adult "lines of about 5 in at most" but drops the source's exception: "unless you leave extra space between the lines (leading)". | A template author could treat 5 in as a hard cap. |

Notes: All 8 criteria are met in the file itself. C1.5's arithmetic, the brief's averages and "more than two times" recompute correctly. C6.4 confirmed on all three KDP pages; C4.3 and C4.5 confirmed. Structure passes: 173 lines, clusters of 4-7. Limits: WebFetch returns extracts; the Digitotal preview images could not be viewed, so C5.6 and C9.3 were checked only against the brief.
```

- Round 2: pending (must be a **fresh** reviewer)

Both findings are in `p1-15-correction-leftovers`.

## Handoff log

- 2026-12-19 s-Prashants-MacBook-Pro-312bee73: filed from rounds 1 and 2 of p1-02.
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: claimed.
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: closed all 8 criteria. Next: independent review by `reviewer-research`.
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: released to review/. all 8 criteria closed; ready for round 1
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: released to done/. round 1 PASS
