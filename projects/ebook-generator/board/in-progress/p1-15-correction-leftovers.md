---
id: p1-15-correction-leftovers
title: Close the small points left by the reviews of the correction cards
phase: 1
agent: researcher
status: in-progress
modules: []
depends_on: []
repo: knowledge-repo
severity: Medium
source: reviews of p1-09 to p1-14, 2026-12-20
created: 2026-12-20
claimed_by: s-Prashants-MacBook-Pro-312bee73
claimed_at: 2026-12-20T09:18:30+0530
branch: card/p1-15-correction-leftovers
---

# p1-15-correction-leftovers — Close the small points left by the reviews of the correction cards

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

The reviews of `p1-09` to `p1-14` passed, or will pass, with a few small points left. They are
collected here so that **`p1-07` verifies files that no longer change**. Each is a wording fix.

## Acceptance criteria

- [ ] AC1 — `competitors.md`: the §6 table gains rows or a "not compared" note for the §6 NFRs
      (page-wide consistency, appeal, simple language, cost, reliability), and the picture-style
      row is credited to KICKOFF §3 and §9.
- [ ] AC2 — `competitors.md`: C11.1 adds Inkfluence's "practical tips you can apply straight
      away"; MakePDFBook's My Books has a sourced claim of its own, and the table points to it.
- [ ] AC3 — `competitors.md`: C4.5 and brief row 3 add that AIWriteBook's founder says the user
      picks an art style and the studio builds a storyboard for every page.
- [ ] AC4 — `book-design.md`: the note above C1 says that only C1.2 and C1.3 talk about novels;
      C4.5 adds "unless you leave extra space between the lines".
- [ ] AC5 — `pdf-rendering.md`: C4.5 says Prince's fee *starts* around $2,000 and depends on
      volume, so the two figures per 1000 pages are minimums. C6.5 and the table no longer present
      "highest resolution possible" as proof that photos keep their pixels.
- [ ] AC6 — `pdf-rendering.md`: C3.7 and brief row 3 speak of Lulu's print API, not of all print
      APIs. C9.5 says the 9 days is for memory, and that either quota stops the daemons.
- [ ] AC7 — `image-consistency.md`: C2.1 says 15 March 2027 is the *earliest* possible shutdown
      date. C4.4 limits "no discount" to batch jobs and adds that Black Forest Labs' enterprise
      plan offers volume discounts. C7.5 says no more than `pdf-rendering` C7.4: each photo stayed
      a JPEG at its full pixel size.
- [ ] AC8 — `payments-india.md`: C5.5 says ₹15,000 is the limit for subscriptions and notes the
      FAQ's separate limits for a single UPI payment. C2.4 notes that the text version also lists
      payment links as free. C2.1 says how the price page treats Amex and Diners, so the open
      question has a claim behind it. C3.6 adds people with significant control to Stripe's list.
- [ ] AC9 — `ai-cost.md`: C5.4 shows how the batch price for Nano Banana Pro was worked out
      (Google's model page and C6.1) and rates it as an inference. Brief row 5 says that most
      batches finish much sooner than the limit. C5.6 labels 365 words a page as our pick from
      250 to 390. C2.4 cites Recraft's `styles.md`. The brief and C5.4 round the lowest image
      cost the same way. The C3.3 setup says how words are counted and how the JSON is written.
- [ ] AC10 — `image-consistency.md`: C4.3 adds Google's batch caps (100 batch requests at once,
      and queued tokens per tier for six image models). Brief row 4 says that Ideogram counts
      images, not requests, and that OpenAI's figures cover GPT-Image-2.5 only.

## Files to load

| Path | Why |
|---|---|
| the research file named in each criterion | the file to correct |
| the card it came from, in `board/done/` | §Review holds the finding |

## Out of scope

- New sources beyond what each fix needs.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-research.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-research`
- Round 1: pending
- Round 2: pending (must be a **fresh** reviewer)

## Handoff log

- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: filed from the reviews of p1-09 to p1-14.
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: claimed.
