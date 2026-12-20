---
id: p0f-43-claims-a-verifier-cannot-fetch
title: Claims a verifier cannot fetch, and who runs the pass
phase: 0
agent: implementer
status: done
modules: []
depends_on: []
repo: knowledge-repo
severity: Medium
source: review of p0f-42 round 1, 2026-12-20 (findings 1 to 8)
claimed_by: s-Prashants-MacBook-Pro-312bee73
claimed_at: 2026-12-20T15:04:26+0530
branch: 
created: 2026-12-20
review_round: 2
---

# p0f-43 — Claims a verifier cannot fetch, and who runs the pass

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

What the review of `p0f-42` left over. To be done before `p1-07` starts.

## Acceptance criteria

- [x] AC1 — For a claim that is a calculation, a test of our own, or has no source, and for a page that cannot be fetched, the method says what the verifier gets, which verdict follows and what stands in place of the quote. The gate and `p1-07` allow it.
- [x] AC2 — `p1-07` names a role that may do its work, and lists the claims that need a browser.
- [x] AC3 — The log shows the session that ran the pass, and per verifier the domain, the cluster, everything it was given and everything it opened.
- [x] AC4 — The verifier gets the retrieval date of each claim, and has no tool that its method forbids.
- [x] AC5 — `p1-08` lists the files of the log by name, and its log records the change.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/research-verifier.md` | §Method, §Verdicts, §Output |
| `factory/skills/research-with-verification/SKILL.md` | §Pass 2, §The verification log |
| `factory/standards/definition-of-done.md` | the gate for the verification card |
| `factory/agents/reviewer-research.md` | the verification card |
| `projects/ebook-generator/board/todo/p1-07-*.md`, `projects/ebook-generator/board/todo/p1-08-*.md` | the cards that write and read the log |

## Out of scope

- Running any verifier: that is `p1-07`.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-spec.md`'s checklist on 2026-12-20, 0 items fixed.

## Review

**What changed, per criterion**

| AC | Change | Checked by |
|---|---|---|
| 1 | The skill has a table for four kinds of claim: what the verifier also gets, the verdict, and what replaces the quote. The verifier, the gate, `reviewer-research` and `p1-07` follow it. UNSOURCED is no finding on a claim already tagged `UNVERIFIED` | Walked the 22 claims of finding 1 through the table; each has one row |
| 2 | Role `researcher`, run by the session itself. The claims that need a browser are listed on the card | Compared with `researcher.md`: it may read the research files and write in `research/` |
| 3 | The log names the session, and per verifier the domain, the cluster, what it was given and every page it opened that the cluster does not cite | Read the gate, the skill and `reviewer-research` together |
| 4 | Dates are in the prompt, with where to find them. `WebSearch` and the repo search tools are gone | Tools in the frontmatter against each step of §Method |
| 5 | Seven names, and a line in its log | Read. Searched `factory/`, `research/` and `board/todo/` for `verification-` and `verifier` |

- Reviewer agent: `reviewer-spec`
- Round 1: 2026-12-20, independent `reviewer-spec` agent

```
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|---|---|---|---|
| 1 | High | research-verifier.md:47-48; research-with-verification/SKILL.md:66-67, 73, 116; p1-08:38 | A calculation is CONFIRMED when the arithmetic comes out, even if an input has no support. Eight claims that rest on our own sample (`ai-cost` C3.3) would get it: C3.4, C4.2, C4.3, C5.1-5.3, C5.6, C6.6. The caveat stands only in the skill | `p1-08` lists C5.1 (₹1.4 a book) as safe; `spec-writer` and `reviewer-spec` load the log, not the skill. The cost target of the spec then rests on one made-up paragraph |
| 2 | Medium | SKILL.md:71-76; p1-07:54-56 | `ai-cost` C4.1 rests on KICKOFF §3 and fits no row | UNSOURCED and a false Critical, or the session breaks AC3 |
| 3 | Medium | p1-07:54-56 | Calculations that also cite a URL are not listed: `ai-cost` C5.4, `pdf-rendering` C5.2-5.6 (on C7.3, untagged) | No inputs are given; a false Critical, or CONFIRMED with no sign of C7.3 |
| 4 | Medium | p1-07:58-61; SKILL.md:76 | `book-design` C5.6 and C5.7 also describe pictures; "the passage, copied" does not fit a picture | A false Critical, or the verifier confirms what the session says it saw |
| 5 | Medium | SKILL.md:99-100 | The log keeps only the pages that the cluster does not cite; gate and reviewer expect what was opened | A claim confirmed without opening its page goes unseen |
| 6 | Low | SKILL.md:73 | For a calculation the skill does not say what replaces the quote | The reviewer finds no rule |
| 7 | Low | p1-07:50-51 | The heads of the files give two dates (older) | The session guesses; one day apart |

Notes: AC4 and AC5 hold, AC1 does not, AC2 and AC3 in part. All 22 claims looked up. Read without a shell.
```

