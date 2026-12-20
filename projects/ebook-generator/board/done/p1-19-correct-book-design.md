---
id: p1-19-correct-book-design
title: Correct the 6 claims on book design that the verification did not bear out
phase: 1
agent: researcher
status: done
modules: []
depends_on: [p1-07-verification-pass]
repo: knowledge-repo
severity: High
source: p1-07-verification-pass, findings against p1-02-research-book-design, 2026-12-21
claimed_by: s-Prashants-MacBook-Pro-312bee73
claimed_at: 2026-12-21T00:18:50+0530
branch: 
created: 2026-12-21
review_round: 1
review_lines: 1
---

# p1-19-correct-book-design — Correct the 6 claims on book design that the verification did not bear out

## INDEX
1. [Goal](#goal)
2. [Findings](#findings) — what to correct
3. [Acceptance criteria](#acceptance-criteria)
4. [Files to load](#files-to-load)
5. [Out of scope](#out-of-scope)
6. [Pre-flight](#pre-flight)
7. [Review](#review)
8. [Handoff log](#handoff-log)

## Goal

`research/book-design.md` says what its sources say in C3.2, C5.1, C5.2, C6.5, C7.2, C7.3. Until then a spec has to cite
`research/verification-book-design.md`, which lists the part that holds, and not the claim itself.

## Findings

Filed against `p1-02-research-book-design`. The evidence is in the row of each claim in `research/verification-book-design.md`.

| Claim | Severity | Verdict | What does not hold | Concrete failure |
|---|---|---|---|---|
| C3.2 | High | PARTIAL | Not every condition opens with one sentence: two of the four in the excerpt have two | A fixed template for reference books would set a one-sentence limit that the book does not keep |
| C5.1 | High | PARTIAL | The list is not complete and does not say so. After illustrations come tables, foreword, preface, acknowledgements, introduction, abbreviations, chronology | A spec for front matter would leave out foreword, preface and introduction |
| C5.2 | High | PARTIAL | Contributors, between bibliography and illustration credits, is missing, and so are the conditions ("if not in front matter") | A spec for back matter would place acknowledgements twice or leave out contributors |
| C6.5 | High | PARTIAL | Three-edge bleed is for interior pages only; covers need it on all four sides. CMYK is stated for covers only | A cover made with three-edge bleed would lack it on the fourth side |
| C7.2 | High | PARTIAL | Colour is not banned: it may be set "in some sections", if not too light or dark | An EPUB rule would strip colour that Amazon allows |
| C7.3 | High | PARTIAL | Not every image needs a description: decorative ones should have an empty alt text | An EPUB rule would describe pictures that screen readers should skip |

## Acceptance criteria

- [x] AC1 — Each claim in the table says only what its source says, with the missing condition added, or carries
      an `UNVERIFIED` tag, or is marked as our own reading.
- [x] AC2 — No claim id changes. Every other place in the file that repeats a corrected part agrees with it.
- [x] AC3 — A fresh `research-verifier` checked each changed claim by the skill's method. It is not run by the
      session that made the change. The row in `research/verification-book-design.md` shows the new verdict.
- [x] AC4 — The counts and findings in `research/verification-log.md` and in the row file match the new rows.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/researcher.md` | role |
| `factory/skills/research-with-verification/SKILL.md` | how claims are written and verified |
| `research/book-design.md` (C3, C5, C6, C7) | the claims to correct |
| `research/verification-book-design.md` | what holds, what does not, and the quotes |
| `research/verification-log.md` | the prompt for a verifier, and the counts to update |

## Out of scope

- Claims that the row file lists as `PARTIAL` without a finding. They may be put right on the way, under AC3 and AC4.
- New research, and any decision or recommendation.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-research.md`'s checklist on 2026-12-21, 0 items fixed.

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

**What changed, per criterion**

| AC | Change | Checked by |
|---|---|---|
| 1 | C3.2 one or two sentences. C5.1 and C5.2 the full lists with their conditions. C6.5 bleed for interiors and for covers. C7.2 font colour is allowed in some sections. C7.3 decorative images | IngramSpark's and Amazon's pages; for C5.1 and C5.2 the passage from a normal browser, because the site refuses automated requests |
| 2 | The answer to question 3 under "Answers in brief". No claim id changed | Searched the file for each corrected fact |
| 3 | Fresh `research-verifier` agents, run by the session `s-Prashants-MacBook-Pro-2bf63931`, which wrote none of the claims. C6.5 was reworded once more after its second check and then checked again | `research/verification-book-design.md`, and the second check in `verification-log.md` |
| 4 | The same session updated the rows, the counts and the findings | Counted the rows of the file and compared them with both |

- Reviewer agent: `reviewer-research`
- Round 1: 2026-12-21, independent `reviewer-research` agent

```
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|---|---|---|---|
| 1 | Medium | research/book-design.md:110 | C6.5 says that for interiors the page says "only" that spot colours must be converted to CMYK. It also asks for 100% black on text of 24 pt or below, greyscale images in black-and-white books, and no "registration" black | A spec for the interior export cites C6.5 as the whole set of colour rules and sets small text in rich black |
| 2 | Medium | research/book-design.md:24 | The answer to question 3 lists back matter without contributors and illustration credits, the omission C5.2 was corrected for, and puts the author bio after the index | A reader of the brief builds a back-matter order without contributors |

Notes: all four criteria hold for the claims. C5.1 and C5.2 judged from the passage in their rows, as open.maricopa.edu refuses fetches; the heads of both lists are not in the 25-word quotes. 54 ids, unchanged; counted 40 / 13 / 0 / 1, as the row file and the log say.
Not checked: who authored the commit with the last rewording.
```

Leftovers: Both findings are carried by `p1-26-colour-gst-and-back-matter`.
- Round 2: pending

## Handoff log

- 2026-12-21 s-Prashants-MacBook-Pro-2bf63931: filed from the verification pass, `p1-07`.
- 2026-12-21 s-Prashants-MacBook-Pro-312bee73: claimed.
- 2026-12-21 s-Prashants-MacBook-Pro-312bee73: corrected the claims; the second check was run by the session `s-Prashants-MacBook-Pro-2bf63931`. Next: independent review by `reviewer-research`.
- 2026-12-21 s-Prashants-MacBook-Pro-312bee73: released to review/ (round 1). all criteria closed
- 2026-12-21 s-Prashants-MacBook-Pro-312bee73: released to done/. round 1 PASS
