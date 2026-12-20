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
5. [Correction to this record](#correction-to-this-record)
6. [Round 2](#round-2)
7. [Policy change](#policy-change--a-review-never-parks-work-2026-12-19) — why a failed round 2 splits
8. [Review of the fix cards](#review-of-the-fix-cards-option-a)
9. [Escalation](#escalation-superseded) — history only

## Outcome

| Round | Verdict | Date |
|---|---|---|
| 1 | **FAIL** — 1 Critical, 5 High, 11 Medium, 3 Low | 2026-12-19 |
| Fix | Critical + all 5 High fixed and verified by test | 2026-12-19 |
| 2 | **FAIL** — 2 High survived | 2026-12-19 |
| Escalation | Card `p0-00-factory-build` moved to `blocked/`. **No round 3.** | 2026-12-19 |
| Closure | The rule changed; `p0-00` was split onto `p0h-01` and `p0h-02` and closed to `done/` | 2026-12-19 |

Per `factory/standards/review-loop.md`, only Critical and High were fixed inside
the loop. All 14 Medium/Low findings became cards (`p0f-01`…`p0f-10`) and were
**not** fixed here. Those cards were worked on 2026-12-20; the board has their state.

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
| 6 | **PARTIAL — see the correction below.** `reviewer-research.md` was re-scoped; `definition-of-done.md` was **not** | Round 2 found the deadlock still live |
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

## Correction to this record

The row for finding 6 above originally claimed `definition-of-done.md` had been
re-scoped. **It had not.** The patch that was meant to apply it aborted partway on
an earlier assertion, and the remaining edits in that script never ran — so only
`reviewer-research.md` changed. This record asserted a fix that was never applied,
and round 2 correctly caught it. The row is corrected rather than deleted: a
review record that quietly edits away its own false claim is worth less than one
that shows it.

**Landed 2026-12-19 under `p0h-02-scope-research-dod-gate`.** The gate is now
split by card kind, and the sweep that card required (AC4) found the same class of
defect in three further places, not just this one; its round 1 then found a fifth, the Design
gate. See that card's §AC4 for the gate-by-gate result. Verified by reading the file, not by trusting a record of
the change; that is the mistake this note exists to prevent.

**Corrected again on 2026-12-20**, under `p0h-02….f1-stale-ac4-record`. Each line below now
says something else than it first did:

| Where | It used to say |
|---|---|
| INDEX | five entries; "Correction to this record" and the last three sections were missing |
| Outcome table | nothing after the Escalation row, as if the card were still in `blocked/` |
| Round 1, Medium/Low findings | "became cards in `todo/`" and "are **not** fixed here" |
| This section, the sweep | "found the same class of defect in three further gates, not just this one", and "see that card's handoff log" |
| Round 2, findings 1 and 2 | "**Survived** → escalated", and that the gate "is" unchanged |
| Policy change, `split.sh` | that the script itself closes the parent (corrected under `p0f-35`) |
| Review of the fix cards, `p0h-01` | "not started", "in `todo/`" |
| Review of the fix cards, the surviving High | the same text, without "Corrected 2026-12-20" |
| Findings routed, `p0f-19` | the same text, without "Fixed, in `done/`" |
| Escalation | the path `board/blocked/p0-00-factory-build.md`, and "the class has never been swept" |

## Round 2

**VERDICT: FAIL** — 2026-12-19, by a fresh reviewer that did not see round 1 and
graded the artifact as it stood.

| # | Severity | Finding | Status |
|---|---|---|---|
| 1 | **High** | The default session identity is `hostname-$$`, so it changes on every script invocation: a claim holder can never release its own card, and the card cannot leave `in-progress/` at all | **Survived** → split; fixed under `p0h-01` |
| 2 | **High** | Round-1 finding 6 survives in `definition-of-done.md`: the Research gate still requires `verification-log.md` for every research card, so Phase 1 deadlocks on its first card | **Survived** → split; fixed under `p0h-02` |
| 3 | Medium | The card template's Review field cannot produce the `VERDICT: PASS` string the `done` gate greps for | carded `p0f-11` |
| 4 | Medium | `claim-protocol.md` contradicts itself and the script on exit codes | carded `p0f-12` |
| 5 | Medium | `dry-run-report.md` records pre-fix behaviour | carded `p0f-13` |
| 6 | Medium | `kr_push` swallows git's stderr, so every push failure reads as board contention | carded `p0f-14` |
| 7 | Medium | Nothing checks the artifact is committed before a card enters `review/` | carded `p0f-15` |
| 8 | Low | Stale line counts in `standards/INDEX.md`; `FACTORY_CLAIM_ATTEMPTS` missing from the env list | carded `p0f-16` |
| 9 | Low | A non-numeric `FACTORY_CLAIM_ATTEMPTS` makes the retry loop unbounded | carded `p0f-17` |

Both High findings were independently reproduced while triaging, not taken on
trust: three consecutive `session_id()` calls returned `…-82137`, `…-82146`,
`…-82155`; and the Research gate in `definition-of-done.md` was verbatim unchanged at that point.

The reviewer could not verify three of the round-1 fixes (the rewind preserving
unpushed commits, the `kr_commit_paths` index assertion, and any live
claim/release) because round 2 is barred from writing. Those three were verified
by test during the fix round and are recorded in
[What was fixed](#what-was-fixed), including a deterministic rewind test using a
`pre-receive` hook that rejects every push.

## Policy change — a review never parks work (2026-12-19)

The owner replaced KICKOFF §5's "round-2 failure → `blocked/` → escalate" rule the
same day it was first exercised, on this card. Two rounds per card still hold;
what changed is where a failure goes.

| Before | Now |
|---|---|
| Round-2 Critical/High → `blocked/`, work stops, owner decides | Round-2 Critical/High → **splits** onto its own narrower card with a fresh pair of rounds; the parent closes with the scope that passed |
| A persistent finding parks a card indefinitely | At decomposition depth 2 the finding is **accepted and recorded** as a `risk-` card, and work proceeds |
| `blocked/` meant "a review failed" or "external dependency" | `blocked/` means **external dependency only**; `release.sh` demands `--external` and refuses a reason that reads like a review result |

Enforced, not just written down:

- `factory/scripts/split.sh` creates one fix card per surviving finding, stamps
  `parent` and `depth`, and writes the outcome onto the parent, which the steps it
  prints then close. It refuses unless the card is in `review/` with a recorded `VERDICT: FAIL`.
- At the depth limit it does not refuse — it accepts, files the `risk-` card, and
  prints the close command. **Nothing waits on a human.**
- `release.sh ... done` accepts `VERDICT: PASS`, `round 2 outcome: SPLIT`, or
  `round 2 outcome: ACCEPTED LIMITATION`.
- `release.sh ... review` refuses a card with no completed **pre-flight**, so a
  round is never spent on what the reviewer's own checklist would have caught.
- `release.sh ... blocked` requires `--external` and rejects review-shaped reasons.

Verified end to end on a throwaway card (`zz-split-test`, since deleted): split
refused without a round-2 FAIL; split created two fix cards at depth 1 and closed
the parent to `done/` with no `VERDICT: PASS`; a depth-2 child that failed again
was accepted, filed as `risk-001`, and closed. `blocked/` ended the exercise empty.

`p0-00-factory-build` was the migration case: released from `blocked/`, closed to
`done/` on its recorded round-2 split onto `p0h-01` and `p0h-02`, with its id,
handoff log and failing verdict intact.

## Review of the fix cards (option A)

| Card | Round 1 | Round 2 | Outcome |
|---|---|---|---|
| `p0h-02-scope-research-dod-gate` | **FAIL** — 4 High, 5 Medium, 1 Low | **FAIL** — 1 High | **SPLIT** onto `p0h-02….f1-stale-ac4-record`; parent closed to `done/` |
| `p0h-01-stable-session-identity` | **PASS** | not needed | in `done/` |

`p0h-02` is the first card to run the new policy end to end. Round 2 verified all
four round-1 High fixes were present **in the files** and independently redid the
Phase 1 chain walk: the deadlock that blocked Phase 1's first card is genuinely
broken. The surviving High was not the gate fix but **the card's own record of it**
— §AC4's sweep table still described the pre-round-1 state and contradicted both
the files and the card's own round-1 table. (Corrected 2026-12-20, under the fix card.)

That is worth stating plainly: on the one card whose thesis is "verify by reading
the file, not a record of the change", the record disagreed with the file. The
general lesson — a rework invalidates every record the card already carries, not
only the section the finding names — is `AC2` of the fix card.

Findings routed, none parked:

| Finding | Severity | Routed to |
|---|---|---|
| Stale AC4 record contradicts the files | High | `p0h-02….f1-stale-ac4-record` (split, depth 1) |
| Universal gate still demands a PASS, while split/accepted closures have none | High | `p0f-19` — attributed by the reviewer to the review-loop change, not to `p0h-02`. Fixed, in `done/` |
| Combined test-then-implement card matches both Code gates | Medium | `p0f-20` |
| No gate fits a Phase 7 e2e card | Medium | `p0f-21` |
| §Code / §Design cross-references and "the gate rule" naming drift | Low | `p0f-22` |
| No gate covers a factory/process document | Medium | `p0f-18` |

## Escalation (superseded)

This section records what happened under the original rule, before the policy
change above. Card `p0-00-factory-build` was filed, claimed, sent to review and
released to `blocked/` through the real scripts — so the escalation itself is an
audit trail, not an assertion. It has since been closed to `done/` on its split;
nothing is parked.

The two findings verbatim, and how the card closes, are in
`board/done/p0-00-factory-build.md`.

**Resolved 2026-12-19: Amit chose option A** — each surviving finding is fixed
under its own card with its own independent review, so the two-round limit on
`p0-00-factory-build` stands and that card is not re-graded.

| Finding | Fix card | Reviewer |
|---|---|---|
| H1 — session identity changes per invocation | `p0h-01-stable-session-identity` | `reviewer-code` |
| H2 — Research DoD gate unscoped; Phase 1 deadlocks on its first card | `p0h-02-scope-research-dod-gate` | `reviewer-spec` |

`p0h-02` carries an extra criterion the original finding did not ask for: every
*other* per-artifact gate in `definition-of-done.md` must be checked for the same
circular dependency. At that point the instance had been found twice and the class never swept;
`p0h-02` swept it.
