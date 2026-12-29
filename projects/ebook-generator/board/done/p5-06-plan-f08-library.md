---
id: p5-06-plan-f08-library
title: "Plan feature 08 (library and downloads), screen-PDF download, for the core-first slice"
phase: 5
agent: planner
reviewer: reviewer-plan
status: done
modules: [projects/ebook-generator/specs/features/feature-08-library.md, projects/ebook-generator/plans/feature-08-library.md]
depends_on: [p5-04-plan-f05-book-types]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-b497c1a2
claimed_at: 2026-12-29T08:25:24+0530
branch: 
created: 2026-12-29
review_round: 1
review_lines: 1
---

# p5-06-plan-f08-library — Plan feature 08 (library and downloads), screen-PDF download, for the core-first slice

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

Feature 08's core part is My Library: the list of books, versions with the cross-version rules, the download of the screen PDF, and the remake of a missing file from stored content (`library`, carried by `render`, `notifications`, `blob-store`, `jobs`; module map F8 and §Core-first slice). After this card the board holds the build cards for finding a finished book and downloading it.

The slice is the owner's core first (HANDOFF §Decisions 2026-12-23: order, pay, download the PDF, in English and
Hindi), built on this Mac with every outside service behind its port on a local stand-in (2026-12-28: text AI by
setting, placeholder pictures, Razorpay test mode or a fake, email and SMS to a local log). One feature, one planning
session: this card plans `feature-08-library` only and writes no code.

## Why these dependencies

`depends_on: [p5-04-plan-f05-book-types]`: the screen PDF it downloads and remakes is made by the `render` and `layout` cards `p5-04` plans, and AC18's G8 wording must match the one `p5-04` writes into feature 05. Through `p5-04` it also follows `p5-02`.

## Acceptance criteria

