---
id: p1-24-verification-leftovers
title: Put right four leftovers in the verification files
phase: 1
agent: researcher
status: done
modules: []
depends_on: [p1-07-verification-pass]
repo: knowledge-repo
severity: Medium
source: review of p1-07-verification-pass round 1, 2026-12-21
claimed_by: s-Prashants-MacBook-Pro-2bf63931
claimed_at: 2026-12-21T00:21:35+0530
branch: 
created: 2026-12-21
review_round: 1
review_lines: 1
---

# p1-24-verification-leftovers — Put right four leftovers in the verification files

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

The verification files say nothing that their own rows do not bear out. Do this **before `p1-08`**,
which copies verdicts and counts from them.

Source: review of p1-07-verification-pass round 1.

## Acceptance criteria

- [x] AC1 (Medium) — `payments-india` C8.1 is `PARTIAL`, without a finding: that a credit pack bought
      one at a time needs no mandate or 24-hour notice is our own reading, as the claim says, and not
      on RBI's page. The counts in `verification-payments-india.md` and `verification-log.md` match
      (one `CONFIRMED` fewer, one `PARTIAL` more), and the note on C8.1 fits the new verdict.
- [x] AC2 (Medium) — `verification-log.md` §The most consequential problem and the first note in
      `verification-ai-cost.md` no longer call all of C1, C2 and C5.4 confirmed. They name what does
      not hold: ₹61.8 for Nano Banana Pro in batch (C5.4), audio input (C1.3), the Contributor tier (C1.6).
- [x] AC3 (Low) — In `verification-pdf-rendering.md`, C5.7 gives the right reason for "a month": no
      spec relies on the period. The tag covers only the file size from C7.3.
- [x] AC4 (Low) — The heads of the six domain files no longer say "Not yet independently verified".
      They point to their row file.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/researcher.md` | role |
| `factory/skills/research-with-verification/SKILL.md` §Pass 2 | what each verdict means |
| `research/verification-log.md` | the counts and the section of AC2 |
| `research/verification-payments-india.md` | AC1 |
| `research/verification-ai-cost.md` | AC2 |
| `research/verification-pdf-rendering.md` | AC3 |
| the head of each of the six domain files in `research/` | AC4 |

## Out of scope

- The claims themselves: `p1-18` to `p1-23` correct those.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-research.md`'s checklist on 2026-12-21, 1 items fixed.

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

**What changed, per criterion**

| AC | Change |
|---|---|
| 1 | `payments-india` C8.1 is `PARTIAL`, no finding. The same rule was then applied to every claim that marks a part as our own reading: `payments-india` C1.3 and `image-consistency` C3.5 are `PARTIAL` too. `book-design` C1.5 stays `CONFIRMED`, because its reading is a sum that the verifier checked on the page's own rows |
| 2 | The log and the first note of the AI cost rows name ₹61.8 (C5.4) and audio input (C1.3). The Contributor tier is no longer named: C1.6 was corrected in `dc5d979`, states the exception itself, and is now `CONFIRMED` |
| 3 | `pdf-rendering` C5.7 gives both reasons |
| 4 | The six heads point to their row files |

**Also in this pass:** the second check of the 25 claims changed under `p1-18` to `p1-23`, asked for by the
session that holds those cards, because it edits the same files. `verification-log.md` §The second check
says how it was run. So the counts moved by more than AC1 says: from 219/69/0/20 to 235/53/0/20.

- Reviewer agent: `reviewer-research`
- Round 1: 2026-12-21, independent `reviewer-research` agent

