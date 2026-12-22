---
id: p2-09-feature-08-library.f1-print-interior-covers
title: "Feature 08: whether the front and back covers are also inside the print interior"
phase: 2
agent: spec-writer
status: in-progress
modules: []
depends_on: [p2-09-feature-08-library]
repo: knowledge-repo
severity: High
parent: p2-09-feature-08-library
depth: 1
source: review of p2-09-feature-08-library round 2, 2026-12-22
created: 2026-12-22
claimed_by: s-Prashants-MacBook-Pro-5d7be287
claimed_at: 2026-12-22T11:09:37+0530
branch: 
---

# p2-09-feature-08-library.f1-print-interior-covers — fix surviving finding: print-interior-covers

## INDEX
1. [The finding, verbatim](#the-finding-verbatim) — the contract
2. [Reproduction](#reproduction)
3. [Acceptance criteria](#acceptance-criteria)
4. [Files to load](#files-to-load)
5. [Out of scope](#out-of-scope)
6. [Pre-flight](#pre-flight)
7. [Review](#review)
8. [Handoff log](#handoff-log)

## The finding, verbatim

Paste the reviewer's row and its concrete failure from `p2-09-feature-08-library`'s round-2 verdict,
**unedited**. Rewriting it is how a finding becomes a different, easier problem.

> | 1 | High | projects/ebook-generator/specs/features/feature-08-library.md:75-78, 157, 164 (card :57) | The fix for round-1 finding 1 puts the front and back covers inside the print interior, so they are also on the wrap cover (AC15: "the wrap cover repeats the front and back covers"). This is a product choice that has alternatives. The card's own fix row names one: padding with blank pages. Another is changing N3 for the interior, through p2-15. Still, A4 files it under "Assumptions — points with one real answer, stated by the writer, not the owner". It is neither an owner answer nor an owner-delegated choice with the options weighed, as D1 is. It also cites owner Q1 as support. Q1 makes the wrap cover the PDF that holds "back, spine, front" and says nothing about covers inside the interior. This breaks card AC3 ("Anything SPEC.md leaves open is asked of the owner … never guessed") and the router's "Never guess an answer a spec needs". | A user prints a 24-page picture book through KDP. The paperback has the wrap cover outside, then the same front-cover art again as inside page 1, and the back cover with its blurb again as the last inside page. Every printed book from the app has two of each cover, and the owner never chose this. p2-15 then writes "N3's print-ready PDF is the print interior" into SPEC as settled, and feature-05 builds the covers into the interior. If the owner wants covers only on the wrap, the interior layout, N3 and the spine counts all have to be redone. |

## Reproduction

```sh
cd <your clone> && grep -n "A4\|repeats the front and back" projects/ebook-generator/specs/features/feature-08-library.md
```

Observed 2026-12-22: AC15 says the print interior holds every page of the screen PDF, the front and back
covers included, and that "the wrap cover repeats the front and back covers"; A4, under "Assumptions — points
with one real answer", gives that as the writer's assumption. It has alternatives (blank pages to reach
N3's N to N+2 and KDP's 24-page minimum; or changing N3 for the interior through `p2-15`, with R11's 24-page floor
then applying to the interior), none asked of the owner or taken as an owner-delegated choice.

## Acceptance criteria

- [ ] AC1 — Given the input in the reproduction, when it is run, then the defect
      is gone — shown by that same reproduction now producing a rule for the covers in the print interior
      traced to an owner answer (`AskUserQuestion`), or, if the owner has delegated, an "owner-delegated
      <date>: recommended option" with the options weighed; A4 is no longer in Assumptions, and AC15, AC18 and
      the file's "For `p2-15`" paragraph agree with the answer (interior page count, KDP's 24-page minimum, N3).
- [ ] AC2 — The **class** is addressed, not only this instance: every other writer's assumption in the
      file (A1–A6) is checked for having more than one real answer; any that does is asked (or delegated) the
      same way; state what was found.
- [ ] AC3 — A regression check fails without the fix: the reproduction's grep, run on the parent's
      version of the file, shows A4 as an assumption; run on the fixed file, it shows a sourced rule.

If the finding is disputed, AC1 becomes "determine whether the finding is real,
with evidence"; closing with "it was not, and here is why" is a valid outcome.

## Files to load

| Path | Why |
|---|---|
| `projects/ebook-generator/specs/features/feature-08-library.md` | the defect |
| `factory/agents/spec-writer.md`, `factory/skills/spec-interview/SKILL.md` | role, the interview rules |
| `projects/ebook-generator/specs/SPEC.md` N3, F5, F8; `specs/TRACEABILITY.md` R9, R11 | what the answer must agree with |
| `projects/ebook-generator/research/book-design.md` C6.1, C6.7 | KDP's page minimum; the cover as its own PDF |
| `projects/ebook-generator/board/done/p2-09-feature-08-library.md` | the parent's round-2 verdict |

## Out of scope

- The parent card's other scope — it passed and is closed.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-spec.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-spec`
- Round 1: pending — **not** a reviewer who graded either round of `p2-09-feature-08-library`
- Round 2: pending — fresh

## Handoff log

- 2026-12-22 s-Prashants-MacBook-Pro-5d7be287: created by split.sh from p2-09-feature-08-library round 2 (depth 1).
- 2026-12-22 s-Prashants-MacBook-Pro-5d7be287: claimed.
