---
id: p0f-55-lean-review.f1-load-every-list
title: Fix surviving finding — load-every-list
phase: 0
agent: spec-writer
status: done
modules: [factory/skills/plan-feature/SKILL.md, factory/agents/planner.md, factory/agents/reviewer-plan.md, factory/agents/orchestrator.md, factory/standards/review-loop.md]
depends_on: []
repo: knowledge-repo
severity: High
parent: p0f-55-lean-review
depth: 1
source: review of p0f-55-lean-review round 2, 2026-12-29
created: 2026-12-29
claimed_by: s-Prashants-MacBook-Pro-f577650c
claimed_at: 2026-12-29T03:54:32+0530
branch: 
review_round: 2
review_lines: 1
---

# p0f-55-lean-review.f1-load-every-list — fix surviving finding: load-every-list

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

Paste the reviewer's row and its concrete failure from `p0f-55-lean-review`'s round-2 verdict,
**unedited**. Rewriting it is how a finding becomes a different, easier problem.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | factory/skills/plan-feature/SKILL.md:27-33, :36-40; factory/agents/planner.md:33, :40-43; factory/agents/reviewer-plan.md:41, :54-58; factory/agents/orchestrator.md:55-59; against factory/standards/review-loop.md:237-241 | Round-1 High 1 is only partly fixed. The fix names three fixed paths: `specs/features/known-issues-fNN.md`, `specs/known-issues-spec.md` and `architecture/known-issues-architecture.md`. plan-feature step 1 and reviewer-plan then still say "Nothing else". This card's own rule (review-loop.md:239-241) puts a list "in the directory of the document reviewed", named for "the module" first. So lists the rule produces elsewhere are never loaded, and per-module lists are never loaded either. One such list already exists: `adr/known-issues-adr.md` (5 sections, tagged by module: `jobs`, `images`, `ai-text`, `generation`, `validator`, `messaging`). Its own header and adr/INDEX.md:17 say to read it when that module is planned. `prototypes/ai-cost/known-issues-ai-cost.md` says the same for `generation`. The only thing that carries them to a planner is a dated paragraph in HANDOFF (:41, "Whoever plans the Phase 6 `jobs` card must read finding 1"). Round 1 rejected that kind of carrier. | The planner whose feature schedules `jobs` follows planner.md and plan-feature. It opens the fNN, spec and architecture lists and nothing else, so it never sees ADR 0002 .f1-retention-sweep finding 1 (success-path deletes must be fenced to the active attempt). No code card gets that criterion. The Phase 6 `jobs` code uses a plain `deleteJob`, and after a sleep and wake the guard runs `giveUp` on a book that was made: the attempt is recorded as failed, and the caller pays for the AI calls again or refunds a delivered book. reviewer-plan loads the same three files, and its checklist covers only spec and architecture entries, so it passes the plan. ADR 0005 round 2 finding 2 is lost the same way for the f06 planner (no function reads an existing picture's stand-in mark). |

## Reproduction

```sh
ls projects/ebook-generator/adr/known-issues-adr.md projects/ebook-generator/prototypes/*/known-issues-*.md
grep -n 'known-issues' factory/skills/plan-feature/SKILL.md factory/agents/planner.md factory/agents/reviewer-plan.md factory/agents/orchestrator.md
```

Observed 2026-12-29: lists exist at `adr/known-issues-adr.md`, `prototypes/ai-cost/known-issues-ai-cost.md`, `prototypes/print-files/known-issues-print-files.md` (and `architecture/known-issues-architecture.md`), but the four planning files name only `specs/features/known-issues-fNN.md`, `specs/known-issues-spec.md` and `architecture/known-issues-architecture.md`, then say "Nothing else".

## Acceptance criteria

- [x] AC1 — Given the input in the reproduction, when it is run, then the defect
      is gone — shown by that same reproduction now showing every planning file (plan-feature, planner,
      reviewer-plan, orchestrator step 6) loading every `known-issues-*.md` the rule can produce, found by a
      rule a planner can follow (e.g. a listed glob or an index of lists), and reviewer-plan's checklist
      requiring each entry tagged with a module the plan schedules to be accounted for.
