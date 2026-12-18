# Phase 0 Factory Review — both rounds

> The independent review required by KICKOFF.md §8 and run under §5 (max 2 rounds).
> Reviewed: the whole factory — `CLAUDE.md`, `README.md`, `factory/` (standards,
> templates, skills, agents, scripts), the project scaffold and the 8 Phase 1 cards.
> Reviewers were independent sessions that saw the output and the contract, never
> the author's reasoning.

## INDEX
1. [Outcome](#outcome) — read this alone if you only need the result
2. [Round 1 findings](#round-1-findings) — 1 Critical, 5 High, 11 Medium, 3 Low
3. [What was fixed](#what-was-fixed) — Critical and High only
4. [Follow-up cards](#follow-up-cards) — every Medium and Low
5. [Round 2](#round-2)

## Outcome

| Round | Verdict | Date |
|---|---|---|
| 1 | **FAIL** — 1 Critical, 5 High, 11 Medium, 3 Low | 2026-12-19 |
| Fix | Critical + all 5 High fixed and verified by test | 2026-12-19 |
| 2 | see [Round 2](#round-2) | 2026-12-19 |

Per `factory/standards/review-loop.md`, only Critical and High were fixed inside
the loop. All 14 Medium/Low findings became cards in `todo/` (`p0f-01`…`p0f-10`)
and are **not** fixed here.

## Round 1 findings

| # | Severity | Finding |
|---|---|---|
| 1 | **Critical** | `fm_get`/`fm_list` did not strip inline `# comments`, and the shipped `task-card.md` template documents its fields with them. Every card copied from the template had an unparseable `depends_on` and was **permanently unclaimable**, failing with a dependency name nobody wrote |
| 2 | High | `blocked/` had no reachable exit. `claim.sh` claims only from `todo/`, `release.sh` released only from `in-progress/`/`review/`, hand-moving is forbidden, and ids are never reused — so every escalation the review loop produces was a one-way trip |
| 3 | High | A rejected push was reported as "another session claimed this card", but a non-fast-forward rejection only means origin advanced for *any* reason. Two sessions claiming *different* cards in the same window would each be told they lost a card that was still in `todo/` |
| 4 | High | Lost-race recovery was `git reset --hard origin/<branch>`, discarding every unpushed local commit — so a session carrying uncommitted-upstream research lost it by attempting a claim. Recoverable only via reflog, which nothing documented |
| 5 | High | README documented parallel sessions as two terminals in one checkout, but the safety mechanism is push rejection, which cannot separate two processes sharing one index and HEAD. One session's staged board move could be swept into the other's commit with nothing rejected |
| 6 | High | Every research review required loading `research/verification-log.md` and checking each claim appears in it — but that log is produced by `p1-07`, which depends on the six research cards reaching `done/`, which requires those very reviews to pass. **Phase 1 deadlocked on its first card** |
| 7–17 | Medium | Report-only contract untrue; `--force-stale` unverified; `branch` stamped on non-code cards; cleanup timing contradicted across four docs; two-round limit unenforced; undeclared directories; exclusivity unchecked at claim time; overstated Bash prohibition; missing app-repo skills symlink; directory globs in `Files to load` |
| 18–20 | Low | Required-but-nonexistent `research/INDEX.md` in six cards; silent exit on a flag with no value; unanchored branch grep |

Finding 1 was reproduced before fixing: `fm_list` on a verbatim template card
yielded the tokens `]`, `#`, `card`, `ids`, `that`, `must`, `be`, `in`, `done/`,
`first` as "dependencies".

## What was fixed

| # | Fix | Verified by |
|---|---|---|
| 1 | `fm_get` strips inline comments and trailing whitespace; `fm_list` inherits it | A card copied verbatim from `task-card.md`, comments intact, claimed successfully; the dependency loop runs 0 times |
| 2 | `release.sh` accepts `blocked → todo`, resolution required, no ownership needed | Escalated, refused without a reason, refused to the wrong column, then unblocked by a *different* session; recorded as `UNBLOCKED by …` |
| 3 | `claim.sh` rewinds its own attempt, re-reads the board, and retries while the card is still in `todo/`; exit 2 only once it has left (or after `FACTORY_CLAIM_ATTEMPTS`, default 4) | Claimed successfully while behind origin; with a `pre-receive` hook rejecting every push, reported exit 2 after 2 attempts |
| 4 | Rewinds to the pre-claim HEAD, not to origin | With a push-rejecting hook: `HEAD` byte-identical afterwards, the unpushed commit and its file intact, working tree clean, card still in `todo/` |
| 5 | One clone per session, documented in `README.md` and `claim-protocol.md`; `claim.sh`/`release.sh` commit only their own card paths and refuse to commit when the index holds anything else | The index assertion fires with a named cause; `FACTORY_SESSION` is documented as a label, not a lock |
| 6 | The `verification-log.md` checks are scoped to the verification card only, in both `reviewer-research.md` and `definition-of-done.md`, which now separates a domain card's gate from the verification card's | A domain research card's gate no longer references an artifact that cannot exist yet |
| — | Also: `--force-stale` now re-parses `claimed_at` and refuses to break a claim that is not actually stale (finding 8's High half) | Refused a 0-minute-old claim; allowed it with `FACTORY_STALE_HOURS=0` |

Fixing these surfaced three further defects in the fixes themselves, each found by
re-testing rather than by reading: `git commit --only` cannot take a pathspec for
a staged deletion; `git add -- "$src"` after `git mv` names a path that no longer
exists; and git reports a detected rename as its destination path only, so an
index assertion must check for *extras* rather than an exact match.

## Follow-up cards

| Card | Severity | Covers findings |
|---|---|---|
| `p0f-01-cleanup-report-contract` | Medium | 7, 19, 20 |
| `p0f-02-branch-field-non-code-cards` | Medium | 9 |
| `p0f-03-cleanup-timing-contradiction` | Medium | 10 |
| `p0f-04-enforce-two-round-limit` | Medium | 11 |
| `p0f-05-undeclared-directories` | Medium | 12 |
| `p0f-06-module-exclusivity-at-claim-time` | Medium | 13 |
| `p0f-07-reviewer-bash-readonly` | Medium | 14 |
| `p0f-08-app-repo-skills-symlink` | Medium | 15 |
| `p0f-09-silent-exit-on-missing-flag-value` | Low | 17 |
| `p0f-10-phase1-card-context-budgets` | Low | 16, 18 |

One factual correction was made to `dry-run-report.md` outside the Critical/High
set: it claimed the skills were readable "from both repos", which finding 15 showed
is false. Leaving a knowingly-false statement in gate evidence is worse than the
rule against fixing Mediums in-loop, so the wording was corrected and the actual
fix carded as `p0f-08`.

## Round 2

Graded by a fresh reviewer that did not see round 1. Verdict recorded here on
completion. If any Critical or High survives, Phase 0 is **blocked** and goes to
Amit — there is no round 3.
