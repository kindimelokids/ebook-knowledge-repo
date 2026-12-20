# HANDOFF — ebook-generator

> Written for a session that knows nothing. Read this top-down, then the board.
> Last updated: 2026-12-21 by session `s-Prashants-MacBook-Pro-2bf63931`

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

**Phase 1 (research) is written, and every claim is now checked by a second party.** 51 agents, one
per cluster, compared the 308 claims in `research/` with their sources. The 23 findings were then
corrected, and 18 fresh agents checked the changed claims again. Now 232 are `CONFIRMED`, 56
`PARTIAL`, 0 `CONTRADICTED`, 20 `UNSOURCED`. The counts and how it was done are in
`research/verification-log.md`; the rows are in one `research/verification-<domain>.md` per domain.
**A spec cites by these files, not by the research file alone.** Phase 0 is closed except for `p0f-26`
(waits for the owner) and `p0f-46` (nothing waits for it). No app code exists yet.

The main gap: **no cost for the text of a whole book is confirmed.** All of them rest on one count of
a sample paragraph of our own (`ai-cost` C3.3), so whether a book fits the ₹20 target is still open.

## Next action

1. `p1-18` to `p1-23`: the corrections are written and checked (`verification-log.md` §The second
   check). Each card still needs its review. Two small points are open: `competitors` C5.2 (`p1-18`)
   and `payments-india` C7.4 (`p1-23`). If their text changes, a fresh `research-verifier` must
   judge it, started by a session that did not write the change.
2. `p1-26`: notes and two verdicts in the verification files, from the review of `p1-25`, and a fresh
   check of `book-design` C6.5 and `payments-india` C2.2 for `p1-27`.
3. `p1-08`: finish the research index and close the Phase 1 gate. It depends only on `p1-07`, but do
   it after the corrections, or its list of safe claims must be written twice. Then Phase 2, the spec.
4. Before Phase 6: `p0f-26`, the owner's decision (Q1 below).
5. Any time: `p0f-46`. Until then, paste every review in a fence, and add no git hook that
   changes files in this repo.