- [x] AC2 — The **class** is addressed, not only this instance: state where else
      this shape occurs and what was found.
- [ ] AC3 — A regression check fails without the fix. — check 4 (INDEX/tag agreement) has no self-test that can fail (round 2 finding 1): `p0f-55-lean-review.f1-load-every-list.f1-tag-check-selftest`. Checks 1-3 do fail without the fix (pre-fix tree `dd06e8a`: exit 1).

If the finding is disputed, AC1 becomes "determine whether the finding is real,
with evidence"; closing with "it was not, and here is why" is a valid outcome.

## Files to load

| Path | Why |
|---|---|
| `factory/skills/plan-feature/SKILL.md`, `factory/agents/planner.md`, `factory/agents/reviewer-plan.md`, `factory/agents/orchestrator.md` | the defect |
| `factory/standards/review-loop.md` §Follow-up cards | where the rule puts lists |
| `projects/ebook-generator/adr/known-issues-adr.md` (INDEX only) | an example of a module list |
| `projects/ebook-generator/board/done/p0f-55-lean-review.md` | the parent's round-2 verdict |

## Out of scope

- The parent card's other scope — it passed and is closed.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-spec.md`'s checklist, §Factory document card (one kind: a factory
      document card; the new test script is that card's enforcement, not a second kind), on 2026-12-29, 3 items fixed:
      the rule first skipped sections that name no module (the architecture and print-files lists tag none), now loaded;
      plan-feature §Done when still said "of the feature"; the rule named no checker, now `known-issues-rule.sh` and
      `reviewer-plan`.

**The rule** is stated once, in `factory/standards/review-loop.md` §Follow-up cards → `### Finding every list`
(find every `known-issues-*.md` under `projects/<project>/` outside `board/`; read each header and INDEX; load in full the
feature's list, any list whose name or header names the feature or a scheduled module or says "every planning card",
and of the rest each section whose INDEX line names the feature, a scheduled module, or nothing; record every list
found as whole / §n / skipped). The four planning files now point to it and name no list path.

| AC | Evidence |
|---|---|
| AC1 | Reproduction re-run: `grep -n 'known-issues'` on the four files now shows only `known-issues-*.md` and links to `review-loop.md#finding-every-list` (plan-feature :29-35, :94; planner :33, :40-41; reviewer-plan :41, :54-60; orchestrator :55-58); no fixed path, no "Nothing else" after one. The rule's find returns all 17 lists, including `adr/known-issues-adr.md` and both `prototypes/*/` lists. Worked case from the finding: a planner scheduling `jobs` reads `adr/known-issues-adr.md`'s INDEX, whose §5 line names `jobs`, so §5 (ADR 0002 .f1 finding 1) is loaded and must be accounted for; reviewer-plan's checklist now makes it run step 1 itself and flag any list missing or wrongly skipped, and requires every entry the rule selects to be accounted for. |
| AC2 | `grep -rn 'known-issues' factory AGENTS.md README.md` outside the five files: no other file names list paths to load. `severity-rubric.md:15-16`, `definition-of-done.md:24-25, :61`, `skills/review/SKILL.md:65`, `AGENTS.md:37` say where a finding goes (agree with the rule, unchanged); `release.sh`, `split.sh`, `claim-protocol.md:96`, `INDEX.md:82`, `README.md:52` concern `--folded`, which takes any `known-issues-*.md` (same glob). Templates name none. Outside the factory, the same shape (a list reached only by a named pointer) is in `board/HANDOFF.md:41, :43` and `adr/INDEX.md:18`; these now are redundant, not load-bearing, since the rule finds the list itself; left as records. Phase 6 build cards get their lists from the planner, who now applies the rule (review-loop.md second bullet). |
| AC3 | New `factory/scripts/tests/known-issues-rule.sh`: self-tests (7 ok), then the real repo: `ok`, exit 0. On the pre-fix files (`git archive` of claim commit `dd06e8a` into the scratchpad, with the new test copied in): **exit 1**, 13 defects: review-loop.md has no `### Finding every list` and no find command; each of the four files "does not point to review-loop.md#finding-every-list" and has fixed list paths (plan-feature :31-32, planner :33, reviewer-plan :41, orchestrator :57-58). Registered in `factory/INDEX.md`. |
| Suites | `any-tool.sh`: all ok, exit 0. `board-scripts.sh`: 278 ok, 155 FAIL, exit 1; every FAIL is `27 AC2 <card> still matches` and the 155 are exactly the `done/` cards with `## Review — outcome: FOLDED` (folded by `644ec46` before this card; `card_closure` knows no FOLDED). Not caused by this card, which touches no script or board/done file; filed as `p0f-57-board-test-folded-cards` (todo). |

Two files outside `modules` were touched, both new or append-only and held by no card in flight:
`factory/scripts/tests/known-issues-rule.sh` (new) and one row in `factory/INDEX.md`. owner-delegated 2026-12-28:
recommended option (a new test file rather than a check inside `any-tool.sh`, so no shared test is edited).

### Round 1 High 1 fix — before, change, after

- **Before** (round 1, `b9d1380`): step 3 of review-loop.md §Finding every list selected a section by its INDEX
  line only, and nothing checked that line against the section. `known-issues-rule.sh`, extended first (test-first),
  failed on the round-1 tree with 9 disagreements: `adr/known-issues-adr.md` INDEX 1 lacks `generation` `validator`,
  2 lacks `edits`, 3 lacks `render`, 4 lacks `writer` `validator` `catalog` `metering` `book-model`, 5 lacks
  `generation` (exactly the reviewer's five); `architecture/known-issues-architecture.md` INDEX 1-2 lack `billing`,
  3-4 lack `metering` `catalog`. (Archive of HEAD before this fix, new script copied in: exit 1, 9 tag defects.)
- **Change** (owner-delegated 2026-12-28: recommended option — the section's own tag decides, the INDEX mirrors it,
  a script enforces the mirror):
  - review-loop.md §Finding every list: a section is about the modules its own `Module:`/`Modules:` paragraph
    names (its tag). Step 2 runs `known-issues-rule.sh`. While it passes the INDEX equals the tags, so reading the
    INDEX is enough; if it fails, select by the tags (`grep -n -A2 -E 'Modules?:' <list>`). Step 3 selects by tag.
    The author duty now names the tag paragraph and the INDEX line, and "Who checks" names the tag check.
  - `known-issues-rule.sh`: new check 4. For each list, the module names (from that project's
    `module-map.md` §Allowed calls) on each INDEX line must equal those in its section's tag paragraph (first
    non-table line with `Module(s):` up to the next blank line). Two new self-tests: an INDEX line naming fewer, and
    one naming more, modules than its section both fail. The fixed-path pattern now needs `.md`, so the script's
    own name in reviewer-plan is not taken for a list.
  - The INDEX lines of the 9 flagged sections now name their tags' modules (`adr/known-issues-adr.md` §1-§5,
    `architecture/known-issues-architecture.md` §1-§4); no entry text changed.
  - **reviewer-plan reads the body tags: yes.** Its checklist now has it run steps 1-2, `known-issues-rule.sh`
    included, and read the tag paragraphs of every list or section the plan skipped, not only the INDEX.
