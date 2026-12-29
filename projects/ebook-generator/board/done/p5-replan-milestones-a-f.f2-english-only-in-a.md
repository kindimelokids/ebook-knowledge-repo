---
id: p5-replan-milestones-a-f.f2-english-only-in-a
title: Fix surviving finding — english-only-in-a
phase: 5
agent: planner
status: done
modules: [projects/ebook-generator/board/todo/p6-f02-16-form-refuses-what-a-cannot-make.md, projects/ebook-generator/board/todo/p6-f02-17-local-order-makes-the-book.md, projects/ebook-generator/board/todo/p5-reorder-milestones-b-to-e.md]
depends_on: []
repo: knowledge-repo
severity: High
parent: p5-replan-milestones-a-f
depth: 1
milestone: A
source: review of p5-replan-milestones-a-f round 2, 2026-12-30
created: 2026-12-30
claimed_by: s-Prashants-MacBook-Pro-a20c58c3
claimed_at: 2026-12-30T02:21:53+0530
branch: 
review_round: 1
review_lines: 1
---

# p5-replan-milestones-a-f.f2-english-only-in-a — fix surviving finding: english-only-in-a

## INDEX
1. [The finding, verbatim](#the-finding-verbatim) — the contract
2. [Reproduction](#reproduction)
3. [Acceptance criteria](#acceptance-criteria)
4. [Files to load](#files-to-load)
5. [Out of scope](#out-of-scope)
6. [Pre-flight](#pre-flight)
7. [Review](#review)
8. [Handoff log](#handoff-log)

## The finding, verbatim

Paste the reviewer's row and its concrete failure from `p5-replan-milestones-a-f`'s round-2 verdict,
**unedited**. Rewriting it is how a finding becomes a different, easier problem.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 2 | High | p6-f02-16-form-refuses-what-a-cannot-make.md:30-58 (Goal, AC1-AC3); plans/milestones.md:53-56, :114; p6-f03-05-render-screen-pdf.md AC3; ebook-app `src/modules/languages/index.ts:21` (`OFFERED = ['en','hi']`) | Round 1 (M7) made A's render English only and moved Hindi to D (`f03-05a`). Nothing in A refuses a Hindi book language, though the form offers one and `checkForm` accepts it. "What A leaves out" lists "English book PDFs only", but unlike the type and sensitive limits, nothing enforces it. | The owner picks हिन्दी as the book language and `f02-17` accepts the order. The writer writes Devanagari. `f03-05` renders with `--ignore-system-fonts`, and the font folder holds only Avenir Next and Charter, neither with Devanagari. The free checks and the text-only judge pass, because the characters check is `f04-11` (D). A PDF of missing glyphs is saved and offered as "Your book is ready". The other way round: if f03-05's implementer counts the Hindi face as a course-theme font, AC5 refuses start-up with the owner's two-font setup, and English books fail too. |

Folded in by the coordinator (2026-12-30, owner-delegated): round 2's

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 6 | Low | p6-f02-17-local-order-makes-the-book.md AC1; p6-f02-16…md AC3 | f02-17 AC1 assumes an order "that passed the topic check", but no criterion refuses "Make my book" on a draft that f02-16 refused and kept as entered (ticked, sensitive or other type). | A hand-crafted request in local mode, on a kept ticked draft, starts a book with no disclaimer page. Local mode only, so the owner is the only user. |

## Reproduction

```sh
grep -n 'OFFERED' ../ebook-app/src/modules/languages/index.ts      # ['en','hi']
grep -n 'language\|English' projects/ebook-generator/board/todo/p6-f02-16-form-refuses-what-a-cannot-make.md
grep -n 'AC1' projects/ebook-generator/board/todo/p6-f02-17-local-order-makes-the-book.md
```

Observed 2026-12-30: no A criterion refuses a Hindi book language, so A would render Devanagari with English-only fonts; and `f02-17` AC1 does not refuse "Make my book" on a draft `f02-16` refused.

## Acceptance criteria

- [x] AC1 — Given `p6-f02-16`, then a criterion refuses any book language but English in A, naming the language field,
  with the message that other languages come later; `orders` decides it, as AC3; a test shows `hi` refused and `en`
  going on. The criteria stay at most 5.
- [x] AC2 — Given `p6-f02-17` AC1, then "Make my book" on a draft `p6-f02-16` refused and kept (a ticked box, a
  sensitive kind, another type or language) starts nothing and shows that refusal, the check in `orders` (Low 6).
- [x] AC3 — Given the lift of the language refusal, then a log line on `p5-reorder-milestones-b-to-e` asks it to give
  that lift to a D card holding `orders`, as `p6-f02-10` and `p6-f05-11` lift the other two; a log line on each edited
  card records the change.

## Files to load

| Path | Why |
|---|---|
| `projects/ebook-generator/board/todo/p6-f02-16-form-refuses-what-a-cannot-make.md`, `p6-f02-17-local-order-makes-the-book.md` | the defect |
| `ebook-app/src/modules/languages/index.ts` | `OFFERED` |
| `projects/ebook-generator/board/done/p5-replan-milestones-a-f.md` | the parent's round-2 verdict |

## Out of scope

- The parent card's other scope — it passed and is closed.
- `plans/milestones.md` and HANDOFF wording → `.f1-render-in-worker` holds them.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-plan.md`'s checklist on 2026-12-30, 1 item fixed: f02-16 AC3's "either refusal" now reads "any of these refusals". f02-16 keeps 5 criteria; no `modules:` or `depends_on` changed, so the collision check is as `.f1` left it (0 pairs on A).

## Review

- Reviewer agent: `reviewer-plan`, Opus 5.5 at `high`. Author: `planner`, Opus 5.5 at `high`.
- Round 1: PASS, 2026-12-30 (fresh `reviewer-plan`, Opus 5.5 high; graded neither round of the parent)

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | board/todo/p5-reorder-milestones-b-to-e.md (log line of 2026-12-30, ACs AC1-AC5); plans/milestones.md §A "What A leaves out" ("English book PDFs only \| `f03-05a-render-hindi` (D)"), §D Demo ("order a Hindi course book locally") | Who lifts the English-only refusal exists only as a handoff-log request on the reorder card. None of its AC1-AC5 carries it, and its AC3 says no card's criteria change. The milestones row still names `f03-05a` as the lift, but that card holds only `render` and cannot lift an `orders` refusal. The only D card on `orders` is `f12-05`. `milestones.md` is held by `.f1`, as `.f2` §Out of scope says. | If the reorder card passes on its five criteria and skips the request, D's `f03-05a` renders Hindi while `f02-16` AC2 still refuses `hi` at the form, so D's demo fails at step 1. Anyone reading `milestones.md` sees `f03-05a` as the lift. Record it in `known-issues-plans.md`. |
| 2 | Low | board/todo/p6-f02-16-form-refuses-what-a-cannot-make.md:3 (title), heading, Goal; AC3 ("a crafted request with a sensitive topic or another type") | The title, heading and Goal still name only sensitive topics and other types. AC3's crafted-request example leaves out language, although "any of these refusals" covers it. | An implementer reading the title or AC3's example may skip the crafted `hi` request test in `orders`. AC2's own `hi` test still catches the form path. |

Notes: f02-16 AC2 refuses non-English with a test; f02-17 AC1 refuses Make my book on a refused draft; the lift exists only as a log-line request. No modules or depends_on changes, no collision, no cycle. A still ends in a validated downloadable English PDF.
````

Closure: Passed. Medium 1 and Low 2 to `plans/known-issues-plans.md` §12.


## Handoff log

- 2026-12-30 s-Prashants-MacBook-Pro-a20c58c3: created by split.sh from p5-replan-milestones-a-f round 2 (depth 1).
- 2026-12-30 s-Prashants-MacBook-Pro-a20c58c3: claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-a20c58c3 (planner): done AC1-AC3. `p6-f02-16` AC2 refuses a book language
  other than English; `p6-f02-17` AC1 refuses "Make my book" on a refused, kept draft; `p5-reorder-milestones-b-to-e`
  asked to give the lift to a D card on `orders`. Next: `reviewer-plan`, Opus 5.5 at `high`, fresh.
- 2026-12-30 s-Prashants-MacBook-Pro-a20c58c3: released to review/ (round 1). English-only enforced in A; reviewer-plan Opus 5.5 high, fresh
- 2026-12-30 s-Prashants-MacBook-Pro-a20c58c3: released to done/. Passed: round 1 VERDICT: PASS