```
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | projects/ebook-generator/research/verification-competitors.md:28 (also :13 and :114; verification-log.md:49) | The open **High** on C5.2 names a failure that cannot happen. `PARTIAL` is defensible: the cited home page does put the prices under "Custom Tamil PDF book" and shows none for other languages. But https://makepdfbook.com/english, which the same domain file cites for C3.1 and C5.4, lists the same six prices (₹139 to ₹899) for the same A5 page counts. It says the price "is the same per page in Tamil, Hindi, Telugu, English, Marathi, Bengali and Urdu". So "price tiers for English books would be set against the prices of Tamil ones" does no harm. "What holds: every number, for a Tamil book" is narrower than the vendor's own pages. The note on C5.3 repeats the doubt. | The `p1-18` session narrows a true claim to Tamil and spends another verifier on it. A pricing spec that follows "What holds" treats the rival's English price as unknown, although it is published. Medium, not High: the fix is one row, and C5.4 already points to the English page. |
| 2 | Medium | projects/ebook-generator/research/verification-log.md:56 (also :49, :54; verification-competitors.md:13; verification-payments-india.md:13) | "The two open ones are what is left of two old findings after the correction" is not what the cards show. The old C5.2 finding was the ₹124 floor and the 9.5 pt text (`p1-18`:43), and both are now in the claim. The old C7.4 finding was that the HS code was tied to the purpose code (`p1-23`:46), and that is corrected too. The parts that fail now are new: the Tamil heading, and the sign-up question for new users. Neither is in the card where the log says it is filed. For C7.4, the old finding itself said "only the Import Export Code is tied to the purpose code", which is the wording the new row faults. | Someone closing `p1-18` or `p1-23` from its Findings table sees both points already corrected and finds no description of the open High there. Medium, because AC3 of those cards sends them to the row file, which does describe it. |
| 3 | Medium | projects/ebook-generator/research/verification-log.md:100-103; verification-pdf-rendering.md:93 and :100; verification-image-consistency.md:70 and :86 | The "our own reading" rule is applied evenly only to claims that **mark** the reading. Where the row file itself says that no page states a part, verdicts differ. `pdf-rendering` C9.5 ("no page says it in those words") and `image-consistency` C6.3 ("no page says it") are `CONFIRMED`. `competitors` C2.5 ("inferences; the page states neither"), `ai-cost` C4.1 ("only implied") and `ai-cost` C7.1 (source not named) are `PARTIAL` for the same kind of gap. The log does not state this limit of the rule. | A job-design spec that reads only the verdict cites "Daemons … without a request time limit" as a confirmed Vercel statement. I opened both Daemons pages: they say "continuously" and "runs without stopping", list no run limit, and warn "An instance can stop at any time". The note covers the first point, but it stands below the rows. |

Notes:
- **Scope:** all 308 rows, the log, six domain files, `INDEX.md`, the Findings tables of `p1-18` to `p1-23`, `p1-07` and the skill. Verdict counts (235/53/0/20), the move from 219/69/0/20, the 25 claims, the 18 `-r2` verifiers and all line counts agree. Claims were written and corrected by `312bee73`, not by this session.
- **Criteria:** AC1, AC3 and AC4 are met. AC2 is met in substance: the Contributor tier is no longer named because C1.6 now states it and is `CONFIRMED`, and the card records that. `book-design` C1.5 staying `CONFIRMED` is right: its five A5 rows fit 3 + words ÷ 100 exactly.
- **`-r2` rows:** I opened cited sources for 22 of 25: `competitors` all 5; `book-design` C3.2, C6.5, C7.2, C7.3; `pdf-rendering` both; `image-consistency` C3.5; `ai-cost` C1.6; `payments-india` all 9, except that C2.7 was checked only against Razorpay's blog. Apart from finding 1, verdicts and quotes hold. `payments-india` C7.4 as `PARTIAL`/High is right: the purpose-code sentence stands under "Existing Razorpay User", and new users get their own Import Export Code step. `ai-cost` C4.4 has no page; `UNSOURCED` is right by the skill.
- **Not checked:** open.maricopa.edu returned 403 and I did not get around it, so `book-design` C5.1 and C5.2 rest on the log's browser passage. So does "+FX charges" in `payments-india` C2.3. Most pages reached me as tool extracts; the Google price page was read to 100,000 of 123,588 characters. For rows from the first pass I checked consistency, not sources, except the Daemons pages.
- **Taken on the log's word:** what each verifier was given and opened, and that none opened a repo file. I had no git access, so I did not check that the verdicts match the text at `0df3e43`; I compared them with the current files.
```

- Round 2: pending

All three findings are in `p1-25-verification-wording`.

## Handoff log

- 2026-12-21 s-Prashants-MacBook-Pro-2bf63931: filed from round 1 of `p1-07`.
- 2026-12-21 s-Prashants-MacBook-Pro-2bf63931: claimed.
- 2026-12-21 s-Prashants-MacBook-Pro-2bf63931: all four criteria closed; 25 corrected claims checked again by 18 fresh verifiers, two findings still open (`competitors` C5.2, `payments-india` C7.4). Next: independent review by `reviewer-research`.
- 2026-12-21 s-Prashants-MacBook-Pro-2bf63931: released to review/ (round 1). four criteria closed, 25 corrected claims checked again; ready for round 1
- 2026-12-21 s-Prashants-MacBook-Pro-2bf63931: round 1 PASS, zero Critical or High; 3 Medium filed as `p1-25`.
- 2026-12-21 s-Prashants-MacBook-Pro-2bf63931: released to done/. round 1 PASS; 25 corrected claims checked again, leftovers in p1-25
