---
id: p0h-02-scope-research-dod-gate
title: Scope the Research definition-of-done gate so Phase 1 cannot deadlock
phase: 0
agent: spec-writer
status: in-progress
modules: []
depends_on: []
repo: knowledge-repo
severity: High
source: factory review rounds 1 and 2, 2026-12-19 (round 1 finding 6, round 2 High finding 2)
unblocks: p0-00-factory-build
created: 2026-12-19
claimed_by: sess-p0h02
claimed_at: 2026-12-19T07:00:16+0530
branch: card/p0h-02-scope-research-dod-gate
---

# p0h-02 — Scope the Research definition-of-done gate so Phase 1 cannot deadlock

## INDEX
1. [Goal](#goal) — the circular dependency
2. [The finding, verbatim](#the-finding-verbatim)
3. [Reproduction](#reproduction)
4. [Acceptance criteria](#acceptance-criteria) — the contract
5. [Why this survived once already](#why-this-survived-once-already)
6. [Files to load](#files-to-load)
7. [Out of scope](#out-of-scope)
8. [Review](#review)
9. [Handoff log](#handoff-log)

## Goal

`definition-of-done.md`'s Research gate requires, for **every** research card,
that "an independent verification pass has run and its result is in
`verification-log.md`". That log is produced by `p1-07-verification-pass`, which
`depends_on` all six domain cards being in `done/` — and reaching `done/`
requires this gate to be met. Phase 1 therefore cannot complete its first card.

The gate must distinguish a **domain research card** (one sourced, clustered
domain file) from the **verification card** (the independent second pass), so
each is gated on what it actually produces.

## The finding, verbatim

> **High — `factory/standards/definition-of-done.md:28`: Round-1 finding 6
> survives here. The Research artifact gate still requires `verification-log.md`
> for *every* research card, unscoped — only `reviewer-research.md` was scoped.
> `factory-review.md` claims this file was fixed.**
>
> `p1-01` (`depends_on: []`) is the first claimable Phase 1 card. Its reviewer
> follows `skills/review/SKILL.md` ("Check the artifact's gate in
> definition-of-done.md"); item 4 is unmet because `research/verification-log.md`
> is `p1-07`'s output and `claim.sh` refuses `p1-07` until `p1-01`…`p1-06` are in
> `done/`. The author reading the DoD at the `done` gate sees only the unscoped
> item, so either the card cannot reach `done/` or the gate is knowingly
> violated. **A reviewer agent file does not override a standard.**

## Reproduction

```sh
cd ~/projects/ebook/knowledge-repo
sed -n '/^\*\*Research\*\*/,/^$/p' factory/standards/definition-of-done.md
grep -n 'depends_on' projects/ebook-generator/board/todo/p1-07-verification-pass.md
```

The gate's item 4 names an artifact that `p1-07` produces; `p1-07` depends on the
six cards that the gate blocks.

## Acceptance criteria

- [ ] **AC1** — Given `p1-01` is complete to its own card's criteria, when a
      reviewer checks it against `definition-of-done.md`, then every item in the
      applicable gate is satisfiable without `verification-log.md` existing.
- [ ] **AC2** — Given `p1-07` is complete, when a reviewer checks it against
      `definition-of-done.md`, then the gate does require the log, one row per
      claim id, cluster isolation, and that no claim was self-verified.
- [ ] **AC3** — `definition-of-done.md` and `reviewer-research.md` state the same
      thing about when the log is required. Neither relies on the other to be
      correct.
- [ ] **AC4** — **Every other per-artifact gate in `definition-of-done.md` is
      checked for the same class of defect**: no gate may require an artifact
      that is produced by a card depending on the gated card. Record the check
      and its result in the handoff log, gate by gate.
- [ ] **AC5** — Phase 1's dependency chain is walked end to end on paper —
      `p1-01`…`p1-06` → `p1-07` → `p1-08` — and each step is shown to be
      claimable and completable in order.
- [ ] **AC6** — `factory-review.md`'s record stays accurate: its correction note
      about this finding is updated to say the fix has now landed, under this card.

## Why this survived once already

Round 1 raised this finding and it was marked fixed. Only `reviewer-research.md`
was actually changed: the patch meant to re-scope `definition-of-done.md` aborted
partway on an unrelated assertion, and its remaining edits never ran. The review
record then asserted a fix that did not exist.

So AC3 matters more than it looks: the two files must not be in a relationship
where one being right lets the other stay wrong. And **verify by reading the
file, not by trusting a record of the change.**

## Files to load

| Path | Why |
|---|---|
| `factory/standards/definition-of-done.md` | the unscoped gate, §Per-artifact gates |
| `factory/agents/reviewer-research.md` | the already-scoped half |
| `factory/skills/research-with-verification/SKILL.md` | what each pass actually produces |
| `projects/ebook-generator/board/todo/p1-07-verification-pass.md` | the dependency chain |
| `projects/ebook-generator/board/factory-review.md` | the record to keep accurate |

## Out of scope

- Changing Phase 1's card set or the verification method itself.
- The `Files to load` smells in `p1-07`/`p1-08` → `p0f-10`.
- Anything in `p0f-01`…`p0f-17`.

## Review

- Reviewer agent: `reviewer-spec`
- Round 1: pending
- Round 2: pending (must be a **fresh** reviewer)

## Handoff log

- 2026-12-19 phase-0-setup: filed under option A, after round 2 of the factory
  review found this round-1 finding still live. Fixed and reviewed as its own
  card so the two-round limit stays intact.
- 2026-12-19 sess-p0h02: claimed.
