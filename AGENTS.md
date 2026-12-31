# AGENTS.md — Router

> This file is a router, not a manual. Load only what your row points to.
> Every agentic tool reads it: Codex by itself, Claude Code through `CLAUDE.md`'s import of it.
> Factory rules: `factory/standards/` · Project: `projects/ebook-generator/`

## INDEX — find your situation, load only those files

| Situation | Load, in this order |
|---|---|
| **Starting any session** | `projects/ebook-generator/board/HANDOFF.md` → list `board/todo/` |
| **Taking work** | `factory/standards/claim-protocol.md` (first: merge a closed, unmerged split-code chain) → `factory/scripts/claim.sh <card-id>` (no setup; `FACTORY_SESSION` is optional; exit 3 also guards split-code chains) |
| **Doing the work** | your card → `factory/agents/<agent>.md` → only the card's `Files to load` |
| **Reviewing** | `factory/standards/review-loop.md` + `severity-rubric.md` → `factory/agents/reviewer-<kind>.md` |
| **Round 2 failed** | `factory/standards/review-loop.md#the-split` → `factory/scripts/split.sh <id> <slug>` — never `blocked/` |
| **Finishing** | `factory/standards/definition-of-done.md` (§Which gate applies, then §Closing order) |
| **Stopping for any reason** | `factory/templates/handoff.md` → update `board/HANDOFF.md` |
| **Writing a document** | `factory/standards/index-first.md` + the matching `factory/templates/*.md` |
| **Planning a feature** | `factory/skills/plan-feature/SKILL.md` |
| **What was decided already** | `KICKOFF.md` §3, then HANDOFF.md §Decisions made since KICKOFF — **never re-ask anything in them** |
| **Your tool is not Claude Code** | `factory/INDEX.md` §Working in any tool, then your row above; starting it: `README.md` §First time setup |

Directory indexes: `factory/INDEX.md` · `factory/standards/INDEX.md` ·
`factory/templates/INDEX.md` · `projects/ebook-generator/INDEX.md`

## The seven rules

1. **State lives in files.** Any session can die; the next resumes from the board.
2. **The commit is the claim.** Never hand-move a card. `claim.sh` retries a
   rejected push by itself; **exit 2** means the card is gone, or the board too
   busy to get it — pick another one, and never force-push.
3. **Load only your card's `Files to load`.** Context budget is a real budget.
4. **Every document opens with a priority-sorted INDEX**, and stays ≤300 lines.
5. **No claim without a source URL**, or it is tagged `UNVERIFIED`.
6. **Max 2 review rounds per card, and a review never parks work.** Fix only
   Critical/High; Medium/Low on a Phase 1-5 product document (research, spec, design, ADR
   or architecture, plan, prototype) go into its feature's or module's `known-issues-*.md`;
   on any other card (code, any card from Phase 6 on, a factory script or document) they become new cards
   (`review-loop.md` §Follow-up cards). A Critical/High surviving round 2 **splits** into
   its own card with a fresh loop (`split.sh`), and at the decomposition limit is accepted
   and recorded. `blocked/` is for external dependencies only.
7. **Clean up before you stop:** branch, worktree, claim, temp files, handoff log.

## Repos

| Repo | Holds | Branching |
|---|---|---|
| `knowledge-repo` (here) | specs, research, ADRs, agents, standards, the board | work on `master`; **one checkout per parallel session** — never share a working tree |
| `../ebook-app` | all application code | one card = one branch `card/<id>` = one worktree |

Code is written by an agentic coding tool working inside `../ebook-app`, never pasted from chat.

## Never

- Write code in this repo, or specs/research in the app repo.
- Plan two features in one session, or let a planning session write code.
- Mark a gate passed without a committed artifact proving it.
- Edit an accepted ADR — supersede it with a new one.
- Guess an answer a spec needs: ask Amit (in Claude Code, with `AskUserQuestion`).
- Write anything but `@AGENTS.md` in `CLAUDE.md`, `.claude/CLAUDE.md`, `CLAUDE.local.md`, any `.claude/rules/*.md`
  or a `CLAUDE.md` / `CLAUDE.local.md` in any subfolder outside `node_modules/` and `.git/` (Claude Code loads
  each of them). `factory/scripts/tests/any-tool.sh` fails on it.
