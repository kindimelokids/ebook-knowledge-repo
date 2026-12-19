# HANDOFF — ebook-generator

> Written for a session that knows nothing. Read this top-down, then the board.
> Last updated: 2026-12-19 by session `phase-0-setup`

## INDEX
1. [State right now](#state-right-now) — one paragraph, read first
2. [Next action](#next-action) — the single thing to do next
3. [Board snapshot](#board-snapshot)
4. [Done so far](#done-so-far)
5. [Decisions made since KICKOFF](#decisions-made-since-kickoff)
6. [Open risks / blocked](#open-risks--blocked)
7. [Known gaps and deferred work](#known-gaps-and-deferred-work)
8. [How to start a session](#how-to-start-a-session)

## State right now

**Phase 0 is built, blocked, and the unblocking work is carded.** The whole factory exists and works — 7
standards, 7 templates, 6 skills, 18 agents, 5 scripts, the board, the app-repo
wiring, and 8 Phase 1 research cards. The dry run passed: two independent
sessions racing on one remote claimed, finished and cleaned up without conflict,
and it found four real defects in the load-bearing scripts, all fixed.

The independent review then ran under KICKOFF §5. **Round 1 FAILED** (1 Critical,
5 High) — the Critical would have made every card copied from the task-card
template permanently unclaimable. All six were fixed and verified by test.
**Round 2 FAILED** with 2 High surviving, so per the rule there is no round 3:
card `p0-00-factory-build` is in `blocked/`. Amit chose **option A** — the two
findings are fixed under their own cards, `p0h-01` and `p0h-02`, each with its own
independent review. Phase 1 must not start until `p0h-02` is done, because H2
deadlocks its first card.

## Next action

**Amit chose option A on 2026-12-19.** The two surviving High findings are now
cards, each to be fixed and independently reviewed on its own:

1. Claim **`p0h-02-scope-research-dod-gate`** first — it is what blocks Phase 1.
2. Claim **`p0h-01-stable-session-identity`** — it is what blocks every session
   from releasing its own card. Independent of `p0h-02`: different files,
   different reviewer, no shared module, so a second session may take it
   concurrently.

Then `p0-00-factory-build` leaves `blocked/` (it now `depends_on` both) and gets
its scoped closing review. Phase 1 does not start before `p0h-02` is done.

## Board snapshot

| Column | Count | Cards |
|---|---|---|
| todo | 27 | **`p0h-01`, `p0h-02` (the two High fixes — claim these first)** · `p1-01`…`p1-08` (Phase 1 research) · `p0f-01`…`p0f-17` (review follow-ups) |
| in-progress | 0 | — |
| review | 0 | — |
| blocked | 1 | `p0-00-factory-build` — round-2 review FAIL, 2 High; needs Amit |
| done | 0 | — |

## Done so far

| Phase | Output | Where | Gate status |
|---|---|---|---|
| 0 | Router, 7 standards, 7 templates, 6 skills, 18 agents, 5 scripts | `CLAUDE.md`, `README.md`, `factory/` | built |
| 0 | App-repo wiring: router, `permissions.additionalDirectories`, agents symlink | `../ebook-app` | built |
| 0 | Board + 8 Phase 1 cards | `board/` | built |
| 0 | Dry run, 2 parallel sessions | `board/dry-run-report.md` | **passed** 2026-12-19 |
| 0 | Independent review, 2 rounds | `board/factory-review.md` | **FAILED round 2** → blocked |

## Decisions made since KICKOFF

| Date | Decision | Why | Recorded in |
|---|---|---|---|
| 2026-12-19 | Agents and skills authored in `factory/`, surfaced via `.claude/` symlinks | Claude Code only discovers them under `.claude/`; KICKOFF §4 makes `factory/` canonical. Confirmed working — all 18 agents and 6 skills are discovered | `dry-run-report.md` test 16 |
| 2026-12-19 | A local bare remote `~/projects/ebook/knowledge-repo.git` is `origin` | The claim protocol's safety *is* push rejection, which is untestable without a remote. Swap for GitHub with `git remote set-url` | `dry-run-report.md` §Setup |
| 2026-12-19 | `settings.json` uses `permissions.additionalDirectories` | KICKOFF §8's top-level spelling is not the actual schema | both `.claude/settings.json` |
| 2026-12-19 | **One checkout per parallel session**, not two terminals in one | Push rejection cannot separate two processes sharing an index and HEAD | `claim-protocol.md` §One checkout per session |
| 2026-12-19 | `done/` is reachable only from `review/`, with a recorded verdict | Found in the dry run: the review loop was otherwise a dead end | `claim-protocol.md` §Releasing a card |

## Open risks / blocked

| # | Risk or blocker | Affects | Who decides |
|---|---|---|---|
| B1 | **H1:** default session id is `hostname-$$`, changing every invocation, so a claim holder cannot release its own card and it wedges in `in-progress/` | every session that does not export `FACTORY_SESSION` | carded: `p0h-01` |
| B2 | **H2:** the Research gate in `definition-of-done.md` still requires `verification-log.md` for every research card, which is produced by a card depending on those cards being done | **Phase 1's first card** | carded: `p0h-02` |
| R1–R6 | The six KICKOFF §9 hypotheses (serverless limits, PDF rendering, ₹20/book, image consistency, payments, legal) | Phases 1 and 4 | resolved by research + prototypes |

Every one of R1–R6 is `UNVERIFIED`. Nothing in the repo may be designed as if any
of them is settled.

## Known gaps and deferred work

- **17 follow-up cards** in `todo/` (`p0f-01`…`p0f-17`) hold every Medium and Low
  finding from both review rounds. They are deliberately unfixed: the loop
  forbids fixing Medium/Low inside it. Several are worth doing before Phase 6 —
  `p0f-04` (the two-round limit is prose-only, nothing counts rounds) and
  `p0f-06` (module exclusivity is unchecked at claim time) are the two that let a
  real rule be silently broken later.
- **Not verified in Phase 0:** two real `claude` processes in separate checkouts;
  a network remote; and whether the reviewer agents *grade well* — Phase 1 tests
  that, not Phase 0. Listed in `dry-run-report.md` §Not verified here.
- `dry-run-report.md` quotes pre-fix script output in places (`p0f-13`); treat
  its *verdicts* as current and its *quotes* as historical until that card runs.
- The app repo has an `agents` symlink but no `skills` symlink (`p0f-08`), so a
  session started in `ebook-app` cannot invoke the `cleanup` skill by name.

## How to start a session

```sh
cd ~/projects/ebook/knowledge-repo
export FACTORY_SESSION=<a-stable-name-for-this-session>   # REQUIRED until B1 is fixed
claude --add-dir ../ebook-app
```

Then read this file, list `board/todo/`, and follow `CLAUDE.md`. For a second
parallel session, clone the remote beside `ebook-app` first — see
`README.md` §Running two sessions at once.
