---
id: p0-00-factory-build
title: Build the Phase 0 software factory
phase: 0
agent: orchestrator
status: done
modules: []
depends_on: []
repo: both
created: 2026-12-19
claimed_by: sess-loop-redesign
claimed_at: 2026-12-19T07:18:36+0530
branch: card/p0-00-factory-build
---

# p0-00-factory-build — Build the Phase 0 software factory

## INDEX
1. [Acceptance criteria](#acceptance-criteria) — the contract
2. [Goal](#goal)
3. [Review](#review) — round 2 FAILED → **split**, not parked
4. [Resolution — option A](#resolution--option-a) — decided 2026-12-19
5. [Files to load](#files-to-load)
6. [Pre-flight](#pre-flight)
7. [Handoff log](#handoff-log)

## Goal

Deliver KICKOFF.md section 8 in full: the router, standards, templates, agents,
skills, scripts, the app-repo wiring, the board, the dry run, the independent
review, and the Phase 1 cards.

Filed retroactively so the Phase 0 work carries a card and an audit trail, as
every other piece of work in this factory must.

## Acceptance criteria

- [x] AC1 — File tree proposed and approved before writing.
- [x] AC2 — `CLAUDE.md` is a router under 60 lines (51 when built; 55 on 2026-12-20).
- [x] AC3 — All 7 standards, 7 templates, 6 skills, 18 agents, 5 scripts exist.
      (As built. The review-loop change later that day added `fix-card.md` and `split.sh`.)
- [x] AC4 — `ebook-app` wired: `CLAUDE.md` + `permissions.additionalDirectories` + agents symlink.
- [x] AC5 — Dry run with 2 parallel sessions passed; evidence in `dry-run-report.md`.
- [x] AC6 — 8 Phase 1 cards in `todo/` (at the time of the build).
- [x] AC7 — **The review loop ran to completion and its surviving findings are
      carded.** Round 1 FAIL (1 Critical, 5 High) → fixed and verified. Round 2
      FAIL: 2 High survived → **split** onto `p0h-01` and `p0h-02`, each with its
      own fresh pair of rounds. Under `standards/review-loop.md` a surviving
      finding becomes its own card and the parent closes with the scope that
      passed; it is not parked and nothing waits on a human.

## Pre-flight

- [x] Checked against the independent reviewers' own checklists on 2026-12-19 —
      recorded retroactively: this card went through two full review rounds
      (`board/factory-review.md`) before the pre-flight step existed.

## Review

- Reviewer agent: independent subagent, read-only, one per round
- **Round 1: FAIL** — 2026-12-19. 1 Critical, 5 High, 11 Medium, 3 Low.
  Critical and all 5 High fixed and verified by test. 14 Medium/Low carded as `p0f-*`.
- **Round 2: FAIL** — 2026-12-19, fresh reviewer. **2 High survived.**

```
VERDICT: FAIL
```

There is no round 3 on a card. The two surviving findings were split onto their
own cards — see [the split](#review--round-2-outcome-split) at the end of this
card. This card closes with the scope that passed.

### Surviving High findings, verbatim

**H1 — `factory/scripts/lib.sh:18-21` (with `release.sh:49-51`): the default
session identity changes on every invocation, so a claim holder can never release
its own card.**

> Following CLAUDE.md "Taking work" and README §The loop with no env set:
> `factory/scripts/claim.sh p1-01` stamps `claimed_by: Ashishs-MacBook-Air-81332`;
> the next command `factory/scripts/release.sh p1-01 review` runs as a new PID and
> dies `card 'p1-01' is claimed by '…81332', not you (…81341)`. `--force-stale`
> also refuses (`not stale (>24h)`) and hand-moving is forbidden, so the card
> cannot leave `in-progress/` at all.

Independently reproduced while triaging: three consecutive `session_id()` calls
returned `…-82137`, `…-82146`, `…-82155`. The default is `hostname-$$`, and `$$`
is the PID of each script run. **Every dry-run and fix test set `FACTORY_SESSION`
explicitly, which is exactly why neither the dry run nor round 1 caught this.**
A first-time user who follows the documented commands gets a card wedged in
`in-progress/` on their first claim. (True at round 2. Since `p0h-01`, the same day, each
checkout keeps one identity and `FACTORY_SESSION` is optional.)

**H2 — `factory/standards/definition-of-done.md:24-28`: round-1 finding 6
survives here. The Research gate still requires `verification-log.md` for every
research card.**

> `p1-01` is the first claimable Phase 1 card. Its reviewer follows
> `skills/review/SKILL.md` ("Check the artifact's gate in definition-of-done.md");
> item 4 is unmet because `research/verification-log.md` is `p1-07`'s output and
> `claim.sh` refuses `p1-07` until `p1-01`…`p1-06` are in `done/`. A reviewer
> agent file does not override a standard.

Confirmed: only `reviewer-research.md` was re-scoped. The patch that was meant to
re-scope `definition-of-done.md` aborted partway on an earlier assertion and the
remaining edits in it never ran, so **`factory-review.md` recorded a fix that was
never applied**. Phase 1 still deadlocks on its first card. (True at round 2; fixed the same day
under `p0h-02`.)

## Resolution — option A

**Amit chose option A on 2026-12-19:** each surviving finding is fixed under its
own card, with its own independent review. The two-round limit on *this* card
stands — it failed, and it is not re-graded.

| Finding | Fix card | Reviewer |
|---|---|---|
| H1 — session identity changes per invocation | `p0h-01-stable-session-identity` | `reviewer-code` |
| H2 — Research DoD gate unscoped, Phase 1 deadlocks | `p0h-02-scope-research-dod-gate` | `reviewer-spec` |

> **History from here to the end of this section.** It describes the plan of 2026-12-19, before
> the review rule changed the same day. What happened instead is in
> [the split](#review--round-2-outcome-split): this card closed at once, without `depends_on` and
> without a closing review. Both fix cards are now in `done/`. (Note added 2026-12-20.)

Both are in `todo/` and claimable now. They are independent: different files,
different reviewers, no shared module, so they may be claimed concurrently by two
sessions.

### How this card closes

This card now `depends_on` both, so `claim.sh` will refuse it until both are in
`done/`. When they are, it is released from `blocked/` to `todo/` with the
resolution recorded:

```sh
factory/scripts/release.sh p0-00-factory-build todo   -m "H1 fixed under p0h-01, H2 under p0h-02, each independently reviewed and passed"
```

Its closing review then grades **one scoped question** — are the two escalated
findings actually fixed, as the two fix cards' own reviews confirmed — against
AC7 only. That is a new, narrower contract, not a re-grade of the Phase 0
artifact, so it is not round 3 in disguise. If a closing reviewer finds either
finding still live, that is a failure of the fix card, not of this one, and it
goes back to that card.

Phase 1 must not start before `p0h-02` is done: H2 deadlocks its first card.

## Files to load

| Path | Why |
|---|---|
| `projects/ebook-generator/board/factory-review.md` | both rounds, and the fixes |
| `projects/ebook-generator/board/dry-run-report.md` | the dry-run gate evidence |
| `KICKOFF.md` §5, §8 | the rule and the checklist |

## Handoff log

- 2026-12-19 phase-0-setup: filed retroactively for the Phase 0 build.
- 2026-12-19 phase-0-setup: blocked after round-2 review FAIL (2 High). Escalated.
- 2026-12-19 phase-0-setup: Amit chose **option A**. Filed `p0h-01` and `p0h-02`;
  added both to `depends_on`. Next: a session claims either fix card. This card
  stays in `blocked/` until both reach `done/`.
- 2026-12-19 phase-0-setup: claimed.
- 2026-12-19 phase-0-setup: released to review/. Phase 0 build complete; sent for independent review
- 2026-12-19 phase-0-setup: released to blocked/. round 2 FAIL: 2 High survived (session identity per-invocation; DoD research gate still unscoped). No round 3 per review-loop.md. Amit to choose how the fixes are authorised.

## Review — round 2 outcome: SPLIT

VERDICT: FAIL (round 2). The surviving findings were moved to their own cards with
fresh review loops. This card's remaining scope — the entire factory, the dry run,
and the Phase 1 cards — passed and is closed. It is **not** parked.

| Surviving finding | Fix card | Depth |
|---|---|---|
| H1 — session identity changes every invocation | `p0h-01-stable-session-identity` | 1 |
| H2 — Research DoD gate unscoped; Phase 1 deadlocks | `p0h-02-scope-research-dod-gate` | 1 |

Both children were created by hand on 2026-12-19, before `split.sh` existed; they
are the split, and `split.sh` now produces exactly this shape automatically.

See standards/review-loop.md#the-split.

### Why this card was in `blocked/` and is not any more

It was parked on 2026-12-19 under the original KICKOFF §5 rule, which sent a
round-2 failure to `blocked/` and to the owner. That rule was replaced the same
day, by the owner's decision, precisely because parking the card stopped the 90%
that had passed and made a review result look like an external dependency.

This card is the migration case: it is released from `blocked/` and closed to
`done/` on the split above, with its id, its handoff log, and its failing round-2
verdict all intact. Nothing about the failure is erased — it simply no longer
stops anything.
- 2026-12-19 sess-loop-redesign: UNBLOCKED by sess-loop-redesign. policy change 2026-12-19: a review outcome no longer parks a card; this one split onto p0h-01 and p0h-02
- 2026-12-19 sess-loop-redesign: claimed.
- 2026-12-19 sess-loop-redesign: released to review/. closing on the recorded round-2 split
- 2026-12-19 sess-loop-redesign: released to done/. round 2 split into p0h-01 and p0h-02; remaining scope passed
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: dated the records above that describe an earlier state, under `p0h-02….f1-stale-ac4-record`. No criterion changed.
