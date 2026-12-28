---
id: p0f-56-fold-release
title: A scripted way to fold a todo card into a known-issues list (release.sh refuses todo/ cards)
phase: 0
agent: implementer
reviewer: reviewer-code
status: review
modules: [factory/scripts/release.sh, factory/scripts/tests/board-scripts.sh, factory/standards/claim-protocol.md]
depends_on: []
repo: knowledge-repo
severity: Medium
source: p0f-55-lean-review AC4, 2026-12-28 (the fold the card asks for has no script path)
created: 2026-12-28
claimed_by: s-Prashants-MacBook-Pro-f577650c
claimed_at: 2026-12-29T00:07:06+0530
branch: 
review_round: 1
review_lines: 1
---

# p0f-56-fold-release — A scripted way to fold a todo card into a known-issues list

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

`p0f-55-lean-review` AC4 folds the 155 open `p2-…` follow-up cards into `specs/features/known-issues-fNN.md` and
`specs/known-issues-spec.md`, and asks that each card leave `todo/` by
`release.sh <id> done --ungraded -m "folded into known-issues (p0f-55)"` "or the protocol's equivalent". Neither exists:
`release.sh` releases only cards in `in-progress/`, `review/` or `blocked/` (`release.sh:49-52`), and `--ungraded` is
only for a card leaving `review/` (`release.sh:53-57`). The protocol's only way from `todo/` to `done/` is claim,
review and a PASS, which a folded card never gets. Until this card is done the 155 cards stay in `todo/`, beside the
lists that now hold their content. Hand-moving them is forbidden (AGENTS.md rule 2).

## Acceptance criteria

- [ ] AC1 — One scripted, committed and pushed move takes an unclaimed `todo/` card to `done/` as folded, only with a
  note naming the list it went into, and writes a closure marker the done gate and `definition-of-done.md`
  §The three closures accept (a fourth closure, stated there and in `claim-protocol.md` §Releasing a card).
- [ ] AC2 — It refuses a claimed card, a card outside `todo/`, a code card (`is_code_card`), and a note that names no
  existing `known-issues-*.md` that holds the card's id.
- [ ] AC3 — Many ids in one call make one commit and one push (155 cards are waiting), or the card says why not.
- [ ] AC4 — `factory/scripts/tests/board-scripts.sh` covers each refusal and the happy path; it and `any-tool.sh` pass.
- [ ] AC5 — Run it on the 155 cards `p0f-55` folded; `board/todo/` then holds no `p2-…` follow-up card.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `factory/scripts/release.sh` | lines 40-60, the source checks |
| `factory/standards/claim-protocol.md` | §Releasing a card |
| `factory/standards/definition-of-done.md` | §The three closures |
| `factory/standards/review-loop.md` | §Follow-up cards (the rule that makes folding normal) |

## Out of scope

- Folding any card other than a document card's Medium/Low follow-up.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist (Factory script card) on 2026-12-29, 2 items fixed (the test fixture's list sat where `cleanup.sh` demands an INDEX, moved to `kitest/`; `README.md` and `factory/INDEX.md` described `release.sh` without the new form, now updated).

| AC | Evidence (file:line or command) | Met? |
|---|---|---|
| AC1 | `release.sh --folded <list> -m 'folded into <list-name>' <id>...`; marker `## Review — outcome: FOLDED into <list>` + handoff line; `claim-protocol.md` §Releasing a card (todo -> done row), `definition-of-done.md` §The three closures (fourth closure); tests "56 AC1 ..." | Met |
| AC2 | refuses claimed, review/, code card, unknown id, list not `known-issues-*.md`, missing list, id absent (also `x1` vs `x10`), note not naming the list; tests "56 AC2 ...", one bad id moves none | Met |
| AC3 | one `kr_commit_paths` + one `kr_publish` for all ids; tests "56 AC3 three cards fold in one call / one commit / pushed" | Met |
| AC4 | `factory/scripts/tests/board-scripts.sh` 553 ok, 0 failures; `any-tool.sh` 13 ok; all five scripts exit 0 | Met |
| AC5 | Not run by this card's session: the coordinator runs it on the 155 `p2-` cards after review (instruction of 2026-12-29) | Pending, by design |

Re-run numbers: board-scripts 553 ok / 0 failures, any-tool 13, session-identity 67, gate-records 1, dry-run 0 unexpected. Without the `release.sh` change the same tests give 11 failures (10 of them "56 ..."): failing-first shown on a scratch copy with `release.sh` at HEAD.

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-code`
- Round 1: pending

## Handoff log

- 2026-12-28 s-Prashants-MacBook-Pro-312bee73: filed from `p0f-55-lean-review` AC4. Run it before Phase 5 planning, so
  the planners see the known-issues lists and not 155 cards.
- 2026-12-29 s-Prashants-MacBook-Pro-312bee73: `depends_on` on `p0f-55` removed: `p0f-55` round 1 High 2 needs this card's move to tick its AC4, so this runs first (no circular wait). It touches only `release.sh`, its tests and claim-protocol.md, none of which `p0f-55`'s fix edits.
- 2026-12-29 s-Prashants-MacBook-Pro-f577650c: claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-69ed8f37: `release.sh --folded <list> -m 'folded into <list-name>' <id>...` built test-first; also touched `README.md`, `factory/INDEX.md` and `definition-of-done.md` (they describe the script / the closures; not in `modules`). AC5 (the 155-card run) left to the coordinator, to run after review.
- 2026-12-29 s-Prashants-MacBook-Pro-f577650c: released to review/ (round 1). fold move built test-first; AC5 (the 155-card run) is the coordinator after review
