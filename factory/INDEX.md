# factory/ — INDEX

> Product-agnostic machinery. Nothing in here may mention ebooks.
> Anything product-specific belongs in `projects/<project>/`.

| # | Directory | Read it when | Entry point |
|---|---|---|---|
| 1 | [standards/](standards/INDEX.md) | Always — these are the rules | `standards/INDEX.md` |
| 2 | [agents/](agents/) | You are about to act as a role | `agents/<role>.md` |
| 3 | [scripts/](scripts/) | Claiming, releasing, worktrees, cleanup | `scripts/claim.sh` |
| 4 | [templates/](templates/INDEX.md) | You are creating an artifact | `templates/INDEX.md` |
| 5 | [skills/](skills/) | You need the method, not just the rule | `skills/<name>/SKILL.md` |

## Agents, by tier

| Tier | Agents |
|---|---|
| strong (`opus`) | orchestrator, research-verifier, spec-writer, architect, planner, reviewer-{research,spec,design,architecture,plan,code} |
| mid (`sonnet`) | researcher, ui-designer, test-writer, implementer, e2e-tester |
| cheap (`haiku`) | monitor, janitor |

Exact model ids are confirmed at the Phase 4 gate (KICKOFF.md §4). Reviewers are
read-only by construction: no `Write` or `Edit` in their tool lists. `reviewer-code`,
`reviewer-plan`, `reviewer-design` and `reviewer-architecture` have `Bash` for
running tests and inspecting output, and each is told under its own `Never` heading not to
write, install or commit anything with it in either repo.

## Skills

| Skill | Use for |
|---|---|
| [research-with-verification](skills/research-with-verification/SKILL.md) | Phase 1 research + the independent verification pass |
| [spec-interview](skills/spec-interview/SKILL.md) | Phase 2 specs; AskUserQuestion only, no guesses |
| [write-adr](skills/write-adr/SKILL.md) | Any decision that is expensive to reverse |
| [plan-feature](skills/plan-feature/SKILL.md) | Phase 5 planning; one feature per session |
| [review](skills/review/SKILL.md) | Every review round |
| [cleanup](skills/cleanup/SKILL.md) | End of every card, and the weekly sweep |

## Scripts

| Script | Does |
|---|---|
| `scripts/lib.sh` | shared helpers; sourced, never run |
| `scripts/claim.sh` | `todo/` → `in-progress/`, stamped, committed, pushed; exit codes in `standards/claim-protocol.md#exit-codes` |
| `scripts/release.sh` | moves a claimed card between columns (`done/` only from `review/`, with a recorded `VERDICT: PASS`, split, or accepted limitation); counts review rounds and refuses a third |
| `scripts/split.sh` | a Critical/High survived round 2: make one fix card per finding, record it on the parent, print what to do before closing it; `--accept` at the depth limit. **Review failure never parks a card.** |
| `scripts/worktree.sh` | create / remove / list worktrees in the **app** repo |
| `scripts/cleanup.sh` | reports residue; `--apply` performs the safe removals only |
| `scripts/tests/board-scripts.sh` | regression tests for claim, release, split, worktree, cleanup and `gate-records.sh`; run after changing any script |
| `scripts/tests/session-identity.sh` | regression tests for who holds a claim; run after changing any script |
| `scripts/tests/dry-run.sh` | two sessions, one board, start to finish, printing what each step says |
| `scripts/tests/gate-records.sh` | finds a card that counts two or more kinds of gate in one paragraph ("Research ×3, Design ×1") and has a number wrong, or that calls a since-split gate "clean"; run after adding, splitting or removing a gate. It cannot see a count that stands alone, a renamed gate or a missing one |
| `scripts/tests/sandbox.sh` | what the tests share; sourced, never run |

Environment overrides (all optional): `FACTORY_SESSION`, `FACTORY_PROJECT`, `FACTORY_APP_ROOT`,
`FACTORY_WT_ROOT`, `FACTORY_APP_NAME`, `FACTORY_STALE_HOURS`,
`FACTORY_CLAIM_ATTEMPTS`, `FACTORY_MAX_SPLIT_DEPTH`.

## Reusing this factory for another product

1. Copy `factory/` into the new knowledge repo, unchanged.
2. Create `projects/<new-project>/` with the same subdirectories.
3. Set `FACTORY_PROJECT=<new-project>` (and `FACTORY_APP_NAME` if the code repo
   is named differently).
4. Write that project's `board/HANDOFF.md` and its Phase 1 cards. Nothing in
   `factory/` needs editing.
