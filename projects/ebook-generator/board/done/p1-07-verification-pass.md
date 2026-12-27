---
id: p1-07-verification-pass
title: Independently verify every research claim cluster
phase: 1
agent: researcher
status: done
modules: []
depends_on: [p1-01-research-competitors, p1-02-research-book-design, p1-03-research-pdf-rendering, p1-04-research-image-consistency, p1-05-research-ai-cost, p1-06-research-payments-india]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-2bf63931
claimed_at: 2026-12-20T20:08:31+0530
branch: 
created: 2026-12-19
review_round: 1
review_lines: 1
---

# p1-07-verification-pass — Independently verify every research claim cluster

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [How to run it](#how-to-run-it)
4. [Files to load](#files-to-load)
5. [Out of scope](#out-of-scope)
6. [Pre-flight](#pre-flight)
7. [Review](#review)
8. [Handoff log](#handoff-log)

## Goal

Re-check every claim in every Phase 1 research file against its cited source,
using fresh agents that see one cluster each and nothing else. This is the gate
that lets Phase 2 rely on the research: without it, the whole spec sits on
unverified assertions.

## Acceptance criteria

- [x] AC1 — `research/verification-log.md` and one `research/verification-<domain>.md` per domain file exist, with **one row per claim id** across all six: claim, verdict, verifier, date, evidence quote (≤25 words).
- [x] AC2 — Every verdict is one of `CONFIRMED` / `PARTIAL` / `CONTRADICTED` / `UNSOURCED`, with a quote from the source, or what the skill puts in its place — never a paraphrase-only verdict.
- [x] AC3 — Each cluster was checked by an agent that saw only that cluster, its URLs and what the skill allows for claims without a page (no researcher notes, no other clusters, no spec), and not by the session that wrote the claim.
- [x] AC4 — A summary table gives counts per verdict per domain, and names the single most consequential problem found.
- [x] AC5 — Every finding is filed against its domain card, with the severity that the skill gives it (§Pass 2, "What becomes a finding"). An untagged claim that a spec would rely on and that is `CONTRADICTED` or `UNSOURCED` is Critical.

## How to run it

The session that claims this card runs the pass itself, as `researcher`: it starts the
verifiers, collects their answers and writes the log. Do not pass the card on to one agent,
because a subagent cannot both start others and write files.

One `research-verifier` subagent **per cluster**, launched with only that
cluster's claims, URLs and retrieval dates in its prompt. The dates are in the head of
each file; where it has two, give both. Do not hand a verifier a whole file — seeing the
surrounding argument is exactly what the pass is designed to avoid.

**Claims that need more than a URL** (the skill, §Claims without a page, says what to give):

- every calculation, marked `Calc`: `ai-cost` C3.4, C3.5, C4.2 to C4.4, C5.1 to C5.6, C6.6 ·
  `pdf-rendering` C4.5, C5.1 to C5.7 · `image-consistency` C7.1 · `payments-india` C2.7.
  Start these clusters as any other, and set the verdicts of these rows last, from the rows
  of their inputs. `pdf-rendering` C5.2 to C5.7 rest on C7.3, a test of our own;
- a decision in KICKOFF §3: `ai-cost` C4.1;
- our own tests and counts: `ai-cost` C3.3 · `pdf-rendering` C7.1 to C7.5 · `image-consistency` C7.5;
- no source: `book-design` C4.7 · `competitors` C6.6, C11.3;
- pictures: `book-design` C5.6, C5.7, C8 and C9.

**Pages to open in a real browser first:** the Razorpay price page (`payments-india` C2.1,
C2.4) · the end of the AppSumo reply (`competitors` C4.5) · `open.maricopa.edu`, which refuses
fetches (`book-design` C5.1, C5.2).

## Files to load

| Path | Why |
|---|---|
| `factory/agents/researcher.md` | role |
| `factory/agents/research-verifier.md` | what the verifiers are told and return |
| `factory/skills/research-with-verification/SKILL.md` §Pass 2, §The verification log | method, and the form of the log |
| `factory/standards/definition-of-done.md` §Per-card-kind gates | the gate "Research — the verification card" |
| `KICKOFF.md` §3 | the decision behind `ai-cost` C4.1 |
| `research/INDEX.md` | the cluster map: which clusters to dispatch |
| `research/competitors.md` | one cluster at a time, copied into a verifier's prompt |
| `research/book-design.md` | one cluster at a time, copied into a verifier's prompt |
| `research/pdf-rendering.md` | one cluster at a time, copied into a verifier's prompt |
| `research/image-consistency.md` | one cluster at a time, copied into a verifier's prompt |
| `research/ai-cost.md` | one cluster at a time, copied into a verifier's prompt |
| `research/payments-india.md` | one cluster at a time, copied into a verifier's prompt |

The six files are about 1,100 lines. Do not read them whole: take the cluster list from
`research/INDEX.md`, then copy each cluster out by its heading.

## Out of scope

- Fixing the research. Verifiers report; the domain card's author fixes.
- Finding replacement sources for a weak claim.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-research.md`'s checklist on 2026-12-21, 1 items fixed.

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-research`
- Round 1: 2026-12-21, independent `reviewer-research` agent (paths shortened to the repo)

```
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | projects/ebook-generator/research/verification-payments-india.md:83 (note at :93) | C8.1 is `CONFIRMED`, but its second half ("a credit pack bought one at a time … needs no mandate or 24-hour notice") is our own reading. I opened RBI 13374: it covers "recurring transactions" and has no sentence on one-time payments. The skill defines `CONFIRMED` as "Source says this, as stated", so this should be `PARTIAL`, with no finding because the claim says so itself. The same pass marked `ai-cost` C5.4 `PARTIAL` for a self-declared inference. | The log's "How to cite" says "`CONFIRMED`: cite the claim". A spec that reads only the verdict would record "credit packs need no e-mandate" as a verified RBI rule. Medium, not High, because the claim and the note at line 93 both say it is our reading. |
| 2 | Medium | projects/ebook-generator/research/verification-log.md:34-35; also verification-ai-cost.md:77 | The log says "The prices (C1, C2) and the costs of images (C5.4) are confirmed", and the ai-cost note says a spec may cite them. The rows differ: C5.4 is `PARTIAL` (₹61.8 for Nano Banana Pro in batch is our inference), and C1.3 and C1.6 are `PARTIAL` too. | The log tells readers to read this section before using any cost per book. A cost session that stops there would take ₹61.8 as a confirmed price, although Google's price page shows no batch price for that model. |
| 3 | Low | projects/ebook-generator/research/verification-pdf-rendering.md:25 | C5.7 gives "None: tagged" as the reason for no finding. That tag covers only the input from C7.3 (file size). The other failed part, "a month", does not rest on C7.3. Vercel's bom1 page says only "$0.025 per GB", with no period. | No failure scenario identified: "What holds" already leaves the period out. Only the stated reason is wrong. |
| 4 | Low | projects/ebook-generator/research/ai-cost.md:4, and the same head line in the other five domain files | The heads still say "Not yet independently verified (that is `p1-07`)". Fixing the research is out of scope here, but none of `p1-18` to `p1-23` asks for this line to be updated. | A session that opens a domain file directly is told no check exists, and is not pointed to its row file. |

Notes:
- **Read in full:** all 308 rows, the log, the new part of `INDEX.md` and the six filed cards. Ids, verdict counts (219/69/0/20), line counts and cited-page totals match. All 23 findings match their cards and the skill's severity table; C4.4 as the only Critical is right. I recomputed most of the main sums in the calculation rows, and they hold. Every p1-01 to p1-06 and p1-09 to p1-17 card was claimed by `312bee73`, not by this session.
- **Sources opened, about 55 pages; none contradicts its row.** Competitors: MakePDFBook (home, start, refund), InkStantAI, Inkfluence, Youbooks, KDP Builder, Automateed, AIWriteBook, Scrivibe docs, AppSumo (Inkfluence). Book design: six KDP pages, IngramSpark, Pothi, PrintNinja, BB eBooks, Gatekeeper, Kindlepreneur. PDF: four Vercel pages, WeasyPrint, Prince, Browserless, Api2Pdf, Vivliostyle, dev.to.
- **Sources, continued.** Images: OpenAI guide and 2.6 page, Google image guide (first 200,000 of 357,000 characters) and rate limits, Ideogram, Recraft (3), BFL, two arXiv abstracts. AI cost: Claude, OpenAI and Google prices, Google caching, OpenAI and Google batch, Frankfurter. Payments: RBI 13374 and 13760, seven Razorpay pages, three Stripe pages.
- **Not checked:** open.maricopa.edu returned 403 and I did not get around it, so C5.1 and C5.2 rest on the log's browser passage. I did not view the pictures behind C5.6, C5.7, C8 and C9, or the browser-only Razorpay and AppSumo passages. Most pages reached me as tool extracts.
- **Taken on the log's word:** what each verifier was given or opened, that none opened a repo file, the verifier model, and the 20 December break. No file in the repo shows these.
```

- Round 2: pending

All four findings are in `p1-24-verification-leftovers`.

## Handoff log

- 2026-12-19 phase-0-setup: card created.
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: under `p0f-10`, the glob in Files to load became seven named files, and AC3 and AC4 (both about who may verify) became one, for the limit of about five. Nothing was dropped. AC5 and AC6 are now AC4 and AC5.
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: under `p0f-42`, AC1 allows one file of rows per domain: 308 rows do not fit in one document of 300 lines. What each row holds is unchanged.
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: under `p0f-43`, the role became `researcher`, because a verifier may not read the research files or write; AC2, AC3 and AC5 allow for claims without a page; the claims that need a browser moved here from HANDOFF.
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: under `p0f-45`, AC5 points to the table in the skill. It said only that a `CONTRADICTED` or `UNSOURCED` claim a spec would rely on, unless tagged, is Critical; new are the severities of the other cases. `pdf-rendering` C4.5 and C5.7 joined the list of calculations, and `KICKOFF.md` §3 the files to load.
- 2026-12-20 s-Prashants-MacBook-Pro-2bf63931: claimed.
- 2026-12-20 s-Prashants-MacBook-Pro-2bf63931: the three browser pages were opened (all load normally) and their passages copied. 51 verifiers started, one per cluster; the plan's usage limit stopped part of them. The session resumes them after the limit resets at 00:00 IST on 21 December. Nothing is written to `research/` yet.
- 2026-12-21 s-Prashants-MacBook-Pro-2bf63931: all 51 verifiers answered; 308 rows: 219 `CONFIRMED`, 69 `PARTIAL`, 0 `CONTRADICTED`, 20 `UNSOURCED`. 23 findings (1 Critical, 22 High) filed as `p1-18` to `p1-23`, one card per domain. Next: independent review by `reviewer-research`.
- 2026-12-21 s-Prashants-MacBook-Pro-2bf63931: released to review/ (round 1). 308 claims checked, 23 findings filed; ready for round 1
- 2026-12-21 s-Prashants-MacBook-Pro-2bf63931: round 1 PASS, zero Critical or High; 2 Medium and 2 Low filed as `p1-24`.
- 2026-12-21 s-Prashants-MacBook-Pro-2bf63931: released to done/. round 1 PASS; 308 claims verified, 23 findings in p1-18 to p1-23, leftovers in p1-24