- **After:** `known-issues-rule.sh`: 9 self-tests ok, real repo ok, exit 0. Pre-fix tree `dd06e8a` with the
  new script: exit 1, 21 defect lines (12 from round 1 plus the 9 tag ones). The F12 case from the verdict: ADR §4's
  INDEX line and tag both name `validator`, so the F12 planner selects §4 and reviewer-plan would flag a skip.
- Suites after the fix: `any-tool.sh` all ok, exit 0. `board-scripts.sh` also flagged index drift
  (`review-loop.md has 288 lines, not ~254`); `factory/standards/INDEX.md` now says ~288. Re-run after that: 573 ok, 155 FAIL,
  exit 1, every FAIL a `27 AC2` folded card of `p0f-57-board-test-folded-cards` (in progress elsewhere). Correction: the
  Suites row above says "278 ok"; that count was read while the suite was still running (2026-12-29).
- Findings 2-3 (Medium) are copied unchanged into `board/todo/p0f-55-lean-review.m1-gathered.md` §Fix card f1 round 1
  findings, and not fixed here.
- Files outside `modules` touched by this fix: the two lists' INDEX lines (in scope per the coordinator's round-1
  instruction) and the m1-gathered card. Of the cards in flight, only `p4-13-adr-render-engine` is near: it holds
  `adr/0003-render-engine.md` only.
