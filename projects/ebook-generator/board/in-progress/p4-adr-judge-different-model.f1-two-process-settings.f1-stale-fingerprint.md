---
id: p4-adr-judge-different-model.f1-two-process-settings.f1-stale-fingerprint
title: "Recompute ADR 0015's judge fingerprint whenever any of its inputs changes, a probe or live-call id included, so a re-pointed alias never keeps the old pass"
phase: 4
agent: architect
status: in-progress
modules: [projects/ebook-generator/adr/0015-judge-different-model.md, projects/ebook-generator/adr/known-issues-adr-part2.md, projects/ebook-generator/adr/INDEX.md]
depends_on: []
repo: knowledge-repo
severity: High
parent: p4-adr-judge-different-model.f1-two-process-settings
depth: 2
source: review of p4-adr-judge-different-model.f1-two-process-settings round 2, 2026-12-31
created: 2026-12-31
claimed_by: s-Prashants-MacBook-Pro-7bb55926
claimed_at: 2026-12-31T00:22:44+0530
branch: 
---

# p4-adr-judge-different-model.f1-two-process-settings.f1-stale-fingerprint — fix surviving finding: stale-fingerprint

## INDEX
1. [The finding, verbatim](#the-finding-verbatim) — the contract
2. [Goal and direction](#goal-and-direction)
3. [Reproduction](#reproduction)
4. [Acceptance criteria](#acceptance-criteria)
5. [Files to load](#files-to-load)
6. [Out of scope](#out-of-scope)
7. [Pre-flight](#pre-flight)
8. [Review](#review)
9. [Handoff log](#handoff-log)

## The finding, verbatim

From `p4-adr-judge-different-model.f1-two-process-settings`'s round-2 verdict (a fresh `reviewer-architecture`,
2026-12-31, on ADR 0015 at commit `fc9feef9`), unedited:

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | projects/ebook-generator/adr/0015-judge-different-model.md:80-82, :110, :117, :119; against :57-59 (C3), :124-125 and :133-135 (C5), :220-221 | This defect is new in the fix. Probe ids are now keyed by (hash, row), refreshed every 24 h, and replaced by a live call's id (:80-81). The fingerprint, which includes "the id reported" (C5 i), is computed only when "a worker whose key lacks a fingerprint" (:81-82). That happens "once per beat key" (:117), and a beat key lasts the whole deploy. So when the judge row's recorded id changes, the key's fingerprint keeps the old id. Check (c) and C3's `judgeTested` both read that stale value (:88, :119). This contradicts C5's "Any change is a new fingerprint with no pass, so the tier closes" and the Consequences' claim that an alias change is "seen ... (≤ 24 h)". In round 1's text, H3 recomputed the fingerprint on every drain. The new keying removed that. | DeepSeek re-points the judge's alias to new weights, which report a new id (ADR 0004 E8 shows it does re-point). The next 24 h probe, or the next live judge call, writes the new id. Check (b) still holds. The beat key's fingerprint still hashes the old id, so (c) finds the old pass. Premium keeps selling with a judge that never ran the sample, for up to 89 days, until the 90-day age expires or the next deploy. Every part it judges is marked `judgeTested = tested`, which breaks C3's promise that such books are "always findable". |

## Goal and direction

ADR 0015 is `proposed`, so this card edits it in place. Direction (owner-delegated 2026-12-31: recommended option):

- The judge's fingerprint is **recomputed whenever any of its inputs (C5 i-v) changes**, a probe's or a live call's
  reported id included. It is keyed by **(settings hash, build id, a hash of the rows' reported ids)**, so it is never
  stale: check (c) and C3's `judgeTested` always read a fingerprint that matches the current ids.
- Fold `known-issues-adr-part2.md` Mediums 2 and 3 if they fit, else give each a one-line reason: (2) the probe's lock
  is an **advisory session lock taken outside any `db.tx`** (module-map rule 9), and a second drain that finds it held
  **skips** rather than waits; (3) probe staleness and a due retry are **checked on every beat**, so a long-running H2
  worker re-probes without a restart.
- Lows 4-6 stay in `known-issues-adr-part2.md` for the planner. This is a depth-2 card: a High surviving its round 2 is
  accepted and recorded (`review-loop.md` §Depth guard), never split again.

## Reproduction

Walk ADR 0015 at `fc9feef9`, C4 (:74-82, :88, :117-119) and C5 (i), with: Premium open on a passed fingerprint F(X)
for judge id X; DeepSeek re-points the judge's alias, and the next 24 h probe (or a live judge call) writes id Y to the
judge row's probe record; settings and build unchanged.

Observed 2026-12-31: the beat key already has a fingerprint, so none is recomputed ("a worker whose key lacks a
fingerprint", "once per beat key"); (b) holds, (c) finds F(X)'s pass, and Premium keeps selling with a judge that never
ran the sample, every part marked `judgeTested = tested`, until the 90-day age or the next deploy. **Fails open.**

## Acceptance criteria

- [ ] AC1 — Given the reproduction, when C4 and C5 are walked, then a change of the judge row's reported id (by probe
      or live call) yields a new fingerprint F(Y) with no pass: Premium answers `no-pass` from the next quote, and a
      judge call made under Y is marked `untested judge`. C5's "Any change is a new fingerprint" and the
      Consequences' alias line (≤ 24 h) hold as written.
- [ ] AC2 — The fingerprint's key and trigger are stated: keyed by (settings hash, build id, ids' hash); recomputed by
      the first worker whose current inputs have no fingerprint; check (c) and `judgeTested` read the one matching the
      current ids, and none matching means `identity-unknown` (no pass is borrowed from an older one).
- [ ] AC3 — The **class** is addressed: every value C4 or C5 derives from another record (the fingerprint, the
      settings hash in a beat key, the probe's freshness, the live-call id replacing a probe's) is listed with what
      makes it stale and what recomputes it; any derived once and never refreshed is fixed or its limit recorded.
- [ ] AC4 — Mediums 2 and 3 of `known-issues-adr-part2.md` are folded or each given a one-line reason it does not
      fit; folded ones are marked so in that list.
- [ ] AC5 — A regression check: the card records the reproduction walked on `fc9feef9` (open, the old pass) and on
      the fixed text (closed, `no-pass`). The ADR stays ≤ 300 lines with its INDEX; `adr/INDEX.md`'s line counts
      are updated; Alternatives rejected gains "a fingerprint per beat key, computed once" with its change-our-mind
      trigger.

If the finding is disputed, AC1 becomes "determine whether the finding is real,
with evidence"; closing with "it was not, and here is why" is a valid outcome.

## Files to load

| Path | Why |
|---|---|
| `projects/ebook-generator/adr/0015-judge-different-model.md` (C3, C4, C5, Consequences) | the defect, and the file to edit |
| `projects/ebook-generator/adr/known-issues-adr-part2.md` | Mediums 2-3 to fold; Lows 4-6 recorded |
| `projects/ebook-generator/adr/0002-hosting-and-jobs.md` §Hosting (H2, H3, choices 1-8) | the two worker shapes |
| `projects/ebook-generator/architecture/module-map.md` rule 9 | no provider call inside a `db.tx` (Medium 2) |
| `factory/agents/architect.md`, `factory/templates/adr.md` | role and template |
| `projects/ebook-generator/board/done/p4-adr-judge-different-model.f1-two-process-settings.md` §Review | the parent's two verdicts |

## Out of scope

- The parent card's other scope — it passed and is closed.
- Lows 4-6 of `known-issues-adr-part2.md` (the planner's); feature-04's spec edit; no code, no module-map edit.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-architecture.md`'s checklist (two kinds: name both) on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-architecture`, Opus 5.5 at `high`. Author: `architect`, Opus 5.5 at `high`.
- Round 1: pending — **not** a reviewer who graded either round of `p4-adr-judge-different-model.f1-two-process-settings`
- Round 2: pending — fresh

## Handoff log

- 2026-12-31 s-Prashants-MacBook-Pro-7bb55926: created by split.sh from p4-adr-judge-different-model.f1-two-process-settings round 2 (depth 2).
- 2026-12-31 s-Prashants-MacBook-Pro-7bb55926: claimed.
