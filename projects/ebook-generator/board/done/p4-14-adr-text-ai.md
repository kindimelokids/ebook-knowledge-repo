---
id: p4-14-adr-text-ai
title: "ADR: the text AI provider and the model for each tier"
phase: 4
agent: architect
reviewer: reviewer-architecture
status: done
modules: [projects/ebook-generator/adr/0004-text-ai.md]
depends_on: [p4-08-ai-cost]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-dedd060d
claimed_at: 2026-12-29T00:30:06+0530
branch: 
created: 2026-12-23
review_round: 2
review_lines: 1
---

# p4-14-adr-text-ai — ADR: the text AI provider and the model for each tier

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

The module map's `ai-text` port has no deciding card. `p4-08` measures cost and quality; this decides the provider and the model per book tier.

## Acceptance criteria

- [ ] AC1 — (carried by `p4-14-adr-text-ai.f1-one-release-bar`: the title and attribution line still name `p4-08`'s rubric as the bar) — `adr/0004-text-ai.md` follows `factory/templates/adr.md` and decides the text ai provider and the model for each tier, citing measured evidence from the cards it depends on or a sourced claim (URL and date) for each fact.
- [x] AC2 — Each tier's model is named with its measured cost per book and quality result from `p4-08`, against N1 and the owner's price points.
- [x] AC3 — The decision names the port's module from the module map, keeps every vendor type inside that module's adapter, records at least two rejected alternatives with why, and states what would make the team revisit it.
- [x] AC4 — `adr/INDEX.md` lists it with its exact line count.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/architect.md` | role |
| `factory/standards/definition-of-done.md` | §the four Architecture gates |
| `factory/agents/reviewer-architecture.md` | the checklist this card is graded against |
| `projects/ebook-generator/board/HANDOFF.md` | §Decisions made since KICKOFF: individual seller, core first, current usage limit |
| `projects/ebook-generator/research/INDEX.md` | which claims may be cited, KICKOFF §9 risks, the open questions this card settles |
| `projects/ebook-generator/architecture/module-map.md` | §Ports the map does not decide, and the module that holds this port |

## Out of scope

- Writing app code.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-architecture.md`'s checklist (ADR card) on 2026-12-29, 5 items fixed: a garbled length-check count (now 249 of 269), off-peak Basic books within ≈ ₹3.5 (5 of 8, not 4), the served-model id hedged to "where it reports one", the SPEC section name (§Left to Phase 4), and ADR 0005 Decision 7's need for a vision-capable judge stated. Every number re-checked against `prototypes/ai-cost/` (`calls.csv` stage sums 1,779,551 output and 1,107,707 input tokens; Haiku ≈ $1.0, Sonnet ≈ $20 by arithmetic; wall times from `calls.csv`); only corrected figures from `known-issues-ai-cost.md` are quoted. The prototype needs a paid key: no rerun; no paid call made. Module map unchanged (its Ports row already names `p4-14`, ADR 0004).

| AC | Evidence (file:line or command) | Met? |
|---|---|---|
| AC1 | `adr/0004-text-ai.md` follows `factory/templates/adr.md` (frontmatter, INDEX, Decision, Alternatives, Consequences, Context, Evidence E1–E15, Revisit); Decision 1 and 5: DeepSeek `deepseek-flash` for every purpose and tier, local, provisional; production model per tier only after the bar | Yes: provider decided for local use; per-tier production models deferred by the owner's rule (keys) |
| AC2 | `adr/0004-text-ai.md` §Each tier, measured: Basic and Premium cost per book and full-pass rates from `p4-08`, against N1 and ₹20; Standard not measured (length not set) | Yes |
| AC3 | `adr/0004-text-ai.md` Decision 2–4 (module `ai-text`, vendor types only in its adapters), §Alternatives rejected (6 rows with triggers), §Revisit when | Yes |
| AC4 | `adr/INDEX.md` row 0004, 185 lines (`wc -l`) | Yes |

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-architecture`
- Round 1: FAIL (0 Critical, 1 High, 7 Medium, 3 Low), reviewer-architecture (effort high), 2026-12-29, pinned 5079313
  ```
  VERDICT: FAIL
  | # | Severity | Where | Finding |
  |---|---|---|---|
  | 1 | High | adr/0004-text-ai.md:47-48, :65, :82-85, :139; SPEC N6, F4 | the release bar is p4-08's rubric (each ≥ 3, mean ≥ 3.5) while N6 needs simplicity ≥ 4 per chapter and F4 also checks repetition and sensitive content (N7); "shortfall is format and length, not writing" is unsupported: only mean scores were kept |
  | 2 | Medium | :3, :11, :30-52 | six decisions in one ADR (as ADR 0005 #5) |
  | 3 | Medium | :43-46, :89; book-schema.json | DeepSeek strict mode rejects allOf/if/not/minItems/maxItems/minLength used by the book schema; required-all changes book-model's schema; strict needs the /beta base URL |
  | 4 | Medium | :37-39, :140-141 | the port has no image input, so "meets ADR 0005 Decision 7" is false |
  | 5 | Medium | :50-52 vs :84, :93 | "independent" judge: different model vs different model family |
  | 6 | Medium | :94, :132 | B6 $1–20 priced on 14 books, not the full set; Claude's +30% tokens left out; Sonnet ≈ $35–40 |
  | 7 | Medium | :96, :144, :177 | B8 uses plain-column +20%; laid-out Hindi is 296 vs 269, +10% |
  | 8 | Medium | :40-42, :113, :139 | catalog cannot check that a re-routed row cleared the bar |
  | 9 | Low | :112, :138 | one price per row: metering records peak price for off-peak calls |
  | 10 | Low | :122, :124 | two rejected alternatives have no trigger |
  | 11 | Low | :62, :82 | Standard has no p4-08 book set for the bar |
  Arithmetic, pass rates, ₹ ranges, wall times recomputed and correct; only corrected p4-08 figures quoted; DeepSeek pages fetched and matching.
  ```
Fixes before round 2 (High only; Mediums and Lows go to `adr/known-issues-adr.md` at closing):

| # | Finding | Reproduced? | Change | Verified by |
|---|---|---|---|---|
| 1 | High: release bar weaker than N6/F4/N7; quality conclusion unsupported | yes: SPEC N6 "4 or more out of 5 for simplicity"; app `d562c15` QUESTION.md rubric "every criterion ≥ 3 and mean ≥ 3.5"; `units.csv` has only `judge1_mean` | ADR: the bar is now F4's checks as the validator applies them, simplicity ≥ 4 (N6), accuracy, repetition, topic fit scored per criterion, plus N7's labelled sensitive sample at 100% (§The release bar); `p4-08`'s rubric stated as a proxy that clears no model; §Each tier's quality paragraph says N6 and F4's other checks are unknown for `deepseek-flash`; table column relabelled; Decision 5, two rejected-alternative rows and Revisit updated; new B9 (per-criterion scores in the rerun, no extra calls, judge answers 2.9% of output tokens) and E16 (SPEC N6, N7, F4) | `grep -n "N6\|unknown\|not the bar" adr/0004-text-ai.md`: :49, :68-71, :90, :106, :131, :134, :188 |
- Round 2: FAIL (0 Critical, 1 High, 3 Medium, 2 Low), reviewer-architecture (effort high, fresh agent), 2026-12-29, pinned d975078
  ```
  VERDICT: FAIL
  | # | Severity | Where | Finding |
  |---|---|---|---|
  | 1 | High | adr/0004-text-ai.md:3, :11, :26 (against :94-95) | round-1 High 1 partly fixed: the title (frontmatter and H1) still says "until it clears the p4-08 bar" and :26 still says "The release bar is p4-08's rubric, committed before its run (E3)", while :94-95 says that rubric is not the bar; two bars |
  | 2 | Medium | :91-93, :106 | B9 claims "no extra calls", but N7's labelled sample needs medical topics the p4-08 set lacks |
  | 3 | Medium | :89-91, :188 | pass mark given only for simplicity; feature-04 :100-101 and Q1 :208 set 4 or more on each of the four; E16 cites only SPEC |
  | 4 | Medium | :87-88 | the bar measures N6 in en and hi only; N6 holds in all nine languages |
  | 5 | Low | adr/INDEX.md:11 | the Lines cell carries wc -l padding ("     197") |
  | 6 | Low | :106-107 | B9 listed before B8 |
  §The release bar body follows N6, N7, F4; the unsupported "not writing" claim is withdrawn; arithmetic (2.91% judge output, 14-book sums) recomputed and correct.
  ```

## Handoff log

- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: filed by the Phase 4 plan (`board/HANDOFF.md` §Next action), started beside the Phase 3 gate by the owner's speed-up decision of 2026-12-23.
- 2026-12-28 s-Prashants-MacBook-Pro-312bee73: owner decision "local first, outside services later" (HANDOFF §Decisions). Decide DeepSeek for local use, provisional; the provider stays a setting (as the demo, `ebook-app/demo/src/ai-config.js`). The per-tier choice is revisited when other keys exist.
- 2026-12-29 s-Prashants-MacBook-Pro-dedd060d: claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-dedd060d: wrote `adr/0004-text-ai.md` (proposed): local routing to `deepseek-flash`, provider by setting, schema through the port, release bar for paying tiers with B1–B8 and their costs; no paid calls (DeepSeek balance $0.43).
- 2026-12-29 s-Prashants-MacBook-Pro-dedd060d: released to review/ (round 1). 
- 2026-12-29 s-Prashants-MacBook-Pro-dedd060d: released to in-progress/. 
- 2026-12-29 s-Prashants-MacBook-Pro-dedd060d: released to review/ (round 2). 

## Review — round 2 outcome: SPLIT

VERDICT: FAIL (round 2). The surviving finding(s) were moved to their own
cards with fresh review loops. This card's remaining scope passed and is
closed — it is **not** parked.

| Surviving finding | Fix card |
|---|---|
| one-release-bar | `p4-14-adr-text-ai.f1-one-release-bar` |

See standards/review-loop.md#the-split.
- 2026-12-29 s-Prashants-MacBook-Pro-dedd060d: round 2 FAIL; split into 1 fix card(s). Remaining scope closed, not parked.
- 2026-12-29 s-Prashants-MacBook-Pro-dedd060d: round 2 FAIL (High 1 partly fixed: title and :26 still name the old bar); split into `p4-14-adr-text-ai.f1-one-release-bar`. Mediums/Lows of both rounds appended to `adr/known-issues-adr.md` (p0f-55).
- 2026-12-29 s-Prashants-MacBook-Pro-dedd060d: released to done/. round 2 split into 1 fix card(s)
