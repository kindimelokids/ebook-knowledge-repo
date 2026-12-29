---
id: p5-03-plan-f04-validator
title: "Plan feature 04 (validate the content) for the core-first slice"
phase: 5
agent: planner
reviewer: reviewer-plan
status: done
modules: [projects/ebook-generator/specs/features/feature-04-validator.md, projects/ebook-generator/plans/feature-04-validator.md]
depends_on: [p5-02-plan-f03-generation]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-94498ec3
claimed_at: 2026-12-29T07:30:38+0530
branch: 
created: 2026-12-29
review_round: 2
review_lines: 1
---

# p5-03-plan-f04-validator — Plan feature 04 (validate the content) for the core-first slice

## INDEX
1. [Goal](#goal)
2. [Why these dependencies](#why-these-dependencies)
3. [Acceptance criteria](#acceptance-criteria)
4. [Files to load](#files-to-load)
5. [Out of scope](#out-of-scope)
6. [Pre-flight](#pre-flight)
7. [Review](#review)
8. [Handoff log](#handoff-log)

## Goal

Feature 04 judges each part before it reaches the book: the free checks, the AI judge, and the readability limits for English and Hindi, with up to 2 regenerations per part inside an attempt and the disclaimer page added by generation (`validator`, carried by `generation`, `content-policy`, `ai-text`; module map F4 and §Core-first slice). After this card the board holds the build cards that keep a bad part out of a finished book.

The slice is the owner's core first (HANDOFF §Decisions 2026-12-23: order, pay, download the PDF, in English and
Hindi), built on this Mac with every outside service behind its port on a local stand-in (2026-12-28: text AI by
setting, placeholder pictures, Razorpay test mode or a fake, email and SMS to a local log). One feature, one planning
session: this card plans `feature-04-validator` only and writes no code.

## Why these dependencies

`depends_on: [p5-02-plan-f03-generation]`: the validator runs inside generation's attempts, and the regenerations per part and the disclaimer page are `generation`'s (module map F4 carriers). This plan's cards touch `generation` and must sit after, and `depends_on`, the generation cards `p5-02` writes.

## Acceptance criteria

- [x] AC1 — Given `projects/ebook-generator/specs/features/feature-04-validator.md`, when the plan is written, then `projects/ebook-generator/plans/feature-04-validator.md` exists from `factory/templates/plan-table.md`, opens with an INDEX, stays at or under 300 lines, and holds a phase table (no prose plan) for the core-first part only: free checks, the AI judge through `ai-text` (a judge model different from the writer, ADR 0004), readability limits for English and Hindi, regenerations inside an attempt, the disclaimer page decision with `content-policy`'s dated wording.
- [ ] AC2 — (open in `p5-03-plan-f04-validator.f2-never-shown-not-pictographic`: AC15's card 11 refuses symbols that show) Given the feature file's acceptance criteria, then each is either covered by a named card of this plan or listed in the plan as later (outside the core-first slice, owner 2026-12-23) with the feature or slice that will carry it; none is silently dropped (DoD §Plan, read under the core-first decision).
- [x] AC3 — Given the module exclusivity map, then no two concurrently-claimable cards share a module, counting the cards already in `board/todo/` from earlier plans: a card that shares a module with one of them `depends_on` it, by id. A module that does not exist yet is created by the first behaviour card that needs it, never by a layer card.
- [x] AC4 — Given §Finding every list, then the plan's known-issues accounting names every list the re-run `find` returns, each as `whole`, `§<n>, §<m>` or `skipped: ...` (step 4), and every entry loaded becomes exactly one of: a criterion of a named card, a spec edit made by this card to the feature file, or a drop with a one-line reason.
- [ ] AC5 — (open in `p5-03-plan-f04-validator.f1-suite-walk-upstream-only`: 09 AC5 and 11 AC3 name suites not upstream) Given the cards written to `board/todo/`, then each has every task-card field, one behaviour as a vertical slice, at most 5 Given/when/then criteria, `modules` from `module-map.md`, an exact `Files to load` (sections, not whole files where a section will do, with that card's known-issues lists found by the rule), its `depends_on`, a test-writer card before it where the invariants are not obvious, and its reviewer with a model and effort by the review-depth rule (Opus 5.5 `xhigh` for payment, refund and deletion code; app code at Sonnet 5.5 `medium`, `high` for payments, refunds, deletion and page fit). Each plans against the local stand-ins, not a live service.
- [x] AC6 — Given the card's commits, then none touches `../ebook-app` and none edits a file outside this card's `modules`, the new cards in `board/todo/` and `plans/INDEX.md` (one row for this plan; the first plan creates it and sets row 9 of `projects/ebook-generator/INDEX.md`). A spec edit the plan needs outside `modules` is listed in the plan's Risks and the handoff log for the coordinator, not made.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/planner.md` | role |
| `factory/skills/plan-feature/SKILL.md` | the sequence, cutting cards, module exclusivity, Done when |
| `factory/templates/plan-table.md` | the plan's shape; prose plans are rejected |
| `factory/templates/task-card.md` | every card this plan writes |
| `factory/standards/task-sizing.md` | what one card holds |
| `factory/standards/review-loop.md` §Finding every list | the rule; **re-run it**: the lists named below are today's `find`, a copy that may be stale |
| `factory/standards/definition-of-done.md` §Plan | the gate this card closes on |
| `factory/agents/reviewer-plan.md` | the pre-flight checklist |
| `projects/ebook-generator/board/HANDOFF.md` §Decisions made since KICKOFF | rows: 2026-12-23 core first, individual seller, current usage limit; 2026-12-24 phone matters; 2026-12-28 local first, review depth by risk, lean review; 2026-12-29 G1-G12, D1-D10. Never re-ask them |
| `projects/ebook-generator/architecture/module-map.md` | §Modules, §Allowed calls, §Flows to modules, §Core-first slice, §Rules every module keeps |
| `projects/ebook-generator/specs/features/feature-04-validator.md` | the feature planned, whole |
| `projects/ebook-generator/specs/SPEC.md` | §Scope, §F4, §F3 (attempts), §Non-functional requirements, §Constraints and decisions (C6 disclaimer) |
| `projects/ebook-generator/adr/0004-text-ai.md` | the judge, its independence, the release bar's checks |
| `projects/ebook-generator/adr/0005-image-ai.md` | the image checks on placeholder pictures |
| `projects/ebook-generator/adr/0002-hosting-and-jobs.md` | regenerations inside a job's attempt |
| `projects/ebook-generator/architecture/book-schema.md` | what a part is, what is judged |

**Known-issues lists.** Today's `find projects/ebook-generator -name 'known-issues-*.md' -not -path '*/board/*'` returns the 18 lists
below; the selection is today's reading of §Finding every list step 3 for the modules named in the Goal. Re-run the
find and `factory/scripts/tests/known-issues-rule.sh` first; if a list was added or a section's tag changed, the rule
wins over this table. Every list: read its header and INDEX (step 2).

| List | Load (step 3) |
|---|---|
| `projects/ebook-generator/adr/known-issues-adr.md` | whole (§1-§6: `validator` in §1, §2, §4, §6; `generation` in §3, §5) |
| `projects/ebook-generator/architecture/known-issues-architecture.md` | §5 (untagged, read at Phase 5 seeding) |
| `projects/ebook-generator/prototypes/ai-cost/known-issues-ai-cost.md` | whole (its header: read when the generation module is planned) |
| `projects/ebook-generator/prototypes/print-files/known-issues-print-files.md` | INDEX only; step 3 skips it today: names only features and modules this plan does not touch |
| `projects/ebook-generator/prototypes/renderer-bench/known-issues-renderer-bench.md` | INDEX only; step 3 skips it today: names only features and modules this plan does not touch |
| `projects/ebook-generator/specs/features/known-issues-f01.md` | INDEX only; step 3 skips it today: names only features and modules this plan does not touch |
| `projects/ebook-generator/specs/features/known-issues-f02.md` | INDEX only; step 3 skips it today: names only features and modules this plan does not touch |
| `projects/ebook-generator/specs/features/known-issues-f03.md` | INDEX only; step 3 skips it today: names only features and modules this plan does not touch |
| `projects/ebook-generator/specs/features/known-issues-f04.md` | whole (the feature planned) |
| `projects/ebook-generator/specs/features/known-issues-f05.md` | INDEX only; step 3 skips it today: names only features and modules this plan does not touch |
| `projects/ebook-generator/specs/features/known-issues-f06.md` | INDEX only; step 3 skips it today: names only features and modules this plan does not touch |
| `projects/ebook-generator/specs/features/known-issues-f07.md` | INDEX only; step 3 skips it today: names only features and modules this plan does not touch |
| `projects/ebook-generator/specs/features/known-issues-f08.md` | INDEX only; step 3 skips it today: names only features and modules this plan does not touch |
| `projects/ebook-generator/specs/features/known-issues-f09.md` | INDEX only; step 3 skips it today: names only features and modules this plan does not touch |
| `projects/ebook-generator/specs/features/known-issues-f10.md` | INDEX only; step 3 skips it today: names only features and modules this plan does not touch |
| `projects/ebook-generator/specs/features/known-issues-f11.md` | INDEX only; step 3 skips it today: names only features and modules this plan does not touch |
| `projects/ebook-generator/specs/features/known-issues-f12.md` | INDEX only; step 3 skips it today: names only features and modules this plan does not touch |
| `projects/ebook-generator/specs/known-issues-spec.md` | whole (its header: read at every Phase 5 planning card) |

## Out of scope

- Writing or scaffolding any code in `../ebook-app` (the manager pattern; drift protocol in the skill).
- Planning any other feature, or editing another feature's file. 
- The parts of `feature-04-validator` outside the core-first slice: limits for the other seven languages (F12), judging only a rewritten part (F7), the image judge on a real image model (`p4-09`). They are listed in the plan as later,
  not cut into cards now.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-plan.md`'s checklist on 2026-12-29, 4 items fixed: G2's tests asked card 05
  for the record field that card 07 builds (moved out of G2 and 05 AC4); card 05 would have read `library.disclaimerOf`,
  which no card builds (dropped: version 1 only); `p5-09`'s ten `p6-f11-…` cards, pushed while this plan was written,
  left 11 and 12 unordered against them on `languages` and `src/app` (11 now depends on `p6-f11-09`); two cross-references
  in the plan named the wrong criterion.

| AC | Evidence (file:line or command) | Met? |
|---|---|---|
| AC1 | `plans/feature-04-validator.md:3-11` (INDEX), `:22-44` phase table (`:29-41` rows), 188 lines (`wc -l`); slice `:14-16`; judge through `ai-text` (f03-07, `:98`, `:108`), readability `:36`, `:38`, regenerations (05, f03-10/-11) `:99`, disclaimer with `content-policy`'s dated wording `:29`, `:55-57` | Yes |
| AC2 | `plans/feature-04-validator.md:84-108` (rows `:88-108`): AC1-AC30 and AC9a each a card of this plan, an earlier plan's card, or later with its carrier (AC2-AC7, AC27, AC29) | Yes |
| AC3 | `:64-82` and the script below: 100 open cards (this plan's 13, `p5-09`'s 10 included), 10 pairs, none with a `p6-` card, no cycle, no missing dependency; `validator`, `layout` and `generation` cards depend on f03-07, f03-05, f03-12 by id | Yes |
| AC4 | `:110-163` (lists `:118-129`, entries `:131-163`): 18 lists named (`find` re-run), each `whole`, sections or `skipped` with the reason; every entry loaded is a criterion, a spec edit or dropped with a reason; `known-issues-rule.sh` passes | Yes |
| AC5 | `board/todo/p6-f04-01` … `-13`: every field; 5 criteria each; Files to load by section with each card's lists by the rule; test-writer 03 before 04 and 05 (groups G1, G2, each needing only code at or before its card); `reviewer-code` Opus 5.5 `high`, authors Sonnet 5.5 `medium`, `high` for 05 (page fit); every card on local fakes (10's paid run is the owner's, Risk 5) | Yes |
| AC6 | the card's commits touch only `specs/features/feature-04-validator.md` (AC4, AC9a, AC10, AC11, AC13-AC15, AC19, AC26, AC30, A8, Q2, D1, D3-D10, traces), `plans/feature-04-validator.md`, `plans/INDEX.md` row 6, the 13 cards and this card; edits outside them are Risk 8 and the handoff log | Yes |

Exclusivity method (for the reviewer to re-run): read every card in `board/{todo,in-progress,review,blocked}/`, take
`modules` and `depends_on` from the frontmatter, close `depends_on` transitively, and report every pair that shares a
module (equal paths, or one a parent directory of the other) with neither reaching the other. At `e97d19c8` plus this
card's cards: 100 cards, 10 pairs (`p0f-53`/`-56`/`-57`, `p0f-54`/`-55`/`-56`, and `p0f-55…m1` against the planning
cards `p5-03`, `-04`, `-06`, `-08`, `-09`), none with a `p6-` card. `factory/scripts/tests/any-tool.sh` (exit 0) and
`known-issues-rule.sh` pass. Spec edits made: known-issues-f04 f1.f1.m1, f1.m1, f1.m3, f1.f1.m2, m1 (D6), m2 (D7), m3
(AC9a); known-issues-spec p2-20.m2, p2-20.m3; this card's own D8-D10.

**Round 1 fixes (Highs 1-3 only; Mediums 4-9 and Lows 10-13 filed in `specs/features/known-issues-f04.md` §p5-03-plan-f04-validator round 1, findings 4-13).**

- [x] Checked against `factory/agents/reviewer-plan.md`'s checklist again on 2026-12-29, after the fixes, 1 item fixed: 11 AC2's "₹ test fails if a theme font lacks ₹" could not be met by the card; it now tests that case on a fixture font and reports the gap (plan Risk 4).

| Finding | Reproduced? | Change | Verified by |
|---|---|---|---|
| 1 (High) | `git show 21addbf:projects/ebook-generator/board/todo/p6-f04-09-template-check.md` AC1-AC5: nothing for bytes that are not a rendered PDF; 05 AC2 passes `files: {screen}` on every call; f03-08 AC3 lists a render fake; 09's Files to load had neither f03-08 nor 03. Yes | 09 goal and AC4: no file, bytes that do not parse as a PDF, or a PDF with no text on any page → `template` `not-checked` (`detail.reason` `no-file` / `not-a-pdf` / `no-text`), never `failed` or `unavailable`, never a throw; a PDF holding text is always checked. 09 AC5: f03-08's suite, G1, G2 and the tests of f03-06, -11, -12 and 04-08 pass unchanged at 09, commands in its log; Files to load gains f03-08 and 03 (old AC3 and AC5 merged). Plan §Validator interface (`freeChecks` row) and Risk 12 (options a/b/c, owner-delegated (a)) | `grep -n "not-a-pdf\|unchanged" board/todo/p6-f04-09-template-check.md` → AC4, AC5; `grep -n "Risk 12\|no-text" plans/feature-04-validator.md`; suite walk below |
| 2 (High) | `git show 21addbf:…/p6-f04-07-version-validation-record.md`: `depends_on: [p6-f04-05-…]`, AC4 names `readability`, `template`; `…/p6-f04-05-…` AC5 names `page:<n>` "(the template check)"; plan phase 5 put 07 beside 08. Yes | 07 `depends_on: [05, 09]`, phase 7 beside 10; 07 AC3 takes the `page:<n>` clause (a real 09 failure: a font swapped, as 09 AC2); 07 AC4 uses 08's empty limits table and the render fake's bytes (`template` `not-checked`, 09 AC4); 05 AC5 keeps only the page rebuild. Ids kept: f05-09 → 07, f05-04 → 12, f05-02 → 02 still hold. Plan phase table, AC14/AC18 coverage rows, exclusivity map, Risks 10 and 13 | `grep -n "^depends_on" board/todo/p6-f04-07-*.md` → `[p6-f04-05-disclaimer-page-added, p6-f04-09-template-check]`; `grep -c "page:<n>" board/todo/p6-f04-05-*.md` → only the out-of-scope and handoff-log lines; cycle check over 108 open cards: none |
| 3 (High) | `git show 21addbf:…/p6-f04-11-characters-show.md` AC2: "Latin letters, digits 0-9, common punctuation … the Devanagari block" — no ₹ (U+20B9), %, ×, °, ±. Yes | 11: what shows is decided by the character maps of the font files `layout.compose`'s `RenderInput` names (ADR 0003 D2, D3; Typst falls back across them, https://typst.app/docs/reference/text/text/#parameters-fallback); `languages.badChars` names only control/format (not ZWJ, ZWNJ), private use, unassigned, emoji and letters of another of the nine scripts (f12 m5). AC2 tests "₹10,000", "25%", "3 × 4", "37°C", "±2" in English and Hindi; theme coverage of ₹ is `UNVERIFIED` and the case then runs on a fixture font, gap reported. 11 adds `ebook-app/package.json` (a font reader), after 10. Plan `badChars` and `characters` rows, Risk 4 (options a-d, owner-delegated (d)), Risk 8's map wording | `grep -n "₹10,000\|character map" board/todo/p6-f04-11-*.md`; exclusivity script: `package.json` chain 11 → 10 → 09 → f01-02, no pair |

Suite walk, both directions (each group needs only code at or before its card; each passes unchanged after every later card):

| Suite | Needs (backward) | After later cards (forward) |
|---|---|---|
| f03-08 (render fake) | f03-11, f03-12 only | 04: disclaimer rule needs no page for an unticked order with no topic kind (Risk 7 holds the ticked case); 05: `ctx` added, no new failure; 06: named checks pass on f03-01's fixtures (06 AC5); 08: no limits → `not-checked`; 09: fake bytes → `template` `not-checked` (09 AC4, AC5); 07: record shape only; 10: no check change; 11: f03-01 fixtures pass (11 AC3); 12: notice only for `ai-judge` |
| G1 (03 → 04) | 01, f03-07, 04's own check | 06, 08, 09, 11 add `results` rows and failures only for content G1 does not hold; 09 and 11 AC run it |
| G2 (03 → 05) | 02, 04, 05, f03-12; no record field (round 1 pre-flight) | as f03-08: 09 `not-checked` on the fake bytes; 07 adds record fields G2 does not assert |
| 04-06, 08 own tests | their card or earlier | 09 AC5 and 11 AC3 run them |
| 07 | 05, 08 (limits table), 09 (`template`, `page:<n>`), f03-07 (judge, stand-ins) — all upstream now | 10, 11, 12, 13 read the record; none changes it |
| 09-11 | 08's measure (10), `layout.compose` and theme fonts from f03-04, -05 (11) | 12, 13 |
| 12, 13 | 07, 11, f11-09 | — |

Checks at the pushed state: exclusivity script over 108 open cards (parent/child shared, `depends_on` closed): 9 pairs, all among `p0f-…` and `p0f-55…m1` against planning cards, none with a `p6-` card, no missing dependency; separate cycle check: none. `factory/scripts/tests/any-tool.sh` exit 0; `known-issues-rule.sh` passes (the new section's INDEX line names its modules). Every Files to load path exists; every card has 5 criteria; every file ≤ 300 lines (plan 191, known-issues-f04 176). Coordinator-delegated loading edit: `p6-f03-06` Files to load gains the round 1 section (finding 6), with a line in its handoff log.

## Review

- Reviewer agent: `reviewer-plan`, Opus 5.5 at `high` (a plan is paper: review depth by risk, HANDOFF §Decisions
  2026-12-28; `orchestrator.md` §Cost discipline). Author: `planner`, Opus 5.5 at `high`.
- Round 1: FAIL, 2026-12-29 (a fresh `reviewer-plan`, Opus 5.5 high, at `21addbf`)

````
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | board/todo/p6-f04-09-template-check.md:39-42 (AC1-AC4); p6-f04-05-disclaimer-page-added.md:40 (AC2: "every `freeChecks` call gets `ctx` `{…files: {screen}}`"); p6-f04-03-disclaimer-tests.md AC3 (G2 "on the fakes `p6-f03-08`'s suite uses"); p6-f03-08-attempt-policy-tests.md:41 (AC3: "the writer, image, **render** and judge fakes") | Earlier test groups do not survive card 09. From card 05 on, generation hands whatever bytes `render` returned to `freeChecks` as `ctx.files.screen`. Card 09 then runs `template` on those bytes. f03-08's suite and G2 both run on a render fake. No card says what `template` does with a fake's bytes, and 09 neither loads f03-08 nor names that suite. | At card 09, f03-08's "passes on attempt 1 at 10 minutes" case renders through the fake. `template` cannot parse the dummy PDF, so it throws (06 AC4 turns that into `unavailable`, and the attempt cannot finish) or fails every `page:<n>` (D10: the attempt fails). Every delivery case in f03-08, and G2's "ticked order delivered with its page", now ends in `JobEnded`. Those are suites f03-11, f03-12 and 05 had to pass unchanged. 09 cannot finish without editing other cards' tests. |
| 2 | High | board/todo/p6-f04-07-version-validation-record.md:42 (AC4); plans/feature-04-validator.md:35-37 (07 in phase 5 beside 08; 09 in phase 6; 07 `depends_on` only 05); p6-f04-05-disclaimer-page-added.md:43 (AC5, `page:<n>` from "the template check") | Two cards' criteria test checks that later cards build. 07 AC4 asserts the record shows `readability` and `template` as `not-checked`, but those checks come from 08 and 09, and neither is upstream of 07. 05 AC5 routes a `page:<n>` failure, which only 09's `template` check (after 05) produces. | 07 is claimed as soon as 05 is done, as the phase table allows, beside 08. Its AC4 test, on the real validator as G2 and f03-08 use it, finds no `readability` or `template` row, so it fails. The author then either fakes `validator` rows inside `generation` or leaves AC4 unmet. 05 AC5's second clause has no real input that triggers it. Both force rework or evidence that proves nothing. |
| 3 | High | board/todo/p6-f04-11-characters-show.md:40 (AC2 sets); plan:58 (`badChars`) | The "showable" sets are script whitelists: Latin or Devanagari, digits, "common punctuation", typographic quotes and dashes. They leave out symbols every font in the theme draws: ₹, and possibly %, ×, °, ±. AC15 asks whether a character *shows*. A whitelist that refuses showable characters fails good text. | A user orders a Hindi or English personal-finance Course book (financial is one of the three named kinds). The writer writes "₹10,000" and `characters` fails the chapter. The rewrite keeps ₹, so it fails twice more, the attempt fails, and so do all 4 attempts. The order is refunded and its AI spend is lost. Card 13 runs on fakes and does not catch it. |
| 4 | Medium | plans/feature-04-validator.md:116-163 (accounting); board/todo/p6-f04-12-passed-and-disclaimer-shown.md Files to load | known-issues-f01 §7 (`p5-07…f2-link-reason-after-24h round 1, findings 1-6`) is tagged `app`, which the plan schedules (card 12), and existed at `8f421cc`. The accounting neither names it nor gives a skip reason, and card 12 does not load it. known-issues-f03 is marked `whole`, but §9 (`.f2-fence-decides-outcome round 2, findings 1-5`, tagged `generation`) is not accounted for, entry by entry. | No failure scenario identified for f04 code: the f01 §7 entries are about the `accounts.links` queue, and f03 §9 is about the save/seal path, which 05 and 07 load whole. The rule's step 4 is still not met for 6 + 5 entries. |
| 5 | Medium | board/todo/p6-f04-05-disclaimer-page-added.md:40 (AC2 "a kind not yet on the page is added"), :41 (AC3 "Given a page **added**"); plan:55 (rule: a ticked page's kinds = K exactly once K is not empty; an unticked page goes away when the judged kinds go to ∅, D7) | 05 says the page only grows, but 04's rule also shrinks it. The book only reaches the right page through 04 failing and 05 AC5's rebuild, and no AC says that a rebuilt (smaller) page is re-rendered and re-fitted. G2 has no case for "ticked, no topic kind, judge finds one". | A ticked book whose topic check found nothing gets all three wordings, and the judge then finds medical. 05 adds nothing, and 04 fails `{kinds: {expected:[medical], found:[3]}}`. AC5 rebuilds the page to one wording. If nothing re-renders, the delivered PDF still shows three wordings while the content holds one. At best it spends fit renders out of f03-10's 6. |
| 6 | Medium | board/todo/p6-f03-06-free-checks-decide.md:43 (AC5 stores "the book, job and attempt of its `costRef`", but its call has no `costRef`); plan:54 (`ctx.costRef?` as the 4th argument), :185 (Risk 8: only f03-07 and f03-11 load §Validator interface) | f03-06 creates `freeChecks` and must store a `costRef` that its signature does not take. The plan puts `costRef` inside a 4th-argument `ctx` but does not send f03-06 to that shape. | f03-06's author adds a positional 4th argument `costRef`, and f03-11 calls `freeChecks(c, pc, ov, costRef)`. Card 04 then redefines the 4th argument as `ctx`. f03-11's `{bookId, jobId, attempt}` is read as `ctx`, so `ctx.costRef` is undefined and reports are stored without their job until 05 rewrites the call. |
| 7 | Medium | plan:55 (the disclaimer rule reads only `profile` and `ctx.judgedKinds`); architecture/module-map.md:221-224 (rule 6 / A11: `library` calls `freeChecks` on a raced page); plan:104 (AC27 later) | The rule has no input for "the book's kinds so far", which `library.disclaimerOf` provides. `library` (`p5-06`, cross-version rules in the core) calls `freeChecks` without `ctx`. Risk 6 and Risk 8 do not say this. | `p5-06` builds A11's raced-page path. `library` adds a kind, re-renders and calls `freeChecks(content, counts)`. For an unticked book, the rule expects no page and fails `{unexpected}`, so every raced retry fails. The same rule fails every later version (F7) that carries version 1's page. |
| 8 | Medium | board/todo/p6-f04-12-passed-and-disclaimer-shown.md:40 (AC2: a separate `disclaimer-added` notice and email "beside" the ready notice); design A18 (`#s-success` ready email: "Notes: … a disclaimer page was added and is explained"); feature-04 AC24 | AC24 and A18's email say the ready notice itself carries the explanation. Card 12 sends a second email instead and leaves the ready email unchanged. | A user whose book got an `ai-judge` page receives two emails. The "book is ready" email, the one AC24 names, does not mention the page. |
| 9 | Medium | board/todo/p6-f04-10-readability-calibration.md:42 (AC4 `npm run calibrate:readability`); modules `[validator, package.json]` | A CLI needs an entry file that wires `db` and the `ai-text` adapter. That file sits outside `m/validator` and `package.json` (the composition root is `src/app`, held by many cards), and the card does not declare it. | 10's author adds `ebook-app/scripts/calibrate.ts` or `src/app/cli/…` while another session holds `src/app`. `claim.sh`'s module lock cannot see the overlap. |
| 10 | Low | board/todo/p6-f04-06-named-content-checks.md:39 (AC1) | Moving `book-model.validate` refusals from f03-06's `schema` to `counts` or `sections` changes f03-06's reported `check`, against 04 AC2's promise of "the same `failures` as before". | An f03-06 test asserting `check: 'schema'` for a missing extra fails at 06, and 06's author edits it. |
| 11 | Low | board/todo/p6-f04-10-readability-calibration.md (call `calibrate(…, costRef)`) | The `costRef` format is `{bookId, jobId, attempt}`, and a calibration run has no book or job. | Metering rows from the paid run have no book. They are refused or left orphaned in the admin's cost-per-book view. |
| 12 | Low | board/todo/p6-f04-05-disclaimer-page-added.md:43 (AC5 rebuild); p6-f04-11-characters-show.md:40 | A `characters` failure on `disclaimerPage` is rebuilt from the same `content-policy` text, and nothing says whether a rebuild counts as one of the part's 2 regenerations. | A seeded wording holding a character outside the set fails, is rebuilt identically and fails again. The attempt ends only if the implementer happens to count rebuilds. |
| 13 | Low | board/todo/p6-f04-12-passed-and-disclaimer-shown.md (Goal) | Two behaviours in one card: the progress page's pass state and the disclaimer notice. | No failure scenario identified. A larger review surface on 5 modules. |

Notes: Reviewed at HEAD 21addbf: card, plan, 13 cards, feature-04, module map, f03 plan and cards 02/06/07/08/10/11/12/16, f11 cards, all 18 lists (known-issues-rule.sh passes; skipped lists' tags read). Exclusivity over 99 open cards (parent/child shared): 10 p0f/p5 pairs, none with p6-; no cycle, no missing dep. Card 11 → p6-f11-09 holds. 09 and 10 reach p6-f01-02 and p6-f03-03 on package.json. Every card 5 ACs; every Files to load path exists; commits touch only allowed files. Calibration buildable locally (card 10 on fakes; readability not-checked per AC11/AC30 fallback); spend is the owner's, UNVERIFIED, consistent with cost-model ₹0.6/₹2.3 a chapter. Could not verify f03-08's render fake returns non-PDF bytes; p5-04 had no cards on the board yet.
````


- Round 2: FAIL, 2026-12-29 (a fresh `reviewer-plan`, Opus 5.5 high, at `52eab11`)

````
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | board/todo/p6-f04-09-template-check.md:43 (AC5), :35 (Why: "`p6-f04-03` (through `p6-f04-05`)" called upstream); p6-f04-11-characters-show.md:41 (AC3: "G1 and G2 and the tests of `p6-f04-04` to `-10`"); card p5-03 Pre-flight suite walk (each group "needs only code at or before its card") | The fix added suite-walk criteria that require tests from cards that are not upstream to pass. 09's transitive `depends_on` is 08 → 06 → 04 → 03/01/f03-07, plus f03-05 and f01-02. It does not include `p6-f04-05` (G2's code, on `generation`), `p6-f04-07` (which now depends on 09) or `p6-f04-02`. 11's closure is missing 05, 07 and 02 too (I checked with a script over all 109 open cards). `claim.sh` only checks `depends_on`, so 09 can be claimed while 05 is still open. 09's claim that 03 through 05 are upstream is false. | 05 is the `high`-effort page-fit card and also waits on 02. It is still in progress or in review when 08 lands. 09 is claimed and its author runs G2 as AC5 says. G2's cases ("a ticked order's book is delivered with its page", "unticked + judged kind gets the page") fail because no card has built them yet. 07's tests cannot exist at 09's end, because 07 depends on 09. AC5 "each passes unchanged" cannot be met, so 09 cannot close without waiting or editing another card's suite, which its Out of scope forbids. 11 AC3 has the same problem whenever 05 or 07 is not yet done. This is the same kind of defect as round 1's High 2: a criterion that tests work no upstream card has built. |
| 2 | High | plans/feature-04-validator.md:58 (`badChars`: "emoji (`Extended_Pictographic`)" listed among "what never shows or is refused whatever the fonts draw"); board/todo/p6-f04-11-characters-show.md:31 (Goal), :39 (AC1) | The fix's new never-shown class is broader than emoji. `\p{Extended_Pictographic}` matches ordinary text symbols that text fonts draw. Checked with node: © U+00A9, ® U+00AE, ™ U+2122, ↔ U+2194, ✔ U+2714, ▶ U+25B6, ♥ U+2665 and ☎ U+260E all match (`Emoji_Presentation` matches none of them). So the fix brings back round 1 High 3's defect, refusing characters that show, for a different set of symbols. That breaks AC15 ("every character shows"; fail only what does not). | A user orders an English or Hindi legal Course book (legal is a named kind) on registering a trademark. The writer writes "™" and "®", the subject of the chapter. `characters` fails the part. f03-11 regenerates it with the reason as feedback. Either the writer drops the marks, and a book about trademark symbols is delivered without being able to show them, or it keeps them because they are the topic. In that case the part fails 3 times, the attempt fails, all 4 attempts fail, and the order is refunded with its AI spend lost. A how-to's "✔" checklists and a picture book's "♥" also spend regenerations for no reason. |
| 3 | Medium | plans/feature-04-validator.md:191 (Risk 12, Coordinator note); board/todo/p6-f03-08-attempt-policy-tests.md:41 (AC3, unedited) | The fix for High 1 assumes f03-08's render fake returns bytes that are not a PDF, or a PDF with no text. f03-08 is unwritten, and only a coordinator note asks for this. f03-08's criteria still leave the bytes unconstrained. | f03-08's test-writer hand-writes a minimal PDF with "page 1" text, so the bytes look like the page count. At 09, `template` checks it and fails `page:<n>`, and 09 AC5 is unmeetable. This is unlikely: f03-08 owns only its test folder and cannot add a PDF library. |
| 4 | Medium | plans/feature-04-validator.md:130 (f05, f06, f07, f08, f10, f11 "skipped … no tag"); board/todo/p6-f04-11, -12 Files to load | known-issues-f11 §4 (`p5-09…round 1, findings 1-7`) is tagged `orders`, `notifications` and `languages`, all modules this plan schedules. It was added at db9ccc8 (08:00), before the fix commit cbb612e (08:13), which says it re-ran the find. The plan skips it as untagged, and neither 11 nor 12 loads it. known-issues-f05 §4 (tagged `generation`, `layout`, `orders`) was added after the fix by 8810072 and is not loaded by 02, 05, 07 or 12. | No failure scenario identified for f04 code. The nearest is f11 §4 finding 4: a `refunded-by-admin` order on the progress page that 12 edits. Step 4 is still not met for these 7 + 8 entries. |
| 5 | Low | plans/feature-04-validator.md:191 (Risk 12: "13's record shows it `not-checked`"); board/todo/p6-f04-13-validator-e2e.md AC1 | 13 "walks the app" and does not say whether it renders through the fake or real Typst. With real Typst, `template` is `passed`, not `not-checked` as Risk 12 says. Risk 12's "a real Typst render always holds text" has no source and is not tagged `UNVERIFIED`. | The 13 author gets a record that does not match the plan, and one of the two documents has to be reread. |
| 6 | Low | plans/feature-04-validator.md:79-81 | The exclusivity paragraph still says "100 … at `e97d19c8`". The card's Pre-flight says 108 open cards; the board has 109 now. | The next reader re-runs the check to find out which count is current. |

Notes: Reviewed at 52eab11 (after 6c63a549): card, fix cbb612e, plan, p6-f04-01..13, f03-05/-06/-08/-10/-11, f05-01..11, module map, all 18 lists (known-issues-rule.sh exit 0; skipped lists' tags read). Exclusivity: 109 open cards, parent/child one module, depends_on closed: 9 p0f/p5 pairs, none with p6-; no cycle, no missing dep. All 8 package.json cards in one chain (11 → 10 → 09 → f01-02 → f03-03 → f02-07 → f02-02 → f02-01). f05-09 → 07 → {05, 09}: no cycle, no generation collision. Every card 5 ACs; every Files to load path exists. Plan 192, KI-f04 176, card 195 lines. Round 1: High 2 fixed; High 3 fixed for ₹ % × ° ± (font glyphs; ₹ coverage on today's macOS fonts UNVERIFIED, Risk 4) but the new class reopens it (#2); High 1 fixed in substance (09 AC4 not-checked) but the added walk is mis-ordered (#1). Textless-PDF hole: none realistic (Typst writes ToUnicode text on every page type; 09 AC3 needs real en/hi renders to pass; 07 AC3 sends a real font-swapped PDF; truncated PDF fails render's page read first, f03-05 AC1). Not verified: whether theme fonts draw ₹.
````


## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-fe54cef2: seeded by the Phase 5 coordinator after the Phase 4 gate (HANDOFF §Next action). Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: plan `plans/feature-04-validator.md` and 13 cards `p6-f04-01` … `-13` written; feature-04 spec edits (AC9a, D6-D10, known-issues fixes). **For the coordinator (plan Risk 8, not made here):** module-map rows `validator` (`freeChecks` 4th argument `ctx` and `results`, `calibrate`, owns `validator_calibrations`), `content-policy` (`disclaimer`, `setDisclaimer` shapes), `languages` (`badChars` answer), `notifications` (kind `disclaimer-added`); `account-deletion.md` rows for `validator_calibrations`, `policy_disclaimers`; f03 plan §Generation interface: `freeChecks` row → this plan's §Validator interface, `judge` gains `marks` (f03 KI §4 f6), f03-07 and f03-11 load §Validator interface; SIGN-OFF delegated list + f04 D6-D10; `specs/INDEX.md` row 04 258 → 273 lines; ANSWERS/SPEC for spec p2-15.m2 (f04 D4's F5, N5's X11) and SIGN-OFF X11 (p2-15.m5); feature-12 AC21/AC23 to mirror f04 AC15/AC4 (`p5-08`). Overlaps: `p5-04` orders its `layout` cards against `p6-f04-02` and adds the page to its three templates (Risk 1), its `validator` cards after `p6-f04-11` (Risk 2); `p5-08` extends `badChars` and owns the font coverage test (Risk 4); `p5-06`'s A12 book page depends on `p6-f04-07` (Risk 6); f03-16 keeps its orders unticked or depends on `p6-f04-05` (Risk 7); if `p5-09`'s review renames `p6-f11-09`, carry it into `p6-f04-11` (Risk 10). Owner items for HANDOFF: the calibration run's spend (Risk 5), approving the six drafted wordings, the Hindi native reader on them.
- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: released to review/ (round 1). plan plans/feature-04-validator.md and 13 cards p6-f04-01..13 written, pre-flight done; next: reviewer-plan (Opus 5.5 high), round 1
- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: released to in-progress/. round 1 FAIL: fix Highs 1-3
- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: round 1 Highs 1-3 fixed (pre-flight table); Mediums 4-9, Lows 10-13 filed in known-issues-f04 §p5-03-plan-f04-validator round 1 and added to the Files to load of 05, 07, 12 (03, 04, 06, 08-11 load the list whole) and of `p6-f03-06` (coordinator-delegated). Ids kept. **For the coordinator:** 07 now depends on 09, so `p5-04`'s f05-09 starts later (no id change); `p6-f03-08`'s render fake should return non-PDF or text-free bytes (plan Risk 12); production fonts must draw ₹ % × ° ± (Risk 4); module-map `languages` row wording (Risk 8); 11 now also holds `ebook-app/package.json`.
- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: released to review/ (round 2). round 1 Highs 1-3 fixed; next: fresh reviewer-plan, round 2

## Review — round 2 outcome: SPLIT

VERDICT: FAIL (round 2). The surviving finding(s) were moved to their own
cards with fresh review loops. This card's remaining scope passed and is
closed — it is **not** parked.

| Surviving finding | Fix card |
|---|---|
| suite-walk-upstream-only | `p5-03-plan-f04-validator.f1-suite-walk-upstream-only` |
| never-shown-not-pictographic | `p5-03-plan-f04-validator.f2-never-shown-not-pictographic` |

See standards/review-loop.md#the-split.
- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: round 2 FAIL; split into 2 fix card(s). Remaining scope closed, not parked.
- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: round 2 FAIL (Highs 1-2) split into `p5-03-plan-f04-validator.f1-suite-walk-upstream-only` and `.f2-never-shown-not-pictographic` (f2 after f1: both edit card 11); findings 3-6 filed in known-issues-f04 §p5-03-plan-f04-validator round 2, added to the Files to load of 02, 05, 07, 12 (03, 04, 06, 08-11 load the list whole). AC2 and AC5 unticked with those ids. f04 ids unchanged.
- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: released to done/. round 2 split into 2 fix card(s)