- [x] Pre-flight re-run against `factory/agents/reviewer-spec.md` §Factory document card on 2026-12-29, 1 item fixed:
      the fixed-path pattern flagged the script's own name.

## Review

- Reviewer agent: `reviewer-spec`
- Round 1: `reviewer-spec`, fresh agent, effort high, 2026-12-29

````
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | factory/standards/review-loop.md:267-272 (step 3 selects a section by its INDEX line), :278-282 (the tagging duty, which no one checks); factory/agents/reviewer-plan.md:58-60; against projects/ebook-generator/adr/known-issues-adr.md:9-13 vs :18, :31, :42, :65, :103 | The rule picks sections of a module list by the modules named on their INDEX line. In 4 of the 5 sections of the main module list, the INDEX line names fewer modules than the section's own "Modules:" line. §1 INDEX names `images`; the body names `images`, `generation`, `validator`. §2 INDEX names `images`, `validator`; the body adds `edits`. §3 INDEX names `jobs`, `generation`, `account-closure`; the body adds `render`. §4 INDEX names `ai-text`; the body adds `writer`, `validator`, `catalog`, `metering`, `book-model`. §5 INDEX names `jobs`, `messaging`; the body adds `generation`. The new rule (:278-279) says whoever adds a section must tag its INDEX line, but the existing lists break it from day one. The "Who checks" line (:280-282) names a checker for everything except this, and `known-issues-rule.sh` only checks that a `## INDEX` exists. reviewer-plan :58 says to account for "each entry tagged with ... a module the plan schedules, in any list". But the reviewer runs the same INDEX-only rule, so it never sees the tags in the body. So AC1 ("each entry tagged with a module the plan schedules to be accounted for") holds only where the INDEX line happens to be complete. This is the same kind of gap as the parent finding: entries for a module are never loaded for that module's planner. | The F12 planner schedules `validator` and `languages` (module-map.md:128-129), not `ai-text`. It reads the ADR list's INDEX. §4's line names only `ai-text`, so step 3 skips it and step 4 records "skipped: names only ... modules this plan does not touch". reviewer-plan runs the same rule and accepts that skip. So ADR 0004 round 2 finding 4 never becomes a code-card criterion: the bar measures N6 only in en and hi, while N6 requires all nine languages. F12 opens seven languages on a model never cleared in them, and N6 failures show up at run time as regenerations, failed attempts and refunds. The same happens to §1 finding 3 (`generation` has no call path to the frame size) for a plan that schedules `generation` but not `images`, and to §3 findings 6-7 (render runs) for the F8 `render` plan. The two cases the parent finding names do work: §5 is selected through `jobs`, and §2 through `images` for f06. |
| 2 | Medium | factory/standards/review-loop.md:270-272 vs :278-279; specs/features/known-issues-f01.md…f12.md INDEX lines 3 (and f08-f12 line 2) | Step 3 also loads "each section whose INDEX line names no feature or module at all" from "every other list". It does not say that a header naming a different feature rules out that list's untagged sections. Only the tagging note at :278-279 hints at that. Every feature list's §Low INDEX line names nothing, and so do the §Medium lines of f08-f12 (for example f09 "mandates, retries, renewal day…"). | Read literally, the f05 planner loads 45 Low entries from the other eleven feature lists plus 39 Medium entries from f08-f12. plan-feature step 3 then makes it account for all 84 (a criterion, a spec edit, or a dropped entry with a reason), wasting context on other features. A second planner skips them by header and records "skipped". reviewer-plan :54-57 cannot tell which planner followed the rule, so two plans of the same shape get different verdicts. |
| 3 | Medium | board/review/p0f-55-lean-review.f1-load-every-list.md:81-85; factory/standards/definition-of-done.md:78-79, :92-97 | The card adds a new script, `factory/scripts/tests/known-issues-rule.sh`, which the table classes as "A factory script or its tests" (Factory — a script card). A card with a runnable part names that part's reviewer, and its pre-flight walks both checklists. The pre-flight walks only reviewer-spec's checklist and calls the script "enforcement, not a second kind". DoD :97 asks the reviewer to report a missing checklist. | No failure scenario identified. I read the script without running it and found no defect: the self-tests cover each defect class, and the real-repo pass looks right (17 lists, each with `## INDEX` and ≤300 lines, no fixed paths in the four files). But no reviewer with a shell has run it or graded it under the code checklist. |

