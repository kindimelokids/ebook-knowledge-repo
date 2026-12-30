---
id: p6-f08-02-remake-tests
title: "Write failing tests for making a missing file again, its in-app notice, its attempts and its 30-minute end"
phase: 6
agent: test-writer
reviewer: reviewer-code
status: todo
modules: [ebook-app/tests/f08-remake]
depends_on: [p6-f03-14-ready-notice]
milestone: C
repo: ebook-app
claimed_by:
claimed_at:
branch:
created: 2026-12-29
---

# p6-f08-02-remake-tests — Failing tests: a missing file made again in 5 minutes, 3 more attempts, reported by 30 minutes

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

Tests before code for feature-08 AC22 and AC23 at the interfaces of plan §Library interface rows 8-11: a download request for a version whose stored screen file is missing starts one remake round; the file is made again from the stored content with no AI call, an in-app notice (no email) follows; failures get up to 3 more attempts; by 30 minutes the round ends ready or unavailable, once; a later request starts again. `p6-f08-07` makes them pass.

## Why these dependencies

`p6-f03-14` (`notices`) follows `p6-f03-09` (`notifications.notify`, which creates the module; AC2-AC4 drive both) in C's chain; its closure also holds `p6-f03-15`, which ends feature 03's chain on `library`, `p6-f03-02` (`library`, `blob-store`), `p6-f03-03` (`images`), `p6-f03-05` (`render`) and `p6-f02-07` (`jobs` and its fakes), which the suite drives (known-issues-f09 §4 finding 5). Milestone C since `p5-reorder-milestones-b-to-e.f2-f08-07-needs-notifications`: in B, `notify` did not exist yet.

## Acceptance criteria

- [ ] AC1 — Given a version whose stored screen file is removed from `blob-store`'s local folder, when its owner calls `library.download({userId}, versionId, 'screen')`, then the tests expect `{remaking: {requestedAt}}`, the file row `making` in the next round, exactly one `library.remake` entry `{fileId, round, attempt: 1}` and one deadline entry at the request plus 30 minutes, keyed as plan §Library interface row 8; a second request while `making` adds no entry (feature-08 AC22).
- [ ] AC2 — Given `library` built with the suite's fake render (row 11) and the `library.remake` handler run, then the remade file holds the version's stored content, has N to N+2 pages (`book-model.pageRange`), is put under a key not used before, no `ai-text` call is made, and one `file-ready` notice exists with no `messaging.send` entry (`inAppOnly`, row 10); the next download request answers a link (AC14, AC22).
- [ ] AC3 — Given the fake render failing on chosen calls, then attempts 2, 3 and 4 follow, and the 4th failure ends the round `unavailable` with one `file-not-available` notice and `library.unavailableFiles()` listing it; the deadline entry run while `making` does the same, once; an attempt finishing after the round ended leaves its file removed and nothing else changed; a later request starts the next round (AC23, D4).
- [ ] AC4 — Given a picture `p6-f03-03` stored, then `images.read(assetId)` is expected to answer `{bytes, widthPx, heightPx, standIn}` (row 9); given `notify(…, {key})` with no `inAppOnly`, an email is still written, as `p6-f03-09` AC1 (row 10).
- [ ] AC5 — Given the suite run before `p6-f08-07`, then every test fails naming the missing behaviour; handlers are driven directly, never by waiting on a timer (known-issues-f03 §5 finding 5); fixtures include a Hindi book and a 300-page one; the command and expected failures are in this card's handoff log.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/test-writer.md` | role |
| `factory/standards/definition-of-done.md` §Code — a test-first card | the gate: a failing suite |
| `factory/standards/design-principles.md` §Tests first, §Module boundaries, §Determinism over cleverness | rules the code is reviewed against |
| `projects/ebook-generator/plans/feature-08-library.md` §Library interface (rows 1, 8-11), §Risks rows 5, 11 | the shapes under test; how attempts are counted |
| `projects/ebook-generator/specs/features/feature-08-library.md` §Acceptance criteria (AC14, AC22, AC23), §Open questions (D4) | the behaviour |
| `projects/ebook-generator/adr/0002-hosting-and-jobs.md` §Decision (3, 4), §Queues, capacity and the scheduler (row `library.remake`) | the queue settings; steps safe to repeat |
| `projects/ebook-generator/architecture/module-map.md` §Modules (rows `library`, `images`, `notifications`, `blob-store`), §Rules every module keeps (9) | interfaces; no blob write in a transaction |
| `projects/ebook-generator/board/done/p6-f03-09-notify-by-email-and-in-app.md` §Acceptance criteria | `notify` as it stands |
| `projects/ebook-generator/board/done/p6-f02-07-per-book-payment.md` §Acceptance criteria | `jobs` and its fakes |
| `projects/ebook-generator/board/done/p6-f03-08-attempt-policy-tests.md` §Acceptance criteria (AC3) | how a suite builds a module with fakes |
| `projects/ebook-generator/specs/features/known-issues-f08.md` whole | by the rule; each entry is accounted in the plan, none is this card's criterion; §4 (p5-06-plan-f08-library round 1, findings 1-14, this plan's review) added 2026-12-29 by the coordinator's loading edit |
| `projects/ebook-generator/specs/features/known-issues-f03.md` §p5-02-plan-f03-generation round 1, findings 4-9; §p5-02-plan-f03-generation round 2, findings 3-7; §p5-02-plan-f03-generation.f2-fence-decides-outcome round 1, findings 2, 4-6; §p5-02-plan-f03-generation.f2-fence-decides-outcome round 2, findings 1-5; §p5-02-plan-f03-generation.f1-image-count-per-chapter round 1, findings 2-4 | by the rule (tagged `library`, `blob-store`, `images`); §5 finding 5 is AC5, §5 finding 3 is tested by AC3; the rest are accounted in the plan |
| `projects/ebook-generator/specs/features/known-issues-f02.md` §p5-01-plan-f02-order round 1, findings 4-7; §Medium | by the rule; each entry is accounted in the plan, none is this card's criterion |
| `projects/ebook-generator/specs/features/known-issues-f04.md` §p5-03-plan-f04-validator round 1, findings 4-13; §p5-03-plan-f04-validator round 2, findings 3-6 | by the rule; each entry is accounted in the plan, none is this card's criterion |
| `projects/ebook-generator/specs/features/known-issues-f06.md` whole | by the rule; each entry is accounted in the plan, none is this card's criterion |
| `projects/ebook-generator/adr/known-issues-adr.md` §ADR 0005 round 1, findings 3-6; §ADR 0005 round 2, findings 1-2 | by the rule (tagged `images`); §2 finding 2 is AC4 |
| `projects/ebook-generator/specs/features/known-issues-f05.md` §Medium | by the rule; each entry is accounted in the plan, none is this card's criterion |
| `projects/ebook-generator/specs/features/known-issues-f09.md` §p5-05-plan-f09-payments round 1, findings 2-10 | by the rule; each entry is accounted in the plan, none is this card's criterion |
| `projects/ebook-generator/specs/features/known-issues-f11.md` §p5-09-plan-f11-admin round 1, findings 1-7 | by the rule; each entry is accounted in the plan, none is this card's criterion |

