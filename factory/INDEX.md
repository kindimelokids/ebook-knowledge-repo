# factory/ — INDEX

> Product-agnostic machinery. Nothing in here may mention ebooks.
> Anything product-specific belongs in `projects/<project>/`.

| # | Directory | Read it when | Entry point |
|---|---|---|---|
| 1 | [standards/](standards/INDEX.md) | Always — these are the rules | `standards/INDEX.md` |
| 2 | [agents/](agents/) | You are about to act as a role | `agents/<role>.md` |
| 3 | [scripts/](scripts/) | Claiming, releasing, worktrees, merging, cleanup | `scripts/claim.sh` |
| 4 | [templates/](templates/INDEX.md) | You are creating an artifact | `templates/INDEX.md` |
| 5 | [skills/](skills/) | You need the method, not just the rule | `skills/<name>/SKILL.md`, read as instructions in any tool |

## Working in any tool

The board, cards, standards and scripts need only a shell, git and file access. Five things
are named after Claude Code's features; here is what each needs, in any tool.

| The factory says | What it needs | One way to do it |
|---|---|---|
| act as `factory/agents/<role>.md` | Read the file and follow its body. Its front matter is Claude Code's: take the role's tier and default effort from [§Agents, by tier](#agents-by-tier), and treat a role with no `Write` or `Edit` in `tools:` as read-only | Claude Code: a subagent of that name |
| use the skill `<name>` | Read `factory/skills/<name>/SKILL.md` as instructions | Claude Code: the skill loader |
| ask the owner | A question that waits for the answer, with 2–4 options: [spec-interview §The one rule](skills/spec-interview/SKILL.md#the-one-rule) | Claude Code: `AskUserQuestion` |
| an independent reviewer or verifier | A fresh session or agent of any tool that sees only the output, its card or spec, its reviewer file, and what that file's load table lists: [review-loop §Reviewer constraints](standards/review-loop.md#reviewer-constraints) | Claude Code: a subagent (the `Agent` tool) |
| a model tier (strong, mid, cheap) | The model for that tier in your tool: [§Models by tier](#models-by-tier) | Claude Code: the role's `model:` |

How to start a session with both repos in reach, per tool: `README.md` §First time setup.

## Agents, by tier

Each `agents/<role>.md` is a plain role prompt: any tool's session follows it by reading
it (how: [§Working in any tool](#working-in-any-tool)). Its front matter is for Claude Code: leave it.
Claude Code lists the roles as subagents from the `.claude/agents` link.

| Tier | Default effort | Agents |
|---|---|---|
| strong | `high` | orchestrator, research-verifier, spec-writer, architect, planner, reviewer-{research,spec,design,architecture,plan,code} |
| mid | `medium` | researcher, ui-designer, test-writer, implementer, e2e-tester |
| cheap | `low` | monitor, janitor |

The default effort is each file's `effort:` (Claude Code reads it); a tool that ignores front matter takes it from
this table, set the tool's own way (a reasoning-effort setting). Whoever starts an agent passes an explicit effort,
which overrides the default: the coordinator by `agents/orchestrator.md` §Cost discipline, a reviewer at least the
`standards/review-loop.md` §Review depth level.

Reviewers are read-only by their role: no `Write` or `Edit` in their tool lists, which only
Claude Code enforces, and in any tool their own `Never` heading. `reviewer-code`,
`reviewer-plan`, `reviewer-design` and `reviewer-architecture` have `Bash` for
running tests and inspecting output, and each is told under its own `Never` heading not to
write, install or commit anything with it in either repo.

## Models by tier

The one place a tier becomes a model. Read 2026-12-21; exact ids are confirmed at the
Phase 4 gate (KICKOFF.md §4), and a tool not listed here uses its own strongest,
everyday and cheapest models in the same way.

| Tier | Claude Code (the role's `model:`) | Codex |
|---|---|---|
| strong | `opus` | `gpt-6.3-astra` |
| mid | `sonnet` | `gpt-6.2-sol` |
| cheap | `haiku` | `gpt-6-luna` |

Sources: Claude Code's `model:` takes `sonnet`, `opus`, `haiku`, `fable`, a full id or `inherit`
(https://code.claude.com/docs/en/sub-agents). Codex: `gpt-6.3-astra` "for demanding work",
`gpt-6.2-sol` "for everyday coding", `gpt-6-luna` "our most efficient model"
(https://learn.chatgpt.com/docs/models, which https://developers.openai.com/codex/models redirects
to; read as an extract, so the three Codex ids are `UNVERIFIED` until someone opens the page).

## Skills

| Skill | Use for |
|---|---|
| [research-with-verification](skills/research-with-verification/SKILL.md) | Phase 1 research + the independent verification pass |
| [spec-interview](skills/spec-interview/SKILL.md) | Phase 2 specs; ask the owner, no guesses |
| [write-adr](skills/write-adr/SKILL.md) | Any decision that is expensive to reverse |
| [plan-feature](skills/plan-feature/SKILL.md) | Phase 5 planning; one feature per session |
| [review](skills/review/SKILL.md) | Every review round |
| [cleanup](skills/cleanup/SKILL.md) | End of every card, and the weekly sweep |

## Scripts

| Script | Does |
|---|---|
| `scripts/lib.sh` | shared helpers; sourced, never run |
| `scripts/claim.sh` | `todo/` → `in-progress/`, stamped, committed, pushed; holds back (exit 3) a card that touches an open or unmerged split-code chain; exit codes in `standards/claim-protocol.md#exit-codes`; a code card's claim may print a `WARN` naming paths outside its `modules:` (the claim stands: widen `modules:` before work starts, or release for a re-cut) |
| `scripts/release.sh` | moves a claimed card between columns (`done/` only from `review/`, with a recorded `VERDICT: PASS`, split, or accepted limitation); counts review rounds and refuses a third; `--folded <known-issues-list> -m '...' <id>...` moves unclaimed product document cards (phase 1-5) `todo/` -> `done/` once the list holds their ids, and refuses a code card, a factory card (phase 0, or a module in `factory/`, `.claude/`, `AGENTS.md` or `CLAUDE.md`) and any card whose `phase:` is missing, empty or not 1-5 (6-8, or `<0-8>` as the template has it); `<id> done --merge [--ci <run-url>] [--suite '<command>']` (a code card with `VERDICT: PASS`) merges with `merge-card.sh`, writes the closure line (the pre-check and the merge commit's CI run) and the run URL in the handoff log, and releases in one commit, exiting with `merge-card.sh`'s code on a failed merge; `--suite` replaces the local pre-check and needs no `--ci`; `--ci`, the branch head's CI run, is an optional early check |
| `scripts/split.sh` | a Critical/High survived round 2: make one fix card per finding, record it on the parent, print what to do before closing it; `--accept` at the depth limit. **Review failure never parks a card.** |
| `scripts/chain.sh` | read-only answers about a split code card's chain (`standards/split-code-cards.md`): `<id>` lists it, `--tip` the branch a new chain card starts from, `--check-base` whether HEAD holds every closed card, `--may-merge` whether the chain may merge, `--merged` whether it already has (exit 0 yes, 2 no, 1 cannot tell); exit codes in its header. `claim.sh` uses the same helpers (`lib.sh`) to hold a card that touches a chain that has not merged, and a chain card while another card of its chain is in `in-progress/` or `review/` |
| `scripts/pre-review.sh` | `<card-id> <app-worktree> [--tests] [--runner '<command>'] [--write]`: run before `release.sh`; names the repeat round-1 defects of a code card: a changed file outside its `modules:`, a relative `new URL` with `import.meta.url` under `src/`, tests not committed before `src/` (unless a done test-writer card in `depends_on:` put them on main), `.only`/`.skip`/`.todo`/`TODO`/`FIXME` added, a dirty tree. `--tests` runs the card's tests (the files changed, under a module, or reaching one through an import, a helper or the running app; `tests/PENDING` skipped) with `--runner`; `--write` writes the Pre-flight block and a handoff line into an in-progress card. It always prints the `REVIEW` tier line. On a split-code chain card it reads the diff from `chain.sh --tip`, which fetches the chain tip's branch (the only fetch). Exit 0 all passed, 1 a check failed, 2 bad use, a missing card or worktree or main branch, or a chain tip it can't name (a board fault such as a dangling `parent:`; the error shows chain.sh's full message). Writes nothing without `--write` |
| `scripts/worktree.sh` | create / remove / list worktrees in the **app** repo |
| `scripts/cleanup.sh` | reports residue, kept merge worktrees (`WT_ROOT/merge/<id>`) included; `--apply` performs the safe removals only |
| `scripts/merge-card.sh` | a closer merges `card/<id>` into the app's main in its own throwaway worktree (`WT_ROOT/merge/<id>`), runs a local pre-check there, `--suite '<command>'` (default `npx tsc --noEmit` and the schema-copy check against the sibling knowledge repo, skipped with a note without one), then holds the merge for its CI gate: the merge commit goes to `ci-scratch/merge-<id>` and main is pushed only if that commit's GitHub run of the full suite (except the schema-copy and real-Typst tests) succeeds (Actions API, no login, one call per 180 s); `--ci <run-url>` (the branch head's CI run, an optional early check; the script reads the run page itself; excludes `--tested`), `--result <file>` records the merge commit it pushed and its CI run URL (on exit 0), `--tested <commit>` (a commit whose tree every merge must have); exit codes in its header and `standards/definition-of-done.md#merging-in-your-own-worktree` |
| `scripts/tests/board-scripts.sh` | regression tests for claim, release, split, worktree, cleanup and `gate-records.sh`; run after changing any script |
| `scripts/tests/merge-card.sh` | regression tests for `merge-card.sh` against a scratch app, origin and rival; run after changing it or `lib.sh`'s paths |
| `scripts/tests/chain.sh` | regression tests for `chain.sh` and the chain guard in `claim.sh`; run after changing either, `lib.sh`'s chain helpers, or `split.sh`'s risk-card text |
| `scripts/tests/pre-review.sh` | regression tests for `pre-review.sh`, a passing and a failing case per check, the card's tests, the AC table and the tier, against a scratch app repo; run after changing it or `module_overlap` |
| `scripts/tests/session-identity.sh` | regression tests for who holds a claim; run after changing any script |
| `scripts/tests/dry-run.sh` | two sessions, one board, start to finish, printing what each step says |
| `scripts/tests/gate-records.sh` | finds a card that counts two or more kinds of gate in one paragraph ("Research ×3, Design ×1") and has a number wrong, or that calls a since-split gate "clean"; run after adding, splitting or removing a gate. It cannot see a count that stands alone, a renamed gate or a missing one |
| `scripts/tests/any-tool.sh` | `CLAUDE.md` only imports `AGENTS.md`, in both repos, and no rule names a Claude-only tool except as Claude Code's way to do it; run after editing a router, agent, skill or standard |
| `scripts/tests/known-issues-rule.sh` | every `known-issues-*.md` is one that `review-loop.md` §Finding every list finds, with an INDEX whose lines name the same modules as their sections' `Modules:` tags, and plan-feature, planner, reviewer-plan and orchestrator point to that rule and name no fixed list path; run after adding a list or editing those files |
| `scripts/tests/pending-rule.sh` | the `ebook-app/tests/PENDING` rule holds: a test-first card's added suite has a line for its directory (with `--card <id>`), and no line names a card in `done/`; run it when a test-first or an implementer card closes, and after editing `tests/PENDING` |
| `scripts/tests/fold-scope.sh` | which follow-up cards `release.sh --folded` refuses (code, factory, phase not 1-5) and folds (product document), and `split.sh`'s Medium/Low step; run after changing either |
| `scripts/tests/worktree-base.sh` | where `worktree.sh create` starts a new branch (origin's main after a fetch) and that it reuses an existing one; run after changing `worktree.sh` or `lib.sh`'s `chain_main` |
| `scripts/tests/sandbox.sh` | what the tests share; sourced, never run |

Environment overrides (all optional): `FACTORY_SESSION`, `FACTORY_PROJECT`, `FACTORY_APP_ROOT`,
`FACTORY_WT_ROOT`, `FACTORY_APP_NAME`, `FACTORY_STALE_HOURS`,
`FACTORY_CLAIM_ATTEMPTS`, `FACTORY_MAX_SPLIT_DEPTH`, `FACTORY_APP_MAIN` (the app repo's
main branch, for `chain.sh`, `merge-card.sh`, `worktree.sh`, `pre-review.sh` and `lib.sh`'s `chain_unmerged`), `FACTORY_MERGE_INSTALL` (`merge-card.sh`'s install
command; default `npm ci`), `FACTORY_MERGE_RACES` (races it may lose to other closers before exit 7; default 8),
`FACTORY_MERGE_JITTER` (most seconds of random wait before a retry; default 3), `FACTORY_CI_TIMEOUT` (`merge-card.sh`'s
most minutes of waiting for the merge commit's CI run before exit 5; default 30).

## Reusing this factory for another product

1. Copy `factory/` into the new knowledge repo, unchanged.
2. Create `projects/<new-project>/` with the same subdirectories.
3. Set `FACTORY_PROJECT=<new-project>` (and `FACTORY_APP_NAME` if the code repo
   is named differently).
4. Write that project's `board/HANDOFF.md` and its Phase 1 cards. Nothing in
   `factory/` needs editing.
