# Page-fit prototype — questions, pre-registered before the run (p4-03)

## INDEX
1. [The three questions](#the-three-questions) — read this first; written before any measurement was committed
2. [What would settle each](#what-would-settle-each) — the numbers and the time box fixed in advance
3. [What the run will and will not do](#what-the-run-will-and-will-not-do) — scope bound before results

Committed 2026-12-27, before the results in `results/` and before `README.md`'s measured tables.
This records the questions and the numbers that would end them, so the answers that follow cannot move them.

## The three questions

Research `research/INDEX.md` §What still needs a measurement or an answer, P4-g (rows 4, 5, 6):

| # | Question | Source row |
|---|---|---|
| Q1 | For each of the four Phase 3 themes and the Hindi and Urdu samples: how many words fit on a body-text page, and how many pages does each extra (tips, worksheet, MCQs, QnA, checklist) take? | `book-design` question 5; `pdf-rendering` question 4's inputs |
| Q2 | How many renders does a write → render → count → adjust loop need to reach the ordered page count for 24, 60 and 120-page books of each of the four types? | `pdf-rendering` question 4 |
| Q3 | What happens when a case's text is longer than one page in the reference / case book template, and what rule must the writer follow? | `book-design` question 6 |

## What would settle each

- **Q1 (descriptive).** Settled when every one of the six samples has a measured body-text words-per-page figure
  (mean, min, max, from the rendered PDF's text layer) and a measured page count for every extra it contains.
  For the Urdu sample, whose 9-page excerpt contains no extras pages, the extras pages come from the picture-book
  theme's rendered sample and the absence in the Urdu excerpt is stated. No pass/fail threshold: the answer is the numbers.
- **Q2 (number).** Settled when all 12 books (4 types × 3 ordered lengths: 24, 60, 120) have a final page count
  read from the rendered PDF, the renders used, the wall time of every render, and every first-render miss.
  **Pre-registered pass bar: at most 3 renders per book, and all 12 end inside N to N+2** (SPEC.md N3;
  feature-05 AC27 accepts N to N+2 as "the ordered page count"). A book that misses for a reason the prototype
  cannot fix is reported as a miss, not hidden.
- **Q3 (number + rule).** Settled when the reference-case-book case page, rendered with the theme's own CSS and
  headless Chrome, has a measured maximum word (or item) count for each of its seven parts before its box overflows,
  a measured result for a case at 1.5×, 2× and 3× the sample's longest case (does the page count grow, or does the
  text clip?), and a stated writer rule derived from those numbers.
- **Time box:** one working session on this machine (macOS, headless Google Chrome, system fonts). No Vercel
  measurement and no other renderer (out of scope: `p4-04`, `p4-07`).

## What the run will and will not do

- Will: measure on this machine, commit the raw numbers and the scripts that produce them, and state one answer per
  question (yes / no / still open) with what was not tested.
- Will not: choose a renderer, edit a template or take any architecture decision (an ADR card does that, if needed).
- Headless Chrome is the Phase 3 sample renderer; these numbers describe these themes in headless Chrome, not
  another engine and not Vercel.