Notes: Scope: the card, the parent's round-2 verdict, b9d1380's files on master, and the INDEX and header of all 17 known-issues-*.md (Glob, same 17 as find). Confirmed: the four planning files name no fixed path and link to an existing anchor; AC-to-evidence line numbers match; citing files agree. Not verified (no shell): git show b9d1380, running known-issues-rule.sh, the claimed exit 1 at dd06e8a. The 155 board-scripts failures are p0f-57, not graded.
````

- Round 2: `reviewer-spec`, fresh agent, effort high, 2026-12-29

````
VERDICT: FAIL

Round-1 High 1 is fixed: selection by tag works for every module named in the task (details in Notes). The fix adds one new High, in its own regression test.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | factory/scripts/tests/known-issues-rule.sh:117-120 (self-tests g, h), against :60-66 | New in the fix. Neither new self-test can fail. Both edit the scratch list with `sed -i.bak`, which leaves `projects/p/adr/known-issues-adr.md.bak` in the scratch repo. The find at :60 (`-iname '*known*issues*'`) picks that file up. It does not match `projects/*/*known-issues-*.md` at :65, because it ends in `.bak`, so :66 reports "a list the rule's find does not return". `expect … some` is therefore met in g and h whatever `tags()`/`modules()` do. Check 4, the one behaviour this fix adds, has no working self-test. The card's "Two new self-tests … both fail" is true only for this unrelated reason. The real-repo run on the pre-fix tree showed the check working once. The real repo now passes, so nothing protects the check from here on. This is "missing test for the behaviour the card added" (severity-rubric Code row, High). | Later, `module-map.md`'s `## Allowed calls` heading is renamed, or someone edits the awk in `tags()`. `modules()` now returns nothing, so every INDEX line and tag compare as empty and check 4 reports no defect. Self-tests g and h still print `ok` (the .bak defect), and the real repo prints `ok`. A new section is then added whose INDEX line leaves out a module its `Modules:` names. review-loop.md:269-270 tells planners "the INDEX is enough while it passes", so the planner for the missing module skips that section. That is round-1 High 1 again, with a green test. |
| 2 | Medium | factory/standards/review-loop.md:268-276 (step 3 "each section with no tag whose INDEX line names no feature or module"); prototypes/print-files/known-issues-print-files.md:14; architecture/known-issues-architecture.md:51, :67 | New in the fix. Before it, a section whose INDEX line named nothing was loaded unambiguously. Now step 3 selects by tag, and the "no tag" clause does not cover a tag paragraph that names no `module-map.md` module. print-files §1 has `Module: \`prototypes/print-files\``. Architecture §3-§4 say `Module: none (…read by \`metering\`, \`catalog\`…)`, and the script counts those two names while a reader may take the "none" literally. reviewer-plan:58 flags a skip only when the tag *names* a scheduled module, so it accepts this skip. | A `render` planner (F5/F8) reads the body tags rather than the INDEX, as step 2's fallback and reviewer-plan:56-57 both show. print-files §1 has a tag, and it names no module, so neither branch of step 3 selects it. Print-files finding 2 is then never accounted for: Typst tags every picture ICCBased, so Typst books fail IngramSpark row 8 and Pothi row 7. A planner reading only the INDEX would load it (the line names nothing), so the result depends on which reading the planner uses. Hence Medium. |