If a card is in `in-progress/` or `review/` when you arrive, look at its `claimed_by`: only the
checkout with that id can move it. If nobody works there any more and the claim is older than
24 hours, [claim-protocol.md](../../../factory/standards/claim-protocol.md#stale-claims) says how
to break it. A card leaves `review/` only with a verdict under its round line, or with
`--ungraded -m "why"`.

## Board snapshot

| Column | Cards |
|---|---|
| todo | `p1-26` (notes and two verdicts in the verification files) · `p1-08` · `p0f-26` (waits for the owner) · `p0f-46` (optional) |
| in-progress | `p1-27` (colour, GST and back matter, held by `s-Prashants-MacBook-Pro-312bee73`) |
| review | — |
| blocked | — |
| done | `p0-00`, `p0h-02`, `p0f-33` (closed on a split) · `p0h-01`, `p0h-02….f1`, `p0f-33….f1`, `p0f-33….f2`, `p0f-01` to `p0f-45` without `p0f-26` and `p0f-33`, `p1-01` to `p1-07`, `p1-09` to `p1-25` (all PASS) |

## Done so far

| Phase | Output | Where | Gate status |
|---|---|---|---|
| 0 | Router, 7 standards, 8 templates, 6 skills, 18 agents, 5 scripts | `CLAUDE.md`, `README.md`, `factory/` | built |
| 0 | App-repo wiring: router, `permissions.additionalDirectories`, agents symlink | `../ebook-app` | built |
| 0 | Board + 8 Phase 1 cards | `board/` | built |
| 0 | Dry run, 2 parallel sessions | `board/dry-run-report.md` | **passed** 2026-12-19 |
| 0 | 46 follow-up cards on the factory: scripts, standards, agents, records | `board/done/p0f-*` | all closed 2026-12-20, each by an independent review |
| 0 | Independent review, 2 rounds | `board/factory-review.md` | failed round 2 → split onto `p0h-01` and `p0h-02`, now closed |
| 1 | Six research files: competitors, book design, PDF rendering, image consistency, AI cost, payments | `research/INDEX.md` | reviewed, corrected and verified; `p1-18` to `p1-23` are still to be reviewed |
| 1 | Verification pass: 308 claims, 51 verifiers, 23 findings | `research/verification-log.md` | closed 2026-12-21 by an independent review |

## Decisions made since KICKOFF

| Date | Decision | Why | Recorded in |
|---|---|---|---|
| 2026-12-19 | Agents and skills authored in `factory/`, surfaced via `.claude/` symlinks | Claude Code only discovers them under `.claude/`; KICKOFF §4 makes `factory/` canonical. Confirmed working — all 18 agents and 6 skills are discovered | `dry-run-report.md` test 23 |
| 2026-12-19 | A local bare remote `~/projects/ebook/knowledge-repo.git` is `origin` | The claim protocol's safety *is* push rejection, which is untestable without a remote. **Since moved to GitHub**, under `kindimelokids`; the local one is no longer used | this row |
| 2026-12-19 | `settings.json` uses `permissions.additionalDirectories` | KICKOFF §8's top-level spelling is not the actual schema | both `.claude/settings.json` |
| 2026-12-19 | **One checkout per parallel session**, not two terminals in one | Push rejection cannot separate two processes sharing an index and HEAD | `claim-protocol.md` §One checkout per session |
| 2026-12-19 | `done/` is reachable only from `review/`, with a recorded verdict | Found in the dry run: the review loop was otherwise a dead end | `claim-protocol.md` §Releasing a card |
| 2026-12-19 | **A review outcome never parks a card.** Round-2 Critical/High splits onto its own card; at depth 2 it is accepted and recorded. `blocked/` is external dependencies only | Parking stopped the 90% of a card that had passed and made a review result look like an external dependency | `review-loop.md`, `split.sh`, `factory-review.md` §Policy change |
| 2026-12-19 | **One passing review closes a card.** Round 2 happens only after a round-1 FAIL | Owner's answer; README and `p0f-11` disagreed | `review-loop.md#the-loop`, `p0f-11` AC3 |
| 2026-12-19 | A card cannot enter `review/` without a completed **pre-flight** against the reviewer's own checklist | There are only two rounds; none should be spent on what the grading criteria would have caught | `review-loop.md#pre-flight`, `release.sh` |
| 2026-12-20 | **Each checkout has its own directory of worktrees**, `ebook-app-wt/<checkout>/` | Inside a worktree, `../knowledge-repo` must lead to the checkout of the session that works there | `claim-protocol.md` §Worktree rule, `p0f-30` |
| 2026-12-20 | One verdict counts per review round: the first after its `- Round N:` line | A review that quotes another card could close the card it failed | `review-loop.md#the-verdict`, `p0f-31` |
| 2026-12-20 | A round is graded or ungraded, never guessed: no card leaves `review/` without a verdict under its round line or `--ungraded -m`. A verdict that comes after that is input for the next round, not a round | The scripts took a missing or misplaced verdict for "not graded", which allowed a third round | `review-loop.md#the-loop`, `p0f-33` and its two fix cards |
| 2026-12-20 | A calculation is judged by its results, each no safer than the weakest number it rests on | An estimate from our own sample text could have reached the spec as a confirmed cost | the research skill §Claims without a page, `p0f-43`, `p0f-45` |

## Open risks / blocked

| # | Risk or blocker | Affects | Who decides |
|---|---|---|---|
| B1 | ~~Session id changed on every command, so a claim holder could not release its own card~~ — **fixed** 2026-12-19: each checkout keeps one identity, and `FACTORY_SESSION` is optional | — | `p0h-01` |
| B2 | ~~Research gate deadlocked Phase 1's first card~~ — **fixed and independently verified** 2026-12-19 | — | closed under `p0h-02` |
| B3 | ~~The done gate demanded a PASS that split and accepted closures never have~~ — **fixed** 2026-12-19 | — | `p0f-19` |
| Q1 | **Open question.** May a code card that closes by splitting merge its branch with the known defect in it? | Phase 6 | the owner; carded: `p0f-26` |
| R1–R6 | The six KICKOFF §9 hypotheses (serverless limits, PDF rendering, ₹20/book, image consistency, payments, legal) | Phases 1 and 4 | resolved by research + prototypes |

R1 to R5 now have research behind them; R6 (legal) has only the disclaimer conventions in
`book-design` C5, and no Phase 1 card covers the law itself. The pass checked that the sources say
what we wrote; it settled none of R1–R6. `p1-08` grades them one by one. Until then, nothing in the
repo may be designed as if any of them is settled.

## Known gaps and deferred work

- **Verifiers and reviewers read most web pages as extracts.** "Not on the page" in a row means not
  found after narrower questions. The pages that only a browser shows (Razorpay's prices, the end
  of the AppSumo reply, `open.maricopa.edu`, which refuses automated requests) were opened in a
  real browser on 2026-12-20 and bear out the claims, as far as their rows say.
- **Nothing was measured on the real services.** No PDF was made on Vercel, no AI model was
  called, no image was generated and no payment was made. Each research file lists the tests
  that would settle its open questions.
- **Not verified in Phase 0:** two real `claude` processes in separate checkouts; a race against
  the GitHub remote; a Claude Code session started in `ebook-app`, to see the agents and skills
  listed by name. See `dry-run-report.md` §Not verified here.
- **The scripts were only run on this Mac:** bash 3.2, git 2.31.1. Not on Linux or a newer git.

## How to start a session

```sh
cd ~/projects/ebook/knowledge-repo
claude --add-dir ../ebook-app
```

Then read this file, list `board/todo/`, and follow `CLAUDE.md`. For a second
parallel session, clone the remote beside `ebook-app` first — see
`README.md` §Running two sessions at once.
