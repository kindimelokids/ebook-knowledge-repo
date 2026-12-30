---
id: p4-adr-judge-different-model.f1-two-process-settings
title: "Amend ADR 0015 so its open check reads probe records and settings from the shared database, because the web and the worker can hold different settings"
phase: 4
agent: architect
status: review
modules: [projects/ebook-generator/adr/0015-judge-different-model.md, projects/ebook-generator/adr/known-issues-adr.md]
depends_on: []
repo: knowledge-repo
severity: High
parent: p4-adr-judge-different-model
depth: 1
source: review of p4-adr-judge-different-model round 2, 2026-12-30
created: 2026-12-30
claimed_by: s-Prashants-MacBook-Pro-7bb55926
claimed_at: 2026-12-31T00:01:11+0530
branch: 
review_round: 1
review_lines: 1
---

# p4-adr-judge-different-model.f1-two-process-settings — fix surviving finding: two-process-settings

## INDEX
1. [The finding, verbatim](#the-finding-verbatim) — the contract
2. [Goal and direction](#goal-and-direction)
3. [Reproduction](#reproduction)
4. [Acceptance criteria](#acceptance-criteria)
5. [Regression walks (AC5)](#regression-walks-ac5)
6. [Files to load](#files-to-load)
7. [Out of scope](#out-of-scope)
8. [Pre-flight](#pre-flight)
9. [Review](#review)
10. [Handoff log](#handoff-log)

## The finding, verbatim

From `p4-adr-judge-different-model`'s round-2 verdict (a fresh `reviewer-architecture`, 2026-12-30), unedited:

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | projects/ebook-generator/adr/0015-judge-different-model.md:73-79, :82-84, :95-98, :202; with adr/0002-hosting-and-jobs.md:32-38 and adr/0004-text-ai.md:117 | Round 1 High 1 scenario (a) is still open in the two-process design that is already accepted. The fix assumes a single process: "settings are read then [at start-up] ... a change takes effect at the restart", there is one probe, and the "**current** setting" is compared. ADR 0002 runs two processes, each reading settings at its own start-up (ADR 0004 §Settings). The **web** process quotes and starts payments, so it is where C4 is read. The **worker** makes every `write`/`judge` call. ADR 0015 never says which process probes, whose "current setting" the open check compares, or how the web learns the worker's settings. So "No order is taken in between" (:97-98) and "A **settings** change has no such lag" (:202) hold only if both processes restart together with the same settings. | The owner sets `AI_WRITE_PREMIUM_MODEL` to the judge's model and restarts only the worker. In production the worker's host env may also be changed without redeploying the web on Vercel (SPEC C1, ADR 0002 H2). The web process's check still sees its own old write setting, with a matching probe, so Premium keeps quoting and starting payments. The worker writes with the judge's model, and every order in that window is judged by the writer's own model. C3 marks it afterwards. This is the same failure as round 1 (a), by another route. |

## Goal and direction

ADR 0015 is `proposed`, so this card edits it in place. After this card the ADR says which process probes, where the probe
records live, and how the web, which quotes and starts payments, knows the worker's settings. Direction (owner-delegated
2026-12-30: recommended option):

- The open check reads probe records and settings from the **shared database**, not from process memory.
- The **worker** probes its own rows at its start-up and on each setting change, and writes the configured model name,
  base URL, reported id and a **settings hash**.
- The **web** reads those records at quote and payment start, and **fails closed** if there is no fresh record matching
  **both** processes' settings hashes (the web's own, and the worker's).
- Fold in the round-2 Mediums 3 and 5 if they fit (they are in `adr/known-issues-adr.md` §ADR 0015 round 2, findings
  2-6): a probe **retry with backoff** and an **admin notice** (finding 3); records **shared across serverless instances**,
  so a cold web instance reads the database instead of probing itself (finding 5).
- Findings 2, 4 and 6 of that section stay with the planner.

## Reproduction

The owner sets `AI_WRITE_PREMIUM_MODEL` to the judge's model and restarts only the worker; the web keeps its old
settings. Read `adr/0015-judge-different-model.md` C4 (:73-84, :95-98) and §Consequences (:202) as the planner would.

Observed 2026-12-30: the ADR is silent on which process probes and whose "current setting" the check compares, so the web
(which reads C4) still sees its own old write setting with a matching probe and keeps quoting; "No order is taken in
between" and "a settings change has no such lag" hold only if both processes restart together.

## Acceptance criteria

- [ ] AC1 — Given the reproduction (worker restarted with the judge's model as writer, web not), when C4 is read, then
      the ADR states the outcome: the web answers `identity-unknown` or a settings-mismatch reason, quotes and starts no
      payment, until both processes' settings hashes match a fresh record. Scenarios (a), (b), (c) of C4 are restated
      for two processes, each with its outcome, and "No order is taken in between" is true as written.
- [ ] AC2 — C4 says who probes (the worker, its own rows, at its start-up and on each setting change), what each record
      holds (configured model name, base URL, reported id, settings hash, time), where it lives (the shared database), who
      reads it (the web, at quote and payment start), what "fresh" means (a stated age or event), and that the check
      fails closed with no record matching both hashes. The Consequences' "no such lag" is re-stated to match.
- [ ] AC3 — Round-2 Mediums 3 and 5 are folded or each given a one-line reason it does not fit: a probe retry with
      backoff and an admin notice; records shared across serverless instances (no per-instance probe at a cold start). The
      probe-cost line (E11) is updated if retries change it, still `UNVERIFIED`.
- [ ] AC4 — The **class** is addressed: every other place the ADR reads state held in one process (the fingerprint's
      request capture, the pass records, the reported-id replacement by a live call) is listed with where it lives; any
      that is process memory is moved to the database or its limit is recorded.
- [ ] AC5 — A regression check: walking the pre-fix text of C4 with the reproduction gives "Premium keeps quoting"; the
      fixed text gives "closed". The card records both walks. The ADR stays ≤ 300 lines with its INDEX, its Alternatives
      rejected gains one for "each process keeps its own probe and the web trusts its own settings" (with its change-our-mind
      trigger), and `adr/INDEX.md`'s line count is updated.

If the finding is disputed, AC1 becomes "determine whether the finding is real,
with evidence"; closing with "it was not, and here is why" is a valid outcome.

## Regression walks (AC5)

Input, both walks: Premium open; the owner sets `AI_WRITE_PREMIUM_MODEL` to the judge's model and restarts only the
worker; the web keeps its old settings.

- **Pre-fix C4** (`git show 4bef5545:projects/ebook-generator/adr/0015-judge-different-model.md`, lines 73-103). The web
  reads C4 with its own settings. (a) "every row has a probe matching its **current** setting": the web's current write
  setting is the old one, and the probe recorded for it still matches, so it holds; (b) the judge's model is not the
  (old) writer's: holds; (c) the pass is unchanged: holds; (d) vision: holds. Result: **Premium keeps quoting** and
  starting payments while the worker writes with the judge's model. The finding is real.
- **Fixed C4** (this card's commit, C4 "The check" and case (a)). The restarted worker writes its run record with a new
  settings hash before it registers a job handler; the web compares its own hash with every live run's at the quote and
  the payment start: (o) fails, so Premium answers `settings-mismatch` and quotes nothing. When the web is given the same
  setting, (o) holds, the run's probe reports the judge's id for the write row (`identity-unknown` until it does), and
  (b) fails: `same-model`. Result: **closed** throughout; "No order is quoted or started in between" holds as written.
  The one residual window (an unclean worker stop, ≤ 2 minutes, an order marked by C3) is recorded in C4.

## Files to load

| Path | Why |
|---|---|
| `projects/ebook-generator/adr/0015-judge-different-model.md` | the defect, and the file to edit |
| `projects/ebook-generator/adr/0002-hosting-and-jobs.md` (§ the web and the worker, :32-38) | two processes, each reading its own settings |
| `projects/ebook-generator/adr/0004-text-ai.md` §Settings (:117) | settings read at each process's start-up |
| `projects/ebook-generator/adr/known-issues-adr.md` §ADR 0015 round 1 findings 6-7, round 2 findings 2-6 | what is recorded already |
| `projects/ebook-generator/specs/SPEC.md` C1 | the web on Vercel |
| `factory/agents/architect.md`, `factory/templates/adr.md` | role and template |
| `projects/ebook-generator/board/done/p4-adr-judge-different-model.md` §Review | the parent's round-2 verdict |

## Out of scope

- The parent card's other scope — it passed and is closed.
- Round-2 findings 2, 4 and 6 (known-issues-adr.md): the planner's. The spec edit of feature-04 AC16b, AC16c, AC28 is a
  separate follow-up. No code, no module-map edit.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-architecture.md`'s checklist (one kind: ADR card; module map n/a, no
      map edit) on 2026-12-31, 2 items fixed: an `UNVERIFIED` probe cost and run-liveness numbers had no Revisit
      trigger (added); the settings hash's schema mode had no source (ADR 0009 cited).

## Review

- Reviewer agent: `reviewer-architecture`, Opus 5.5 at `high`. Author: `architect`, Opus 5.5 at `high`.
- Round 1: pending — **not** a reviewer who graded either round of `p4-adr-judge-different-model`
- Round 2: pending — fresh

## Handoff log

- 2026-12-30 s-Prashants-MacBook-Pro-8ed7bbeb: created by split.sh from p4-adr-judge-different-model round 2 (depth 1).
- 2026-12-31 s-Prashants-MacBook-Pro-7bb55926: claimed.
- 2026-12-31 s-Prashants-MacBook-Pro-7bb55926: ADR 0015 C4 rewritten for two processes (run and probe records in the
  shared database, written by the worker; settings hash compared at the quote and payment start; `settings-mismatch`;
  probe retry with backoff and admin notice; no web probe; a state-location table for the class); alternatives (k), (l);
  E11 retries, E12; Consequences, Constraints, Revisit restated. 300 lines; `adr/INDEX.md` counts updated; findings 3
  and 5 marked folded in `known-issues-adr.md`. Sent to review.
- 2026-12-31 s-Prashants-MacBook-Pro-7bb55926: released to review/ (round 1), claimed as 's-Prashants-MacBook-Pro-7bb55926'. ADR 0015 C4 rewritten for web and worker: state in the shared database, settings-hash match, probe retry and admin notice; AC1-AC5 addressed; walks on the card
