---
id: p0f-63-test-first-branches-merge-with-implementer.m2-gathered
title: "pending-rule.sh: rename and merged-card blind spots, fetch that cannot stall; test-writer.md's done-id clause; AC6 amended"
phase: 0
agent: implementer
reviewer: reviewer-code
status: done
modules: [factory/scripts/tests/pending-rule.sh, factory/agents/test-writer.md]
depends_on: [p0f-63-test-first-branches-merge-with-implementer.m1-gathered.f1-clean-pending-leftovers]
milestone: side
repo: knowledge-repo
created: 2026-12-30
claimed_by: s-Prashants-MacBook-Pro-999d211c
claimed_at: 2026-12-31T01:37:50+0530
branch: 
review_round: 2
review_lines: 1
---

# p0f-63-test-first-branches-merge-with-implementer.m2-gathered — the Lows of round 1 of `.m1-gathered`

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Round 1 of `p0f-63-test-first-branches-merge-with-implementer.m1-gathered` passed. Its Mediums 1 and 2 were folded by the coordinator.
Its Lows 3-6 are here, verbatim. It depends on the `.f1` card, which also holds `pending-rule.sh`.

## Acceptance criteria

- [x] AC1 — Finding 3, verbatim: "| 3 | Low | board/review/p0f-63-...m1-gathered.md AC6 and AC4 | AC6 says that in the same change as the check, no PENDING line names a done card. The card shipped a two-pair exemption instead. The ACs were not amended to match, and the owner delegation is only the author's log line. | A later reader taking AC6 literally sees two lines still naming done cards on a closed PASS card. The deviation is documented, and the real run is green with f1 filed. |" (Done: the card's closure notes AC6 and AC4 as met by the exemption, `.f1` and `.f2`. Nothing to change in `pending-rule.sh`; the reviewer confirms the closed card says so.)
- [x] AC2 — Finding 4, verbatim: "| 4 | Low | factory/scripts/tests/pending-rule.sh:66 and :221 | Two blind spots in (a). First, I removed `--no-renames` in a scratch copy and all 24 self-tests still passed (rc 0), so that flag is untested. A card that moves an existing suite into a new directory shows as R, not A, and is skipped. Second, `--card` run on an already-merged branch with the default base `origin/master` gives an empty diff and prints `ok`. | A test-first card that renames `tests/a/x.test.ts` to `tests/b/x.test.ts` with no `tests/b` line passes (a). A reviewer who runs `--card p6-f03-08-attempt-policy-tests` on a merged card without `--base <merge>^1 --head <merge>` sees a green line that checked nothing. The reviewer-code item does name the merged-card flags. |"
- [x] AC3 — Finding 5, verbatim: "| 5 | Low | factory/scripts/tests/pending-rule.sh:211 | The unconditional `git fetch -q origin` has no timeout or `GIT_TERMINAL_PROMPT=0`/ssh `BatchMode`. The app origin is an ssh URL. | A session without a loaded ssh key could stall for a passphrase while running the script suite. This is the same behaviour as `chain_fetch` in lib.sh, but the fetch here is on the default path of a script the README says to run every time. |"
- [x] AC4 — Finding 6, verbatim: "| 6 | Low | board/todo/...f2-done-id-rule-and-index-row.md (Out of scope), factory/agents/test-writer.md:70-71 | f2 rules out `test-writer.md`. That file says \"each implementer card removes its own id, and the one that leaves none deletes the line\", with no done-id clause. | After f2 lands, the three agent and standard files say one thing and `test-writer.md` another. A reader of `test-writer.md` alone keeps a done id on the line. |" `test-writer.md` gets the same done-id wording as `implementer.md` after `.f2` (an id whose card is in `done/` is removed by whichever implementer card next edits the line).

## Files to load

| Path | Why |
|---|---|
| `factory/scripts/tests/pending-rule.sh` | AC2, AC3 |
| `factory/agents/test-writer.md` §Never | R1 High 1 | `app_fetch` builds its ssh from `$GIT_SSH_COMMAND`, else the repo's `core.sshCommand`, else `ssh`, plus BatchMode/ConnectTimeout; a self-test with a `core.sshCommand` stub sees its own options and ours (failed first); against the real app the "could not fetch" note is gone | yes |
| R1 Low 2 | self-test that the real path calls `app_fetch` and no bare `git -C "$APP" fetch` remains; mutant M6 now fails it | yes |
| AC4 |
| `factory/agents/implementer.md` §Method 5, §Never (as `.f2` leaves them) | the wording to match |

## Out of scope

- `implementer.md`, `definition-of-done.md`, `factory/INDEX.md` (the `.f2` card); the app.

## Pre-flight

| AC | Evidence | Met |
|---|---|---|
| AC1 | nothing to change in `pending-rule.sh`; the closed `.m1-gathered` card is for the reviewer to check | yes |
| AC2 | self-tests: a suite moved into a new dir fails without a line; `uncovered` on an already-merged branch (head an ancestor of base, empty diff) now fails, naming `--base <merge>^1 --head <merge>`; the merge range still checks | yes |
| AC3 | `app_fetch`: `GIT_TERMINAL_PROMPT=0`, ssh `BatchMode=yes`, `ConnectTimeout=20`; self-test with an ssh stub | yes |
| AC4 | `test-writer.md` §Never now carries the done-id clause, wording as `implementer.md` | yes |

Tests (/bin/bash 3.2): `pending-rule.sh` rc 0 (new self-tests written first; the merged-card one failed first), `any-tool.sh` rc 0.

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist and `reviewer-spec.md` on 2026-12-31, 0 items fixed.

## Review

- Reviewer agent: `reviewer-code`
- Round 1:

````
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | factory/scripts/tests/pending-rule.sh:92 (used at :244) | `app_fetch` always sets `GIT_SSH_COMMAND="${GIT_SSH_COMMAND:-ssh} -o BatchMode=yes -o ConnectTimeout=20"`. Git gives `GIT_SSH_COMMAND` priority over `core.sshCommand`, so the repo's own ssh command is dropped. The real app repo sets one in `.git/config`: `ssh -i ~/.ssh/id_ed25519_github -o IdentitiesOnly=yes`. Without that key, GitHub refuses the connection. | On the owner's machine, `GIT_TERMINAL_PROMPT=0 GIT_SSH_COMMAND="ssh -o BatchMode=yes -o ConnectTimeout=20" git ls-remote origin` in ebook-app fails with "Permission denied (publickey)". The same command run with `core.sshCommand` (the old behaviour) returns HEAD 4b2f181b. Running the card's script against the real app prints `note: could not fetch the app's origin; using the origin/master already here`, then `ok   app origin/master: ...`, and exits 0. Before this change the fetch worked. Now it fails on every run, so check (b) quietly runs on a possibly stale origin/master. That stale run can give the green "pending-rule.sh is red on origin/master" check that reviewers rely on (reviewer-code.md, implementer.md §5). The ssh-stub self-test passes because it sets `GIT_SSH_COMMAND` itself and never tests a repo with `core.sshCommand`. |
| 2 | Low | factory/scripts/tests/pending-rule.sh:244 | No test covers the call site. In mutant M6, I put the plain `git -C "$APP" fetch -q origin` back at :244. All self-tests still pass (rc 0), because the ssh-stub test only calls the function. | A later edit that bypasses `app_fetch` on the real path brings back the possible passphrase stall from finding 5, and nothing turns red. |

Notes:
- Scope: commit 256820bb; full factory-script review. pending-rule.sh rc 0 (printed the fetch-failure note); any-tool.sh 156 ok; tests/pre-review.sh 361 ok, 0 failures.
- Mutants M1-M5 killed (AC2 parts 1 and 2, and AC3's three options verified); M6 survived (finding 2).
- AC1 and AC4 verified.
````

- Round 2:

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Low | factory/scripts/tests/pending-rule.sh:93 | `app_fetch` falls back to `$GIT_SSH_COMMAND`, then `core.sshCommand`, then plain `ssh`. It does not check the older `GIT_SSH` variable. Git checks `GIT_SSH` after `core.sshCommand`. | Say a user sets only `GIT_SSH=/path/wrapper` and neither of the other two. The script then forces `GIT_SSH_COMMAND="ssh -o ..."`, so git skips the wrapper and the fetch can fail. When it fails, the script prints the "could not fetch" note and checks against the copy of origin/master it already has. The round 1 version had the same gap. The owner's machine does not hit it. |
| 2 | Low | factory/scripts/tests/pending-rule.sh:246 | The call-site self-test is a grep. Its "bare fetch" pattern only finds `git -C "$APP" fetch` written with nothing between the two parts. | A bare `git -C "$APP" -c x=y fetch` goes unnoticed by the bare count. In my mutant the test still failed, but only because the `app_fetch "$APP"` count dropped to 0. If a later edit adds a bare fetch with options and keeps the `app_fetch` call, nothing turns red. |

Notes:
- Fix commit 4f8a8b5f; full factory-script review at f90b0967.
- `app_fetch` order and quoting verified with a stub at a path containing a space; `GIT_SSH_COMMAND` takes priority over the config.
- The real fetch works: pending-rule.sh against the real ebook-app gave rc 0, 34 ok, no "could not fetch" note.
- Mutants M6, M6b, M7, M8 all killed.
- any-tool.sh 156 ok; tests/pre-review.sh 361 ok.
````

Closure: Passed in round 2 (round 1 FAIL: High 1 fixed, Low 2 folded). Round 2 Lows 1 and 2 folded by the coordinator (exception to rule 6): 1 by leaving a lone `GIT_SSH` to git in `app_fetch`, 2 by widening the bare-fetch grep, each with its self-test shown red first.

## Handoff log

- 2026-12-30 coordinator: seeded from round 1 Lows 3-6 of `p0f-63-test-first-branches-merge-with-implementer.m1-gathered` (PASS). Not claimed.
- 2026-12-31 s-Prashants-MacBook-Pro-999d211c: claimed.
- 2026-12-31 s-Prashants-MacBook-Pro-999d211c: round 1 FAIL (High 1, Low 2) fixed; pending-rule.sh, any-tool.sh, tests/pre-review.sh (0 failures) green under /bin/bash 3.2.
- 2026-12-31 s-Prashants-MacBook-Pro-999d211c: released to review/ (round 1). 
- 2026-12-31 s-Prashants-MacBook-Pro-999d211c: released to in-progress/. round 1 FAIL
- 2026-12-31 s-Prashants-MacBook-Pro-999d211c: released to review/ (round 2). 
- 2026-12-31 s-Prashants-MacBook-Pro-999d211c: released to done/. round 2 PASS; Lows folded
