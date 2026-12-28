---
id: p0f-55-lean-review.f1-load-every-list.f1-tag-check-selftest
title: Fix surviving finding — tag-check-selftest (check 4 of known-issues-rule.sh has no self-test that can fail)
phase: 0
agent: implementer
status: done
modules: [factory/scripts/tests/known-issues-rule.sh]
depends_on: []
repo: knowledge-repo
severity: High
parent: p0f-55-lean-review.f1-load-every-list
depth: 2
source: review of p0f-55-lean-review.f1-load-every-list round 2, 2026-12-29
created: 2026-12-29
claimed_by: s-Prashants-MacBook-Pro-f577650c
claimed_at: 2026-12-29T04:29:25+0530
branch: 
review_round: 2
review_lines: 1
---

# p0f-55-lean-review.f1-load-every-list.f1-tag-check-selftest — fix surviving finding: tag-check-selftest

## INDEX
1. [The finding, verbatim](#the-finding-verbatim) — the contract
2. [Reproduction](#reproduction)
3. [Acceptance criteria](#acceptance-criteria)
4. [Files to load](#files-to-load)
5. [Out of scope](#out-of-scope)
6. [Pre-flight](#pre-flight)
7. [Review](#review)
8. [Handoff log](#handoff-log)

## The finding, verbatim

Paste the reviewer's row and its concrete failure from `p0f-55-lean-review.f1-load-every-list`'s round-2 verdict,
**unedited**. Rewriting it is how a finding becomes a different, easier problem.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | factory/scripts/tests/known-issues-rule.sh:117-120 (self-tests g, h), against :60-66 | New in the fix. Neither new self-test can fail. Both edit the scratch list with `sed -i.bak`, which leaves `projects/p/adr/known-issues-adr.md.bak` in the scratch repo. The find at :60 (`-iname '*known*issues*'`) picks that file up. It does not match `projects/*/*known-issues-*.md` at :65, because it ends in `.bak`, so :66 reports "a list the rule's find does not return". `expect … some` is therefore met in g and h whatever `tags()`/`modules()` do. Check 4, the one behaviour this fix adds, has no working self-test. The card's "Two new self-tests … both fail" is true only for this unrelated reason. The real-repo run on the pre-fix tree showed the check working once. The real repo now passes, so nothing protects the check from here on. This is "missing test for the behaviour the card added" (severity-rubric Code row, High). | Later, `module-map.md`'s `## Allowed calls` heading is renamed, or someone edits the awk in `tags()`. `modules()` now returns nothing, so every INDEX line and tag compare as empty and check 4 reports no defect. Self-tests g and h still print `ok` (the .bak defect), and the real repo prints `ok`. A new section is then added whose INDEX line leaves out a module its `Modules:` names. review-loop.md:269-270 tells planners "the INDEX is enough while it passes", so the planner for the missing module skips that section. That is round-1 High 1 again, with a green test. |

## Reproduction

```sh
S=<scratch dir>
# stub check 4's module list so it can never find a module
awk '/^modules\(\) \{/{print "modules() { :; }"; print "modules_orig() {"; next} {print}' \
  factory/scripts/tests/known-issues-rule.sh > "$S/kir-stub.sh"
bash "$S/kir-stub.sh" . | grep 'self-test: an INDEX'
# to see why they pass, make expect print the defects it saw on ok too
sed 's/then echo "ok   \$1"/then echo "ok   $1"; printf "%s\\n" "$2" | sed "s|^|     |"/' "$S/kir-stub.sh" > "$S/kir-stub2.sh"
bash "$S/kir-stub2.sh" . | grep -A1 'self-test: an INDEX'
```

Observed 2026-12-29 (at `d5f1e88`): with `modules()` returning nothing, check 4 can find no disagreement, yet both
self-tests print `ok   self-test: an INDEX line naming fewer|more modules than its section fails`. The only defect
each saw is `projects/p/adr/known-issues-adr.md.bak: a list the rule's find does not return`, left by `sed -i.bak`.

## Acceptance criteria

- [x] AC1 — Given the reproduction (check 4's `modules()` stubbed to return nothing), when it is run, then the
      self-tests for check 4 print `FAIL`; unstubbed they print `ok`. Each check-4 self-test fails only for the defect
      it targets: no file other than the edited list is left in its scratch repo (no `.bak`), and it asserts check 4's
      own message (`INDEX line <n> and its section ... disagree`), not merely that some defect was printed.
- [x] AC1b — A mutation of `tags()` (e.g. its comparison made to print nothing, or the tag paragraph never read) and a
      mutation of `modules()` (e.g. `## Allowed calls` matched as another heading) each turn at least one check-4
      self-test red; the card records each mutation and the red output.
- [x] AC2 — The **class** is addressed, not only this instance: state where else
      this shape occurs and what was found (every `expect ... some` self-test in `factory/scripts/tests/*.sh` that
      edits its scratch copy in place, or that any defect at all would satisfy).
- [x] AC3 — A regression check fails without the fix.

If the finding is disputed, AC1 becomes "determine whether the finding is real,
with evidence"; closing with "it was not, and here is why" is a valid outcome.

## Files to load

| Path | Why |
|---|---|
| `factory/scripts/tests/known-issues-rule.sh` | the defect: self-tests g, h, and check 4 (`modules()`, `tags()`) |
| `factory/standards/review-loop.md` §Finding every list | what check 4 enforces |
| `projects/ebook-generator/board/done/p0f-55-lean-review.f1-load-every-list.md` | the parent's round-2 verdict |

## Out of scope

- The parent card's other scope — it passed and is closed.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist, §Factory script card (and the general list), on
      2026-12-29, 2 items fixed: the `modules()` self-test first passed on empty output (grep on nothing prints
      nothing), now compares the exact string; mutation M5 (table rows counted) first survived, so the scratch list
      gained a §c whose only `Modules:` is in a table row.

**The fix** (`factory/scripts/tests/known-issues-rule.sh`, the card's one module):
- `expect` takes `none` or `only:<ERE>`: at least one defect, and every defect line matches the ERE. Every self-test
  that wants a defect now names the message of the check it targets, so a stray file (`.bak`) or a second defect turns
  it red instead of green. The old `some` is gone.
- The scratch list is written whole by `adr_list <dir> <INDEX 1> <INDEX 2>`; no self-test edits a file in place, so no
  `.bak` exists. g asserts `INDEX line 1 and its section ## a disagree: the INDEX line lacks \`generation\``; h asserts
  `INDEX line 2 ... the section's Modules line lacks \`images\``. check 4 now prints one line per direction.
- New self-tests: `modules()` must return exactly `generation images jobs` from the scratch map; the same modules in
  another order with a non-module name (`p4-07`) pass. The scratch list's §c has only a table row saying `Modules:`.

| AC | Evidence |
|---|---|
| AC1 | Reproduction after the fix (check 4's `modules()` stubbed to return nothing): `FAIL self-test: modules() reads the module map's §Allowed calls`, `FAIL ... naming fewer modules ...`, `FAIL ... naming more modules ...`. Unstubbed: 11 self-tests and the real repo `ok`, exit 0. No `.bak` or other extra file is written; `only:` rejects any line but check 4's own message. |
| AC1b | Mutation runs below (`mutate.sh`: one perl substitution of the script per mutation, then the check-4 self-test lines). Every mutation of `modules()` (M1, M2) and `tags()` (M3-M7) turns at least one check-4 self-test red. Before the fix, the old script under M1 printed `ok` for g and h. |
| AC2 | `grep -n 'sed -i' factory/scripts/tests/*.sh`: `board-scripts.sh:65, :101, :639, :648, :660` edit in place but delete the `.bak` on the same line; `:972` is a rebase sequence editor inside git's own directory. No other self-test leaves a stray file. The wider shape, a self-test that any defect satisfies (`expect ... some`), is in `any-tool.sh:55, :58, :61, :64`; nothing fails today (its `bad` repo has a sound `AGENTS.md`), filed as `p0f-58-self-tests-any-defect` (Low). Correction (round 1 finding 1): self-tests a and c of this script had it too; fixed below. |
| Suites | `known-issues-rule.sh`: 11 self-tests and the real repo ok, exit 0. `any-tool.sh`: all ok, exit 0. `board-scripts.sh`: 573 ok, 155 FAIL, exit 1; every FAIL is `27 AC2 <card> still matches` for a folded card (`p0f-57-board-test-folded-cards`, not landed in this checkout); no other failure. |
| AC3 | M8 puts the old defect back (a `.bak` beside g's and h's lists): both self-tests go red (`FAIL ... naming fewer`, `FAIL ... naming more`), where the round-2 script printed `ok`. |

The harness (kept here, not in the repo; run as `mutate.sh factory/scripts/tests/known-issues-rule.sh "$PWD"`):

```bash
#!/usr/bin/env bash
# mutate.sh <script> <repo>: runs <script> once per mutation of check 4, printing the check-4 self-test lines
S="$1"; R="$2"; D="$(mktemp -d)"; trap 'rm -rf "$D"' EXIT
run() { # <name> <perl substitution>
  perl -0pe "$2" "$S" > "$D/m.sh"
  if cmp -s "$S" "$D/m.sh"; then echo "== $1: MUTATION DID NOT APPLY"; return; fi
  echo "== $1"; bash "$D/m.sh" "$R" 2>&1 | grep -E '^(ok|FAIL) +self-test' | grep -E 'sound|modules|INDEX line|order' | cut -c1-110
}
run "M1 modules() returns nothing"            's/modules\(\) \{\n/modules() { return 0\n/'
run "M2 modules(): heading renamed"           's/\^## Allowed calls/^## Allowed edges/'
run "M3 tags(): comparison prints nothing"    's/if \(m != ""\) printf/if (0) printf/; s/if \(x != ""\) printf/if (0) printf/'
run "M4 tags(): tag paragraph never read"     's{&& /Modules\?:/ \{}{&& /NEVER-MATCHES:/ \{}'
run "M5 tags(): table rows counted"           's{\$0 !~ /\^\\\|/ && }{}'
run "M6 tags(): continuation lines ignored"   's/else body\[sec\] = names\(\$0, body\[sec\]\)/else body[sec] = body[sec]/'
run "M7 tags(): INDEX lines never read"       's/idx\[\$1 \+ 0\] = names\(\$0, ""\)/idx[$1 + 0] = ""/'
run "M8 the old defect: a .bak left in g's and h's scratch repos" 's{(mk "\$T/([gh])"; adr_list [^\n]*)}{$1; touch "\$T/$2/projects/p/adr/known-issues-adr.md.bak"}g'
```

Mutation runs (2026-12-29, this checkout):

```
== M1 modules() returns nothing
ok   self-test: a sound repo passes
FAIL self-test: modules() reads the module map's §Allowed calls (want none)
FAIL self-test: an INDEX line naming fewer modules than its section fails (want only:^projects/p/adr/known-iss
FAIL self-test: an INDEX line naming more modules than its section fails (want only:^projects/p/adr/known-issu
ok   self-test: the same modules in another order, with a non-module name, pass
== M2 modules(): heading renamed
ok   self-test: a sound repo passes
FAIL self-test: modules() reads the module map's §Allowed calls (want none)
FAIL self-test: an INDEX line naming fewer modules than its section fails (want only:^projects/p/adr/known-iss
FAIL self-test: an INDEX line naming more modules than its section fails (want only:^projects/p/adr/known-issu
ok   self-test: the same modules in another order, with a non-module name, pass
== M3 tags(): comparison prints nothing
ok   self-test: a sound repo passes
ok   self-test: modules() reads the module map's §Allowed calls
FAIL self-test: an INDEX line naming fewer modules than its section fails (want only:^projects/p/adr/known-iss
FAIL self-test: an INDEX line naming more modules than its section fails (want only:^projects/p/adr/known-issu
ok   self-test: the same modules in another order, with a non-module name, pass
== M4 tags(): tag paragraph never read
ok   self-test: a sound repo passes
ok   self-test: modules() reads the module map's §Allowed calls
FAIL self-test: an INDEX line naming fewer modules than its section fails (want only:^projects/p/adr/known-iss
FAIL self-test: an INDEX line naming more modules than its section fails (want only:^projects/p/adr/known-issu
ok   self-test: the same modules in another order, with a non-module name, pass
== M5 tags(): table rows counted
FAIL self-test: a sound repo passes (want none)
ok   self-test: modules() reads the module map's §Allowed calls
FAIL self-test: an INDEX line naming fewer modules than its section fails (want only:^projects/p/adr/known-iss
FAIL self-test: an INDEX line naming more modules than its section fails (want only:^projects/p/adr/known-issu
FAIL self-test: the same modules in another order, with a non-module name, pass (want none)
== M6 tags(): continuation lines ignored
FAIL self-test: a sound repo passes (want none)
ok   self-test: modules() reads the module map's §Allowed calls
FAIL self-test: an INDEX line naming fewer modules than its section fails (want only:^projects/p/adr/known-iss
FAIL self-test: an INDEX line naming more modules than its section fails (want only:^projects/p/adr/known-issu
FAIL self-test: the same modules in another order, with a non-module name, pass (want none)
== M7 tags(): INDEX lines never read
FAIL self-test: a sound repo passes (want none)
ok   self-test: modules() reads the module map's §Allowed calls
FAIL self-test: an INDEX line naming fewer modules than its section fails (want only:^projects/p/adr/known-iss
FAIL self-test: an INDEX line naming more modules than its section fails (want only:^projects/p/adr/known-issu
FAIL self-test: the same modules in another order, with a non-module name, pass (want none)
== M8 the old defect: a .bak left in g's and h's scratch repos
ok   self-test: a sound repo passes
ok   self-test: modules() reads the module map's §Allowed calls
FAIL self-test: an INDEX line naming fewer modules than its section fails (want only:^projects/p/adr/known-iss
FAIL self-test: an INDEX line naming more modules than its section fails (want only:^projects/p/adr/known-issu
ok   self-test: the same modules in another order, with a non-module name, pass
```


### Round 1 High 1 fix — before, change, after

- **Before** (`4a554a4b`): self-tests a and c each planted two defects and accepted either message (`\|`). The reviewer's
  X1 (line 78's fixed-path grep matches nothing) and X2 (line 56's heading check always passes), run as given on a
  scratch copy at `bd9a91e8`: all 11 self-tests and the real repo `ok`, exit 0, under each. Disabling each check of
  `defects()` in turn (`disable.sh` below) on that script, 7 of 11 checks had no self-test that went red:

| Check disabled | Self-tests that go red (before) |
|---|---|
| C1 review-loop.md missing (`missing`) | NONE — no self-test catches it |
| C2 heading (X2) | NONE — no self-test catches it |
| C3 find command | NONE — no self-test catches it |
| C4 a list the find does not return | a list outside projects/ fails;a list the glob misses by name fails |
| C5 not named known-issues-*.md | NONE — no self-test catches it |
| C6 no ## INDEX | a list without an INDEX fails |
| C7 over 300 lines | NONE — no self-test catches it |
| C8 tags (check 4) not called | an INDEX line naming fewer modules than its section fails;an INDEX line naming more modules than its section fails |
| C9 planning file missing | NONE — no self-test catches it |
| C10 pointer to the rule | a planning file not pointing to the rule fails |
| C11 fixed list path (X1) | NONE — no self-test catches it |

- **Change** (`factory/scripts/tests/known-issues-rule.sh` only): every self-test plants exactly one defect, and its
  `only:` pattern is one message, anchored at both ends, with no alternatives across checks.
  - a now keeps the pointer and adds only the fixed path; it accepts only the fixed-path line naming
    `specs/known-issues-spec.md`.
  - c is split into c1 (heading missing, find command present), c2 (find command missing, heading present) and c3
    (review-loop.md missing).
  - New: b2 (a planning file missing), e2 (a list named `old-known-issues-adr.md`: the line-68 check), f2 (a list of
    301 lines: the line-70 check) and f3 (exactly 300 lines passes, the boundary).
  - d, e and f now match their whole message.
- **After:** 17 self-tests and the real repo `ok`, exit 0. Every check, disabled alone, turns its own self-test(s) red
  and no other; C11 is X1 and C2 is X2, applied to the new script:

| Check disabled | Self-tests that go red (after) |
|---|---|
| C1 review-loop.md missing (`missing`) | a missing review-loop.md fails |
| C2 heading (X2) | a review-loop.md without the rule's heading fails |
| C3 find command | a review-loop.md without the find command fails |
| C4 a list the find does not return | a list outside projects/ fails;a list the glob misses by name fails |
| C5 not named known-issues-*.md | a list whose name does not start known-issues- fails |
| C6 no ## INDEX | a list without an INDEX fails |
| C7 over 300 lines | a list of 301 lines fails |
| C8 tags (check 4) not called | an INDEX line naming fewer modules than its section fails;an INDEX line naming more modules than its section fails |
| C9 planning file missing | a missing planning file fails |
| C10 pointer to the rule | a planning file not pointing to the rule fails |
| C11 fixed list path (X1) | a planning file naming a fixed list path fails |

- [x] Pre-flight re-run against `reviewer-code.md` §Factory script card on 2026-12-29, 0 items fixed beyond the finding.

  Suites after this fix: `known-issues-rule.sh` 17 self-tests and the real repo ok, exit 0; `any-tool.sh` exit 0;
  `board-scripts.sh` 577 ok, 0 FAIL, exit 0 (p0f-57's change is on master; its card is in `review/`).

  The check-4 mutations M1-M8 (harness above) still each turn 2-4 self-tests red. `grep` finds no `|` alternative in
  any self-test's `only:` pattern.

The disable harness (kept here, not in the repo; `disable.sh factory/scripts/tests/known-issues-rule.sh "$PWD"`):

```bash
#!/usr/bin/env bash
# disable.sh <script> <repo>: disables each check of defects() in turn; prints the self-tests that go red
S="$1"; R="$2"; D="$(mktemp -d)"; trap 'rm -rf "$D"' EXIT
run() { # <name> <perl substitution>
  perl -0pe "$2" "$S" > "$D/m.sh"
  if cmp -s "$S" "$D/m.sh"; then printf '| %s | MUTATION DID NOT APPLY |\n' "$1"; return; fi
  red="$(bash "$D/m.sh" "$R" 2>&1 | grep -E '^FAIL +self-test' | sed -E 's/^FAIL +self-test: //; s/ \(want .*//' | paste -sd ';' -)"
  printf '| %s | %s |\n' "$1" "${red:-NONE — no self-test catches it}"
}
run 'C1 review-loop.md missing (`missing`)'        's/then echo "\$std: missing"/then :/'
run 'C2 heading (X2)'                              's/grep -q .\^### Finding every list\$. "\$std" \|\|/true ||/'
run 'C3 find command'                              's/grep -qF "find projects[^"]*" "\$std" \|\|/true ||/'
run 'C4 a list the find does not return'           's/echo "\$rel: a list the rule/: "\$rel: a list the rule/'
run 'C5 not named known-issues-*.md'               's/echo "\$rel: not named/: "\$rel: not named/'
run 'C6 no ## INDEX'                               's/grep -q .\^## INDEX. "\$f" \|\|/true ||/'
run 'C7 over 300 lines'                            's/\[ "\$\(wc -l < "\$f"\)" -le 300 \] \|\|/true ||/'
run 'C8 tags (check 4) not called'                 's/\[ -f "\$map" \] && tags/false \&\& tags/'
run 'C9 planning file missing'                     's/echo "\$rel: missing"; continue;/: ; continue;/'
run 'C10 pointer to the rule'                      's/grep -qF "\$LINK" "\$f" \|\|/true ||/'
run 'C11 fixed list path (X1)'                     "s/'known-issues-\\[A-Za-z0-9\\]\\[A-Za-z0-9-\\]\\*\\\\.md'/'NEVER-MATCHES'/"
```

## Review

- Reviewer agent: `reviewer-code` (a factory script's tests: `definition-of-done.md` §Which gate applies)
- Round 1: `reviewer-code`, fresh agent, effort high, 2026-12-29

````
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | factory/scripts/tests/known-issues-rule.sh:124-126 (self-test a), :130-132 (self-test c), against :56-57 and :77-78 | AC2 is not met. The shape the finding names (a self-test that a defect other than its own satisfies) is still in two self-tests this diff rewrote. The `only:` patterns for a and c each accept two messages joined by `\|`. Each planted file trips both checks, so either message alone is enough. Self-test a names the fixed-list-path check (:78), but its pattern also accepts `planner.md: does not point to ...` (:77). Self-test c accepts either the heading message (:56) or the find-command message (:57). Verified in a scratch copy. X1: line 78's grep made to match nothing. X2: line 56's check made to always pass. Under each, all 11 self-tests and the real repo print `ok`, exit 0. Under X1, self-test a sees only the `does not point to` line. Under X2, self-test c sees only the find-command line. The card says "every self-test that wants a defect now names the message of the check it targets, so ... a second defect turns it red". Its AC2 evidence finds the class only in `any-tool.sh` (p0f-58). Neither statement holds for a and c. | Someone edits line 78's pattern, for example while adjusting the name character class, and it stops matching. The whole suite stays green: self-test a passes on the `does not point to` line, and the real repo is sound. Later a planning file regains a fixed path like `specs/known-issues-spec.md`, which is exactly what self-test a plants. The script header (:9-10) calls that "how the old copies went stale". It goes unflagged, and the planner loads one list and skips the rest. That is the parent's original defect again, with a green test, the same failure the finding describes for check 4. The lighter case: the `### Finding every list` heading check (:56) can be removed, and self-test c still passes. |

Notes: Scope: commit 4a554a4b (known-issues-rule.sh diff, the card's evidence, p0f-58) and the parent's round-2 verdict. Run in a scratch copy at bd9a91e8: known-issues-rule.sh 11 self-tests and real repo ok, exit 0; any-tool.sh 11 ok. board-scripts.sh not run. AC1 reproduced (modules() stubbed → modules() self-test, g, h FAIL; unstubbed all ok; g and h accept only their own check-4 message). AC1b/AC3 reproduced: M1-M8 match the card; parent's script under M1 still prints ok for g and h. Own mutations X4-X7 of tags()/modules() each turn a check-4 self-test red. p0f-58's reading of any-tool.sh:55-64 accurate. Not graded (parent scope): the line-68 and line-70 checks have no self-test.
````
- Round 2: `reviewer-code`, fresh agent, effort high, 2026-12-29

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | factory/scripts/tests/known-issues-rule.sh:90 (`expect`, `only:` branch) | `only:` was added in this card's round-1 diff, not in `57bd829f`. If the ERE is malformed, `grep -v -E` exits 2, and `! … && ok=yes` turns that into a pass. A self-test with a broken pattern then prints `ok` whatever `defects()` printed. No current self-test is affected: each one goes red when its check is disabled, which a malformed pattern could not do. Checked: `printf 'anything\n' \| grep -q -v -E -- 'abc('` gives grep exit 2 and `ok=yes` under the same expression. | Someone later adds or edits a self-test, for example a pattern with an unbalanced `(` from an unescaped path segment. Every run prints `ok` for it; only a `grep: parentheses not balanced` line on stderr shows. The check it targets can then be disabled with the suite still green. That is round-1 High 1's shape again, by a different route. |
| 2 | Low | factory/scripts/tests/known-issues-rule.sh:64 (board exclusion) | Present before this card, in the parent's scope; not one of the 11 checks. No self-test covers the `*/board/*) continue` exclusion. `mk` writes `board/done/c.md`, and that file name does not match `-iname '*known*issues*'`, so the exclusion never runs. Changing it to `*/board-NEVER/*)` leaves all 17 self-tests and the real repo `ok`, exit 0. | A board card whose file name contains `known-issues` would be reported as a list ("not named known-issues-*.md"), and the suite would go red with a false positive. The suite fails loudly, so this is not a silent miss. |
| 3 | Low | factory/scripts/tests/known-issues-rule.sh:124-125 vs :137, :140, :143 | The comment says every `only:` pattern is "anchored at both ends". The c1, c2 and c3 patterns are not anchored at the start (`only:/factory/standards/review-loop\.md: …$`), because `$std` is an absolute path. No neighbouring message can match them: the only other `missing` message names a planning file. | No failure today. The comment overstates the guarantee to whoever copies the pattern next. |

Notes: Scope 57bd829f (known-issues-rule.sh and the card). Round-1 High 1 fixed: disabling each of the 11 checks (:54, :56, :57, :66, :68, :69, :70, :72, :76, :77, :78) one at a time turns only its own self-test(s) red, suite exit 1; 301/299 boundary turns its tests red; card's disable.sh table reproduces. X1 and X2 on the new script each turn their own self-test red (a, c1). M1-M8 each turn 2-16 self-tests red. Suites: known-issues-rule 17 + real repo ok; any-tool 11 ok; board-scripts 577 ok, 0 FAIL. Not verified: planted defects against the real repo's list files.
````

Closure: Passed. Findings 1-3 to `p0f-55-lean-review.f1-load-every-list.f1-tag-check-selftest.m1-gathered`.

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-f577650c: created by split.sh from p0f-55-lean-review.f1-load-every-list round 2 (depth 2).
- 2026-12-29 s-Prashants-MacBook-Pro-f577650c: filled in (finding verbatim, reproduction run at `d5f1e88`, ACs, files). Agent `implementer`, reviewer `reviewer-code`: a script finding. Fix not started.
- 2026-12-29 s-Prashants-MacBook-Pro-f577650c: claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-f577650c: claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-f577650c: failing first: the round-2 script under M1 passed g and h (Reproduction); the new self-tests went red under M1-M8 before the fix was final (M5 survived and the fixture was extended). Fixed; `p0f-58` filed from AC2. Ready for review.
- 2026-12-29 s-Prashants-MacBook-Pro-f577650c: released to review/ (round 1). check-4 self-tests now fail only for their own defect (only:<ERE>, no .bak); mutations M1-M8 red; p0f-58 filed
- 2026-12-29 s-Prashants-MacBook-Pro-f577650c: released to in-progress/. round 1 FAIL: fix High 1
- 2026-12-29 s-Prashants-MacBook-Pro-f577650c: round 1 FAIL recorded; High 1 fixed test-first (disable-each-check table before: 7 of 11 checks uncaught; after: each check has its own red self-test). Ready for round 2.
- 2026-12-29 s-Prashants-MacBook-Pro-f577650c: released to review/ (round 2). round 1 High 1 fixed: one defect and one anchored message per self-test; every check of defects() has its own red self-test when disabled
- 2026-12-29 s-Prashants-MacBook-Pro-f577650c: round 2 PASS recorded; findings 1-3 (1 Medium, 2 Low) gathered on `p0f-55-lean-review.f1-load-every-list.f1-tag-check-selftest.m1-gathered`. Closing as passed.
- 2026-12-29 s-Prashants-MacBook-Pro-f577650c: released to done/. Passed: round 2 VERDICT: PASS
