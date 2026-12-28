---
id: p4-08-ai-cost
title: "Prototype: what one real book costs to write, per tier, with the judge and retries"
phase: 4
agent: architect
reviewer: reviewer-architecture
status: done
modules: [projects/ebook-generator/prototypes/ai-cost]
depends_on: [p4-02-book-schema]
repo: both
claimed_by: s-Prashants-MacBook-Pro-dedd060d
claimed_at: 2026-12-28T23:39:55+0530
branch: card/p4-08-ai-cost
created: 2026-12-23
review_round: 2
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
| AC2 | `prototypes/ai-cost/README.md` §Quality (rubric as committed in app `d562c15` `QUESTION.md`, scores per tier, side comparison of 4 DeepSeek settings); books in `prototypes/ai-cost/books/` (14) and `compare/` (8) | Yes, for DeepSeek: answered **no** for both tiers by the committed rule (format and length, not the judge's scores; round-1 High 1 and 2 fixed); other providers deferred (owner, 2026-12-28); human blind scoring open |
| AC3 | `prototypes/ai-cost/README.md` §Answers row 3 | Yes: ₹20 price yes; N1 ≤ ₹10 no at peak for 2 of 8 Basic books on text alone, yes off-peak; images not included |
| Question first | app `d562c15` 18:13:43 UTC and this card's `36c039c` 18:13:55 UTC; first call 18:16:24 UTC (`calls.csv` row 1) | Yes |

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-architecture`
- Round 1: FAIL (0 Critical, 2 High, 4 Medium, 2 Low), reviewer-architecture (effort high), 2026-12-29, pinned 3b91247
  ```
  VERDICT: FAIL
  | # | Severity | Where | Finding |
  |---|---|---|---|
  | 1 | High | README.md:32, :105-110, :122 | "flash passes the good-enough bar in both tiers" leaves the 30 missing chapters out of the denominator and counts chapters that failed all 3 code checks; by the committed rule both tiers miss 90% and 98% |
  | 2 | High | README.md:40-57, :132-133, :167; card :82 | chapters that failed the code checks on all 3 attempts were kept, judged and counted "written" (at least 71 of 305), unstated; headline "9% lost" hides ~30% that did not pass the pipeline's own checks; books/ holds schema-invalid chapters; "if complete" treats them as finished |
  | 3 | Medium | README.md:28 | "4 of 8" Basic books over ₹10 counting missing chapters is 3 by the README's own figures |
  | 4 | Medium | README.md:32 vs :117-120 | v4-pro/thinking "scored no higher" (English 5.0 vs 4.8) and "1.3 to 8 times" (8× divides Hindi by English) are misstated |
  | 5 | Medium | README.md:94-96 | "the ledger is the upper bound" unsupported: the balance lagged and the final check was 81 s after the last call |
  | 6 | Medium | README.md:40, :71 | words written / asked mixes written chapters with asked-for missing ones; like for like 10 of 14 ran over, case books +73% to +76% |
  | 7 | Low | README.md:94, :150, :133 | the diagnostic was 2 calls; 270 checks includes the debug one (269 in Premium) |
  | 8 | Low | README.md:79 | "thinking tokens are part of output" attributed to the price page, which does not say it |
  Re-ran summarize.py in a temp copy: every committed file identical; all 1,028 call costs recomputed, 0 mismatches, 0 peak calls; question committed before the first call.
  ```
Fixes before round 2 (Highs only; Mediums and Lows go to the gathered follow-up card):

| # | Finding | Reproduced? | Change | Verified by |
|---|---|---|---|---|
| 1 | High: good-enough verdict excludes missing and check-failed chapters | yes: `units.csv` judge rates over judged chapters only; raw `reference-case-book-premium-en/chapter-02-check-write-3.txt` fails, unit judged pass | README §Answers row 7, §Quality table and "What follows": rates over every planned chapter, a pass needs the code checks and the judge; answer now **no** for both tiers (Basic 69% / 71%, Premium 67% / 69%; bar 90% / 98%); the judge-only rate is given separately (98%, 97%) | app `564a1ce` `codeok.py` output: basic-en 17/17 of 29, basic-hi 23/24 of 29, premium-en 110/111 of 183, premium-hi 76/80 of 94 |
| 2 | High: chapters kept after 3 failed checks, unstated | yes: `codeok.py` counts 73 kept failing (Basic 9, Premium 64; 10 Premium also fail the schema), plus 30 missing = 103 of 335 | README: new "Kept after 3 failed code checks" row in §Failures (103 of 335 = 31%), per-book counts after §Cost per book, "written" defined, `books/` caveat, "if complete" caveat, §How it was run states the keep rule; `units-codeok.csv` and `codeok.py` committed beside it; this card's handoff line corrected | `python3 codeok.py` in app `564a1ce` (assertion that raw and inferred outcomes agree passes for every Premium unit) |
- Round 2: PASS (0 Critical, 0 High, 1 Medium, 2 Low), reviewer-architecture (effort high, fresh agent), 2026-12-29, pinned app 564a1ce
  ```
  VERDICT: PASS
  | # | Severity | Where | Finding |
  |---|---|---|---|
  | 1 | Medium | README.md:39-40, :148, :184-185, :31; card :102 | the keep rule is misstated: run.py:205 keeps only the third answer if it parses; 16 of 22 missing Premium chapters had valid JSON at attempt 1 or 2 that failed the checks and was discarded, so "30 never valid JSON" overstates JSON-syntax losses (rates and 103/335 unchanged) |
  | 2 | Low | README.md:149 | "22 of 32" for the case Premium English book; codeok.py and :65 say 23 |
  | 3 | Low | README.md:67 | "73 chapters outside the length window": 71 are; 2 fail on schema only |
  Round-1 High 1 fixed (every planned chapter counted; Basic 69%/71%, Premium 67%/69%, answer no); High 2 fixed (73 kept failing, 103 of 335, keep rule, caveats). summarize.py and codeok.py reproduce every file byte for byte; 1,028 call costs recomputed, 0 mismatches.
  ```

## Handoff log

- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: filed by the Phase 4 plan (`board/HANDOFF.md` §Next action), started beside the Phase 3 gate by the owner's speed-up decision of 2026-12-23.
- 2026-12-28 s-Prashants-MacBook-Pro-312bee73: owner decision "local first, outside services later" (HANDOFF §Decisions). Runs now with DeepSeek only (`DEEPSEEK_API_KEY` is in `ebook-app/.env.local`); other text models are measured when the owner adds their keys. State the expected spend first.
- 2026-12-28 s-Prashants-MacBook-Pro-dedd060d: claimed.
- 2026-12-28 s-p4-08 (this checkout, knowledge-repo-p4-01): **expected spend, before any call:** ≈ $2.2 at DeepSeek's peak price, ≈ $1.10 billed off-peak, plus ≈ $0.05 for a one-chapter side comparison (`deepseek-flash` thinking on, `deepseek-v4-pro` off and on). Hard cap $1.80 billed (owner's limit $2); calls only off-peak; Premium stages run only if the forecast stays under the cap. 16 books: 4 types × Basic 50 / Premium 300 pages × English / Hindi, all on `deepseek-flash` thinking off, judge the same model. Question, rubric and stop rule: app `card/p4-08-ai-cost` `d562c15` `prototypes/ai-cost/QUESTION.md`. Other text models deferred until the owner adds keys (owner, 2026-12-28).
- 2026-12-28 s-p4-08: **ran.** 1,028 DeepSeek calls (18:16–18:35 UTC, all off-peak), $1.335 billed by the ledger ($2.67 at peak); the account's balance fell $1.22 by the final check. 14 books written: all 8 Basic, Premium English 4, Premium Hindi course and picture book (the other two not run: forecast past the cap and the balance; owner-delegated 2026-12-28: recommended option). Basic text ₹0.58–11.35 at peak, mean ₹5.79; Premium English ₹3.35–50.82, Hindi course ₹62.00. Results: `prototypes/ai-cost/README.md`; code and raw answers: app `card/p4-08-ai-cost` `a0ccca5`. Main finding for `p4-14`: 103 of 335 chapters (31%) did not pass the code checks (30 never valid JSON, nested arrays, mostly case `parts`; 73 kept failing length or schema), so by the committed rule flash-off as prompted is not good enough for either tier; retries 16–62% of cost.
- 2026-12-29 s-Prashants-MacBook-Pro-dedd060d: released to review/ (round 1). 
- 2026-12-29 s-Prashants-MacBook-Pro-dedd060d: released to in-progress/. 
- 2026-12-29 s-Prashants-MacBook-Pro-dedd060d: released to review/ (round 2). 
- 2026-12-29 s-p4-08: round 1 FAIL (2 High fixed: rates over every planned chapter, kept-failing chapters stated; answer to AC2 now **no** for both tiers), round 2 PASS. Mediums/Lows of both rounds on `p4-08-ai-cost.m1-gathered`. App branch `card/p4-08-ai-cost` (`564a1ce`) kept pushed, not merged: a throwaway prototype, as `p4-04`'s.
- 2026-12-29 s-Prashants-MacBook-Pro-dedd060d: released to done/. VERDICT: PASS (round 2)
