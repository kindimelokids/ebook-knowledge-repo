---
id: p0f-47-any-agent-setup
title: Let any agentic coding tool run the factory, not only Claude Code
phase: 0
agent: spec-writer
status: review
modules: []
depends_on: []
repo: both
severity: Medium
source: the owner, 2026-12-21: "i want the project to work with any agentic model setup"
claimed_by: s-Prashants-MacBook-Pro-312bee73
claimed_at: 2026-12-21T09:05:55+0530
branch: card/p0f-47-any-agent-setup
created: 2026-12-21
review_round: 1
review_lines: 1
---

# p0f-47 — Let any agentic coding tool run the factory, not only Claude Code

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [What is tied to Claude Code today](#what-is-tied-to-claude-code-today)
5. [Out of scope](#out-of-scope)
6. [Pre-flight](#pre-flight)
7. [Review](#review)
8. [Handoff log](#handoff-log)

## Goal

The owner wants the project to work with any agentic setup: Codex, a ChatGPT or Gemini agent, or Claude
Code. Today the board, cards, standards and bash scripts are already neutral, but the way in (the router),
the 18 agents, the 6 skills and a few rules name tools that only Claude Code has. After this card, a session
of another tool that is told only "resume the work" in `knowledge-repo` or `ebook-app` finds the handoff, and
can claim, do, review and close a card under the same rules. Claude Code keeps working as it does now.

This changes KICKOFF §3 "Coding environment" ("All code written in Claude Code"); the owner's decision is
recorded in HANDOFF.md §Decisions made since KICKOFF. KICKOFF itself is not edited.

## Acceptance criteria

- [x] AC1 — **One router, read by every tool.** Both repos have an `AGENTS.md` with the routing that
  `CLAUDE.md` has now, and `CLAUDE.md` keeps working for Claude Code. The two cannot drift: one is the source
  and the other points to it or is a link to it, and the card says which and why. A check in
  `factory/scripts/tests/` fails if they disagree.
- [x] AC2 — **Agent roles any tool can use.** Each `factory/agents/*.md` reads as a plain role prompt: a
  session of any tool can follow it by reading it. The Claude Code front matter stays, so Claude still lists
  all 18. The model is given as the KICKOFF §4 tier (strong, mid, cheap), with one table that maps each tier
  to a model per tool. Every model named there has a source URL, or is tagged `UNVERIFIED` (rule 5).
- [x] AC3 — **Rules say what is needed, not which tool does it.** Every rule that names a Claude-only tool
  states the need in neutral words, with the Claude tool as one way to meet it:
  - `AskUserQuestion` ("ask the owner, never guess", in the 7 files listed below);
  - `TodoWrite` (planner, orchestrator);
  - subagents (the `Agent` tool) for independent reviewers and verifiers: "independent" is defined as a
    fresh session or agent of any tool, which sees only the output, its spec and its reviewer file.
  `grep` for those names outside "one way to do it" lines finds nothing.
- [x] AC4 — **Skills without a skill loader.** The router tells a tool with no skill support to read
  `factory/skills/<name>/SKILL.md` as instructions. The six skills say nothing that only works when they are
  loaded as Claude skills.
- [x] AC5 — **Access between the repos.** What `ebook-app/.claude/settings.json` gives Claude (read access to
  `../knowledge-repo`) is written down for other tools: how to start a session with both repos in reach.
  Each tool's way of doing it has a source URL or is tagged `UNVERIFIED`. `worktree.sh` and its tests still
  pass, and say nothing that holds only for `.claude/`.
- [x] AC6 — **Proven with a tool that is not Claude.** A dry run, recorded in a committed report under
  `board/`: a session of at least one other tool, started in `knowledge-repo` and told only "resume the
  work", finds HANDOFF.md, claims a dummy card with `claim.sh`, releases it and cleans up. A Claude Code
  session in `ebook-app` still lists the 18 agents and 6 skills. If no other tool can be run on this machine,
  the card goes to `blocked/` with that reason (an external dependency), and nothing is marked as passed.
- [x] AC7 — **The way in for people.** README.md §First time setup and HANDOFF.md §How to start a session
  say how to start with Claude Code and with at least one other tool.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/spec-writer.md` | role |
| `CLAUDE.md`, `../ebook-app/CLAUDE.md`, `README.md` | the routers and the setup to make neutral |
| `factory/INDEX.md` | where agents and skills are listed |
| `factory/standards/review-loop.md`, `definition-of-done.md` | what "independent" and "asked" mean now |
| the files in [What is tied to Claude Code today](#what-is-tied-to-claude-code-today) | the places to change |
| `factory/scripts/worktree.sh`, `factory/scripts/tests/board-scripts.sh` | the `.claude/` links and their check |
| `board/dry-run-report.md` | the shape of the AC6 report |
| `KICKOFF.md` §3, §4 | the decision changed and the agent tiers |

## What is tied to Claude Code today

Found on 2026-12-21 by `grep` in the factory and both routers; the card's author checks it again.

| Claude-only thing | Where |
|---|---|
| `CLAUDE.md` router; no `AGENTS.md` in either repo | `knowledge-repo/CLAUDE.md`, `ebook-app/CLAUDE.md` |
| Subagent files with Claude model names (11 opus, 5 sonnet, 2 haiku) | `factory/agents/*.md` front matter |
| Discovery through `.claude/agents` and `.claude/skills` links | `ebook-app/.claude/`, `knowledge-repo/.claude/` |
| `AskUserQuestion` | `CLAUDE.md`, `factory/INDEX.md`, `factory/agents/spec-writer.md`, `factory/skills/spec-interview/SKILL.md`, `factory/templates/feature.md`, `factory/templates/spec.md`, `factory/standards/definition-of-done.md` |
| `TodoWrite`, `Agent` in `tools:` | `factory/agents/planner.md`, `factory/agents/orchestrator.md` |
| `permissions.additionalDirectories` | `ebook-app/.claude/settings.json` |
| "Claude Code" as the only coding environment | `CLAUDE.md` §Repos, KICKOFF §3 |

## Out of scope

- Which AI models the ebook app itself uses for text and images → Phase 4 ADRs.
- Whether a reviewer should run on a different model or tool than the author, for more independence → none yet;
  file a card if the owner wants it as a rule.
- Rewriting closed cards that name Claude tools in their history → never; the handoff logs are append-only.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-spec.md`'s checklist (Factory — a document card) and
  `reviewer-code.md`'s (Factory script card), on 2026-12-21, 2 items fixed: `AGENTS.md` was 74 lines against
  KICKOFF's "under 60 lines (router only)", so §Working in any tool moved to `factory/INDEX.md` (router now
  58); and a test comment in `board-scripts.sh` still said "the app repo's CLAUDE.md".
  Search for text citing the change: `grep -rn -E "CLAUDE\.md|\.claude/|AskUserQuestion|Claude Code"` over
  both repos minus `board/done/`, `research/` and KICKOFF (not edited, by the card); every hit agrees or is a
  dated record. Links and anchors in the 17 changed documents checked by a script: none broken.

## Review

- Reviewer agent: `reviewer-code`, walking `reviewer-spec`'s Factory document checklist too: a card with a
  script in it names the reviewer of that part (definition-of-done.md §Which gate applies)
- Round 1: pending
- Round 2: pending (must be a **fresh** reviewer)

## Handoff log

- 2026-12-21 s-Prashants-MacBook-Pro-2bf63931: filed at the owner's request ("yes file a card to fix it").
  No card waits for this one; Phase 2 can go first or in parallel.
- 2026-12-21 s-Prashants-MacBook-Pro-312bee73: claimed.
- 2026-12-21 s-Prashants-MacBook-Pro-312bee73: claimed. Done: AC1 (`AGENTS.md` is the source in both repos,
  moved from `CLAUDE.md` so history follows; `CLAUDE.md` only holds `@AGENTS.md`, the way
  https://code.claude.com/docs/en/memory recommends, chosen over a symlink because it needs no symlink
  support and is what Claude Code documents for Windows; `factory/scripts/tests/any-tool.sh` fails if a
  `CLAUDE.md` routes anything itself), AC2 (`factory/INDEX.md` §Models by tier), AC3 (the same check finds
  no Claude-only name off a "Claude Code" line), AC4 (router row; the six skills have no loader-only
  syntax), AC5 (README §Starting a session, in any tool; `worktree.sh` comment and test 30 no longer
  `.claude/`-only), AC7. Gemini CLI left out: its docs say it was replaced by Antigravity CLI on
  2026-06-18. AC6 open: `codex` 0.114.0 is installed but macOS kills it at launch ("The signature on
  the file is invalid", amfid); its package is root-owned, so reinstalling needs the owner.
  `claude agents` in the app worktree lists all 18; a headless `claude -p` could not run
  ("Credit balance is too low"). App side: branch `card/p0f-47-any-agent-setup`.
- 2026-12-21 s-Prashants-MacBook-Pro-312bee73: the owner reinstalled Codex (0.179.0) and signed in again.
  AC6 runs in a throwaway copy, in `board/any-tool-dry-run-report.md`: Codex, told only "resume the work",
  found HANDOFF.md and the dummy card and ran `claim.sh`, which exited 1 because Codex's `workspace-write`
  sandbox keeps `.git` read-only. README now says so. A run with `-s danger-full-access` was blocked by this
  session's permission mode and waits for the owner. Next: that run, then pre-flight and review.
- 2026-12-21 s-Prashants-MacBook-Pro-312bee73: AC6 passed in run 3, which the owner started in their own
  terminal with `-s danger-full-access` (this session's permission mode refused to start it): Codex claimed,
  released and cleaned up the dummy card. Evidence per AC: AC1 `factory/scripts/tests/any-tool.sh` (CLAUDE.md
  = `@AGENTS.md` only, chosen over a symlink: documented by Claude Code, no symlink support needed); AC2
  `factory/INDEX.md` §Models by tier; AC3 the same script, 0 hits; AC4 `factory/INDEX.md` §Working in any tool
  and `AGENTS.md` row "Your tool is not Claude Code"; AC5 README §Starting a session, in any tool, and all four
  test files pass; AC6 `board/any-tool-dry-run-report.md`; AC7 README and HANDOFF §How to start a session.
  `any-tool.sh` with no arguments fails on the main `ebook-app` checkout until `card/p0f-47-any-agent-setup`
  is merged there (closing order step 2). Next: review by `reviewer-spec` and `reviewer-code`.
- 2026-12-21 s-Prashants-MacBook-Pro-312bee73: released to review/ (round 1). 
