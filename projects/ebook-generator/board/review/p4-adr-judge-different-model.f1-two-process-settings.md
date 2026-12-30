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
review_round: 2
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
- **Fixed C4** (round 2 text, C4 "The check" and case (a)). The restarted worker (an H2 process, or the next H3 drain)
  beats under a new settings hash before it takes a job; the web compares its own hash with every live key's at the
  quote and the payment start: (o) fails, so Premium answers `settings-mismatch` and quotes nothing. When the web is
  given the same setting, (o) holds, the new hash's probe reports the judge's id for the write row (`identity-unknown`
  until it does), and (b) fails: `same-model`. Result: **closed** throughout, except the stop-to-start window (≤ two
  beat periods, the order marked by C3), to which case (a) now points.
- **H3 walk** (round 1 High 1). One drain a minute, `JOBS_BEAT_SECONDS` 60: each drain beats, so a key is always live
  (120 s window); probes are keyed by (hash, row) with a 24 h TTL, so 1 of 1,440 drains a day probes (≤ ₹0.015 a day,
  not ≈ ₹21) and the tier is not `identity-unknown` between drains. A worker-run-keyed probe (round 1 text) gave
  closed-most-of-the-time; now rejected alternative (m).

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

- [x] Round 2 (2026-12-31): re-checked the same list; "no accepted ADR silently contradicted" now walks ADR 0002 H2 and
      H3 (choice 3) explicitly, Revisit names `p4-07`.
- [x] Checked against `factory/agents/reviewer-architecture.md`'s checklist (one kind: ADR card; module map n/a, no
      map edit) on 2026-12-31, 2 items fixed: an `UNVERIFIED` probe cost and run-liveness numbers had no Revisit
      trigger (added); the settings hash's schema mode had no source (ADR 0009 cited).

## Review

- Reviewer agent: `reviewer-architecture`, Opus 5.5 at `high`. Author: `architect`, Opus 5.5 at `high`.
- Round 1: FAIL, 2026-12-31

````
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | projects/ebook-generator/adr/0015-judge-different-model.md:65-66, :72-74, :83-84, :224-225, :285 (E12); with adr/0002-hosting-and-jobs.md:168-170, :174-177 | The new C4 assumes the worker is one long-lived process: it writes a run record at start-up, refreshes it every 30 s, deletes it on a clean stop, and a paying tier takes orders "only while a run is live". The ADR names only H2 ("off Vercel under ADR 0002's H2"). But hosting is still deferred to `p4-07`. Accepted ADR 0002 lists H3 ("no long-lived worker: functions fed by a schedule drain pg-boss") as a candidate, and its binding choice 3 keeps H3 open ("so H3 stays open"). ADR 0015 does not say it rules out H3 or that it fails under H3, and its Revisit list has no hosting trigger. The checklist item "No accepted ADR is silently contradicted" therefore fails. | `p4-07` picks H3, which ADR 0002 allows. That card loads ADR 0002, and ADR 0015's INDEX row does not mention hosting. Each scheduled drain then becomes a new "run": it writes a record, probes nine rows, and deletes the record when the function ends. While its probes are still running, (a) fails for that run, so the tier answers `identity-unknown`. Between drains there is no live run, so it also answers `identity-unknown`. Premium is closed most of the time in production. Probe cost then scales with drains, not with worker starts: at one drain a minute, about 1,440 rounds a day, about ₹21 a day. That is outside E11's "each worker start" bound. Finding 5 of round 2 (a per-instance probe at each cold start) comes back on the worker side. |
| 2 | Low | adr/0015-judge-different-model.md:73-74, :83-84 | Liveness compares `seen at`, which the worker writes on its host, with "now" on the web, which runs on Vercel. The ADR does not say whose clock is used (for example, the database's `now()` for both). | If the web's clock runs ahead of the worker's by about 1.5 minutes or more, a healthy run looks dead and Premium closes; it fails closed. If it runs behind, the unclean-stop window at :121-122 grows past 2 minutes. |
| 3 | Low | adr/0015-judge-different-model.md:98-103 vs :121-122 | Case (a) says "No order is quoted or started in between" without qualification. That is true for a clean restart. After an unclean stop (kill, OOM, host swap), the old run's record stays live and matches the web until the new run writes its own, so the restart gap is open. The limit is recorded at :121-122, but case (a) does not point to it. | A planner who reads only case (a) writes a test that expects no quote during an unclean restart. The design does not guarantee that. |
| 4 | Low | adr/0015-judge-different-model.md:72-82, :118 | Job handlers are registered before the probes finish (:72-75). The fingerprint is written only "when every row has reported" (:81-82). A job from an order already in flight can therefore make its judge call before its run has a fingerprint, and C3's `judgeTested` "from its run's records" (:118) has nothing to read. The likely answer is `untested judge`, which is fail-safe, but the ADR does not say so. | Two code cards read the gap differently: one marks the part `tested` from the previous run's pass, the other marks it `untested judge`. The admin's list of untested books then differs between them. |

Notes:
- ADR card graded against AC1-AC5; new numbers tagged `UNVERIFIED` with a Revisit trigger. E11 recomputed and correct. ADR 300 lines; INDEX counts match.
- Two-process walk: old C4 at 4bef5545 keeps Premium quoting (finding real); new C4 gives `settings-mismatch`, then `identity-unknown`, then `same-model` (closed throughout). Rolling deploys stay closed. Case (b) order settles round-2 Low 6. AC1, AC2, AC3, AC5 met; AC4's state table complete.
- Settings hash holds no key; cold web instances never probe; retries and admin notice fold finding 3; deploy rule agrees with ADR 0002. The 2-minute unclean-stop window is acceptable given C3.
- Finding 1 does not reopen the delegated direction; it asks to reconcile the long-lived-worker assumption with ADR 0002's open H3.
````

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
- 2026-12-31 s-Prashants-MacBook-Pro-7bb55926: released to in-progress/, claimed as 's-Prashants-MacBook-Pro-7bb55926'. round 1 FAIL: High 1 (H3 hosting); Lows 2-4 folded by coordinator exception
- 2026-12-31 s-Prashants-MacBook-Pro-7bb55926: round 1 fix. High 1: C4 decoupled from process lifetime for ADR 0002's
  H2 and H3 (beats keyed by settings hash and build id, live within two `JOBS_BEAT_SECONDS`; probes keyed by hash and
  row, fresh for `AI_PROBE_TTL_HOURS` 24; cost per hash change and per TTL; H3 walked at one drain a minute); rejected
  (m); E11, E12; Revisit names `p4-07`; INDEX row names hosting. Lows 2-4 folded (coordinator exception to rule 6):
  database `now()`, case (a) points to the stop-to-start window, a judge call before its fingerprint is `untested
  judge`. ADR at 300 lines. Sent to review round 2.
- 2026-12-31 s-Prashants-MacBook-Pro-7bb55926: released to review/ (round 2), claimed as 's-Prashants-MacBook-Pro-7bb55926'. round 1 fix: C4 works under H2 and H3 (hash-keyed probes with TTL, beats by DB now()); Lows 2-4 folded