- [ ] AC1 — Given `projects/ebook-generator/specs/features/feature-08-library.md`, when the plan is written, then `projects/ebook-generator/plans/feature-08-library.md` exists from `factory/templates/plan-table.md`, opens with an INDEX, stays at or under 300 lines, and holds a phase table (no prose plan) for the core-first part only: the library list, versions, the screen-PDF download through `blob-store` (ADR 0006 Decision 3), the file remake on `library.remake`, the file-ready notice.
- [ ] AC2 — Given the feature file's acceptance criteria, then each is either covered by a named card of this plan or listed in the plan as later (outside the core-first slice, owner 2026-12-23) with the feature or slice that will carry it; none is silently dropped (DoD §Plan, read under the core-first decision).
- [ ] AC3 — Given the module exclusivity map, then no two concurrently-claimable cards share a module, counting the cards already in `board/todo/` from earlier plans: a card that shares a module with one of them `depends_on` it, by id. A module that does not exist yet is created by the first behaviour card that needs it, never by a layer card.
- [ ] AC4 — Given §Finding every list, then the plan's known-issues accounting names every list the re-run `find` returns, each as `whole`, `§<n>, §<m>` or `skipped: ...` (step 4), and every entry loaded becomes exactly one of: a criterion of a named card, a spec edit made by this card to the feature file, or a drop with a one-line reason.
- [ ] AC5 — Given the cards written to `board/todo/`, then each has every task-card field, one behaviour as a vertical slice, at most 5 Given/when/then criteria, `modules` from `module-map.md`, an exact `Files to load` (sections, not whole files where a section will do, with that card's known-issues lists found by the rule), its `depends_on`, a test-writer card before it where the invariants are not obvious, and its reviewer with a model and effort by the review-depth rule (Opus 5.5 `xhigh` for payment, refund and deletion code; app code at Sonnet 5.5 `medium`, `high` for payments, refunds, deletion and page fit). Each plans against the local stand-ins, not a live service.
- [ ] AC6 — Given the owner's G12 (HANDOFF §Decisions 2026-12-29: the up-to-60-second download window after a deletion is accepted; ADR 0006 Decision 3 stands, `adr/0006-data-and-storage.md:73`, :142), then this card amends f08 AC24 and AC28 to allow that window, which as written they do not (`architecture/known-issues-architecture.md` §5 finding 2).
- [ ] AC7 — Given the owner's G8, then this card amends f08 AC18 so a print interior's text of 24 pt or below is 100% black ink, in the same words `p5-04` gave feature 05.
- [ ] AC8 — Given the card's commits, then none touches `../ebook-app` and none edits a file outside this card's `modules`, the new cards in `board/todo/` and `plans/INDEX.md` (one row for this plan; the first plan creates it and sets row 9 of `projects/ebook-generator/INDEX.md`). A spec edit the plan needs outside `modules` is listed in the plan's Risks and the handoff log for the coordinator, not made.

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
| `projects/ebook-generator/specs/features/feature-08-library.md` | the feature planned, whole |
| `projects/ebook-generator/specs/SPEC.md` | §Scope, §F8, §Non-functional requirements, §Constraints and decisions |
| `projects/ebook-generator/adr/0006-data-and-storage.md` | downloads, signed addresses, Decision 3 and the 60 s window |
| `projects/ebook-generator/adr/0003-render-engine.md` | the screen PDF and its remake |
| `projects/ebook-generator/adr/0002-hosting-and-jobs.md` | the remake job |
| `projects/ebook-generator/plans/feature-05-book-types.md` | `p5-04`'s cards for `render`, to `depends_on` |
| `projects/ebook-generator/design/app/direction-2/INDEX.md` | a11 My Library, a12 book page, a13 link or access refused, to cite in build cards |

**Known-issues lists.** Today's `find projects/ebook-generator -name 'known-issues-*.md' -not -path '*/board/*'` returns the 18 lists
below; the selection is today's reading of §Finding every list step 3 for the modules named in the Goal. Re-run the
find and `factory/scripts/tests/known-issues-rule.sh` first; if a list was added or a section's tag changed, the rule
wins over this table. Every list: read its header and INDEX (step 2).

| List | Load (step 3) |
|---|---|
| `projects/ebook-generator/adr/known-issues-adr.md` | §3, §5, §6 (`render`, `jobs`) |
| `projects/ebook-generator/architecture/known-issues-architecture.md` | §5 (untagged, read at Phase 5 seeding; G8, G12) |
| `projects/ebook-generator/prototypes/ai-cost/known-issues-ai-cost.md` | INDEX only; step 3 skips it today: names only features and modules this plan does not touch |
| `projects/ebook-generator/prototypes/print-files/known-issues-print-files.md` | whole (its header: read when the renderer is planned; G8) |
| `projects/ebook-generator/prototypes/renderer-bench/known-issues-renderer-bench.md` | whole (`render`) |
| `projects/ebook-generator/specs/features/known-issues-f01.md` | INDEX only; step 3 skips it today: names only features and modules this plan does not touch |
| `projects/ebook-generator/specs/features/known-issues-f02.md` | INDEX only; step 3 skips it today: names only features and modules this plan does not touch |
| `projects/ebook-generator/specs/features/known-issues-f03.md` | INDEX only; step 3 skips it today: names only features and modules this plan does not touch |
| `projects/ebook-generator/specs/features/known-issues-f04.md` | INDEX only; step 3 skips it today: names only features and modules this plan does not touch |
| `projects/ebook-generator/specs/features/known-issues-f05.md` | INDEX only; step 3 skips it today: names only features and modules this plan does not touch |
| `projects/ebook-generator/specs/features/known-issues-f06.md` | INDEX only; step 3 skips it today: names only features and modules this plan does not touch |
| `projects/ebook-generator/specs/features/known-issues-f07.md` | INDEX only; step 3 skips it today: names only features and modules this plan does not touch |
| `projects/ebook-generator/specs/features/known-issues-f08.md` | whole (the feature planned) |
| `projects/ebook-generator/specs/features/known-issues-f09.md` | INDEX only; step 3 skips it today: names only features and modules this plan does not touch |
| `projects/ebook-generator/specs/features/known-issues-f10.md` | INDEX only; step 3 skips it today: names only features and modules this plan does not touch |
| `projects/ebook-generator/specs/features/known-issues-f11.md` | INDEX only; step 3 skips it today: names only features and modules this plan does not touch |
| `projects/ebook-generator/specs/features/known-issues-f12.md` | INDEX only; step 3 skips it today: names only features and modules this plan does not touch |
| `projects/ebook-generator/specs/known-issues-spec.md` | whole (its header: read at every Phase 5 planning card) |

## Out of scope

- Writing or scaffolding any code in `../ebook-app` (the manager pattern; drift protocol in the skill).
- Planning any other feature, or editing another feature's file. 
- The parts of `feature-08-library` outside the core-first slice: deleting a book, the print-ready interior, the wrap cover and EPUB, the credit balance on the library screen (module map §Core-first slice, `library` row). They are listed in the plan as later,
  not cut into cards now.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-plan.md`'s checklist on 2026-12-29, 6 items fixed (card 08 found to use
  `book-model.sameShape`, which no card made: 08 now adds it, holds `m/book-model` after `p6-f05-05`, and the plan loads
  and accounts known-issues-adr §4; card 01's "no `ledger` row" removed, `ledger` is not in the core; card 03 moved after
  `p6-f04-12` so every free check its raced page runs exists before its suite is written; f01 §5 finding 4 accounted
  apart from the dropped rows; the skipped untagged sections now say which header tags them; the open-card count
  corrected to 121).

| AC | Evidence (file:line or command) | Met? |
|---|---|---|
| AC1 | `plans/feature-08-library.md:1-226` (INDEX :3; phase table :21-41, no prose plan; core only: list 06, versions and rules 05, 06, 08, the screen PDF through `blob-store` 04, the remake on `library.remake` 07, the file-ready notice 07) | yes |
| AC2 | `plans/feature-08-library.md:85-107` (AC1-AC28 each a named card, or later with its carrier: AC5 previews, AC16-AC20 the later slice, AC24-AC27 the later slice, AC28 feature 01's deletion slice) | yes |
| AC3 | `plans/feature-08-library.md:64-83`; `python3 -I check.py board` (scratchpad `p5-06-f08/`) over 121 open cards in `todo/`, `in-progress/`, `review/`, `blocked/`, parent and child paths shared: 0 pairs involving a `p6-f08-` card, no cycle, no missing dependency; every suite or card a card's AC1 walks is in its transitive `depends_on` (same script); the 8 factory and planning pairs are Risk 17 | yes |
| AC4 | `plans/feature-08-library.md:109-191` (18 lists named: whole, sections, or skipped with the reason; step 3 literal, headers tagging untagged sections; every entry loaded: criterion, spec edit or dropped); `find` re-run and `known-issues-rule.sh` exit 0 at start and before release | yes |
| AC5 | `board/todo/p6-f08-01…11` (every task-card field; ≤5 Given/when/then criteria; modules from the map; Files to load by section, with each card's lists by the rule for its modules; depends_on; test-writers 01, 02, 03 before 04, 07, 08; reviewer Opus 5.5 `high`, `xhigh` for 08 (seal path), authors Sonnet 5.5 `medium`, `high` for 03, 04, 07, 08; local stand-ins only) | yes |
| AC6 | `specs/features/feature-08-library.md:65-69` (AC11's window), :127-132 (AC24), :140-142 (AC28), Traceability rows; `known-issues-architecture.md` §5 finding 2 accounted at plan :141 | yes |
| AC7 | `specs/features/feature-08-library.md:94-97` (AC18: "every text style of 24 pt or below in 100% black ink, on screen and in print (owner G8, 2026-12-29: option (a); feature-05 D12)", `p5-04`'s words at `feature-05-book-types.md:76-77`) | yes |
| AC8 | `git show --stat` of this card's commit: `feature-08-library.md` (268 lines), the plan (226), `plans/INDEX.md` row 8, the 11 new cards, this card; nothing in `../ebook-app`; edits outside listed in plan Risk 16 and the handoff log | yes |

`factory/scripts/tests/any-tool.sh` exit 0; `factory/scripts/tests/known-issues-rule.sh` exit 0.

## Review

- Reviewer agent: `reviewer-plan`, Opus 5.5 at `high` (a plan is paper: review depth by risk, HANDOFF §Decisions
  2026-12-28; `orchestrator.md` §Cost discipline). Author: `planner`, Opus 5.5 at `high`.
- Round 1: PASS, 2026-12-29 (a fresh `reviewer-plan`, Opus 5.5 high)

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | plans/feature-08-library.md:127, :128; board/todo/p6-f08-04…:69, -05…:70, -06…:70, -07…:73, -09…:67, -10…:67 | The known-issues accounting misses three sections whose tags name modules this plan schedules. known-issues-f04 §6 and §7 are tagged `validator`, `languages`; known-issues-f05 §6 is tagged `orders`. None of the three is loaded or skipped: the f04 row lists only §4, §5 (§2, §3 skipped), and the f05 row only §2, §4, §5 (§3 skipped). All three existed before the plan commit: f05 §6 at 2626e49 08:29, f04 §6 at 9251fa3 08:32, f04 §7 at 77f1676 08:46; plan 2c07d95 at 08:51. Cards 04, 05, 06, 07, 09 and 10 touch `languages`, and 05 and 06 touch `orders`. Each leaves these sections out of Files to load and says "no other list or section names them". | The builders of 04-10 never read f04 §6 finding 1, which says the suite-walk closure script misses f10+ ids, continuation lists and unworded walks. The pre-flight's AC3 and AC5 evidence ("checked by script") rests on that kind of script. My own check, which covers those cases, found no gap today. The entries still go unaccounted (step 4). |
| 2 | Medium | board/todo/p6-f08-02…:41 (AC3); p6-f08-07…:41-43 (AC3-AC5); plan :57 (row 8), :211 (Risk 5) | Remake queue entries are not fenced to their round. The deadline entry ends the round when "run while `making`", and `giveUp` "ends the round as AC4". No criterion says an entry acts only when its payload's `round` equals `remake_round`, or that an attempt checks its round is current before it renders. | Round r fails 4 times in 2 minutes and the user asks again at minute 5, so round r+1 is `making`. At minute 30, round r's deadline marks r+1 `unavailable`, sends "not available" and puts it on the admin's list while r+1 is still rendering. When r+1 finishes, its round is no longer `making`, so its good file is removed. Also, a crash-retried attempt from an ended round (ADR 0002: 5,000 tries, ≤540 s apart, about 31 days) re-renders a 300-page book on every try; ADR 0003 E5 measured Typst at 824 MB for 50 pages. |
| 3 | Medium | p6-f08-08…:39 (AC1); p6-f08-05…:40 (AC2); plan :61 (row 12) | Two gaps together leave 05's and 06's tests exposed to 08. First, 08's suite walk leaves out every earlier group that builds books with several versions: 01's suite and the tests of 04, 05 and 06. Second, row 12 does not say whether version 1's kinds raise `disclaimer_rev`. 05 AC2 makes versions 2..k as copies, but it cannot read `disclaimerOf` (08 creates it), so it passes some fixed `disclaimerRev`. | Suppose 05's version 1 carries a disclaimer page and row 12 counts version 1's kinds. After 08, 05's later versions arrive stale and take the raced path: a re-render through the render port and `freeChecks` on test content. They are then refused or changed. 08's named walk does not catch this. DoD's full-suite rule catches it at 08, and 05's and 06's tests are not 08's to change. 05 AC2's "08's rules keep them valid" is not guaranteed. |
| 4 | Medium | plan :212 (Risk 6); card handoff log; p6-f08-06…:39 (AC1) | Changing `p6-f03-16` AC4 is only noted, not enforced. Nothing on f03-16's card, on the board or in HANDOFF.md holds the change. f03-16 becomes claimable once f03-15 and f02-15 close, long before 06. f03-15 AC3 ("the book is gone from My Library") has the same exposure, and Risk 6 does not name it. | If f03-16's e2e asserts that My Library shows no entry for the failed order, 06 cannot satisfy AC1 ("passes unchanged") and AC3 (the failed order listed as "refunded") together. 06 splits. |
| 5 | Medium | plan :222 (Risk 16); architecture/module-map.md:113 (`library` row: `download(versionId, format)`) | The module-map edits in Risk 16 have no deadline. f03's Risk 12 said "before 02 is reviewed"; f11's Risk 7 said "before 01 is claimed". 04 adds `download(requester, …)`, `open` and `library_links`; 05 adds `orders.listFor`; 07 adds `images.read`, `notify {inAppOnly}` and `unavailableFiles`. None of these is in the map. | At 04's review, DoD §Code "Public interfaces match what the module map declares" fails, or the drift is waved through. `library_links` holds `requester_id` but would have no account-deletion.md row (rule 8) when it is created. |
| 6 | Medium | p6-f08-11…:42 (AC4); plan :218 (Risk 12) | The measurement Risk 12 relies on does not measure what it needs. 11 AC4 records screen PDF sizes from books "made on the fakes", that is, with p6-f03-03's placeholder JPEGs (a flat band, a label and the preset's palette). These compress to a fraction of a photo-like picture. | ADR 0006 E20 gives 94.5 MB for 200 pages with a photo on every page, so a 300-page picture book is about 140 MB. At $0.317/GB from origin that is about ₹4.1 per download (0.14 × 0.317 × ₹92.31) against a ₹122 price. A placeholder book records a small fraction of that, and the coordinator carries the understated figure into the cost model before G4's prices. |
| 7 | Medium | plan :51 (row 2), :218 (Risk 12) | Opens per link are unbounded and not recorded as a risk. For 15 minutes anyone holding the link can open it any number of times, and each open is a new `fresh` read from origin. Risk 12 prices a download, not a link. D2 (free, any number of times) covers the user's own downloads; it does not decide what others may do with one passed-on link. | A link posted publicly and opened 500 times in 15 minutes on a 140 MB book is 70 GB × $0.317 ≈ $22, about ₹2,050, against ₹122. |
| 8 | Medium | plan :56, :61, :62 (rows 7, 12, 13); p6-f08-08…:42 (AC4); p6-f08-05…:41 (AC3) | For a raced version, the fresh `freeChecks` result is stored "beside the caller's", but nothing defines how the record's `disclaimer` and `kinds` then read back through `version(id)`. 05 AC3 shows "a disclaimer page was added and why" from those fields. | A raced version (from F7 or F10) carries the merged page, but its record's `disclaimer` is still the caller's (null, or fewer kinds). The book page then says there is no page, or gives the wrong reason. No core flow races (Risk 18), so this appears only with F7 and F10. |
| 9 | Low | p6-f08-08…:42-43 (AC4, AC5) | Two gaps on the raced path. 08 never says what happens to a re-rendered file it put outside the lock when the next locked try answers `sealed` or a refusal; 07 AC3 removes the loser's file only for remakes. 08 also does not say the `originRef` check-before-put covers the re-render's put. | Every raced refusal or seal leaves an orphaned blob in `library/`. |
| 10 | Low | p6-f08-08…:42 (AC4) | `freeChecks` can answer `{passed: false, unavailable: true}` (f04 §Validator interface), and 08 defines no outcome for that on the raced content. | The implementer picks a refusal rule, or none, that the tests do not pin down. |
| 11 | Low | plan :165 | The row "f03 §4 f4 → 04 AC5" mis-maps the entry. f03 §4 f4 is about wiring `render`'s and `blob-store`'s adapters into the worker, which f03-16 (upstream of 04) already needs. 04 AC5 wires only the web route. | f03's wiring gap looks carried here when it is not. |
| 12 | Low | p6-f08-10…:40 (AC2); plan :57 (row 8) | 10 shows "the book's title", but `unavailableFiles()`'s shape has no title. | 10 needs a second read the interface does not name. |
| 13 | Low | plan :54 (row 5), :210 (Risk 4) | In the planned topology, `BLOB_LOCAL_SIGNING_KEY` breaks nothing. One Next.js process both signs (`GET /d/`) and verifies (the `/blob` route), the worker never signs, and hosted runs use Vercel Blob's own presigned GET. Risk 4's "harmless at 60 s" is true for restarts only. | Any local run with two web processes (two `next start` behind a proxy, or a cluster mode) answers 403 to every download, with no start-up warning. |
| 14 | Low | p6-f08-04…:39, p6-f08-06…:39 (AC1) | Both cards re-run `tests/f03-e2e` "unchanged". That suite includes f03-16 AC2's run on a real clock (at least 30 minutes) against DeepSeek with the owner's key. | Each of the two cards makes a slow, paid run, inside the local-first setting. |

Notes: Read plan, card, 11 p6-f08 cards, feature 08 and diff, module-map.md, ADRs 0002, 0003, 0006, 0007, f03/f04/f11 interfaces and walked cards. Find re-run (18 lists); known-issues-rule.sh and any-tool.sh exit 0. Card 08 keeps f03's .f2 fence design (g): sealed at every locked try, rules read after the lock, re-render outside the lock, refuse inside a caller's db.tx; map rules 6, 9, A11 hold; xhigh justified. freeChecks ctx matches f04's disclaimer rule. badChars(text, covers) touches no f08 card. Link design sound (hash only; 15 minutes bound opening; passed-on link within 15 minutes allowed by AC11/AC12); G12's window not showable locally (Risk 20); requester from session; {admin} only via admin.guard; ADR 0002 library.remake row verbatim. Exclusivity over 119 open cards (parent/child shared): no p6-f08 pair, no cycle, no missing dep. Suite walk (ranges, continuation lists, f10+): every walked card in closure; later-card references only explanatory. images.read, inAppOnly, listFor created before first use; refunded-by-admin in 05/06 closure. Every card 5 criteria; every path exists. Not verified: Next.js's real process model; real PDF byte sizes.
````

Closure: Passed. Findings 1-14 to `specs/features/known-issues-f08.md`.

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-fe54cef2: seeded by the Phase 5 coordinator after the Phase 4 gate (HANDOFF §Next action). Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-b497c1a2: claimed; planned `plans/feature-08-library.md` (11 cards `p6-f08-01` to `-11`, 8 phases); spec edits to feature 08 (AC4, AC6, AC9, AC11, AC18, AC24, AC28, A7, D6, D7, the p2-15 note); `plans/INDEX.md` row 8. Owner-delegated 2026-12-28 (recommended option): plan Risks 1-5, 7, 8, 10 and feature 08 D6, D7. **For the coordinator** (plan Risk 16): module-map rows `library` (`download(requester, versionId, format)`, `open(token)`, `unavailableFiles()`, `disclaimerOf`'s shape, `addVersion`'s refusals, Owns `library_links`), `images` (`read`), `notifications` (`inAppOnly`), `orders` (`listFor`); account-deletion.md rows for `library_links` and the remake columns; SPEC N2 and N4 for remade files; `p6-f03-16` AC4 wording (Risk 6), before it is claimed; f11 plan Risk 11 and `p6-f11-07`'s pointer now to `p6-f08-09` and `-10`; SIGN-OFF's delegated list; `specs/INDEX.md` row 08 (268 lines). Next: `reviewer-plan`.
- 2026-12-29 s-Prashants-MacBook-Pro-b497c1a2: claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-b497c1a2: released to review/ (round 1). 
- 2026-12-29 s-Prashants-MacBook-Pro-b497c1a2: round 1 PASS recorded; findings 1-14 filed verbatim as known-issues-f08 §4 (tagged `library`, `languages`, `orders`, `blob-store`, `images`, `notifications`, `admin`, `app`, `tests`). Coordinator-delegated loading edit: known-issues-f08 §4 named in the Files to load of `p6-f08-01` to `-11` (new row on 09, 10); known-issues-f04 §6, §7, §8 added to 04, 05, 06, 07, 09, 10 (§8, same tags, filed at 08:56 after the plan, added by the same rule); known-issues-f05 §6 to 05, 06; a handoff-log line on each card.
- 2026-12-29 s-Prashants-MacBook-Pro-b497c1a2: **coordinator item (finding 4)**: edit `p6-f03-16` AC4 (My Library lists the failed order as "refunded", not absent) and `p6-f03-15` AC3 ("the book is gone from My Library") on their cards before either is claimed, or 06 cannot pass AC1 and AC3 together.
- 2026-12-29 s-Prashants-MacBook-Pro-b497c1a2: **coordinator item (finding 5)**: module-map edits of plan Risk 16 (`library`: `download(requester, …)`, `open`, `unavailableFiles`, Owns `library_links`; `orders.listFor`; `images.read`; `notify {inAppOnly}`) and the account-deletion.md row for `library_links`, before `p6-f08-04` is claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-b497c1a2: **coordinator item (finding 7)**: for the owner bulk review, the link-open cost risk: opens per 15-minute link are unbounded, each a fresh origin read; 500 opens of a 140 MB book ≈ 70 GB × $0.317 ≈ ₹2,050 against a ₹122 price (with finding 6: sizes measured on placeholder pictures understate it).
- 2026-12-29 s-Prashants-MacBook-Pro-b497c1a2: released to done/. Passed: round 1 VERDICT: PASS