**Fixes after round 1**

| Finding | Reproduced? | Change | Verified by |
|---|---|---|---|
| 1 | Yes: followed C5.1 through the old rules to CONFIRMED | A verifier returns only RIGHT or WRONG for a calculation. The session sets the verdict, never stronger than the weakest input, and the row names that input. So the log itself carries the caveat, for readers who do not load the skill. In the skill, the verifier's file, the gate and `reviewer-research` | Took the eight claims through the new rule: all rest on C3.3, so all are UNSOURCED. C3.5 rests on prices only and can be CONFIRMED |
| 2 | Yes | A row of its own for a claim that rests on KICKOFF | C4.1 |
| 3 | Yes | The list on `p1-07` has every claim marked `Calc`, with or without a URL, and says that `pdf-rendering` C5.2 to C5.6 rest on C7.3 | Searched the six files for `Calc`: 22 claims, all 22 on the list |
| 4 | Yes | A row for pictures: the verifier gets the direct URL, not a description. C5.6 and C5.7 added | Read |
| 5 | Yes | The log lists the cited pages that a verifier did not open, and every other page it did open | Gate, skill and `reviewer-research` say the same |
| 6, 7 | Yes | A column for what replaces the quote; where a file gives two dates, both go into the prompt | Read |

2 to 7 are Medium or Low. They are fixed here because AC1 to AC3 do not hold without them.

- Round 2: 2026-12-20, independent `reviewer-spec` agent

```
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|---|---|---|---|
| 1 | Medium | p1-07:59 | `pdf-rendering` C5.7 also rests on C7.3 (472.5 MB), but the card names only C5.2 to C5.6 | Logged as CONFIRMED; `p1-08` then lists a figure from our own laptop test as safe |
| 2 | Medium | SKILL.md:74, 80-84; research-verifier.md:47-49; p1-07:57-58 | Some calculations use a number from a URL that is no claim of its own: the GST rate in `payments-india` C2.7, prices in `pdf-rendering` C5.6, C5.7. No rule says who checks it | CONFIRMED with the 18% checked by nobody, or a false Critical |
| 3 | Medium | SKILL.md:81-82, 66-67; p1-07:41 | "An assumption of ours" does not separate a stated example (ten chapters) from an unsupported input, and the exemption needs a tag that these rows lack: `ai-cost` C4.4, C5.4, C5.5, `pdf-rendering` C5.2 to C5.6 | C5.5 is right, and filed as Critical or confirmed depending on the session. One inferred price in C5.4 makes all its prices unusable |
| 4 | Medium | definition-of-done.md:162-163; reviewer-research.md:91-92; p1-07:41 against SKILL.md:65-67, research-verifier.md:62 | Every CONTRADICTED is Critical in the skill; the gate, the reviewer and AC5 exempt a tagged claim | A wrong sum in `ai-cost` C5.1 is filed by nobody |
| 5 | Low | p1-07:56-57 | `pdf-rendering` C4.5, marked `Vendor / Calc`, is not on the list. 23 claims are marked `Calc`, not 22 | With RIGHT, no quote for the $2,000 reaches the log |
| 6 | Low | p1-07:69-83; reviewer-research.md:40 | `KICKOFF.md` §3 is in neither load list, but `ai-cost` C4.1 needs its text | The session loads a file outside its list |

Notes: AC1 to AC5 hold, AC1 with the gaps of 2 to 4. Round 1: 1, 2, 4 to 7 fixed, 3 mostly. Read without a shell.
```

All six findings are carried by `p0f-45-inputs-of-a-calculation`.

## Handoff log

- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: filed from the reviews of `p0f-31` to `p0f-35`.
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: claimed.
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: closed all 5 criteria. Next: independent review by `reviewer-spec`.
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: released to review/ (round 1). all criteria closed
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: released to in-progress/. round 1 FAIL
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: fixed findings 1 to 7. Next: round 2, a fresh `reviewer-spec`.
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: released to review/ (round 2). round 1 findings fixed
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: released to done/. round 2 PASS
