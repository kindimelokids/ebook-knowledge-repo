# HANDOFF — ebook-generator

> Written for a session that knows nothing. Read this top-down, then the board.
> Last updated: 2026-12-20 by session `s-Prashants-MacBook-Pro-312bee73`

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

**Phase 0 is closed. Phase 1 (research) is written and corrected: six files in `research/`, each
reviewed by independent agents.** `p1-01` to `p1-06` and the correction cards `p1-09` to `p1-15`
are done. No app code exists yet. Nothing is in progress, in review or blocked.

The research is **sourced but not yet verified**. `p1-07` checks every claim against its
source, and specs may cite only verified claims.

## Next action

1. `p1-16`: two small wording fixes, in `pdf-rendering` C6.5 and `ai-cost` C5.6. **Do it before `p1-07`**, or it verifies the same clusters twice.
2. `p1-07`: one `research-verifier` agent per cluster. Its AC4 says the session that wrote a
   claim may not verify it, so run it from a fresh session. One session wrote all six files.
3. `p1-08`: the research index. Then Phase 2, the spec.
4. Any time: **`p0h-02….f1-stale-ac4-record`** (High). It corrects an outdated review record
   and blocks nothing.

## Board snapshot

| Column | Cards |
|---|---|
| todo | `p1-16` (Medium) · `p1-07`, `p1-08` · `p0h-02….f1-stale-ac4-record` (High) · `p0f-01`…`p0f-18`, `p0f-20`…`p0f-28` (factory follow-ups) |
| in-progress | — |
| review | — |
| blocked | — |
| done | `p0-00`, `p0h-02` (both closed on a split) · `p0h-01`, `p0f-19`, `p1-01`…`p1-06`, `p1-09`…`p1-15` (all PASS; `p1-12` in round 2) |

## Done so far

| Phase | Output | Where | Gate status |
|---|---|---|---|
| 0 | Router, 7 standards, 7 templates, 6 skills, 18 agents, 5 scripts | `CLAUDE.md`, `README.md`, `factory/` | built |
| 0 | App-repo wiring: router, `permissions.additionalDirectories`, agents symlink | `../ebook-app` | built |
| 0 | Board + 8 Phase 1 cards | `board/` | built |
| 0 | Dry run, 2 parallel sessions | `board/dry-run-report.md` | **passed** 2026-12-19 |
| 0 | Independent review, 2 rounds | `board/factory-review.md` | failed round 2 → split onto `p0h-01` and `p0h-02`, now closed |
| 1 | Six research files: competitors, book design, PDF rendering, image consistency, AI cost, payments | `research/INDEX.md` | reviewed and corrected; **not verified** (`p1-07`) |

## Decisions made since KICKOFF

| Date | Decision | Why | Recorded in |
|---|---|---|---|
| 2026-12-19 | Agents and skills authored in `factory/`, surfaced via `.claude/` symlinks | Claude Code only discovers them under `.claude/`; KICKOFF §4 makes `factory/` canonical. Confirmed working — all 18 agents and 6 skills are discovered | `dry-run-report.md` test 16 |
| 2026-12-19 | A local bare remote `~/projects/ebook/knowledge-repo.git` is `origin` | The claim protocol's safety *is* push rejection, which is untestable without a remote. **Since moved to GitHub**, under `kindimelokids` | `dry-run-report.md` §Setup |
| 2026-12-19 | `settings.json` uses `permissions.additionalDirectories` | KICKOFF §8's top-level spelling is not the actual schema | both `.claude/settings.json` |
| 2026-12-19 | **One checkout per parallel session**, not two terminals in one | Push rejection cannot separate two processes sharing an index and HEAD | `claim-protocol.md` §One checkout per session |
| 2026-12-19 | `done/` is reachable only from `review/`, with a recorded verdict | Found in the dry run: the review loop was otherwise a dead end | `claim-protocol.md` §Releasing a card |
| 2026-12-19 | **A review outcome never parks a card.** Round-2 Critical/High splits onto its own card; at depth 2 it is accepted and recorded. `blocked/` is external dependencies only | Parking stopped the 90% of a card that had passed and made a review result look like an external dependency | `review-loop.md`, `split.sh`, `factory-review.md` §Policy change |
| 2026-12-19 | **One passing review closes a card.** Round 2 happens only after a round-1 FAIL | Owner's answer; README and `p0f-11` disagreed | `review-loop.md#the-loop`, `p0f-11` AC3 |
| 2026-12-19 | A card cannot enter `review/` without a completed **pre-flight** against the reviewer's own checklist | There are only two rounds; none should be spent on what the grading criteria would have caught | `review-loop.md#pre-flight`, `release.sh` |

## Open risks / blocked

| # | Risk or blocker | Affects | Who decides |
|---|---|---|---|
| B1 | ~~Session id changed on every command, so a claim holder could not release its own card~~ — **fixed** 2026-12-19: each checkout keeps one identity, and `FACTORY_SESSION` is optional | — | `p0h-01` |
| B2 | ~~Research gate deadlocked Phase 1's first card~~ — **fixed and independently verified** 2026-12-19 | — | closed under `p0h-02` |
| B3 | ~~The done gate demanded a PASS that split and accepted closures never have~~ — **fixed** 2026-12-19 | — | `p0f-19` |
| Q1 | **Open question.** May a code card that closes by splitting merge its branch with the known defect in it? | Phase 6 | the owner; carded: `p0f-26` |
| R1–R6 | The six KICKOFF §9 hypotheses (serverless limits, PDF rendering, ₹20/book, image consistency, payments, legal) | Phases 1 and 4 | resolved by research + prototypes |

R1 to R5 now have research behind them; R6 (legal) has only the disclaimer conventions in
`book-design` C5, and no Phase 1 card covers the law itself. Every one of R1–R6 is still
`UNVERIFIED`. Nothing in the repo may be designed as if any
of them is settled.

## Known gaps and deferred work

- **27 follow-up cards** in `todo/` (`p0f-01`…`p0f-28`, without `p0f-19`) hold Medium
  and Low findings. They are deliberately unfixed: the loop forbids fixing Medium/Low
  inside it. Worth doing before Phase 6: `p0f-04` (nothing counts review rounds),
  `p0f-06` (module exclusivity is unchecked at claim time, and the bug-card path
  bypasses the planner), `p0f-26` (Q1 above) and `p0f-27` (`release.sh` accepts a
  closure marker that is only mentioned in a card's text).
- **`p0f-20`, `p0f-21` and `p0f-22` have scrambled frontmatter:** `title` holds the agent
  and `agent` holds the severity. Correct it before claiming one.
- **Reviewers read web pages as extracts, not whole pages.** Razorpay's price page also serves
  them a different text version. The fees that only a browser shows (`payments-india` C2.1, C2.4)
  rest on the author's reading. So does the end of the AppSumo reply behind `competitors` C4.5,
  which is cut off at "Read more". `p1-07` should check both in a real browser.
- **One source now refuses automated requests:** `open.maricopa.edu`, the only source for
  `book-design` C5.1 and C5.2 (order of front and back matter). Open it in a browser during
  `p1-07`, or find a second source.
- **Nothing was measured on the real services.** No PDF was made on Vercel, no AI model was
  called, no image was generated and no payment was made. Each research file lists the tests
  that would settle its open questions.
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
claude --add-dir ../ebook-app
```

Then read this file, list `board/todo/`, and follow `CLAUDE.md`. For a second
parallel session, clone the remote beside `ebook-app` first — see
`README.md` §Running two sessions at once.
