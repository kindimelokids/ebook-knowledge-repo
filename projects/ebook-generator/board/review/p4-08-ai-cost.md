---
id: p4-08-ai-cost
title: "Prototype: what one real book costs to write, per tier, with the judge and retries"
phase: 4
agent: architect
reviewer: reviewer-architecture
status: review
modules: [projects/ebook-generator/prototypes/ai-cost]
depends_on: [p4-02-book-schema]
repo: both
claimed_by: s-Prashants-MacBook-Pro-dedd060d
claimed_at: 2026-12-28T23:39:55+0530
branch: card/p4-08-ai-cost
created: 2026-12-23
review_round: 1
review_lines: 1
---

# p4-08-ai-cost — Prototype: what one real book costs to write, per tier, with the judge and retries

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Research rows 8-11 and 21 (P4-c, P4-f), and R3: no whole-book cost is confirmed. Prototype code goes in `../ebook-app` on branch `card/<id>` in its own worktree (`factory/scripts/worktree.sh`); the measured results, the commands that produced them and the raw numbers go in `projects/ebook-generator/prototypes/<name>/README.md` with an INDEX. A prototype is thrown away after Phase 4: no app code builds on it. **Needs from the owner before it can run:** an API key for each text model to test, put by the owner in `../ebook-app/.env.local` (never in chat, never typed by an agent), and a spending cap the owner sets on that account. The card states its expected spend before it runs and stops at the cap.

## Acceptance criteria

- [x] AC1 — Real books (one per type, Basic and the top tier, English and Hindi) are written end to end with the judge; the README gives input, output and thinking tokens, JSON share, judge failures and retry cost, and ₹ per book from the provider's own price page (URL, date).
- [x] AC2 — Which model is good enough for each tier is shown with the books themselves committed and a stated rubric.
- [x] AC3 — Whether Basic fits ≈ ₹20 is answered with the measured number, either way.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/architect.md` | role |
| `factory/standards/definition-of-done.md` | §the four Architecture gates |
| `factory/agents/reviewer-architecture.md` | the checklist this card is graded against |
| `projects/ebook-generator/board/HANDOFF.md` | §Decisions made since KICKOFF: individual seller, core first, current usage limit |
| `projects/ebook-generator/research/INDEX.md` | which claims may be cited, KICKOFF §9 risks, the open questions this card settles |
| `projects/ebook-generator/research/ai-cost.md` | the claims |
| `projects/ebook-generator/architecture/book-schema.json` | the output format |

## Out of scope

- Images (`p4-09`).

## Pre-flight

- [x] Checked against `factory/agents/reviewer-architecture.md`'s checklist (prototype or investigation card, and the cost model card items for the ₹ figures) on 2026-12-28, 6 items fixed (README numbers re-run against `summary.json`: Premium Hindi forecast $1.02 not $0.84, first-call pass 96–99%, projection error −13% to +25%, 94 not 77 non-JSON answers, failed-check counts, the worked example's call count). `summarize.py` re-run: `summary.json` and `calls.csv` identical to the committed copies (`cmp`).

| AC | Evidence (file:line or command) | Met? |
|---|---|---|
| AC1 | `prototypes/ai-cost/README.md` §Answers rows 1–2, 5–6 and §Cost per book (14 books: input, output, reasoning, JSON share, judge and retry shares, ₹ at peak and billed); price URL and date in §The arithmetic; raw: `prototypes/ai-cost/calls.csv` (1,028 calls), `units.csv` | Yes, 14 of 16 books: Premium Hindi case and how-to not run (cap and balance; projected, tagged `UNVERIFIED`, §Not run). 30 of 335 chapters never valid JSON: recorded as a finding (§Failures) |
| AC2 | `prototypes/ai-cost/README.md` §Quality (rubric as committed in app `d562c15` `QUESTION.md`, scores per tier, side comparison of 4 DeepSeek settings); books in `prototypes/ai-cost/books/` (14) and `compare/` (8) | Yes, for DeepSeek; other providers deferred (owner, 2026-12-28); human blind scoring open |
| AC3 | `prototypes/ai-cost/README.md` §Answers row 3 | Yes: ₹20 price yes; N1 ≤ ₹10 no at peak for 2 of 8 Basic books on text alone, yes off-peak; images not included |
| Question first | app `d562c15` 18:13:43 UTC and this card's `36c039c` 18:13:55 UTC; first call 18:16:24 UTC (`calls.csv` row 1) | Yes |

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-architecture`
- Round 1: pending
- Round 2: pending (only after a round-1 FAIL; a fresh reviewer)

## Handoff log

- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: filed by the Phase 4 plan (`board/HANDOFF.md` §Next action), started beside the Phase 3 gate by the owner's speed-up decision of 2026-12-23.
- 2026-12-28 s-Prashants-MacBook-Pro-312bee73: owner decision "local first, outside services later" (HANDOFF §Decisions). Runs now with DeepSeek only (`DEEPSEEK_API_KEY` is in `ebook-app/.env.local`); other text models are measured when the owner adds their keys. State the expected spend first.
- 2026-12-28 s-Prashants-MacBook-Pro-dedd060d: claimed.
- 2026-12-28 s-p4-08 (this checkout, knowledge-repo-p4-01): **expected spend, before any call:** ≈ $2.2 at DeepSeek's peak price, ≈ $1.10 billed off-peak, plus ≈ $0.05 for a one-chapter side comparison (`deepseek-flash` thinking on, `deepseek-v4-pro` off and on). Hard cap $1.80 billed (owner's limit $2); calls only off-peak; Premium stages run only if the forecast stays under the cap. 16 books: 4 types × Basic 50 / Premium 300 pages × English / Hindi, all on `deepseek-flash` thinking off, judge the same model. Question, rubric and stop rule: app `card/p4-08-ai-cost` `d562c15` `prototypes/ai-cost/QUESTION.md`. Other text models deferred until the owner adds keys (owner, 2026-12-28).
- 2026-12-28 s-p4-08: **ran.** 1,028 DeepSeek calls (18:16–18:35 UTC, all off-peak), $1.335 billed by the ledger ($2.67 at peak); the account's balance fell $1.22 by the final check. 14 books written: all 8 Basic, Premium English 4, Premium Hindi course and picture book (the other two not run: forecast past the cap and the balance; owner-delegated 2026-12-28: recommended option). Basic text ₹0.58–11.35 at peak, mean ₹5.79; Premium English ₹3.35–50.82, Hindi course ₹62.00. Results: `prototypes/ai-cost/README.md`; code and raw answers: app `card/p4-08-ai-cost` `a0ccca5`. Main finding for `p4-14`: 9% of chapters lost to invalid JSON (nested arrays, mostly case `parts`), retries 16–62% of cost.
- 2026-12-29 s-Prashants-MacBook-Pro-dedd060d: released to review/ (round 1). 
