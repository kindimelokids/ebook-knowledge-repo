---
id: p1-13-ai-cost-follow-ups
title: Close the Medium and Low gaps left in the AI cost research
phase: 1
agent: researcher
status: done
modules: []
depends_on: []
repo: knowledge-repo
severity: Medium
source: review of p1-05-research-ai-cost round 1, 2026-12-19
created: 2026-12-19
claimed_by: s-Prashants-MacBook-Pro-312bee73
claimed_at: 2026-12-20T09:10:56+0530
branch: card/p1-13-ai-cost-follow-ups
---

# p1-13-ai-cost-follow-ups — Close the Medium and Low gaps left in the AI cost research

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

`research/ai-cost.md` passed review with ten smaller gaps. Closing them **before `p1-07`
verifies the file**, and before any spec quotes the rupee ranges, saves doing both twice.

## Acceptance criteria

- [x] AC1 — C6.1 and brief row 5 say that Google's 24 hours is a target and that a job
      expires after 48 hours, checked on https://aistudio.google.com/docs/batch-api.md.
- [x] AC2 — The brief's ₹ ranges name the models they cover. C5 adds Fable 5.2, GPT-6.3 Astra
      and Gemini Carbon, or says they are left out.
- [x] AC3 — Every figure that rests on C3.3 carries `UNVERIFIED` where it appears: brief
      rows 3 and 4, C4.2, C4.3 and C6.6. 5.46 characters a word is covered too.
- [x] AC4 — C2.4 also cites Recraft's `appendix.md` and gives the $0.005 style charge. C2.5
      also cites OpenAI's `models/gpt-image-2.md`.
- [x] AC5 — C5.6 separates costs that grow with words from costs fixed per chapter.
- [x] AC6 — C5.2 gives the right figure for GPT-6.2 Sol, and C6.6 states the 5-minute
      price and that every later chapter reuses the cache.
- [x] AC7 — The C3.3 sample can be repeated from the file, or is replaced by a real chapter.
- [x] AC8 — Google links use the address they now redirect to.
- [x] AC9 — Brief row 2's image price range is checked against Recraft's full price table,
      which lists V4.1 Flash V2 at $0.007 (found by the author, not the reviewer).

## Files to load

| Path | Why |
|---|---|
| `projects/ebook-generator/research/ai-cost.md` | the file to correct |
| the `p1-05-research-ai-cost` card, in `board/review/` or `board/done/` | §Review holds the verdict |

## Out of scope

- Calling any paid AI model, and choosing one.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-research.md`'s checklist on 2026-12-20, 0 items fixed.

## Review

**What changed, per criterion**

| AC | Change | Checked by |
|---|---|---|
| 1 | C6.1 and brief row 5 say Google's 24 hours is a target and that a job expires after 48 | Read the batch page: target turnaround, and `JOB_STATE_EXPIRED` after more than 48 hours |
| 2 | Brief ranges name their lowest and highest models; C5.2 and C5.3 now cover every text model in C1 (Hydrogen, Carbon, Astra and Fable 5.2 added); C5.4 adds Nano Banana Pro | Recomputed all 13 models by script |
| 3 | C3.4, C4.2, C4.3, C5.1 to C5.3, C5.6 and C6.6 and brief rows 3 and 4 each carry `UNVERIFIED`; C3.3 says 5.46 is from our one sample | Read every figure that uses 5.46 or 1.19 |
| 4 | C2.4 cites `appendix.md` and gives the $0.005 charge; C2.5 cites `models/gpt-image-2.md` | Read the three pages |
| 5 | C5.6 separates word-driven from per-chapter costs: ₹3.8 and ₹107.7 for 36,500 words in 10 chapters | Recomputed; matches the reviewer's figures |
| 6 | C5.2 gives ₹28.1 for GPT-6.2 Sol; C6.6 names the 5-minute price, the reuse assumption and the 1-hour figure | Recomputed: 28.148; $0.0068 and $0.0098 |
| 7 | The full sample paragraph, the JSON layout and a results table are in the file. The old text said "50-word" paragraph; it has 56 words | Rebuilt the sample from the file's text alone: same words, 5.43 to 5.48 characters a word, +13/19/26% and +30/42/56% |
| 8 | All 10 Google links use aistudio.google.com | Every link in the file returned 200 |
| 9 | Brief row 2 starts at $0.007, Recraft V4.1 Flash V2, with the price added to C2.4 | Read Recraft's full price table |

- Reviewer agent: `reviewer-research`
- Round 1: 2026-12-20, independent `reviewer-research` agent

```
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | ai-cost.md:136 (C5.4, against C2.1) | Nano Banana Pro's "₹61.8 in batch" has no stated basis, yet is rated High. C2.1 gives "half in batch" for Nano Banana 3 only, and Google's price page has no batch table for `gemini-3-pro-image`. Probably right: its model page lists Batch as supported, and the batch page says 50% of the standard price. The file shows neither step. | `p1-07` finds no batch price and marks the claim unsourced. A spec quotes an inference as a listed price. |
| 2 | Medium | ai-cost.md:27 (brief row 5) | "Batch jobs halve the price but are slow" says more than C6.1, which says most Anthropic batches finish within an hour. Google also says the majority are much quicker than 24 hours. | Someone who reads only the brief rules out batch, the largest saving listed. |
| 3 | Low | ai-cost.md:138 (C5.6) | "About 365 words a page" matches no figure in `book-design` C1, which spans 250 to 390, and is not labelled as our pick. | 36,500 words is taken as typical when the sources span 25,000 to 39,000. |
| 4 | Low | ai-cost.md:65 (C2.4) | That V4.1 Flash V2 takes no style is true, but it is on Recraft's `styles.md`, which C2.4 does not cite. | The cited pages cannot confirm it. |
| 5 | Low | ai-cost.md:32 against :136 | The brief says ₹6, C5.4 says ₹6.5; the exact figure is ₹6.46. | The two lines look inconsistent. |
| 6 | Low | this card, criterion 2 | It says 13 models were recomputed; C1 and C5 hold 14. | Suggests one model was skipped. |

Notes: all 9 criteria are met. All arithmetic was redone and matches, for all 14 text models. The
C3.3 sample can be repeated from the file, assuming words split on spaces, cut-off words count, and
JSON in Python `json.dumps` style, none of which the file states. Structure passes. Claims outside
this card's changes were not re-read.
```

- Round 2: pending (must be a **fresh** reviewer)

Findings 1 to 5 are in `p1-15-correction-leftovers`. Finding 6: the author's script
ran 13 of the 14 models. Gemini 4 Hydrogen was left out because its prices equal Gemini 3.8 Flash's
2027 prices, which were run; the reviewer recomputed all 14.

## Handoff log

- 2026-12-19 s-Prashants-MacBook-Pro-312bee73: filed from round 1 of p1-05.
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: claimed.
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: closed all 9 criteria. Next: independent review by `reviewer-research`.
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: released to review/. all 9 criteria closed; ready for round 1
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: released to done/. round 1 PASS
