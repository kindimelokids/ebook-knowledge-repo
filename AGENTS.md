# AGENTS.md — Router

> This file is a router, not a manual. Load only what your row points to.
> Every agentic tool reads it: Codex reads `AGENTS.md` itself, Claude Code reaches it through
> `CLAUDE.md` (which imports this file), and any other tool is told to read it first.
> Factory rules: `factory/standards/` · Project: `projects/ebook-generator/`

## INDEX — find your situation, load only those files

| Situation | Load, in this order |
|---|---|
| **Starting any session** | `projects/ebook-generator/board/HANDOFF.md` → list `board/todo/` |
| **Taking work** | `factory/standards/claim-protocol.md` → `factory/scripts/claim.sh <card-id>` (no setup; `FACTORY_SESSION` is optional) |
| **Doing the work** | your card → `factory/agents/<agent>.md` → only the card's `Files to load` |
| **Reviewing** | `factory/standards/review-loop.md` + `severity-rubric.md` → `factory/agents/reviewer-<kind>.md` |
| **Round 2 failed** | `factory/standards/review-loop.md#the-split` → `factory/scripts/split.sh <id> <slug>` — never `blocked/` |
| **Finishing** | `factory/standards/definition-of-done.md` (§Which gate applies, then §Closing order) |
| **Stopping for any reason** | `factory/templates/handoff.md` → update `board/HANDOFF.md` |
| **Writing a document** | `factory/standards/index-first.md` + the matching `factory/templates/*.md` |
| **Planning a feature** | `factory/skills/plan-feature/SKILL.md` |
| **What was decided already** | `KICKOFF.md` §3, then HANDOFF.md §Decisions made since KICKOFF — **never re-ask anything in them** |
| **Your tool is not Claude Code** | [Working in any tool](#working-in-any-tool) below, then your row above |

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
   Critical/High; Medium/Low become new cards; a Critical/High surviving round 2
   **splits** into its own card with a fresh loop (`split.sh`), and at the
   decomposition limit is accepted and recorded. `blocked/` is for external
   dependencies only.
7. **Clean up before you stop:** branch, worktree, claim, temp files, handoff log.

## Working in any tool

The board, cards, standards and scripts need only a shell, git and file access. Five things
are named after Claude Code's features; here is what each needs, in any tool.

| The factory says | What it needs | One way to do it |
|---|---|---|
| act as `factory/agents/<role>.md` | Read the file and follow its body. Its front matter is Claude Code's: take the role's tier from its heading, and treat a role with no `Write` or `Edit` in `tools:` as read-only | Claude Code: a subagent of that name |
| use the skill `<name>` | Read `factory/skills/<name>/SKILL.md` as instructions | Claude Code: the skill loader |
| ask the owner | A question that waits for the answer, with 2–4 options: [spec-interview §The one rule](factory/skills/spec-interview/SKILL.md#the-one-rule) | Claude Code: `AskUserQuestion` |
| an independent reviewer or verifier | A fresh session or agent of any tool that sees only the output, its card or spec, and its reviewer file: [review-loop §Reviewer constraints](factory/standards/review-loop.md#reviewer-constraints) | Claude Code: a subagent (the `Agent` tool) |
| a model tier (strong, mid, cheap) | The model for that tier in your tool: [factory/INDEX.md §Models by tier](factory/INDEX.md#models-by-tier) | Claude Code: the role's `model:` |

How to start a session with both repos in reach, per tool: `README.md` §First time setup.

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
- Edit `CLAUDE.md` to change the routing: it only imports this file.
