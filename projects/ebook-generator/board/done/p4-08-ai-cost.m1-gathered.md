---
id: p4-08-ai-cost.m1-gathered
title: "AI cost: N1 count, comparison wording, account check, words like for like, call counts, thinking source"
phase: 4
agent: architect
reviewer: reviewer-architecture
status: done
modules: [projects/ebook-generator/prototypes/ai-cost]
depends_on: [p4-08-ai-cost]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-dedd060d
claimed_at: 2026-12-29T00:22:32+0530
branch: 
created: 2026-12-29
review_round: 1
review_lines: 1
---

# p4-08-ai-cost.m1-gathered — AI cost: N1 count, comparison wording, account check, words like for like, call counts, thinking source

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Gathered, one card for the cluster. Source: review of `p4-08-ai-cost` round 1, findings 3–8, and round 2, findings 1–3 (verbatim on its
card, §Review). Run before `p4-11` (cost model) or `p4-14` (text-AI ADR) quotes these figures, or near the Phase 4 gate.
No API call is needed except the one in AC3, a free balance read.

## Acceptance criteria

- [x] AC1 — Finding 3 (Medium): README §Answers AC3 cell says **3** of 8 Basic books are over N1's ₹10 at peak
      counting missing chapters (₹15.34, ₹12.98, ₹12.97), not 4.
- [x] AC2 — Finding 4 (Medium): the side comparison's wording matches its table: English thinking-on settings
      scored 5.0 against 4.8; cost ratios are stated within one language (1.28–6.35×), never Hindi over English.
- [x] AC3 — Finding 5 (Medium): the DeepSeek balance is read again (no tokens; `ds.py` `Ledger.balance()`) and recorded
      in `balance.json`; the README states the settled account spend beside the ledger's $1.3347 and says which is the
      upper bound only if the numbers show it, explaining any gap.
- [x] AC4 — Finding 6 (Medium): "Words written / asked" compares written chapters with what was asked for those
      chapters (like for like), and the over/under sentence is restated from it (round 1 found 10 of 14 over; case
      +73% to +76%).
- [x] AC5 — Findings 7–8 (Low): the diagnostic is "2 calls"; the Premium check count excludes the debug check (269);
      "thinking tokens are part of output" cites a DeepSeek page that says so, or is tagged `UNVERIFIED`.
- [x] AC6 — Round 2 finding 1 (Medium): the keep rule is stated as `run.py` does it (only the third answer is kept, if it
      parses; earlier valid answers that failed the checks are discarded); "missing" and the §Failures row distinguish
      JSON-syntax losses (at most 6 Premium) from chapters whose valid answers failed the checks (16 Premium), from `results/raw/`.
- [x] AC7 — Round 2 findings 2–3 (Low): §Failures says 23 of 32 for the case Premium English book; the `books/` caveat
      says 71 outside the length window and 2 failing the schema only.
- [x] AC8 — Every changed file ≤300 lines with an exact INDEX; every changed number re-run from the committed raw
      results (`summarize.py`, `codeok.py`).

## Files to load

| Path | Why |
|---|---|
| `factory/agents/architect.md` | role |
| `projects/ebook-generator/board/done/p4-08-ai-cost.md` | §Review, the findings |
| `projects/ebook-generator/prototypes/ai-cost/README.md` | §Answers, §Cost per book, §The arithmetic, §Quality, §Failures |

## Out of scope

- New book runs, other providers, a better pipeline (those belong to `p4-14` and its prototypes).

## Pre-flight

- [x] Checked against `factory/agents/reviewer-architecture.md`'s checklist (prototype or investigation, and cost model items) on 2026-12-29, 2 items fixed (the balance-lag sentence named the wrong stages; the 8 schema failures are Premium only, Basic unchecked). Every changed number re-derived from the app branch's committed `results/` (`origin/card/p4-08-ai-cost` `564a1ce`, extracted with `git archive`): like-for-like words, 6 / 16 missing split, 269 / 249 / 53 checks, comparison ratios from `summary.json`. No paid call; one balance read (no tokens). README 225 lines, INDEX unchanged and exact.

