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

**Phase 0 is built and closed; nothing is parked.** The whole factory exists and works — 7
standards, 7 templates, 6 skills, 18 agents, 5 scripts, the board, the app-repo
wiring, and 8 Phase 1 research cards. The dry run passed: two independent
sessions racing on one remote claimed, finished and cleaned up without conflict,
and it found four real defects in the load-bearing scripts, all fixed.

The independent review then ran under KICKOFF §5. **Round 1 FAILED** (1 Critical,
5 High) — the Critical would have made every card copied from the task-card
template permanently unclaimable. All six were fixed and verified by test.
**Round 2 FAILED** with 2 High surviving. Amit chose option A — fix each under its
own card — and then replaced the rule that had parked the parent: **a review
outcome no longer sends any card to `blocked/`.** A surviving Critical/High splits
onto its own narrower card with a fresh pair of rounds, and the parent closes with
the scope that passed. At decomposition depth 2 the finding is accepted, recorded
as a `risk-` card, and work proceeds. `blocked/` now means an external dependency
only, and `release.sh` refuses a reason that reads like a review result.

`p0-00-factory-build` was migrated out of `blocked/` and closed on its split.
`p0h-02` then ran the new policy end to end: round 2 verified its gate fix was
genuinely in the files and that **Phase 1's deadlock is broken**, but found the
card's own AC4 record still describing the pre-fix state — so it split onto
`p0h-02….f1-stale-ac4-record` and closed. `blocked/` is empty.

## Next action

1. Claim **`p0h-01-stable-session-identity`** — the last thing standing between
   here and Phase 1 being safe to start. Until it lands, **every session must
   `export FACTORY_SESSION=<name>`** or its first claim wedges in `in-progress/`.
2. Then **`p0f-19`** (High) — the universal gate still demands a review `PASS`
   while the new split and accepted-limitation closures have none, so as written
   every card that closes by splitting violates the definition of done at the
   moment the factory tells it to close.

Phase 1's own deadlock is fixed: `p1-01`…`p1-08` can each be claimed and completed
in order. The six domain research cards are claimable now and are parallel-safe
with each other.

## Board snapshot

| Column | Count | Cards |
|---|---|---|
| todo | 32 | **`p0h-01`** (session identity) · **`p0f-19`** (High: universal gate vs split) · `p0h-02….f1-stale-ac4-record` (the split child) · `p1-01`…`p1-08` (Phase 1 research) · `p0f-01`…`p0f-18`, `p0f-20`…`p0f-22` (review follow-ups) |
| in-progress | 0 | — |
| review | 0 | — |
| **blocked** | **0** | **Empty, and a review can no longer put anything here.** |
| done | 2 | `p0-00-factory-build` (closed on its split) · `p0h-02-scope-research-dod-gate` (closed on its split) |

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
| 2026-12-19 | **A review outcome never parks a card.** Round-2 Critical/High splits onto its own card; at depth 2 it is accepted and recorded. `blocked/` is external dependencies only | Parking stopped the 90% of a card that had passed and made a review result look like an external dependency | `review-loop.md`, `split.sh`, `factory-review.md` §Policy change |
| 2026-12-19 | A card cannot enter `review/` without a completed **pre-flight** against the reviewer's own checklist | There are only two rounds; none should be spent on what the grading criteria would have caught | `review-loop.md#pre-flight`, `release.sh` |

## Open risks / blocked

| # | Risk or blocker | Affects | Who decides |
|---|---|---|---|
| B1 | **Open.** Default session id is `hostname-$$`, changing every invocation, so a claim holder cannot release its own card and it wedges in `in-progress/`. **Workaround: export `FACTORY_SESSION`.** | every session that does not set it | carded: `p0h-01` |
| B2 | ~~Research gate deadlocked Phase 1's first card~~ — **fixed and independently verified** 2026-12-19 | — | closed under `p0h-02` |
| B3 | **Open.** The universal gate requires a review `PASS`, but split and accepted-limitation closures have none, so every split-closed card violates the definition of done as written | every card that closes by splitting | carded: `p0f-19` |
| R1–R6 | The six KICKOFF §9 hypotheses (serverless limits, PDF rendering, ₹20/book, image consistency, payments, legal) | Phases 1 and 4 | resolved by research + prototypes |

Every one of R1–R6 is `UNVERIFIED`. Nothing in the repo may be designed as if any
of them is settled.

## Known gaps and deferred work

- **22 follow-up cards** in `todo/` (`p0f-01`…`p0f-22`) hold every Medium and Low
  finding from all four review rounds, plus one High (`p0f-19`). They are
  deliberately unfixed: the loop forbids fixing Medium/Low inside it. Worth doing
  before Phase 6: `p0f-19` (above), `p0f-04` (the two-round limit is still
  prose-only — nothing counts rounds) and `p0f-06` (module exclusivity is unchecked
  at claim time, and the bug-card path bypasses the planner entirely).
- **One split child** in `todo/`: `p0h-02….f1-stale-ac4-record`, carrying the
  finding that `p0h-02`'s own AC4 record contradicts the files it describes. Its
  AC2 is the general version — a rework invalidates every record a card already
  carries, not only the section the finding names.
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
