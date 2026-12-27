---
id: p1-09-competitors-follow-ups
title: Close the Medium and Low gaps left in the competitor research
phase: 1
agent: researcher
status: done
modules: []
depends_on: []
repo: knowledge-repo
severity: Medium
source: review of p1-01-research-competitors rounds 1 and 2, 2026-12-19
created: 2026-12-19
claimed_by: s-Prashants-MacBook-Pro-312bee73
claimed_at: 2026-12-20T09:02:03+0530
branch: card/p1-09-competitors-follow-ups
---

# p1-09-competitors-follow-ups — Close the Medium and Low gaps left in the competitor research

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

`research/competitors.md` passed review with six smaller gaps. Closing them **before
`p1-07` verifies the file** saves verifying the same clusters twice.

## Acceptance criteria

- [x] AC1 — C3 and brief row 2 record that KDP Builder also lets the user choose a page
      count (its children's book and workbook pages).
- [x] AC2 — Each KICKOFF §6 item is found, not found or open in C6. Missing today: tips
      after each chapter, the back cover, versioned downloads. C6 already holds 7 claims,
      so it has to be split. The "fixed per-case template" item is credited to KICKOFF §3
      and §10, not §6.
- [x] AC3 — C6.6 mentions the near match on https://kdpbuilder.com/ai-workbook-creator,
      whose editor can "restyle text and image elements".
- [x] AC4 — Scrivibe's book types are named from https://www.scrivibe.com/docs, or listed
      as an open question.
- [x] AC5 — Brief row 3 and C4.5 say only what the source says about AIWriteBook's
      illustrated non-fiction option. No link to reference sheets is implied.
- [x] AC6 — Source pages that contradict themselves are noted: Youbooks' minimum length
      (15,000 and 10,000 words) and Inkfluence's AppSumo rating (4.0 and 4.1).
- [x] AC7 — C10.7's count of 12 kinds of book is confirmed on the live form.

## Files to load

| Path | Why |
|---|---|
| `projects/ebook-generator/research/competitors.md` | the file to correct |
| `projects/ebook-generator/board/done/p1-01-research-competitors.md` | §Review holds both verdicts |
| `KICKOFF.md` §6 | the feature list for AC2 |

## Out of scope

- New competitors, and signing up to any product.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-research.md`'s checklist on 2026-12-20, 0 items fixed.

## Review

**What changed, per criterion**

| AC | Change | Checked by |
|---|---|---|
| 1 | C3.5 and brief row 2 record KDP Builder's page-count choice | Read on both KDP Builder pages |
| 2 | New cluster C11 (7 claims) and a table giving every §6 item a status. C6.6 credits the per-case template to KICKOFF §3 and §10 | Searched a saved copy of all 28 cited pages for each item |
| 3 | C6.6 quotes "restyle text and image elements" and says what the page does not claim | Read on the page |
| 4 | C1.2 lists Scrivibe's eight genres; the C10 table points to it | Read the "Supported Genres" table in the docs |
| 5 | C4.5 and brief row 3 no longer imply reference sheets | Read the founder's reply on AppSumo |
| 6 | C1.6 notes 15,000 against 10,000 words; C9.4 notes 4.1 against 4.0 | Both figures found on each page |
| 7 | C10.7 names all 12. They are on the English page; the order form has no field for the kind of book, so the old wording "form offers" was wrong | Counted in the page source, then read the order form |

- Reviewer agent: `reviewer-research`
- Round 1: 2026-12-20, independent `reviewer-research` agent

```
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | competitors.md:151-171 | The table is headed "Every KICKOFF §6 item", but the §6 NFR line has no row or "not compared" note: consistency across all pages (fonts, colours, spacing, format), visually appealing, simple human-readable content, low cost per book, reliable under serverless limits. The row "One picture style across the book" is not a §6 item; it comes from KICKOFF §3 and §9. | A spec writer takes "every" literally and concludes that page-wide consistency was checked against rivals, or cites picture style as a §6 requirement. AC2 is met if "item" means feature. |
| 2 | Low | competitors.md:143 | C11.1's near matches leave out one on a page the file already cites: Inkfluence's workbook page says "Each chapter focuses on a specific skill, with practical tips you can apply straight away." | A reader judging how new "tips after each chapter" is does not learn that Inkfluence mentions tips in its chapters. |
| 3 | Low | competitors.md:145, 169 | The table says "Library found", but points only to C11.3, which is tagged UNVERIFIED as a whole with source "none". The supporting fact (My Books, kept 6 months) is sourced inline. | Specs may cite only verified claims, so a spec writer cannot cite the library finding. |

Notes: All 7 criteria are met, with the AC2 caveat in finding 1. Pages were read through a fetch tool that returns a model's extracts, so "not found" checks are weaker than a source search. No page failed to open. Not confirmed: C10.7's count of 12 (labels run together in the extract; the tool counted 11), and C4.5's "does not mention reference sheets or consistency" (the founder's reply was cut off at "Read more"). Structure passes: clusters of 3-7, 223 lines, INDEX.md row matches.
```

- Round 2: pending (must be a **fresh** reviewer)

**The two points the reviewer could not confirm, checked by the author on 2026-12-20.** The
raw page source of makepdfbook.com/english holds 12 separate labels, so 12 stands. The full text
of the founder's reply is in the AppSumo page source: it does not mention reference sheets or
consistency, so C4.5 stands, but it adds "You pick the trim size and art style and it builds a
storyboard for every page". That addition, and findings 1 to 3, are in
`p1-15-correction-leftovers`.

## Handoff log

- 2026-12-19 s-Prashants-MacBook-Pro-312bee73: filed from the two reviews of p1-01.
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: claimed.
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: closed all 7 criteria. The live MakePDFBook order form (https://makepdfbook.com/start?lang=en), not read for p1-01, also offers inside images, photo uploads, a back cover and a colour edition, so C2.4, C4.7, C5.5, C5.7, C10.7, C11.2 and C11.4 now use it. It was read without signing in. Next: independent review by `reviewer-research`.
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: released to review/. all 7 criteria closed; ready for round 1
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: released to done/. round 1 PASS
