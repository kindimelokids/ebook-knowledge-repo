---
id: p0f-58-self-tests-any-defect
title: Make any-tool.sh self-tests fail only for the defect each one plants
phase: 0
agent: implementer
status: done
modules: [factory/scripts/tests/any-tool.sh]
depends_on: []
milestone: side
repo: knowledge-repo
severity: Low
claimed_by: s-Prashants-MacBook-Pro-8ed7bbeb
claimed_at: 2026-12-30T15:24:15+0530
branch: 
created: 2026-12-29
review_round: 1
review_lines: 1
---

# p0f-58-self-tests-any-defect — make any-tool.sh self-tests fail only for the defect each one plants

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Source: AC2 of `p0f-55-lean-review.f1-load-every-list.f1-tag-check-selftest` (2026-12-29), the class of its finding:
a self-test that `expect ... some` satisfies with any defect at all, so a stray defect can make it pass for the wrong
reason. `factory/scripts/tests/any-tool.sh:55, :58, :61, :64` use `some`. Today the `bad` scratch repo carries a sound
`AGENTS.md`, so each defect does come from the planted `CLAUDE.md` or agent line; nothing fails now, but nothing keeps
it so. `known-issues-rule.sh` now uses `only:<ERE>` (at least one defect, every defect line matches) for this.

## Acceptance criteria

- [ ] AC1 — Each `some` self-test in `any-tool.sh` asserts the message of the check it targets, and every defect line it
      sees matches that message.
- [ ] AC2 — A mutation that disables each check (routers, names) turns its self-tests red; recorded on the card.
- [ ] AC3 — Planting a second, unrelated defect in a self-test's scratch repo turns that self-test red.

## Files to load

| Path | Why |
|---|---|
| `factory/scripts/tests/any-tool.sh` | the self-tests |
| `factory/scripts/tests/known-issues-rule.sh` §expect | the `only:` form to reuse |

## Out of scope

- `board-scripts.sh` (its `sed -i.bak` edits delete the `.bak` at once; checked 2026-12-29).

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist on 2026-12-30, 0 items fixed.

| AC | Evidence | Met? |
|---|---|---|
| AC1 | All 20 `some` call sites in `any-tool.sh` are now `'only:<ERE>'`; `expect` (same form as `known-issues-rule.sh`) needs at least one defect and every defect line to match. Each ERE names the targeted message or the planted file and line (`x.md:5:`, `y.md:1:`, `CLAUDE.md:2:.*only '@AGENTS.md' may stand here`, `no CLAUDE.md`, `could not be read as UTF-8`, `read no rule files`); `some` is now an unknown want. `bash factory/scripts/tests/any-tool.sh`: exit 0, 125 ok, 0 FAIL. | yes |
| AC2 | Mutations on a scratch copy, each turned only its own self-tests red: no-AGENTS.md check off, 1 FAIL; INDEX check off, 1; `@AGENTS.md` line check off, 1; no-CLAUDE.md check off, 1; "only @AGENTS.md may stand" check off, 5; names hit-grep off, 91; names no-file check off, 1; UTF-8 report off, 2. The first three router checks had no self-test (the `@AGENTS.md` line mutation stayed green), so three were added: CLAUDE.md without the line, AGENTS.md without INDEX, no AGENTS.md. | yes |
| AC3 | Scratch-copy mutations: `bad/AGENTS.md` without INDEX (stray) turned the 5 CLAUDE.md self-tests red; a second name (`TodoWrite`) planted in `ok/.../x.md` turned the 2 x.md self-tests red. | yes |

## Review

- Reviewer agent: `reviewer-code`
- Round 1:

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Low | projects/ebook-generator/board/review/p0f-58-self-tests-any-defect.md (Pre-flight, AC1 row) | The card says "All 20 `some` call sites" were replaced. The old script had 20 call sites with `some` as the want. The other 2 of the 22 `some` lines were the `expect` definition and its comment. | None. The count is wrong but the code is right. A later reader who greps for 22 call sites finds 20. |

Notes:
- Scope: commit 90e9896a, which changes only `factory/scripts/tests/any-tool.sh` (the card's declared module). I ran `git pull --ff-only` first. I made no edits, and my scratch copies are deleted.
- Full run: `bash factory/scripts/tests/any-tool.sh` exits 0 with 125 ok and 0 FAIL, including the real-repo checks (46 files read in the knowledge repo, 2 in ebook-app). The count of 125 matches the card.
- AC1: no `some` call site is left in the script. `expect` treats `some` as an unknown want. When I put `some` back on one self-test, it printed `FAIL ...: unknown want 'some'`. The `only:` branch is the same code as in `known-issues-rule.sh:86-95`. An invalid ERE fails safe, because grep exits 2 and the test goes red. Each ERE names the targeted message or the planted file and line.
- AC2: I re-ran 3 of the author's mutations on a scratch copy, each against an empty repo dir. Only the targeted self-tests went red:
  - INDEX check off: only "an AGENTS.md without an INDEX heading fails" went red.
  - `@AGENTS.md` line check off: only "a CLAUDE.md without the @AGENTS.md line fails" went red. The author found this check had no self-test, and the new one catches it.
  - UTF-8 report off: exactly the 2 UTF-8 self-tests went red.
  - Also done: disabling the no-CLAUDE.md check turned only "a repo with no CLAUDE.md fails" red.
- AC3: I tried 2 stray-defect cases, and both went red:
  - A stray extra AGENTS.md defect in the `bad` repo turned the CLAUDE.md self-tests red.
  - A second name (`TodoWrite`) added to `ok/.../x.md` turned the 2 `x.md:5` self-tests red.
- The 3 new router self-tests (no `@AGENTS.md` line, no INDEX, no AGENTS.md) pass. Each is anchored to its own message, and the scratch repo is reset between them.
- Not verified: GNU sed behaviour, which the script already lists as UNVERIFIED. The `ebook-app` repo was only checked through the script's own real-repo run.
````
- Closure: Passed; the one Low (the AC1 call-site count, 22 for 20) folded into this card, no follow-up card.
- Round 2: pending

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-f577650c: filed from `p0f-55-lean-review.f1-load-every-list.f1-tag-check-selftest` AC2.
- 2026-12-30 s-Prashants-MacBook-Pro-8ed7bbeb: claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-8ed7bbeb: `some` replaced by `only:<ERE>` in `any-tool.sh` (+3 router self-tests, which had none); mutation runs in Pre-flight; releasing to review.
- 2026-12-30 s-Prashants-MacBook-Pro-8ed7bbeb: released to review/ (round 1). 
- 2026-12-30 s-Prashants-MacBook-Pro-8ed7bbeb: released to done/. round 1 PASS; Low folded
