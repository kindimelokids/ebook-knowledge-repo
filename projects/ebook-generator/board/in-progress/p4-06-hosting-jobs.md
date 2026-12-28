---
id: p4-06-hosting-jobs
title: "ADR: where the app runs and how long jobs (writing, images, rendering) run"
phase: 4
agent: architect
reviewer: reviewer-architecture
status: in-progress
modules: [projects/ebook-generator/adr/0002-hosting-and-jobs.md]
depends_on: []
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-f266b915
claimed_at: 2026-12-29T00:03:24+0530
branch: 
created: 2026-12-23
---

# p4-06-hosting-jobs — ADR: where the app runs and how long jobs (writing, images, rendering) run

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

R1 and R2. A book takes minutes to write and render; serverless functions have time and memory limits. This decides the hosting, the job runner and where rendering runs, from `p4-07`'s measurements.

## Acceptance criteria

- [ ] AC1 — One implementable decision: hosting for the web app, the background job runner, and the render service, with the measured limits from `p4-07` it rests on.
- [ ] AC2 — Rejected alternatives with reasons and triggers; costs at 100 and 1,000 books a month, measured or UNVERIFIED with Revisit-when.
- [ ] AC3 — The core-first slice runs on it end to end (the path traced through it).
- [ ] AC4 — The runner gives `messaging.signin` its own capacity, so a sign-in retry never waits behind `messaging.send`, and retries within the code's life (10 minutes) or link's (1 hour), deleting the entry when sent or expired (ADR 0008 Decision 4; p4-18…m1 review finding 2).
- [ ] AC5 — From module-map rule 9 (`p4-01-module-map.m4-gathered` round-1 finding 5): the chosen job runner gives an enqueue inside a `db.tx` that takes effect only if it commits (or an outbox in the same tx), at most one entry per key ever, and a payload deletable while its key is kept; `billing.mandates` and the other queues in module-map.md's `jobs` row are named. Load architecture/module-map.md (rule 9, the jobs row).
- [ ] AC6 — From `p4-01-module-map.m6-gathered` round-1 finding 5: the chosen runner (or a sweep beside it) restarts a `closure.steps` step that is backing off under an already-used key within 10 minutes of the store answering again, as account-deletion.md §Accepted limitations requires; if it cannot, the map's bound is revised on the next p4-01 card.
- [ ] AC7 — From `p4-01-module-map.m7-gathered` round-1 finding 1: the runner retries a `billing.mandates` entry for at least 14 days, and never abandons an entry or deletes its payload without first running the queue's own last step (billing writes cancel-unconfirmed and alerts the owner); if the chosen runner cannot, the map's bound is revised on the next p4-01 card.
- [ ] AC8 — From `p4-01-module-map.m7-gathered` round-1 finding 2: the runner's queue entries live in the same Postgres as messaging_queued and are backed up and restored with it; if the chosen runner keeps them elsewhere, the map's restore of queued messages is redesigned on the next p4-01 card.
- [ ] AC9 — From `risk-001-provider-refund-outside-tx` round-1 finding 1: an enqueue on `billing.refunds` inside a `db.tx` takes effect only if that tx commits; each enqueue carries its own job key (the refund's provider key plus its trigger: `:decided`, `:cap:<capture event id>`, `:day:<date>`, `:sweep:<10-minute slot>`), so the capture nudge, the daily retry and the 10-minute sweep are never dropped as a duplicate key; the runner may end an entry after its own retry limit, because the `billing_refunds` row stays `owed` and the sweep re-enqueues it, and the scheduler runs billing's 10-minute sweep and daily retry; if the chosen runner cannot, the refund design in architecture/provider-calls.md is revised on the next p4-01 card.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/architect.md` | role |
| `factory/standards/definition-of-done.md` | §the four Architecture gates |
| `factory/agents/reviewer-architecture.md` | the checklist this card is graded against |
| `projects/ebook-generator/board/HANDOFF.md` | §Decisions made since KICKOFF: individual seller, core first, current usage limit |
| `projects/ebook-generator/research/INDEX.md` | which claims may be cited, KICKOFF §9 risks, the open questions this card settles |
| `projects/ebook-generator/research/pdf-rendering.md` | R1, R2 claims |

## Out of scope

- The renderer choice itself, beyond what `p4-04` measured.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-architecture.md`'s checklist on <date>, <n> items fixed.

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-architecture`
- Round 1: pending
- Round 2: pending (only after a round-1 FAIL; a fresh reviewer)

## Handoff log

- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: filed by the Phase 4 plan (`board/HANDOFF.md` §Next action), started beside the Phase 3 gate by the owner's speed-up decision of 2026-12-23.
- 2026-12-28 s-Prashants-MacBook-Pro-312bee73: owner decision "local first, outside services later" (HANDOFF §Decisions). Decide the local setup now (job runner and rendering on this Mac); hosting is recorded as deferred, to be decided when `p4-07` runs.
- 2026-12-29 s-Prashants-MacBook-Pro-312bee73: removed the deferred `p4-07`/`p4-09` from `depends_on`, per the owner's 2026-12-28 decision that the gate passes with them deferred (HANDOFF §Decisions); the deferred card is recorded as an open input, not a prerequisite.
- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: claimed.