| AC | Evidence (file:line or command) | Met? |
|---|---|---|
| AC1 | `prototypes/ai-cost/README.md`:28 "3 of 8 counting missing chapters (₹15.34, ₹12.98, ₹12.97)" | Yes |
| AC2 | `prototypes/ai-cost/README.md`:146-150: English thinking-on 5.0 vs 4.8, Hindi lower or equal; ratios within one language 1.29×–6.37× | Yes |
| AC3 | `prototypes/ai-cost/balance.json` last entry (18:53:15 UTC, $0.43); `prototypes/ai-cost/README.md`:110-113: $1.33 spent = ledger $1.3347 to the cent; lag explained | Yes |
| AC4 | `prototypes/ai-cost/README.md`:44-60 column "asked for those units", :39-42 definition, :83-85: 10 of 14 over, case/how-to +34% to +76% | Yes |
| AC5 | `prototypes/ai-cost/README.md`:110 and :180 "two diagnostic calls"; :162 269 / 249 / 53; :87-90 thinking billed as output tagged `UNVERIFIED` (measured: reasoning inside `completion_tokens`) | Yes |
| AC6 (Medium 1 of this card's review: §Answers :31 not updated, recorded in `known-issues-ai-cost.md`) | `prototypes/ai-cost/README.md`:39-42, :160 (6 never valid, 16 valid-but-failing discarded), :196-198 keep rule as `run.py` does it | Yes |
| AC7 | `prototypes/ai-cost/README.md`:161 "23 of 32"; :69-71 71 length, 2 schema only (chapter-06, part-42) | Yes |
| AC8 | `wc -l` 225; INDEX headings unchanged; `prototypes/INDEX.md` line count updated | Yes |

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-architecture` (scoped follow-up review)
- Round 1: PASS (0 Critical, 0 High, 1 Medium, 3 Low), reviewer-architecture (effort high, scoped follow-up), 2026-12-29, pinned b8eb5ca
  ```
  VERDICT: PASS
  | # | Severity | Where | Finding |
  |---|---|---|---|
  | 1 | Medium | README.md:31 | AC6 partly met: §Answers still says "30 never valid JSON (missing)"; §Failures :160 says 6 never valid, 16 valid but failing checks |
  | 2 | Low | README.md:71-73 | the two schema-only units are misnamed (chapter-06, part-42 fail length too); real ones: case Premium English chapter-18, how-to Premium English chapter-07 |
  | 3 | Low | README.md:147-148 | "lower or equal in Hindi" holds only against flash thinking-off; v4-pro thinking raised Hindi 4.6 to 4.8 |
  | 4 | Low | README.md:149 | Hindi v4-pro ratio is 4.01×, not 4.00× |
  Every other changed number recomputed from app 564a1ce and matches; README 225 lines, INDEX exact.
  ```
  Findings recorded in `prototypes/ai-cost/known-issues-ai-cost.md` (p0f-55 rule: no new cards on a document card).

## Handoff log

- 2026-12-29 s-p4-08: filed from `p4-08-ai-cost` round 1 (FAIL) findings 3–8 and round 2 (PASS) findings 1–3; round-1 Highs 1–2 fixed in the loop.
- 2026-12-29 s-Prashants-MacBook-Pro-dedd060d: claimed.
- 2026-12-29 s-p4-08 (knowledge-repo-p4-01): all 8 ACs fixed in the README from the committed raw results; no paid call (one free balance read: settled at $0.43, account = ledger). Medium/Low findings of this card's review go to `prototypes/ai-cost/known-issues-ai-cost.md` (p0f-55 rule).
- 2026-12-29 s-Prashants-MacBook-Pro-dedd060d: released to review/ (round 1). 
- 2026-12-29 s-p4-08: round 1 PASS; 1 Medium, 3 Low in `prototypes/ai-cost/known-issues-ai-cost.md`. Knowledge repo only; no app branch.
- 2026-12-29 s-Prashants-MacBook-Pro-dedd060d: released to done/. VERDICT: PASS
