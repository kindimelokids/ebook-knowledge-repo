---
id: p1-15-correction-leftovers
title: Close the small points left by the reviews of the correction cards
phase: 1
agent: researcher
status: done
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

- [x] AC1 — `competitors.md`: the §6 table gains rows or a "not compared" note for the §6 NFRs
      (page-wide consistency, appeal, simple language, cost, reliability), and the picture-style
      row is credited to KICKOFF §3 and §9.
- [x] AC2 — `competitors.md`: C11.1 adds Inkfluence's "practical tips you can apply straight
      away"; MakePDFBook's My Books has a sourced claim of its own, and the table points to it.
- [x] AC3 — `competitors.md`: C4.5 and brief row 3 add that AIWriteBook's founder says the user
      picks an art style and the studio builds a storyboard for every page.
- [x] AC4 — `book-design.md`: the note above C1 says that only C1.2 and C1.3 talk about novels;
      C4.5 adds "unless you leave extra space between the lines".
- [x] AC5 — `pdf-rendering.md`: C4.5 says Prince's fee *starts* around $2,000 and depends on
      volume, so the two figures per 1000 pages are minimums. C6.5 and the table no longer present
      "highest resolution possible" as proof that photos keep their pixels.
- [x] AC6 — `pdf-rendering.md`: C3.7 and brief row 3 speak of Lulu's print API, not of all print
      APIs. C9.5 says the 9 days is for memory, and that either quota stops the daemons.
- [x] AC7 — `image-consistency.md`: C2.1 says 15 March 2027 is the *earliest* possible shutdown
      date. C4.4 limits "no discount" to batch jobs and adds that Black Forest Labs' enterprise
      plan offers volume discounts. C7.5 says no more than `pdf-rendering` C7.4: each photo stayed
      a JPEG at its full pixel size.
- [x] AC8 — `payments-india.md`: C5.5 says ₹15,000 is the limit for subscriptions and notes the
      FAQ's separate limits for a single UPI payment. C2.4 notes that the text version also lists
      payment links as free. C2.1 says how the price page treats Amex and Diners, so the open
      question has a claim behind it. C3.6 adds people with significant control to Stripe's list.
- [x] AC9 — `ai-cost.md`: C5.4 shows how the batch price for Nano Banana Pro was worked out
      (Google's model page and C6.1) and rates it as an inference. Brief row 5 says that most
      batches finish much sooner than the limit. C5.6 labels 365 words a page as our pick from
      250 to 390. C2.4 cites Recraft's `styles.md`. The brief and C5.4 round the lowest image
      cost the same way. The C3.3 setup says how words are counted and how the JSON is written.
- [x] AC10 — `image-consistency.md`: C4.3 adds Google's batch caps (100 batch requests at once,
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

- [x] Checked against `factory/agents/reviewer-research.md`'s checklist on 2026-12-20, 0 items fixed.

## Review

**What changed, per criterion**

| AC | Change | Checked by |
|---|---|---|
| 1 | The §6 table has three new rows for the quality requirements, marked not compared where they need finished books, and the picture-style row names KICKOFF §3 and §9 | Read KICKOFF §3, §6 and §9 |
| 2 | C2.6 is a new sourced claim for My Books; the table and C11.3 point to it. C11.1 adds Inkfluence's line, worded as text from a sample ebook, because that is where it stands on the page | Read the delivery page, and the 30 lines around the Inkfluence sentence: it is in the introduction of "The Tiny Launch Kit", one of the example ebooks |
| 3 | C4.5 and brief row 3 add the art style and the storyboard | Founder's full reply in the AppSumo page source, read for p1-09 |
| 4 | The note says only C1.2 and C1.3 talk about novels; C4.5 adds the line-spacing exception | Re-read the workbook guide |
| 5 | C4.5 says "start around" and "at least"; C6.5 says what the Prince setting affects; the table says "Not stated on the page read" | Re-read both Prince pages |
| 6 | C3.7 and brief row 3 speak of Lulu only; C9.5 separates the two quotas | Re-read the daemon limits page |
| 7 | C2.1 says "at the earliest"; C4.4 limits the claim to batch discounts and adds the enterprise plan; C7.5 matches `pdf-rendering` C7.4 | Re-read Google's deprecations page and bfl.ai/pricing |
| 8 | C5.5, C2.4, C2.1, C3.6 and the Amex question changed as asked | Re-read the FAQ, both versions of the price page and Stripe's account page. The browser page shows Amex and Diners as logos among the card methods |
| 9 | C5.4 marks ₹61.8 as our inference, Medium; brief row 5 and C6.1 say most jobs finish sooner; C5.6 labels 365 as our pick; C2.4 cites `styles.md`; image costs rounded alike; the sample setup says how words and JSON are made | Google's price page has no batch table under Nano Banana Pro, and its model page lists batch as supported |
| 10 | C4.3 gives the batch caps; brief row 4 separates OpenAI 2.5, Recraft, FLUX and Ideogram | Read the batch section of Google's limits page, all three tiers, and Ideogram's limits page |

- Reviewer agent: `reviewer-research`
- Round 1: 2026-12-20, independent `reviewer-research` agent

```
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | pdf-rendering.md:113 (C6.5) | Says Prince's "highest resolution possible" default affects filters. The page says that under the default, filter resolution is 96 DPI "for compatibility reasons"; it rises only when a fixed DPI is set. | Someone leaves the setting alone and gets 96 DPI blurs and shadows in a 300 DPI book. |
| 2 | Low | ai-cost.md:140 (C5.6) | Applies 365 words a page, picked from the 6×9 range, to "the same 100 pages", which C5 defines as A5. For 5.5×8.5, the nearest size, `book-design` C1 gives averages of 225 to 330. | A reader takes ₹107.7 (Sonnet 5.5) as the cost of 100 full-text A5 pages; 330 words a page gives about ₹98 and 290 about ₹88. |

Notes: all 10 criteria are met, and no other line disagrees with a changed claim. Arithmetic and
structure pass. Could not verify: the browser version of Razorpay's price page (only the text
version was served; it matches C2.1 and C2.4), and the end of the AppSumo founder's reply behind
`competitors` C4.5 (trim size, art style, storyboard), which was cut off at "Read more".
```

- Round 2: pending (must be a **fresh** reviewer)

Both findings are in `p1-16-prince-filters-and-a5-words`.

## Handoff log

- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: filed from the reviews of p1-09 to p1-14.
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: claimed.
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: closed all 10 criteria. All links returned 200 except open.maricopa.edu (`book-design` C5.1, C5.2, not changed here), which now refuses automated requests. Next: independent review by `reviewer-research`.
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: released to review/. all 10 criteria closed; ready for round 1
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: released to done/. round 1 PASS
