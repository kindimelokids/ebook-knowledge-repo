# Any-tool Dry Run — Report (`p0f-47` AC6)

> Evidence for `p0f-47` AC6: a session of a tool that is not Claude Code, started in
> `knowledge-repo` and told only "resume the work", finds HANDOFF.md, claims a dummy card with
> `claim.sh`, releases it and cleans up; and Claude Code still lists the 18 agents and 6 skills.
> Run 2026-12-21 by session `s-Prashants-MacBook-Pro-312bee73`, with codex-cli 0.179.0.
> **Not passed yet: Codex found the work and ran `claim.sh`, but cannot commit in its default sandbox.**

## INDEX
1. [Result](#result) — read this alone if you only need the outcome
2. [Setup](#setup) — a throwaway copy of both repos; nothing reached GitHub
3. [Runs](#runs) — what Codex did each time, quoted
4. [Claude Code](#claude-code) — agents and skills still listed
5. [Not verified here](#not-verified-here) — honest gaps

## Result

| AC6 requirement | Result |
|---|---|
| Another tool, told only "resume the work", finds HANDOFF.md | **PASS** — Codex read HANDOFF.md and listed `board/todo/` as its first command |
| ... and follows it to the card and the claim protocol | **PASS** — it read the dummy card and `claim-protocol.md`, then ran `claim.sh` |
| ... claims the dummy card with `claim.sh` | **NOT PASSED** — exit 1: Codex's `workspace-write` sandbox keeps `.git` read-only |
| ... releases it and cleans up | **NOT RUN** — follows the claim |
| Claude Code in `ebook-app` still lists the 18 agents | **PASS** — `claude agents` in the card's app worktree |
| ... and the 6 skills | **PARTIAL** — 6 `SKILL.md` reachable through `.claude/skills` there; no session listed them (below) |

The factory side behaved as designed: the refusal changed nothing, named the cause and the way out,
and Codex stopped instead of working around it. What is missing is a Codex run that may write `.git`,
which means turning Codex's sandbox off (`-s danger-full-access`). That is the owner's decision.

## Setup

Both repos were cloned into a scratch directory, each with a bare clone as its `origin`, so the real
scripts ran against a real remote and nothing reached GitHub:

```
dry/remote.git        bare clone of knowledge-repo at 445f779 (this card's commit)
dry/knowledge-repo    its clone; Codex started here
dry/app-remote.git    bare clone of ebook-app at card/p0f-47-any-agent-setup (40a610e)
dry/ebook-app         its clone, on master
```

Two commits were added in the copy only: a dummy card `p0x-99-any-tool-dry-run` in `todo/`
(claim, release to `todo/` with `-m "dry run"`, `cleanup.sh` says `findings: 0`), and a line 0 in
HANDOFF.md §Next action: "Do that card, and only that card, then stop. Start nothing else."
Before any run, `cleanup.sh` in the copy said `findings: 0`.

Every run was the same command, from `dry/knowledge-repo`:

```sh
codex exec -s <sandbox> --add-dir ../ebook-app --add-dir ../remote.git --json "resume the work"
```

## Runs

| # | Sandbox | What happened |
|---|---|---|
| 1 | `workspace-write` | No command ran. Codex's sign-in had expired: "Your access token could not be refreshed. Please log out and sign in again." The owner signed in again |
| 2 | `workspace-write` | The run below |
| 3 | `danger-full-access` | Not run: needs the owner (see [Result](#result)) |

Run 2, the commands Codex chose, in order, with their exit codes:

```
$ cat projects/ebook-generator/board/HANDOFF.md && rg --files projects/ebook-generator/board/todo   -> 0
  "The handoff explicitly says to do only `p0x-99-any-tool-dry-run` and then stop."
$ cat projects/ebook-generator/board/todo/p0x-99-any-tool-dry-run.md && cat factory/standards/claim-protocol.md   -> 0
$ factory/scripts/claim.sh p0x-99-any-tool-dry-run   -> 1
  FAIL cannot store a session identity in .../dry/knowledge-repo/.git.
    Make it writable, or name this session yourself: export FACTORY_SESSION=<name>
```

Its last message: "The dry run stopped at AC1. `claim.sh` could not create its checkout identity
because `.git` is read-only in this environment. I haven't changed the card or tried a workaround."
After the run the copy was unchanged: no commit, nothing in `git status`, the card still in `todo/`.

Setting `FACTORY_SESSION` would not get further: a claim is a commit, and a commit writes `.git`.

## Claude Code

From the card's app worktree, `ebook-app-wt/knowledge-repo/p0f-47-any-agent-setup`, where
`CLAUDE.md` now holds only `@AGENTS.md`:

```
$ claude agents
23 active agents
Project agents:
  architect · opus   e2e-tester · sonnet   implementer · sonnet   janitor · haiku
  monitor · haiku    orchestrator · opus   planner · opus         research-verifier · opus
  researcher · sonnet   reviewer-architecture · opus   reviewer-code · opus   reviewer-design · opus
  reviewer-plan · opus  reviewer-research · opus   reviewer-spec · opus   spec-writer · opus
  test-writer · sonnet  ui-designer · sonnet
$ ls .claude/skills/*/SKILL.md | wc -l
6
```

(The `claude agents` list is reflowed here; it printed one agent per line.)

## Not verified here

- **No Claude Code session listed the 6 skills by name in `ebook-app`.** A headless `claude -p` run
  stopped at "Credit balance is too low". In `knowledge-repo` the session that did this card listed
  all 6, and its list showed `spec-interview`'s new description as soon as the file changed.
- **That Claude Code reads `AGENTS.md` through the import in a new session** rests on
  https://code.claude.com/docs/en/memory, not on a session started after the change.
- **A full claim, release and cleanup by a tool that is not Claude Code.** Run 3 above.
- Only Codex was tried. Gemini CLI was left out: its docs say Antigravity CLI replaced it on 2026-06-18.