Notes: Scope: the card and 495aec1's files as they stand on master. All 17 known-issues lists read (INDEX lines and every Modules?: line) and module-map.md §Allowed calls and §Flows. Check 4 worked by hand on all 17: no disagreement now, so the real-repo ok is plausible. Coverage by tag confirmed: F12 gets ADR §1, §2, §4, §5, §6; jobs §3, §5; generation §1, §3, §5 and the ai-cost list; render §3, §6; F11 metering/catalog arch §3-§4. Round-1 findings 2-3 not made worse. Not verified (no shell): running the script, the .bak behaviour by execution (follows from :60-66 and :117-120), git contents of 495aec1, the 21 defect lines on dd06e8a. The 155 board-scripts failures are p0f-57.
````


## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-312bee73: created by split.sh from p0f-55-lean-review round 2 (depth 1).
- 2026-12-29 s-Prashants-MacBook-Pro-312bee73: filled in (finding verbatim, reproduction, AC1 made specific, files). Reviewer stays `reviewer-spec`: factory document card.
- 2026-12-29 s-Prashants-MacBook-Pro-f577650c: claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-f577650c: rule stated once in review-loop.md §Finding every list; four planning files point to it; `known-issues-rule.sh` added (fails on pre-fix files); board-scripts test 27 fails on master for 155 folded cards → `p0f-57-board-test-folded-cards`. Ready for review.
- 2026-12-29 s-Prashants-MacBook-Pro-f577650c: released to review/ (round 1). rule stated once in review-loop.md §Finding every list; four planning files point to it; known-issues-rule.sh fails pre-fix, passes now; board-scripts test 27 fails on master for 155 folded cards (p0f-57)
- 2026-12-29 s-Prashants-MacBook-Pro-f577650c: released to in-progress/. round 1 FAIL: fix High 1
- 2026-12-29 s-Prashants-MacBook-Pro-f577650c: round 1 FAIL; High 1 fixed (tag-based selection, INDEX/tag check in known-issues-rule.sh, 9 INDEX lines corrected); Mediums 2-3 to m1-gathered. Ready for round 2.
- 2026-12-29 s-Prashants-MacBook-Pro-f577650c: released to review/ (round 2). round 1 High 1 fixed: sections selected by their own Modules tag, INDEX/tag agreement checked by known-issues-rule.sh, 9 INDEX lines corrected (adr list §6, added meanwhile by p4-13, also passes); Mediums 2-3 to m1-gathered

## Review — round 2 outcome: SPLIT

VERDICT: FAIL (round 2). The surviving finding(s) were moved to their own
cards with fresh review loops. This card's remaining scope passed and is
closed — it is **not** parked.

| Surviving finding | Fix card |
|---|---|
| tag-check-selftest | `p0f-55-lean-review.f1-load-every-list.f1-tag-check-selftest` |

See standards/review-loop.md#the-split.
- 2026-12-29 s-Prashants-MacBook-Pro-f577650c: round 2 FAIL; split into 1 fix card(s). Remaining scope closed, not parked.
- 2026-12-29 s-Prashants-MacBook-Pro-f577650c: round 2 verdict pasted; split card filled in (implementer, reviewer-code); AC3 unticked for it; finding 2 (Medium) to `p0f-55-lean-review.m1-gathered` §Fix card f1 round 2 findings. Closing as split.
- 2026-12-29 s-Prashants-MacBook-Pro-f577650c: released to done/. round 2 split into 1 fix card(s)
