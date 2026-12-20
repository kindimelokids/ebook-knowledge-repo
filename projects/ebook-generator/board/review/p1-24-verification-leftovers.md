---
id: p1-24-verification-leftovers
title: Put right four leftovers in the verification files
phase: 1
agent: researcher
status: review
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
- Round 1: pending
- Round 2: pending

## Handoff log

- 2026-12-21 s-Prashants-MacBook-Pro-2bf63931: filed from round 1 of `p1-07`.
- 2026-12-21 s-Prashants-MacBook-Pro-2bf63931: claimed.
- 2026-12-21 s-Prashants-MacBook-Pro-2bf63931: all four criteria closed; 25 corrected claims checked again by 18 fresh verifiers, two findings still open (`competitors` C5.2, `payments-india` C7.4). Next: independent review by `reviewer-research`.
- 2026-12-21 s-Prashants-MacBook-Pro-2bf63931: released to review/ (round 1). four criteria closed, 25 corrected claims checked again; ready for round 1