Known-issues lists by the rule for `library`, `blob-store`, `images`, `notifications` (re-run 2026-12-29): the 9 above; no other list or section names them (re-checked 2026-12-29 after p5-06 round 1 finding 1; known-issues-f01 §6's `tests` is feature 01's test cards, not a module-map module, so it is not loaded). `specs/known-issues-spec.md` is read at planning cards, not build cards; `architecture/known-issues-architecture.md` §5 and §7 are tagged none.

## Out of scope

- The code → `p6-f08-07`. The admin's list → `p6-f08-10`. Other formats' remakes → feature 08's later slice.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high`. Author: `test-writer`, Sonnet 5.5 at `medium`.
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-b497c1a2: written by `p5-06-plan-f08-library` (plan `plans/feature-08-library.md`). Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-b497c1a2: coordinator-delegated loading edit after `p5-06-plan-f08-library` round 1 (PASS): Files to load now names known-issues-f08 §4 (p5-06-plan-f08-library round 1, findings 1-14) named in its whole-list row. Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: coordinator edit 2026-12-29 (p5-11 round 1, High 2): Files to load names these 3 upstream cards in `board/done/`, not `board/todo/` (`p6-f02-07`, `p6-f03-08`, `p6-f03-09`; each is upstream, so it is in `done/` when this card can be claimed). No criterion changed.
- 2026-12-30 s-Prashants-MacBook-Pro-6ecbcbef (planner, `p5-reorder-milestones-b-to-e.f2-f08-07-needs-notifications`, AC1 way (a)): milestone B → C; depends_on `p6-f03-15` → `p6-f03-14` (AC2-AC4 drive `notify` and `notices`, made by `p6-f03-09` and `p6-f03-14`; `p6-f03-15` stays in the closure). Why rewritten; no criterion changed. Not claimed.
