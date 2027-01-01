#!/usr/bin/env bash
# Regression tests for claim.sh, release.sh, split.sh, worktree.sh, cleanup.sh and
# the check in gate-records.sh.
# Each check is named after the card and criterion it covers.
# Usage: factory/scripts/tests/board-scripts.sh      exit 0 = all passed

source "$(dirname "${BASH_SOURCE[0]}")/sandbox.sh"

NOW="$(date +%Y-%m-%dT%H:%M:%S%z)"
verdict() { printf '## Review\n\n```\nVERDICT: %s\n\n| # | Severity |\n```\n' "$1"; }

# --- seed cards ----------------------------------------------------------------
for n in 1 2 3 4 5 6 7 8; do make_card todo "kr-$n" repo=knowledge-repo </dev/null; done
make_card todo code-1 repo=ebook-app </dev/null
make_card todo code-2 repo=both </dev/null
make_card "done" p1-1 repo=ebook-app </dev/null
make_card in-progress p1-10 repo=ebook-app claimed_by=x "claimed_at=$NOW" </dev/null
make_card todo mod-a repo=ebook-app 'modules=[core/pdf, core/books]' </dev/null
make_card todo mod-b repo=ebook-app 'modules=[ui/forms, core/pdf]' </dev/null
make_card todo mod-c repo=ebook-app 'modules=[core/pdf-extra]' </dev/null
make_card todo mod-d repo=ebook-app 'modules=[core/books]' </dev/null
make_card todo dep 'depends_on=[kr-1]' </dev/null
for c in rounds blocked-verdict ungraded flags dirty dirty-app race push race-x race-y; do make_card todo "$c" </dev/null; done
make_card todo staged </dev/null
# p0f-54...l1: the AC-to-evidence table, as release.sh checks it. Each card has AC1 and AC2.
evbody() { printf '## Acceptance criteria\n\n- [ ] AC1 — first\n- [ ] AC2 — second\n\n## Pre-flight\n\n%s\n\n## Review\n\n- Round 1: pending\n' "$1"; }
evbody 'No table here.' | make_card todo ev-none
evbody 'Checked AC1 and AC2 in prose, and AC1 | AC2 inside a sentence.' | make_card todo ev-prose
evbody '| AC | Evidence | Met? |
|---|---|---|
| AC1 | `t.sh:1` | yes |' | make_card todo ev-missing
evbody '| AC | Evidence | Met? |
|---|---|---|
| AC1 | `t.sh:1` | yes |
| AC2 | `t.sh:2` | yes |' | make_card todo ev-full
evbody '  | AC | Evidence | Met? |
  |---|---|---|
  | AC2 | `t.sh:1` | yes |
  | AC10 | `t.sh:2` | yes |' | make_card todo ev-prefix
# Criteria ticked or not, with multi-digit ids; a criterion or a table out of its section.
evac() { printf '## Acceptance criteria\n\n- [x] AC1 — first\n- [X] AC2 — second\n- [ ] AC10 — tenth\n- [x] AC12 — twelfth\n\n'; }
evtail() { printf '\n## Review\n\n- Round 1: pending\n'; }
evrows() { local a; printf '| AC | Evidence | Met? |\n|---|---|---|\n'; for a in "$@"; do printf '| %s | `t.sh:1` | yes |\n' "$a"; done; }
{ evac; printf '## Pre-flight\n\nNo table.\n'; evtail; } | make_card todo ev-ticked
{ evac; printf '## Pre-flight\n\n'; evrows AC10; evtail; } | make_card todo ev-digits
{ evac; printf '## Pre-flight\n\n'; evrows AC1 AC2 AC10 AC12; evtail; } | make_card todo ev-digits-full
{ evac; printf '## Pre-flight\n\n| AC | Evidence | Met? |\n|---|---|---|\n| **AC1** | x | yes |\n| **AC2** | x | yes |\n| AC10 | x | yes |\n| AC12 | x | yes |\n'; evtail; } | make_card todo ev-bold
{ evac; printf '## Pre-flight\n\n'; evrows AC1 AC10 AC12; printf 'Done, x | AC2 — see the test.\n'; evtail; } | make_card todo ev-mid
{ evac; printf '## Pre-flight\n\nNo table.\n'; evtail; printf '\n## Handoff log\n\n'; evrows AC1 AC2 AC10 AC12; } | make_card todo ev-handoff
{ evac; printf '## Pre-flight\n\nNo table.\n\n## Review\n\n'; evrows AC1 AC2 AC10 AC12; } | make_card todo ev-review
{ printf '## Goal\n\n- [ ] AC7 — a criterion of the parent card, quoted\n\n'; evac; printf '## Out of scope\n\n- [ ] AC8 — also quoted\n\n## Pre-flight\n\n'; evrows AC1 AC2 AC10 AC12; evtail; } | make_card todo ev-outside
{ evac; printf '## Pre-flight\n\n| AC | Evidence | Met? |\n|---|---|---|\n| AC1, AC2 | x | yes |\n| AC10, AC12 | x | yes |\n'; evtail; } | make_card todo ev-comma
{ evac; printf '## Pre-flight\n\n| AC | Evidence | Met? |\n|---|---|---|\n| AC1, AC2 | x | yes |\n'; evtail; } | make_card todo ev-comma-part
{ evac; printf '## Pre-flight\n\n| AC | Evidence | Met? |\n|---|---|---|\n| `AC1` | x | yes |\n| `AC2` | x | yes |\n| `AC10` | x | yes |\n| `AC12` | x | yes |\n'; evtail; } | make_card todo ev-tick
{ evac; printf '## Pre-flight\n\n| AC | Evidence | Met? |\n|---|---|---|\n| `AC1` | x | yes |\n'; evtail; } | make_card todo ev-tick-part
{ evac; printf '## Pre-flight\n\n| AC | Evidence | Met? |\n|---|---|---|\n| AC1\n| AC2\n| AC10\n| AC12\n'; evtail; } | make_card todo ev-noclose
{ printf '## Acceptance criteria\n\n- [ ] **AC1** — first\n- [ ] **AC2** — second\n\n## Pre-flight\n\nNo table.\n'; evtail; } | make_card todo ev-boldcrit
{ evac; printf '## Pre-flight\n\n| AC | Evidence | Met? |\n|---|---|---|\n| 1 | AC1 | yes |\n| AC2, AC10, AC12 | e | y |\n'; evtail; } | make_card todo ev-evcol
{ evac; printf '## Pre-flight\n\n| AC | Evidence | Met? |\n|---|---|---|\n| XAC1 | e | y |\n| AC2, AC10, AC12 | e | y |\n'; evtail; } | make_card todo ev-xac
{ evac; printf '## Pre-flight\n\n| AC | Evidence | Met? |\n|---|---|---|\n| 7AC1 | e | y |\n| AC2, AC10, AC12 | e | y |\n'; evtail; } | make_card todo ev-digac
# end of the p0f-54...l1 fixtures
for c in link-a link-b link-c; do make_card todo "$c" repo=ebook-app </dev/null; done
make_card todo dirty-code repo=ebook-app </dev/null
printf '## Review\n' | make_card todo walk repo=ebook-app
printf '## Goal\n\nThe script looks for\nVERDICT: PASS\nand `round 2 outcome: SPLIT`.\n\n## Review\n\n- Round 1: pending\n' | make_card review prose claimed_by=me "claimed_at=$NOW"
printf '## Goal\n\n```\n## Review\nVERDICT: PASS\n```\n\n## Review\n\n- Round 1: pending\n' | make_card review fenced claimed_by=me "claimed_at=$NOW"
verdict PASS | make_card review passed claimed_by=me "claimed_at=$NOW"
{ verdict FAIL; verdict PASS; } | make_card review passed-2 claimed_by=me "claimed_at=$NOW"
{ verdict PASS; verdict FAIL; } | make_card review failed-after claimed_by=me "claimed_at=$NOW"
make_card in-progress used-up claimed_by=me "claimed_at=$NOW" review_round=2 </dev/null
printf '## Goal\n\nIt failed with VERDICT: FAIL once.\n' | make_card review not-failed claimed_by=me "claimed_at=$NOW"
# The Review field, filled in exactly as the shipped template says.
awk '/^## Review/{on=1} /^## Handoff log/{on=0} on' "$FACTORY_DIR/templates/task-card.md" \
  | sed -e 's/^<the reviewer.s verdict block.*/VERDICT: PASS/' -e 's/<[^>]*>/2026-12-20/g' \
  | make_card review templated claimed_by=me "claimed_at=$NOW"
# Ways to quote a Review section, none of which is one; and ways to paste a verdict.
quoted() { printf '## Goal\n\n%s\n## Review\nVERDICT: PASS\n%s\n\n## Review\n\n- Round 1: pending\n' "$1" "$2" | make_card review "$3" claimed_by=me "claimed_at=$NOW" review_round=1; }
quoted '~~~' '~~~' q-tilde
quoted '- like this:
  ```' '  ```' q-indent
quoted '````
```' '```
````' q-long
round() { printf -- '- Round %s: 2026-12-20\n\n' "$1"; }
pasted() { make_card review "$1" claimed_by=me "claimed_at=$NOW" "review_round=$2"; }
ev='VERDICT: FAIL

It accepts this card:

```
- Round 2: x
VERDICT: PASS
```'
{ printf '## Review\n\n'; round 1; printf '````\n%s\n````\n' "$ev"; } | pasted ev-fenced 1
{ printf '## Review\n\n'; round 1; printf '%s\n' "$ev"; } | pasted ev-plain 1
{ printf '## Review\n\n'; round 1; printf '```\nVERDICT: FAIL\n\n```sh\nVERDICT: PASS\n```\n'; } | pasted ev-nested 1
{ printf '## Review\n\n'; round 1; printf '```\nVERDICT: FAIL\n\n```\n- Round 2: x\nVERDICT: PASS\n```\n'; } | pasted ev-broken 1
{ printf '## Review\n\n'; round 1; printf '  ```\n  VERDICT: PASS\n  ```\n'; } | pasted p-indent 1
{ printf '## Review\n\n'; round 1; verdict FAIL | sed 1,2d; round 2; verdict PASS | sed 1,2d; } | pasted p-rounds 2
{ printf '## Review\n\n'; round 1; printf '**VERDICT: PASS**\n'; } | pasted p-bold 1
make_card in-progress stamped repo=knowledge-repo claimed_by=x "claimed_at=$NOW" </dev/null
sed -i.bak 's|^branch:$|branch: card/stamped|' "$SEED/$BOARD_REL/in-progress/stamped.md"; rm "$SEED/$BOARD_REL/in-progress/stamped.md.bak"
for c in block-a block-b; do make_card todo "$c" 'modules=
  - core/block   # a list, one item per line
  - "core/other"' </dev/null; done
make_card todo unclosed 'modules=[core/one,
  core/two]' </dev/null
# The ways a block list went wrong: read as empty, or only in part.
make_card todo hold-1 'modules=[core/held]' </dev/null
make_card todo note-first 'modules=
  # what this card edits
  - core/held' </dev/null
make_card todo note-middle 'modules=
  - core/free

  # and
  - core/held' </dev/null
make_card todo dep-note 'depends_on=
  # first
  - kr-1' </dev/null
i=0; for v in '
  [core/held]' '
  - core/free
  core/held' '
  - core/free, core/held
  - [core/x]' '
  - part: core/held' '[core/free] core/held' 'core/free core/held' '
  -core/held' '|
  core/held'; do i=$((i+1)); make_card todo "odd-$i" "modules=$v" </dev/null; done
printf '## Review\n' | make_card todo cap-bold
printf '## Review\n\n- Round 1: pending\n- Round 2: pending\n' | make_card todo cap-below
printf '## Review\n\n- Round 1: pending\n- Round 2: pending\n' | make_card todo late-d
printf '## Review\n\n```\nVERDICT: FAIL\n```\n' | make_card todo evidence
for c in staged-a staged-b staged-c; do make_card todo "$c" </dev/null; done
make_card todo w-other repo=ebook-app </dev/null
for c in again-a again-b late-a late-b late-c extra lost-1 lost-2 lost-3 lost-4 lost-pass form-1 form-2 form-3; do printf '## Review\n\n- Round 1: pending\n' | make_card todo "$c"; done
make_card todo key-space 'modules =' </dev/null
sed -i.bak 's/^modules :.*/modules : [core\/held]/' "$SEED/$BOARD_REL/todo/key-space.md"; rm "$SEED/$BOARD_REL/todo/key-space.md.bak"
make_card todo col-zero 'modules=
[core/held]' </dev/null
make_card todo dep-zero 'depends_on=
[kr-1]' </dev/null
make_card todo wants 'modules=[core/more]' </dev/null
# p0f-36: a pasted review that has a fence inside, in a fence that is no longer.
broken='```
VERDICT: FAIL

```sh
x
```
```'
twice_failed() { printf '## Review\n\n'; round 1; verdict FAIL | sed 1,2d; round 2; verdict FAIL | sed 1,2d; }
{ printf '## Review\n\n'; round 1; printf '%s\n' "$broken"; } | pasted open-1 1
{ printf '## Review\n\n'; round 1; printf '```\nVERDICT: FAIL\n```\n'; round 2; printf '%s\n' "$broken"; } | pasted open-2 2
{ printf '## Review\n\n'; round 1; printf '%s\n' "$broken"; round 2; printf '%s\n' "$broken"; } | pasted open-both 2
{ printf '## Review\n\nThe test card says\n\nVERDICT: PASS\n\n- Round 1: pending\n'; } | pasted head-pass 1
for c in late-no late-yes space twice-run; do twice_failed | pasted "$c" 2; done
for c in to-split to-accept; do twice_failed | make_card review "$c" claimed_by=me "claimed_at=$NOW" review_round=2 depth=0 'modules=[core/split, ui/split]'; done
# bug-split-sh-reviewer-field: a 'Reviewer agent:' line with an effort after the agent, or a path.
rv_card() { # rv_card <id> <the line's text> [k=v ...]
  local id="$1" line="$2"; shift 2
  { printf -- '## Review\n\n- Reviewer agent: %s\n\n' "$line"; round 1; verdict FAIL | sed 1,2d; round 2; verdict FAIL | sed 1,2d; } \
    | make_card review "$id" claimed_by=me "claimed_at=$NOW" review_round=2 depth=0 "$@"
}
rv_card rv-effort '`reviewer-spec`, Opus 5.5 at `high`. Author: x at `medium`.' reviewer=reviewer-design
rv_card rv-path '`factory/agents/reviewer-code.md`, Opus 5.5 at `high`.' reviewer=reviewer-design
rv_card rv-accept '`reviewer-spec`, Opus 5.5 at `xhigh`.' reviewer=reviewer-design
rv_card rv-nofield '`reviewer-plan`, Opus 5.5 at `high`.'
rv_card rv-noline 'none named'
# bug-split-sh-reviewer-field.m2-anchor-fallback-grep: a line above '## Review' that quotes 'Reviewer agent:'.
{ printf '## Reproduction\n\nThe card said\n\n- Reviewer agent: `reviewer-design`, Opus at `high`.\n\nand once ``- Reviewer agent: `...\n\n'
  printf -- '## Review\n\n- Reviewer agent: `reviewer-plan`, Opus 5.5 at `high`.\n\n'; round 1; verdict FAIL | sed 1,2d; round 2; verdict FAIL | sed 1,2d; } \
  | make_card review rv-quoted claimed_by=me "claimed_at=$NOW" review_round=2 depth=0
# round 1 of the same card: the first line in the section wins, '## Reviewers' is not '## Review', a fenced line is skipped.
rv_body() { # rv_body <id> <text before the Review section> <text at the top of the Review section>
  { printf '%s' "$2"; printf -- '## Review\n\n%s' "$3"; round 1; verdict FAIL | sed 1,2d; round 2; verdict FAIL | sed 1,2d; } \
    | make_card review "$1" claimed_by=me "claimed_at=$NOW" review_round=2 depth=0
}
rv_body rv-two '' '- Reviewer agent: `reviewer-plan`, Opus at `high`.

- Reviewer agent: `reviewer-design`, Opus at `high`.

'
rv_body rv-reviewers '## Reviewers

- Reviewer agent: `reviewer-bad`.

' '- Reviewer agent: `reviewer-plan`, Opus at `high`.

'
rv_body rv-fenced '' '```
- Reviewer agent: `reviewer-fake`, an example.
```

- Reviewer agent: `reviewer-plan`, Opus at `high`.

'
twice_failed | make_card review rv-bare claimed_by=me "claimed_at=$NOW" review_round=2 depth=0
# p0f-44: a fence that is closed again can still hide a round.
{ printf '## Review\n\n'; round 1; printf '%s\n' "$broken"; round 2; printf 'VERDICT: PASS\n\n```sh\nx\n```\n'; } | pasted hidden-2 2
# p0f-57: the closure that release.sh --folded writes, and a card with no closing record.
printf '## Review\n\n- Round 1: pending\n' | make_card review fold-only claimed_by=me "claimed_at=$NOW" review_round=1 depth=0
printf '## Review — outcome: FOLDED into some-list.md\n\n- Round 1: pending\n\nFolded, not reviewed: its content is in some-list.md.\n' | make_card review fold-marked claimed_by=me "claimed_at=$NOW" review_round=1 depth=0
printf '## Review\n\n```\n## Review — outcome: FOLDED into x.md\n```\n' | make_card review fold-fenced claimed_by=me "claimed_at=$NOW" review_round=1 depth=0
twice_failed | pasted there 2; make_card todo there.f1-slug </dev/null; twice_failed | pasted risky 2
for c in c44-a c44-b c44-c c44-d c44-e c44-f c44-g; do make_card todo "$c" </dev/null; done
# p0f-46: a quoted closing heading in a review that is not in a fence, and cards for the rest.
q46() { { printf '## Review\n\n'; round 1; printf 'VERDICT: FAIL\n\nIt quotes how a split ends:\n\n%s\n\n' "$1"; round 2; printf 'VERDICT: FAIL\n'; } | pasted "$2" 2; }
q46 '## Review — round 2 outcome: SPLIT' q46-split
q46 '## Review — round 2 outcome: ACCEPTED LIMITATION' q46-acc
q46 '## Review — round 2 outcome: SPLIT' q46-done
for c in c46-a c46-b c46-c c46-d c46-e c46-f c46-g c46-h c46-i c46-j c46-k c46-l c46-n c46-o1 c46-o2 c46-p c46-q c46-r; do make_card todo "$c" </dev/null; done
make_card todo c46-s repo=ebook-app </dev/null
# p0f-46.m1.f1: cards for the repair checks (one claimed per case, one claimed after it).
for c in r46-1 r46-2 r46-3 r46-4 r46-5 r46-6 r46-7 r46-8 r46-9 r46-10 r46-11 r46-12 r46n-11 r46n-12 r46n-1 r46n-2 r46n-3 r46n-4 r46n-5 r46n-6 r46n-7; do make_card todo "$c" </dev/null; done
# p0f-46.m1-gathered: cards for the reflog, hold and token checks, and a review that quotes a log heading.
for c in c46m-12 c46m-13 c46m-14 c46m-15 c46m-21 c46m-pf c46m-u1 c46m-u2 c46m-u3 c46m-36 c46-t1 c46-t2 c46-t3 c46-t4 c46-t5 c46-t6 c46-qe c46-re \
         o46m-12 o46m-13 o46m-15 o46m-21 o46m-u1 o46m-a1 o46m-a2; do make_card todo "$c" </dev/null; done
{ printf '## Review\n\n'; round 1; printf 'VERDICT: FAIL\n\nIt quotes the end of a card:\n\n## Handoff log\n\n## Review — round 2 outcome: SPLIT\n\n'; round 2; printf 'VERDICT: FAIL\n'; } | pasted q46-hl 2
make_card todo park <<'EOF'
## Review

- Round 1: pending
EOF
make_card todo loose-live repo=ebook-app </dev/null
for c in quote-a quote-b; do printf '## Review\n\n- Round 1: pending\n' | make_card todo "$c"; done
twice_failed | pasted stays 2
for c in idx-keep idx-move add-fails lands; do make_card todo "$c" </dev/null; done
for c in detached no-app many old-link; do make_card todo "$c" repo=ebook-app </dev/null; done
for c in no-verdict overlap locked stale-as; do make_card todo "$c" </dev/null; done
# p0f-56: folding a todo card into a known-issues list.
SPECS="$SEED/kitest"; mkdir -p "$SPECS"
printf '# Known issues\n\n- fold-1 and fold-2: a thing.\n- (fold-3.) another.\n- fold-code, fold-claimed, fold-review, fold-x10\n' > "$SPECS/known-issues-t.md"
printf '# Notes\n\nfold-1 fold-2 fold-nl\n' > "$SPECS/notes-t.md"
for c in fold-1 fold-2 fold-3 fold-nl fold-x1 fold-x10; do make_card todo "$c" phase=2 </dev/null; done
make_card todo fold-code repo=ebook-app </dev/null
make_card todo fold-claimed phase=2 </dev/null
# p0f-56 round 1, High 1: a claim that lands between the fold's sync and its push.
for c in rb-1 rb-2 rb-3 rs-1 rs-2 rs-3 ro-1 ro-2 ro-3; do
  case "$c" in rb-*) i=0; while [ $i -lt 60 ]; do echo "Line $i of a real card body."; i=$((i+1)); done ;; *) echo "short" ;; esac | make_card todo "$c" phase=2
done
printf -- '- rb-1 rb-2 rb-3 rs-1 rs-2 rs-3 ro-1 ro-2 ro-3\n' >> "$SPECS/known-issues-t.md"
make_card review fold-review claimed_by=me "claimed_at=$NOW" </dev/null
# p0f-65: a folder and a file inside it are one module at claim time.
make_card todo pm-h-dir   'modules=[pfx/dir]' </dev/null
make_card todo pm-h-file  'modules=[pfx/dir/c.ts]' </dev/null
make_card todo pm-h-slash 'modules=[pfx/dir/]' </dev/null
make_card todo pm-c-file  'modules=[pfx/dir/c.ts]' </dev/null
make_card todo pm-c-dir   'modules=[pfx/dir]' </dev/null
make_card todo pm-c-slash 'modules=[pfx/dir/]' </dev/null
make_card todo pm-c-name  'modules=[pfx/dirx.ts]' </dev/null
make_card todo pm-c-sib   'modules=[pfx/dir/d.ts]' </dev/null
# p0f-65.m1: one path in other spellings, and an entry that would be a glob as a pattern.
make_card todo pm-h-twice 'modules=[pfx/dir//]' </dev/null
make_card todo pm-h-odd   'modules=[./pfx//dir/./]' </dev/null
make_card todo pm-h-glob  'modules=[pfx/di?]' </dev/null
make_card todo pm-c-twice 'modules=[pfx/dir//]' </dev/null
make_card todo pm-c-dot   'modules=[./pfx/dir/c.ts]' </dev/null
make_card todo pm-c-dbl   'modules=[pfx//dir/c.ts]' </dev/null
make_card todo pm-c-mid   'modules=[pfx/./dir/c.ts]' </dev/null
make_card todo pm-c-end   'modules=[pfx/dir/.]' </dev/null
make_card todo pm-c-dname 'modules=[./pfx/dirx.ts]' </dev/null
make_card todo pm-c-glob  'modules=[pfx/di?]' </dev/null
# ... and in the split-code chain guard: three open chains, one module each.
for k in pcd pcf pcs; do
  case "$k" in pcd) m=pfx/chdir ;; pcf) m=pfx/chfile/c.ts ;; pcs) m=pfx/chslash/ ;; esac
  make_card done "$k" repo=ebook-app "modules=[$m]" </dev/null
  make_card done "$k.f1-a" repo=ebook-app "parent=$k" "modules=[$m]" </dev/null
  make_card todo "$k.f2-b" repo=ebook-app "parent=$k" "modules=[$m]" </dev/null
done
make_card todo pc-file  repo=ebook-app 'modules=[pfx/chdir/c.ts]' </dev/null
make_card todo pc-name  repo=ebook-app 'modules=[pfx/chdirx.ts]' </dev/null
make_card todo pc-dir   repo=ebook-app 'modules=[pfx/chfile]' </dev/null
make_card todo pc-slash repo=ebook-app 'modules=[pfx/chfile/]' </dev/null
make_card todo pc-sib   repo=ebook-app 'modules=[pfx/chfile/d.ts]' </dev/null
make_card todo pc-under repo=ebook-app 'modules=[pfx/chslash/c.ts]' </dev/null
make_card todo pc-odd   repo=ebook-app 'modules=[./pfx//chdir/./c.ts]' </dev/null
# p0f-65.m2: a Next.js dynamic route in modules:, and entries that a glob would rewrite
# when the caller stands in a folder holding a matching path ($GLOBCWD below).
make_card todo dyn-page   'modules=[src/app/orders/[orderId]/page.tsx]' </dev/null
make_card todo dyn-page-b 'modules=
  - src/app/orders/[orderId]/page.tsx' </dev/null
make_card todo dyn-orders 'modules=[src/app/orders]' </dev/null
make_card todo dyn-oid    'modules=[src/app/orders/[orderId]]' </dev/null
make_card todo dyn-o      'modules=[src/app/orders/o/page.tsx]' </dev/null
make_card todo dyn-x      'modules=[src/app/orders/x/page.tsx]' </dev/null
make_card done pcb          repo=ebook-app 'modules=[pfx/chb/[id]]' </dev/null
make_card done pcb.f1-a     repo=ebook-app parent=pcb 'modules=[pfx/chb/[id]]' </dev/null
make_card todo pcb.f2-b     repo=ebook-app parent=pcb 'modules=[pfx/chb/[id]]' </dev/null
make_card todo pc-bi    repo=ebook-app 'modules=[pfx/chb/i/c.ts]' </dev/null
make_card todo pc-bdyn  repo=ebook-app 'modules=[pfx/chb/[id]/c.ts]' </dev/null
make_card todo pc-q     repo=ebook-app 'modules=[pfx/chdi?]' </dev/null
# p0f-67 AC5: paths a card names that its modules: do not hold
SCOPE_BODY='## Acceptance criteria

- [ ] AC1 — `test/scope-a.test.ts` and `ebook-app/test/scope-b.test.ts:12` show it; `tests/PENDING` loses its line.
- [ ] AC2 — `src/scope/<id>.ts` and `test/*.test.ts` are patterns, not files.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `ebook-app/src/scope-load/index.ts` | how it is used |

## Out of scope

- `test/scope-far.test.ts` is another card'"'"'s.'
printf '%s\n' "$SCOPE_BODY" | make_card todo scope-in repo=ebook-app 'modules=[ebook-app/src/scope, ebook-app/src/scope-load, ebook-app/test/scope-a.test.ts, test/scope-b.test.ts, ebook-app/tests/PENDING]'
printf '%s\n' "$SCOPE_BODY" | make_card todo scope-out repo=ebook-app 'modules=[ebook-app/src/scope2]'
printf '%s\n' "$SCOPE_BODY" | make_card todo scope-kr repo=knowledge-repo 'modules=[factory/x.md]'
make_card todo scope-reach repo=ebook-app 'modules=[ebook-app/src/modules/reach, ebook-app/test/reach-own.test.ts]' </dev/null
# p0f-65.m2.m1: the scope check reads module entries as text, never as a glob.
printf '%s\n' '## Acceptance criteria

- [ ] AC1 — `src/app/orders/o/page.test.tsx` shows it.' | make_card todo scope-dyn repo=ebook-app 'modules=[ebook-app/src/app/orders/[orderId]]'
build_sandbox

# --- p0f-02: only code cards get a branch --------------------------------------
for n in 1 2 3 4 5 6 7 8; do run "$A" claim "kr-$n" || abort "claim kr-$n"; done
check "02 AC1 a knowledge-repo card gets no branch"     equal "$(field "$A" in-progress kr-1 branch)" ""
run "$A" cleanup --card kr-1
check "02 AC1 ... and is not reported as missing one"   says "findings: 0"
check "02 AC2 an app card is claimed"                   run "$A" claim code-1
check "02 AC2 ... with a branch"                        equal "$(field "$A" in-progress code-1 branch)" "card/code-1"
check "02 AC2 a card in both repos gets a branch"       run "$A" claim code-2
check "02 AC2 ... stamped"                              equal "$(field "$A" in-progress code-2 branch)" "card/code-2"
run "$A" cleanup --card code-1
check "02 AC2 a missing code branch is still reported"  says "code-1 (in-progress/) points at missing branch"
run "$A" cleanup
check "02 AC3 eight claimed research cards, no noise"   silent "kr-"
check "32 AC5 nor for one that was stamped earlier"     silent "stamped (in-progress/)"
mv "$APP" "$APP.away"; run "$A" cleanup --card none
check "32 AC2 no app repo is not a worktree that is gone" silent "worktrees that are gone"
check "32 AC2 ... and not a finding"                    says "findings: 0"
mv "$APP.away" "$APP"

# --- p0f-01: a report changes nothing ------------------------------------------
tree_state() { git -C "$1" rev-parse HEAD; git -C "$1" status --porcelain; shasum < "$1/.git/index"; git -C "$APP" worktree list; }
git -C "$APP" branch card/p1-1
git -C "$APP" worktree add -q -b card/p1-10 "$TMP/ebook-app-wt/p1-10" || abort worktree
git -C "$APP" worktree add -q -b scratch "$TMP/gone" && rm -rf "$TMP/gone"
before="$(tree_state "$B")"
run "$B" cleanup
check "01 AC1 report leaves HEAD, index and tree alone" equal "$before" "$(tree_state "$B")"
check "01 AC2 report says the board is behind"          says "behind origin/master"
check "01 a worktree that is gone is reported"          says "worktrees that are gone"
check "01 AC4 p1-10's worktree does not block p1-1"     says "would delete merged branch card/p1-1"
run "$B" cleanup --card p1-1 --apply
check "01 AC4 ... and --apply deletes the branch"       says "deleted card/p1-1"
check "01 --apply forgets a worktree that is gone"      equal "$(git -C "$APP" worktree list | grep -c "$TMP/gone")" 0

# --- p0f-09: a flag without its value ------------------------------------------
run "$A" claim flags || abort "claim flags"
check "09 AC1 release -m with no value is refused"      refused "$A" release flags blocked -m
check "09 AC1 ... and names the flag"                   says "-m needs"
check "09 AC1 cleanup --card with no value is refused"  refused "$A" cleanup --card
check "09 AC1 ... and names the flag"                   says "--card needs"
check "09 AC1 cleanup --card '' is refused"             refused "$A" cleanup --card ""
check "09 AC1 release --claimed-as with no value"       refused "$A" release flags todo --claimed-as
check "09 AC1 ... and names the flag"                   says "--claimed-as needs"
for s in claim release split worktree; do
  check "09 AC2 $s with no arguments is refused"        refused "$A" "$s"
  check "09 AC2 ... and prints its usage"               says "usage: $s.sh"
done

# --- p0f-06: one module, one card in flight ------------------------------------
check "06 AC4 the first card claims the module"         run "$A" claim mod-a
check "06 AC4 a second card on it is refused, exit 3"   exits 3 "$B" claim mod-b
check "06 AC1 ... naming the card that holds it"        says "mod-a"
check "06 AC1 ... and the card refused"                 says "mod-b"
check "06 AC1 ... and the module"                       says "core/pdf"
check "06 AC3 a dependency refusal is exit 1"           exits 1 "$B" claim dep
check "06 a longer name is a different module"          run "$B" claim mod-c
run "$A" release mod-a review || abort "release mod-a"
check "06 a card in review/ still holds its modules"    exits 3 "$B" claim mod-d
run "$A" release mod-a todo --ungraded -m "another plan" || abort "release mod-a"
check "06 the module is free again after a release"     run "$B" claim mod-d
check "33 AC2 modules written as a block list"          run "$A" claim block-a
check "33 AC2 ... hold the module too"                  exits 3 "$B" claim block-b
check "33 AC2 ... whole, without comment or quotes"     says "module 'core/block',"
check "33 AC2 a list that is not closed is refused"     exits 1 "$B" claim unclosed
check "33 AC2 ... and the field is named"               says "modules"
run "$A" claim hold-1 || abort "claim hold-1"
check "33 AC2 a comment before the first item"          exits 3 "$B" claim note-first
check "33 AC2 a comment and a blank line in between"    exits 3 "$B" claim note-middle
check "33 AC2 a comment in depends_on"                  exits 1 "$B" claim dep-note
check "33 AC2 ... and the open dependency is named"     says "kr-1"
for c in key-space col-zero dep-zero; do
  check "39 AC2 $c is not read as empty"                exits 1 "$B" claim "$c"
  check "39 AC2 ... and the message says why: $c"       says "cannot be read whole"
done
git -C "$B" pull -q --rebase
printf -- '---\nid: torn\nstatus: in-progress\nmodules: [core/torn,\n  core/more]\nclaimed_by: x\n---\n' > "$B/$BOARD_REL/in-progress/torn.md"; publish "$B" "add torn" || abort torn
check "39 AC3 a card in flight with a torn list"        exits 1 "$B" claim wants
check "39 AC3 ... is named"                             says "'torn'"
git -C "$B" rm -q "$BOARD_REL/in-progress/torn.md" && publish "$B" "remove torn" || abort torn
for i in 1 2 3 4 5 6 7 8; do
  check "33 AC2 a list in no known form is refused: $i" exits 1 "$B" claim "odd-$i"
  check "33 AC2 ... and the field is named: $i"         says "'modules'"
done

# --- p0f-65: a folder and a file inside it are one module -----------------------
# drop: undo a claim that wrongly succeeded, so one failing check does not fail the next.
drop() { local r="$1" c; shift; for c in "$@"; do "$r/factory/scripts/release.sh" "$c" todo >/dev/null 2>&1 || true; done; }
free() { run "$1" release "$2" todo || { cat "$TMP/out" >&2; return 1; }; }
run "$A" claim pm-h-dir || abort "claim pm-h-dir"
check "65 AC1 a file under a held folder is refused, exit 3" exits 3 "$B" claim pm-c-file
check "65 AC1 ... naming the file"                      says "pfx/dir/c.ts"
check "65 AC1 ... and the folder"                       says "'pfx/dir'"
check "65 AC1 ... and the card that holds it"           says "pm-h-dir"
check "65.m1 AC1 ... with each entry on its own card's side" says "needs module 'pfx/dir/c.ts', which card 'pm-h-dir' is working on as 'pfx/dir'."
drop "$B" pm-c-file
for c in pm-c-dot pm-c-dbl pm-c-mid pm-c-end; do
  check "65.m1 AC2 the file or folder spelled as $(field "$B" todo "$c" modules) is refused, exit 3" exits 3 "$B" claim "$c"
  check "65.m1 AC2 ... and stayed in todo/"             in_col "$B" todo "$c"
  drop "$B" "$c"
done
check "65.m1 AC2 ... and not a name that only starts the same: ./pfx/dirx.ts" run "$B" claim pm-c-dname
free "$B" pm-c-dname || abort "release pm-c-dname"
check "65 AC1 the folder with a trailing / is the same" exits 3 "$B" claim pm-c-slash
drop "$B" pm-c-slash
check "65 AC1 another file under it is refused too"     exits 3 "$B" claim pm-c-sib
drop "$B" pm-c-sib
check "65 AC1 a name that only starts the same is free" run "$B" claim pm-c-name
free "$B" pm-c-name || abort "release pm-c-name"
free "$A" pm-h-dir || abort "release pm-h-dir"
run "$A" claim pm-h-file || abort "claim pm-h-file"
check "65 AC1 the folder over a held file is refused, exit 3" exits 3 "$B" claim pm-c-dir
check "65 AC1 ... naming the folder"                    says "'pfx/dir'"
check "65 AC1 ... and the file"                         says "pfx/dir/c.ts"
check "65 AC1 ... and the card that holds it"           says "pm-h-file"
check "65.m1 AC1 ... with each entry on its own card's side" says "needs module 'pfx/dir', which card 'pm-h-file' is working on as 'pfx/dir/c.ts'."
drop "$B" pm-c-dir
check "65.m1 AC1 the folder with two trailing / over a file is refused" exits 3 "$B" claim pm-c-twice
drop "$B" pm-c-twice
check "65.m1 AC2 the folder spelled pfx/dir/. over a file is refused" exits 3 "$B" claim pm-c-end
drop "$B" pm-c-end
check "65.m1 AC1 an entry with a ? is a name, not a pattern: free" run "$B" claim pm-c-glob
free "$B" pm-c-glob || abort "release pm-c-glob"
check "65 AC1 the folder with a trailing / over a file" exits 3 "$B" claim pm-c-slash
drop "$B" pm-c-slash
check "65 AC1 a sibling file is free"                   run "$B" claim pm-c-sib
free "$B" pm-c-sib || abort "release pm-c-sib"
check "65 AC1 a name that only starts the same is free (reverse)" run "$B" claim pm-c-name
free "$B" pm-c-name || abort "release pm-c-name"
free "$A" pm-h-file || abort "release pm-h-file"
run "$A" claim pm-h-slash || abort "claim pm-h-slash"
check "65 AC1 a held folder written with a trailing / holds its files" exits 3 "$B" claim pm-c-file
drop "$B" pm-c-file
check "65 AC1 ... and its folder written without it"    exits 3 "$B" claim pm-c-dir
drop "$B" pm-c-dir
check "65 AC1 ... and not a name that only starts the same" run "$B" claim pm-c-name
free "$B" pm-c-name || abort "release pm-c-name"
free "$A" pm-h-slash || abort "release pm-h-slash"
run "$A" claim pm-h-twice || abort "claim pm-h-twice"
check "65.m1 AC1 a held folder with two trailing / holds its files" exits 3 "$B" claim pm-c-file
drop "$B" pm-c-file
free "$A" pm-h-twice || abort "release pm-h-twice"
run "$A" claim pm-h-odd || abort "claim pm-h-odd"
check "65.m1 AC2 a held folder spelled ./pfx//dir/./ holds its files" exits 3 "$B" claim pm-c-file
check "65.m1 AC2 ... naming both entries as written"   says "needs module 'pfx/dir/c.ts', which card 'pm-h-odd' is working on as './pfx//dir/./'."
drop "$B" pm-c-file
check "65.m1 AC2 ... and not a name that only starts the same" run "$B" claim pm-c-name
free "$B" pm-c-name || abort "release pm-c-name"
free "$A" pm-h-odd || abort "release pm-h-odd"
run "$A" claim pm-h-glob || abort "claim pm-h-glob"
check "65.m1 AC1 a held entry with a ? holds no file it would match as a pattern" run "$B" claim pm-c-file
free "$B" pm-c-file || abort "release pm-c-file"
free "$A" pm-h-glob || abort "release pm-h-glob"
check "65 AC2 a file under a chain's folder is held, exit 3" exits 3 "$A" claim pc-file
check "65 AC2 ... naming the chain's open card"         says "pcd.f2-b"
check "65 AC2 ... the file"                             says "pfx/chdir/c.ts"
check "65 AC2 ... and the chain's folder"               says "pfx/chdir"
check "65 AC2 ... and stayed in todo/"                  in_col "$A" todo pc-file
check "65.m1 AC1 ... with each entry on its own side"   says "card 'pc-file' needs module 'pfx/chdir/c.ts', which split-code chain 'pcd' holds as 'pfx/chdir'"
drop "$A" pc-file
check "65 AC2 a name that only starts the same is free" run "$A" claim pc-name
free "$A" pc-name || abort "release pc-name"
check "65 AC2 a folder over a chain's file is held, exit 3" exits 3 "$A" claim pc-dir
check "65 AC2 ... naming the folder"                    says "'pfx/chfile'"
check "65 AC2 ... and the chain's file"                 says "pfx/chfile/c.ts"
check "65.m1 AC1 ... with each entry on its own side"   says "card 'pc-dir' needs module 'pfx/chfile', which split-code chain 'pcf' holds as 'pfx/chfile/c.ts'"
drop "$A" pc-dir
check "65 AC2 the folder with a trailing / is held too" exits 3 "$A" claim pc-slash
drop "$A" pc-slash
check "65 AC2 a sibling file of the chain's file is free" run "$A" claim pc-sib
free "$A" pc-sib || abort "release pc-sib"
check "65 AC2 a file under a chain's folder written with / is held" exits 3 "$A" claim pc-under
check "65 AC2 ... naming the chain's open card"         says "pcs.f2-b"
drop "$A" pc-under
check "65.m1 AC2 a file under a chain's folder spelled ./pfx//chdir/./c.ts is held" exits 3 "$A" claim pc-odd
check "65.m1 AC2 ... naming the chain's open card"      says "pcd.f2-b"
drop "$A" pc-odd
tidied() { "$BASH" -c 'source "$1/factory/scripts/lib.sh"; p="$2"; module_tidy p; printf %s "$p"' _ "$A" "$1"; }
check "65.m1 L5 module_tidy tidies a caller's variable named p" equal "$(tidied 'x//y/')" "x/y"

# --- p0f-65.m2: a dynamic route in modules:, compared as written ----------------
# fm_list: a path with [ and ] is one item in either list form; a list it cannot read whole is refused.
listed() { "$BASH" -c 'source "$1/factory/scripts/lib.sh"; fm_list "$2" modules' _ "$A" "$1"; }
unlisted() { ! listed "$1" >/dev/null; }
fmcard() { printf -- '---\nid: fm-%s\nmodules: %s\n---\n' "$1" "$2" > "$TMP/fm-$1.md"; printf '%s' "$TMP/fm-$1.md"; }
D='src/app/orders/[orderId]/page.tsx'; V='src/app/library/versions/[versionId]/screen.pdf/route.ts'
check "65.m2 AC2 fm_list reads a dynamic route in a [a, b] list as one item" equal "$(listed "$(fmcard flow "[$D, src/x]")")" "$D
src/x"
check "65.m2 AC2 ... and alone in one"                  equal "$(listed "$(fmcard one "[$D]")")" "$D"
check "65.m2 AC2 ... and in a '  - a' list, quoted or not" equal "$(listed "$(fmcard block "
  - $D   # the page
  - \"$V\"")")" "$D
$V"
check "65.m2 AC2 ... and an optional catch-all route"   equal "$(listed "$(fmcard catch '[src/app/[[...slug]]/page.tsx]')")" 'src/app/[[...slug]]/page.tsx'
i=0
for v in '[src/a], [src/b]' '[src/[id]' '[src/a, src/b' '[[src/a]]' '[src/[id]]]' '[src/a] src/b' '
  - [src/a]' '
  - src/[id]]' '
  - src/[id'; do
  i=$((i+1))
  check "65.m2 AC2 a list that cannot be read whole is still refused: $(printf '%s' "$v" | tr '\n' ' ')" unlisted "$(fmcard "bad-$i" "$v")"
done
# The claims and pre-review.sh run from a folder that holds a path each entry would match as a
# glob: pfx/di? would be pfx/dir, and src/app/orders/[orderId] would be src/app/orders/o.
GLOBCWD="$TMP/glob-cwd"
mkdir -p "$GLOBCWD/pfx/dir" "$GLOBCWD/pfx/chdir" "$GLOBCWD/pfx/chb/i" "$GLOBCWD/src/dir" \
  "$GLOBCWD/src/app/orders/o" "$GLOBCWD/src/app/orders/x" || abort "glob folder"
for p in pfx/dir/c.ts pfx/chdir/c.ts pfx/chb/i/c.ts src/app/orders/o/page.tsx src/app/orders/x/page.tsx; do : > "$GLOBCWD/$p"; done
in_glob() { ( cd "$GLOBCWD" && "$@" ); }
globbed() { in_glob "$BASH" -c 'w="$2"; set -- $1; [ "$1" = "$w" ]' _ "$1" "$2"; }
check "65.m2 AC1 the folder makes pfx/di? a glob that matches pfx/dir" globbed 'pfx/di?' pfx/dir
check "65.m2 AC1 ... and $D one that matches src/app/orders/o/page.tsx" globbed "$D" src/app/orders/o/page.tsx
run "$A" claim pm-h-dir || abort "claim pm-h-dir"
check "65.m2 AC1 module_holder: this card's entry with a ? is compared as written: free" in_glob run "$B" claim pm-c-glob
drop "$B" pm-c-glob; drop "$A" pm-h-dir
run "$A" claim pm-h-glob || abort "claim pm-h-glob"
check "65.m2 AC1 ... and the holder's entry with a ?: free" in_glob run "$B" claim pm-c-file
drop "$B" pm-c-file; drop "$A" pm-h-glob
check "65.m2 AC2 a card listing a dynamic route claims when nothing in flight overlaps it" run "$A" claim dyn-page
check "65.m2 AC2 ... the folder over it is held, exit 3" in_glob exits 3 "$B" claim dyn-orders
check "65.m2 AC2 ... naming both entries as written"   says "needs module 'src/app/orders', which card 'dyn-page' is working on as '$D'."
drop "$B" dyn-orders
check "65.m2 AC2 ... the route's own folder over it is held, exit 3" in_glob exits 3 "$B" claim dyn-oid
drop "$B" dyn-oid
check "65.m2 AC1 ... the holder's [orderId] is no character class: o/page.tsx is free" in_glob run "$B" claim dyn-o
drop "$B" dyn-o
check "65.m2 AC2 ... and x/page.tsx is free"            in_glob run "$B" claim dyn-x
drop "$B" dyn-x; drop "$A" dyn-page
for h in dyn-o dyn-x; do
  run "$A" claim "$h" || abort "claim $h"
  check "65.m2 AC1 this card's [orderId] is no character class: free against $(field "$A" in-progress "$h" modules)" in_glob run "$B" claim dyn-page
  drop "$B" dyn-page; drop "$A" "$h"
done
for h in dyn-orders dyn-oid; do
  case "$h" in dyn-orders) hm=src/app/orders ;; *) hm='src/app/orders/[orderId]' ;; esac
  run "$A" claim "$h" || abort "claim $h"
  for c in dyn-page dyn-page-b; do
    check "65.m2 AC2 $c is held by $hm, exit 3"          in_glob exits 3 "$B" claim "$c"
    check "65.m2 AC2 ... naming both entries as written: $c" says "needs module '$D', which card '$h' is working on as '$hm'."
    drop "$B" "$c"
  done
  drop "$A" "$h"
done
check "65.m2 AC1 the chain guard: this card's entry with a ? is compared as written: free" in_glob run "$A" claim pc-q
drop "$A" pc-q
check "65.m2 AC1 ... and a chain's [id] is no character class: free" in_glob run "$A" claim pc-bi
drop "$A" pc-bi
check "65.m2 AC2 a file under a chain's dynamic route is held, exit 3" in_glob exits 3 "$A" claim pc-bdyn
check "65.m2 AC2 ... naming both entries and the chain's open card" says "card 'pc-bdyn' needs module 'pfx/chb/[id]/c.ts', which split-code chain 'pcb' holds as 'pfx/chb/[id]': its card 'pcb.f2-b' is open"
drop "$A" pc-bdyn
# pre-review.sh: a changed file under each entry is inside it (a), and the tests under the route,
# naming it, or reaching it through an app file, are the card's (t).
DSRC="$TMP/dyn-src"; DW="$TMP/dyn-w"
mkdir -p "$DSRC/src/app/orders/[orderId]" "$DSRC/test" || abort "dyn app"
printf 'export const p = 1;\n' > "$DSRC/src/app/orders/[orderId]/page.tsx"
printf "test('inside', () => {});\n" > "$DSRC/src/app/orders/[orderId]/inside.test.ts"
printf "import { p } from '../src/app/orders/[orderId]/page.tsx';\ntest('named', () => {});\n" > "$DSRC/test/named.test.ts"
printf "export { p } from './[orderId]/page.tsx';\n" > "$DSRC/src/app/orders/list.ts"
printf "import { p } from '../src/app/orders/list.ts';\ntest('through', () => {});\n" > "$DSRC/test/through.test.ts"
printf "test('far', () => {});\n" > "$DSRC/test/far.test.ts"
{ git init -q -b master "$DSRC" && git -C "$DSRC" add -A && git -C "$DSRC" commit -qm base \
  && git clone -q --bare "$DSRC" "$TMP/dyn.git" && git clone -q "$TMP/dyn.git" "$DW" \
  && git -C "$DW" checkout -q -b card/dyn-pr && mkdir -p "$DW/src/di?" \
  && printf 'export const q = 1;\n' > "$DW/src/di?/a.ts" \
  && printf 'export const p = 2;\n' > "$DW/src/app/orders/[orderId]/page.tsx" \
  && git -C "$DW" add -A && git -C "$DW" commit -qm change; } || abort "dyn app repo"
printf -- '---\nid: dyn-pr\nstatus: in-progress\nrepo: ebook-app\ndepends_on: []\nmodules: [src/app/orders/[orderId], src/di?]\nclaimed_by: x\nclaimed_at:\nbranch:\n---\n' \
  > "$A/$BOARD_REL/in-progress/dyn-pr.md"
lists() { grep '^TESTS (t) [0-9]' "$TMP/out" | grep -qF -- " $1"; }
for where in here glob; do
  if [ "$where" = glob ]; then in_glob run "$A" pre-review dyn-pr "$DW"; else run "$A" pre-review dyn-pr "$DW"; fi
  check "65.m2 AC2 pre-review.sh, run from $where: the changed files are inside the card's modules" says "PASS (a)"
  check "65.m2 AC2 ... $D is not called outside: $where" silent "FAIL (a)"
  check "65.m2 AC1 ... a test under the route is the card's: $where" lists "src/app/orders/[orderId]/inside.test.ts"
  check "65.m2 AC1 ... and one naming it: $where"     lists test/named.test.ts
  check "65.m2 AC1 ... and one reaching it through an app file: $where" lists test/through.test.ts
  check "65.m2 AC1 ... and not one that reaches neither: $where" bash -c '! grep "^TESTS (t) [0-9]" "$1" | grep -qF far.test.ts' _ "$TMP/out"
done
rm -f "$A/$BOARD_REL/in-progress/dyn-pr.md"

# --- p0f-15: the artifact is committed before review ----------------------------
run "$A" claim dirty || abort "claim dirty"
mkdir -p "$A/projects/ebook-generator/research"
echo x > "$A/projects/ebook-generator/research/new file.md"
check "15 AC1 an untracked artifact stops the release"  refused "$A" release dirty review
check "15 AC1 ... and is named"                         says "new file.md"
check "15 AC1 ... and the card has not moved"           in_col "$A" in-progress dirty
echo change >> "$A/factory/INDEX.md"
check "15 AC1 a changed file stops it too"              refused "$A" release dirty review
check "15 AC1 ... and is named"                         says "factory/INDEX.md"
check "15 AC3 abandoning works with a messy tree"       run "$A" release dirty todo
check "15 AC3 ... and keeps the mess"                   grep -q '^change$' "$A/factory/INDEX.md"
run "$B" cleanup --card p1-1 # fetches only: B moves the board next
run "$B" claim dirty-app || abort "claim dirty-app"
check "15 claiming works with a messy tree, when behind" run "$A" claim dirty
check "15 ... and keeps the mess"                       grep -q '^change$' "$A/factory/INDEX.md"
check "15 AC2 a code card ignores this repo's mess"     run "$A" claim dirty-code
git -C "$APP" worktree add -q -b card/dirty-code "$TMP/ebook-app-wt/dirty-code" || abort worktree
echo x > "$TMP/ebook-app-wt/dirty-code/app.js"
check "15 AC2 ... but its own worktree must be clean"   refused "$A" release dirty-code review
check "15 AC2 ... and the file is named"                says "app.js"
rm "$TMP/ebook-app-wt/dirty-code/app.js"
check "15 AC2 ... then it is released"                  run "$A" release dirty-code review
git -C "$A" checkout -q -- factory/INDEX.md; rm -rf "$A/projects/ebook-generator/research"
# Round 1: a new file that is already staged stopped the move half-way.
staged() { git -C "$A" diff --cached --name-only; }
echo x > "$A/factory/staged.md"; git -C "$A" add factory/staged.md
check "15 AC3 claiming works with a new file staged"    run "$A" claim staged
check "15 AC3 ... and so does abandoning"               run "$A" release staged todo
check "15 AC3 ... the file is still there, and staged"  equal "$(staged)" "factory/staged.md"
check "15 AC3 ... and in no commit"                     equal "$(git -C "$A" log --oneline -- factory/staged.md)" ""
check "15 AC3 ... and the move is published"            equal "$(git -C "$A" rev-list --count origin/master..HEAD)" 0
git -C "$A" rm -qf --cached factory/staged.md; rm "$A/factory/staged.md"
# Whatever stops the commit, the card must be where it was.
printf '#!/bin/sh\necho "commit hook says no" >&2\nexit 1\n' > "$A/.git/hooks/pre-commit"; chmod +x "$A/.git/hooks/pre-commit"
check "15 a commit that fails stops the claim"          refused "$A" claim staged
check "15 ... with git's own words"                     says "commit hook says no"
check "15 ... and the board as it was"                  equal "$(git -C "$A" status --porcelain)" ""
check "15 ... and stops a release too"                  refused "$A" release dirty todo
check "15 ... and the board as it was"                  equal "$(git -C "$A" status --porcelain)" ""
rm "$A/.git/hooks/pre-commit"

refused_git() { ! git -C "$APP" "$@"; }

# --- p0f-04: two rounds, counted -----------------------------------------------
under() { # under <card> <text> [<n>]: below the last "- Round N:" line of a card in review/
  local f="$A/$BOARD_REL/review/$1.md" n
  n="$(grep -nE "^- Round ${3:-[0-9]+}:" "$f" | tail -n 1 | cut -d: -f1)"
  TEXT="$2" awk -v n="$n" '{ print } NR == n { print "\n" ENVIRON["TEXT"] "\n" }' "$f" > "$TMP/card" && cp "$TMP/card" "$f"
  publish "$A" "under $1" || abort "under $1"; }
record() { under "$1" "VERDICT: $2"; } # record <card> <verdict>
last_line() { # last_line <card> <text>: instead of the last "- Round N:" line
  local f="$A/$BOARD_REL/review/$1.md" n
  n="$(grep -nE '^- Round [0-9]+:' "$f" | tail -n 1 | cut -d: -f1)"
  TEXT="$2" awk -v n="$n" 'NR == n { print ENVIRON["TEXT"]; next } { print }' "$f" > "$TMP/card" && cp "$TMP/card" "$f"
  publish "$A" "last_line $1" || abort "last_line $1"; }
edit() { # edit <column> <card> <sed expression>
  local f="$A/$BOARD_REL/$1/$2.md"; sed "$3" "$f" > "$TMP/card" && cp "$TMP/card" "$f"
  publish "$A" "edit $2" || abort "edit $2"; }
run "$A" claim rounds || abort "claim rounds"
check "04 AC4 round 1 is released"                      run "$A" release rounds review
check "04 AC1 ... and counted on the card"              equal "$(field "$A" review rounds review_round)" 1
record rounds FAIL
check "04 AC4 round 1 FAIL goes back to the author"     run "$A" release rounds in-progress
check "04 AC4 round 2 is released"                      run "$A" release rounds review
check "04 AC3 ... and the card shows round 2"           equal "$(field "$A" review rounds review_round)" 2
record rounds FAIL
check "04 AC2 no third attempt after round 2 FAIL"      refused "$A" release rounds in-progress
check "04 AC2 ... and the message names the split"      says "split.sh rounds"
check "04 a used-up card cannot leave for todo/"        refused "$A" release rounds todo
FACTORY_SESSION=me \
check "04 AC2 a third release to review/ is refused"    refused "$A" release used-up review
check "04 AC2 ... and the message names the split"      says "split.sh used-up"
run "$A" claim blocked-verdict && run "$A" release blocked-verdict review || abort "blocked-verdict"
record blocked-verdict BLOCKED
check "04 a round nobody could grade goes back"         run "$A" release blocked-verdict in-progress
check "04 ... and is not spent"                         equal "$(field "$A" in-progress blocked-verdict review_round)" 0
run "$A" claim ungraded && run "$A" release ungraded review && run "$A" release ungraded todo --ungraded -m "no time" || abort "ungraded"
check "04 a round abandoned ungraded is not spent"      equal "$(field "$A" todo ungraded review_round)" 0
check "33 AC1 ... and the card says so"                 grep -q 'VERDICT: BLOCKED' "$A/$BOARD_REL/todo/ungraded.md"
check "33 AC1 ... and why"                              grep -q 'Not graded: no time' "$A/$BOARD_REL/todo/ungraded.md"
run "$A" claim no-verdict && run "$A" release no-verdict review || abort "no-verdict"
check "33 AC1 back to the author needs the verdict"     refused "$A" release no-verdict in-progress
check "33 AC1 ... and says what to do if none exists"   says "--ungraded"
record no-verdict BLOCKED; run "$A" release no-verdict in-progress || abort "no-verdict back"
check "33 AC1 ... which gives the round back"           equal "$(field "$A" in-progress no-verdict review_round)" 0
run "$A" release no-verdict review && record no-verdict FAIL
check "33 AC1 ... so the first FAIL leaves a fix step"  run "$A" release no-verdict in-progress

# p0f-33: a verdict that the scripts cannot read must not look like "nobody graded it".
begin() { run "$A" claim "$1" && run "$A" release "$1" review || abort "begin $1"; }
at_round() { equal "$(field "$A" "$1" "$2" review_round)" "$3"; }
begin cap-bold
check "33.f1 the card gets a line for the round"        grep -q '^- Round 1: pending' "$A/$BOARD_REL/review/cap-bold.md"
under cap-bold '- **Round 1:** FAIL

```
VERDICT: FAIL
```'
check "33.f1 a FAIL below a bold line of its own"       run "$A" release cap-bold in-progress
check "33.f1 ... has spent the round"                   at_round in-progress cap-bold 1
run "$A" release cap-bold review || abort cap-bold
for d in in-progress todo; do
  check "33.f1 round 2 without a verdict stays: $d"     refused "$A" release cap-bold "$d"
done
check "33.f1 ... nor can it wait outside"               refused "$A" release cap-bold blocked --external -m "no key yet"
check "33.f1 ... and the line to fill in is named"      says "'- Round 2:'"
record cap-bold FAIL
for d in in-progress todo; do
  check "33.f1 no third round: $d"                      refused "$A" release cap-bold "$d"
done
check "33.f1 a graded round is not called ungraded"     refused "$A" release cap-bold todo --ungraded -m "x"
check "33.f1 ... and both stay counted"                 at_round review cap-bold 2
check "33.f1 ... and the card can be split"             run "$A" split cap-bold slug

begin cap-below
check "33.f1 the lines of the template are used"        equal "$(grep -c '^- Round' "$A/$BOARD_REL/review/cap-below.md")" 2
under cap-below 'VERDICT: FAIL'
check "33.f1 a block under the wrong round is refused"  refused "$A" release cap-below in-progress
n="$(grep -n '^- Round 1:' "$A/$BOARD_REL/review/cap-below.md" | cut -d: -f1)"
check "33.f1 ... with the line where it belongs"        says "line $n"

# After a BLOCKED, the same round number comes again.
for c in again-a again-b; do
  begin "$c"; record "$c" BLOCKED
  run "$A" release "$c" in-progress && run "$A" release "$c" review || abort "$c"
  check "33.f1 $c: still round 1"                       at_round review "$c" 1
  check "33.f1 $c: with a line of its own"              equal "$(grep -c '^- Round 1:' "$A/$BOARD_REL/review/$c.md")" 2
  check "33.f1 $c: the old BLOCKED does not count"      refused "$A" release "$c" in-progress
done
edit review again-a 's/^VERDICT: BLOCKED$/VERDICT: FAIL/'
check "33.f1 a FAIL in the place of the old block"      refused "$A" release again-a in-progress
check "33.f1 ... nor is it given back through todo/"    refused "$A" release again-a todo
check "33.f1 ... and the advice is to move it"          says "move it"
edit review again-a '/^VERDICT: FAIL$/d'; record again-a FAIL
check "33.f1 ... which works"                           run "$A" release again-a in-progress
check "33.f1 ... and the round is spent"                at_round in-progress again-a 1
edit review again-b 's/^VERDICT: BLOCKED$/VERDICT: BLOCKED\
\
VERDICT: FAIL/'
check "33.f1 a FAIL below the old block"                refused "$A" release again-b in-progress
edit review again-b '/^VERDICT: FAIL$/d'; record again-b FAIL
check "33.f1 ... moved, it is read"                     run "$A" release again-b in-progress
run "$A" release again-b review && record again-b PASS || abort again-b
check "33.f1 ... and the card can be closed"            run "$A" release again-b "done"

# The line of the round is replaced by one that the scripts do not read. The line of an
# earlier BLOCKED with the same number must not take its place.
i=0; for t in '- **Round 2:** FAIL' '* Round 2: FAIL' '### Round 2, again' 'FAIL'; do
  i=$((i+1)); c="lost-$i"
  begin "$c"; record "$c" FAIL; run "$A" release "$c" in-progress && run "$A" release "$c" review || abort "$c"
  record "$c" BLOCKED; run "$A" release "$c" in-progress && run "$A" release "$c" review || abort "$c"
  last_line "$c" "$t

VERDICT: FAIL"
  for d in in-progress todo "done" "todo --ungraded -m x" "blocked --external -m key"; do
    check "33.f1 without its line the round stays, $i: $d" refused "$A" release "$c" $d
  done
  check "33.f1 ... the message names the line: $i"      says "'- Round 2:'"
  check "33.f1 ... a split is refused too: $i"          refused "$A" split "$c" slug
  check "33.f1 ... and both rounds stay counted: $i"    at_round review "$c" 2
done
edit review lost-1 's/^- \*\*Round 2:\*\*/- Round 2:/'
check "33.f1 with the line written back, it splits"     run "$A" split lost-1 slug
begin lost-pass; record lost-pass FAIL; run "$A" release lost-pass in-progress && run "$A" release lost-pass review || abort lost-pass
last_line lost-pass '- **Round 2:** PASS

VERDICT: PASS'
check "33.f1 a PASS is not read as the FAIL before it"  refused "$A" split lost-pass slug
check "33.f1 ... and does not close the card yet"       refused "$A" release lost-pass "done"
edit review lost-pass 's/^- \*\*Round 2:\*\*/- Round 2:/'
check "33.f1 ... with its line it does"                 run "$A" release lost-pass "done"

# A FAIL that is found after its round was given back.
for c in late-a late-b; do
  begin "$c"
  check "33.f2 $c: no verdict, no way to todo/"         refused "$A" release "$c" todo
  check "33.f2 $c: ... the way out needs a reason"      refused "$A" release "$c" todo --ungraded
  run "$A" release "$c" todo --ungraded -m "reviewer gone" || abort "$c"
done
edit todo late-a 's/^VERDICT: BLOCKED$/VERDICT: FAIL/'
begin late-a
check "33.f2 a late FAIL is no round"                   at_round review late-a 1
record late-a PASS
check "33.f2 ... and the next PASS closes the card"     run "$A" release late-a "done"
edit todo late-b 's/^VERDICT: BLOCKED$/VERDICT: BLOCKED\
\
VERDICT: FAIL/'
begin late-b
check "33.f2 pasted below the BLOCKED it is text"       at_round review late-b 1
record late-b PASS
check "33.f2 ... and the next PASS closes the card"     run "$A" release late-b "done"

begin late-c; run "$A" release late-c todo --ungraded -m "reviewer gone" || abort late-c
begin late-c; record late-c FAIL; run "$A" release late-c in-progress || abort late-c
edit in-progress late-c 's/^VERDICT: BLOCKED$/VERDICT: FAIL/'
check "33.f2 a late FAIL after the next one: to review" run "$A" release late-c review
check "33.f2 ... as round 2"                            at_round review late-c 2
record late-c PASS
check "33.f2 ... and the PASS closes the card"          run "$A" release late-c "done"
for i in 1 2; do begin late-d; run "$A" release late-d todo --ungraded -m "reviewer gone" || abort late-d; done
edit todo late-d 's/^VERDICT: BLOCKED$/VERDICT: FAIL/'
begin late-d; check "33.f2 given back twice: still round 1" at_round review late-d 1
under late-d 'VERDICT: FAIL' 1; run "$A" release late-d in-progress && run "$A" release late-d review || abort late-d
under late-d 'VERDICT: FAIL' 2
check "33.f2 ... and round 2 above round 1 can split"   run "$A" split late-d slug
begin evidence
check "33.f2 evidence is no round"                      at_round review evidence 1

# A verdict in the reviewer's text, under a line that looks like a round.
begin extra; under extra 'VERDICT: FAIL

- Round 2: quoted

VERDICT: PASS'
check "33.f2 a quoted PASS closes nothing"              refused "$A" release extra "done"
check "33.f2 ... and is not in the way"                 run "$A" release extra in-progress
run "$A" release extra review || abort extra
check "33.f2 ... nor is it the verdict of round 2"      refused "$A" release extra "done"

# p0f-39: forms that only a person can read.
i=0; for t in '- Round 1: FAIL, today' '- Round 1: VERDICT: FAIL, today' '**VERDICT**: FAIL'; do
  i=$((i+1)); begin "form-$i"
  case "$t" in -*) edit review "form-$i" "s/^- Round 1: pending\$/$t/" ;; *) under "form-$i" "$t" ;; esac
  check "39 AC1 a FAIL in another form stays: $i"       refused "$A" release "form-$i" todo
  check "39 AC1 ... and is not lost to blocked/: $i"    refused "$A" release "form-$i" blocked --external -m "no key yet"
  check "39 AC1 ... and the round counts: $i"           at_round review "form-$i" 1
done

# --- p0f-27, p0f-11: what closes a card -----------------------------------------
export FACTORY_SESSION=me
check "27 AC1 a marker in the Goal closes nothing"      refused "$A" release prose "done"
check "27 AC1 ... and the message shows the shape"      says "VERDICT: PASS"
check "27 AC1 a quoted Review section closes nothing"   refused "$A" release fenced "done"
for c in q-tilde q-indent q-long; do
  check "31 AC1 nor does one quoted another way: $c"    refused "$A" release "$c" "done"
done
for c in ev-fenced ev-plain ev-nested ev-broken; do
  check "31 AC2 a PASS quoted as evidence: $c"          refused "$A" release "$c" "done"
done
check "31 AC2 the reviewer's own FAIL can go back"      run "$A" release ev-fenced in-progress
check "31 AC3 a verdict indented under its bullet"      run "$A" release p-indent "done"
check "31 AC2 one verdict per round, the last counts"   run "$A" release p-rounds "done"
check "31 AC3 a bold verdict is refused"                refused "$A" release p-bold "done"
check "31 AC3 ... and the message says what to change"  says "nothing else on that line"
for d in in-progress todo "done"; do
  check "36 AC1 a fence left open stops the card: $d"   refused "$A" release open-1 "$d"
  check "36 AC1 ... and the message names it: $d"       says "fence"
done
check "36 AC1 a split does not start either"            refused "$A" split open-2 slug
check "36 AC1 ... and the message names the fence"      says "fence"
check "36 AC1 ... and nothing was written"              equal "$(git -C "$A" status --porcelain)" ""
check "36 AC1 two open fences hide a round"             refused "$A" release open-both in-progress
check "36 AC1 ... which is not given back"              equal "$(field "$A" review open-both review_round)" 2
check "36 AC1 ... and the message names the fence"      says "fence"
check "36 AC1 a verdict above the rounds closes nothing" refused "$A" release head-pass "done"
check "36 AC1 a card is split once"                     run "$A" split twice-run slug
check "41 AC2 the steps say to check the reviewer"      says "copied from this card"
check "36 AC1 ... and not again"                        refused "$A" split twice-run other
check "36 AC1 ... and the message says so"              says "split already"
check "41 AC1 a fix card asks for every checklist"      grep -q '^- \[ \] Checked against .*(two kinds: name both) on' "$A/$BOARD_REL/todo/twice-run.f1-slug.md"
check "36 AC3 a fix card asks for the severity"         equal "$(field "$A" todo twice-run.f1-slug severity)" "<Critical | High, as the reviewer graded it>"
check "27 AC2 a pasted PASS block is accepted"          run "$A" release passed "done"
check "27 AC2 FAIL then PASS is accepted"               run "$A" release passed-2 "done"
check "27 the last verdict counts: PASS then FAIL"      refused "$A" release failed-after "done"
check "11 AC1 the filled-in template is accepted"       run "$A" release templated "done"
check "27 a split needs a verdict, not a mention"       refused "$A" split not-failed slug
board_done="$FACTORY_DIR/../projects"
for f in "$board_done"/*/board/done/*.md; do
  [ -f "$f" ] || continue
  closed="$(bash -c 'source "$1"; card_closure "$2"' _ "$FACTORY_DIR/scripts/lib.sh" "$f" 2>/dev/null)"
  [ -n "$closed" ] || check "27 AC2 $(basename "$f") still matches" false
done
closure_of() { bash -c 'source "$1"; card_closure "$2"' _ "$FACTORY_DIR/scripts/lib.sh" "$A/$BOARD_REL/$1/$2.md" 2>/dev/null; }
check "57 AC1 a FOLDED outcome is a closure"            equal "$(closure_of review fold-marked)" "FOLDED"
check "57 AC2 no closing record is still no closure"    equal "$(closure_of review fold-only)" ""
check "57 AC2 a FOLDED line inside a fence is no closure" equal "$(closure_of review fold-fenced)" ""
check "57 AC3 FOLDED alone does not take review/ to done/" refused "$A" release fold-marked "done"
check "27 AC2 the cards already in done/ were checked"  same "${closed:+yes}" yes

# --- p0f-28: the printed steps are in the right order ---------------------------
line_of() { grep -nF -m1 -- "$1" "$TMP/out" | cut -d: -f1; }
before_release() { local a r; a="$(line_of "$1")"; r="$(line_of 'release.sh ')"; [ -n "$a" ] && [ -n "$r" ] && [ "$a" -lt "$r" ]; }
check "28 a card that failed round 2 is split"          run "$A" split to-split slug
check "28 AC1 fill in the fix card before the release"  before_release "to-split.f1-slug.md"
check "28 AC1 commit before the release"                before_release "commit"
check "33 AC5 finish the gate before the release"       before_release "definition-of-done.md"
check "33 AC2 a fix card keeps its parent's modules"    equal "$(field "$A" todo to-split.f1-slug modules)" "[core/split, ui/split]"
check "27 AC2 the split marker is accepted"             run "$A" release to-split "done"
check "28 a finding is accepted as a limitation"        run "$A" split --accept to-accept slug
check "28 AC1 fill in the risk card before the release" before_release "risk-"
check "28 AC1 Known gaps comes before the release"      before_release "Known gaps"
risk="$(basename "$A/$BOARD_REL"/todo/risk-*-slug.md .md)"
check "33 AC5 a risk card asks for the severity"        equal "$(field "$A" todo "$risk" severity)" "<Critical | High, as the reviewer graded it>"
for slot in '<finding, verbatim>' '<the exact command or steps' '<what it costs' '<what would change'; do
  check "33 AC5 ... and for $slot"                      grep -qF "$slot" "$A/$BOARD_REL/todo/$risk.md"
done
check "33 AC2 ... and keeps the modules"                equal "$(field "$A" todo "$risk" modules)" "[core/split, ui/split]"
check "36 AC1 an accepted card is not split either"     refused "$A" split to-accept other
check "27 AC2 the accepted marker is accepted"          run "$A" release to-accept "done"
# bug-split-sh-reviewer-field: the new card names the parent's reviewer in all three places.
reviewer_is() { # reviewer_is <card path> <agent>: the field, the Pre-flight line and 'Reviewer agent:'
  [ "$(sed -n 's/^reviewer: *//p' "$1")" = "$2" ] \
    && grep -qF -- "- [ ] Checked against \`factory/agents/$2.md\`'s checklist" "$1" \
    && [ "$(grep -c '^- Reviewer agent: `'"$2"'`$' "$1")" = 1 ] \
    && [ "$(grep -c 'Reviewer agent:' "$1")" = 1 ]
}
check "bug-split-sh-reviewer-field AC1 a parent whose line has an effort: split" run "$A" split rv-effort rvslug
check "bug-split-sh-reviewer-field AC1 ... the fix card has the parent's reviewer: field" reviewer_is "$A/$BOARD_REL/todo/rv-effort.f1-rvslug.md" reviewer-design
check "bug-split-sh-reviewer-field AC1 a parent whose line has a path: split" run "$A" split rv-path rvslug
check "bug-split-sh-reviewer-field AC1 ... the fix card has the parent's reviewer: field" reviewer_is "$A/$BOARD_REL/todo/rv-path.f1-rvslug.md" reviewer-design
check "bug-split-sh-reviewer-field AC1 an accepted finding" run "$A" split --accept rv-accept rvacc
check "bug-split-sh-reviewer-field AC1 ... the risk card has the parent's reviewer: field" reviewer_is "$(ls "$A/$BOARD_REL"/todo/risk-*-rvacc.md)" reviewer-design
check "bug-split-sh-reviewer-field AC1 no reviewer: field: split" run "$A" split rv-nofield rvslug
check "bug-split-sh-reviewer-field AC1 ... the first agent on the line, not the effort" reviewer_is "$A/$BOARD_REL/todo/rv-nofield.f1-rvslug.md" reviewer-plan
check "bug-split-sh-reviewer-field AC1 no field and no agent on the line: split" run "$A" split rv-noline rvslug
check "bug-split-sh-reviewer-field AC1 ... the default, reviewer-code" reviewer_is "$A/$BOARD_REL/todo/rv-noline.f1-rvslug.md" reviewer-code
check "bug-split-sh-reviewer-field AC1 no field and no line at all: split" run "$A" split rv-bare rvslug
check "bug-split-sh-reviewer-field AC1 ... the default, reviewer-code" reviewer_is "$A/$BOARD_REL/todo/rv-bare.f1-rvslug.md" reviewer-code
check "bug-split-sh-reviewer-field.m2-anchor-fallback-grep AC2 no field, a quoted line above '## Review': split" run "$A" split rv-quoted rvslug
check "bug-split-sh-reviewer-field.m2-anchor-fallback-grep AC1 ... the Review section's agent in all three places" reviewer_is "$A/$BOARD_REL/todo/rv-quoted.f1-rvslug.md" reviewer-plan
check "bug-split-sh-reviewer-field.m2-anchor-fallback-grep R1 rv-two: split" run "$A" split rv-two rvslug
check "bug-split-sh-reviewer-field.m2-anchor-fallback-grep R1 ... two agent lines in the section: the first" reviewer_is "$A/$BOARD_REL/todo/rv-two.f1-rvslug.md" reviewer-plan
check "bug-split-sh-reviewer-field.m2-anchor-fallback-grep R1 rv-reviewers: split" run "$A" split rv-reviewers rvslug
check "bug-split-sh-reviewer-field.m2-anchor-fallback-grep R1 ... a '## Reviewers' section above: not the Review section" reviewer_is "$A/$BOARD_REL/todo/rv-reviewers.f1-rvslug.md" reviewer-plan
check "bug-split-sh-reviewer-field.m2-anchor-fallback-grep R1 rv-fenced: split" run "$A" split rv-fenced rvslug
check "bug-split-sh-reviewer-field.m2-anchor-fallback-grep R1 ... a fenced example line first: the real line" reviewer_is "$A/$BOARD_REL/todo/rv-fenced.f1-rvslug.md" reviewer-plan
unset FACTORY_SESSION

# --- p0f-03: the closing order, walked; p0f-30: links out of a worktree ----------
# A session works inside its worktree and calls the scripts as ../knowledge-repo/...,
# so this walk does the same wherever the app repo's AGENTS.md says so.
worktree_of() { git -C "$APP" worktree list --porcelain | awk -v b="branch refs/heads/card/$1" '/^worktree /{p=substr($0,10)} $0==b{print p}'; }
run "$A" claim walk && run "$A" worktree create walk || abort "walk"
WT="$(worktree_of walk)"; [ -d "$WT" ] || abort "walk has no worktree"; LINK="$WT/../knowledge-repo"
check "30 AC1 the knowledge repo is beside the worktree" test "$LINK" -ef "$A"
mkdir "$WT/.tool"        # a tool's settings directory, as .claude/ is for Claude Code
check "30 AC1 a link written for the app repo resolves"  test -d "$WT/.tool/../../knowledge-repo/factory/skills"
check "47 AC5 ... and so does a directory given to a tool" test -d "$WT/../knowledge-repo/factory/agents"
echo x > "$WT/app.js"
check "30 uncommitted work is seen through the link"    refused "$LINK" release walk review
check "30 ... and named"                                says "app.js"
git -C "$WT" add -A && git -C "$WT" commit -qm walk || abort "walk commit"
run "$A" cleanup --card walk
check "03 AC3 the worktree is live in in-progress/"     says "(card in in-progress/)"
check "03 AC3 ... and not reported as something to remove" says "findings: 0"
check "30 a release through the link works"             run "$LINK" release walk review
run "$LINK" cleanup --card walk --apply
check "03 AC3 ... and live in review/, even on --apply" test -d "$WT"
check "30 ... seen through the link"                    says "(card in review/)"
record walk PASS
git -C "$APP" merge -q card/walk || abort "walk merge"
check "03 AC2 the card reaches done/"                   run "$A" release walk "done"
run "$LINK" cleanup --card walk --apply
check "03 AC2 cleanup then removes the worktree"        test ! -d "$WT"
check "03 AC2 ... and the branch"                       refused_git show-ref --verify --quiet refs/heads/card/walk
run "$A" cleanup --card walk
check "03 AC2 ... and nothing is left to report"        says "findings: 0"
# Two checkouts: each worktree belongs to the one that made it.
run "$A" claim link-a && run "$A" worktree create link-a || abort "link-a"
run "$B" claim link-b && run "$B" worktree create link-b || abort "link-b"
WA="$(worktree_of link-a)"; WB="$(worktree_of link-b)"
check "30 A's worktree still leads to A"                test "$WA/../knowledge-repo" -ef "$A"
check "30 B's worktree leads to B"                      test "$WB/../knowledge-repo" -ef "$B"
headb="$(git -C "$B" rev-parse HEAD)"
check "30 A claims from inside its worktree"            run "$WA/../knowledge-repo" claim link-c
check "30 ... under its own name"                       same "$(owner "$A" in-progress link-c)" "$(id_in "$A")"
check "30 ... and B's checkout does not move"           equal "$headb" "$(git -C "$B" rev-parse HEAD)"
check "30 a worktree made from its own worktree"        run "$WA/../knowledge-repo" worktree create link-c
check "30 ... stands beside the first"                  same "$(dirname "$(worktree_of link-c)")" "$(dirname "$WA")"
run "$A" cleanup
check "30 AC2 the link is not taken for a worktree"     silent "/knowledge-repo/knowledge-repo"
check "30 the full report sees every checkout's worktrees" says "$WB (card in"
mkdir "$(dirname "$WA")/left over"; run "$A" cleanup
check "30 a directory that is no card's worktree"       says "stray: $(dirname "$WA")/left over"
rmdir "$(dirname "$WA")/left over"
FACTORY_WT_ROOT="$(dirname "$WA")" \
check "30 a directory in use by another checkout"       refused "$B" worktree create link-b2
check "30 ... is refused, naming the variable"          says "FACTORY_WT_ROOT"
check "30 ... and its link is left alone"               test "$WA/../knowledge-repo" -ef "$A"

# --- p0f-05, p0f-16: the indexes ------------------------------------------------
clone drift; D="$TMP/drift"
P="$D/projects/ebook-generator"
run "$D" cleanup
check "16 the shipped indexes have no drift"            silent "drift:"
mkdir -p "$P/plans"; echo x > "$P/plans/plan-feature-01.md"
printf '# INDEX\n\n| # | Path |\n|---|---|\n| 1 | board/ |\n' > "$P/INDEX.md"
run "$D" cleanup
check "05 AC4 a directory nobody lists is reported"     says "plans/ is not listed in"
printf '| 2 | plans/ |\n' >> "$P/INDEX.md"
run "$D" cleanup
check "05 AC4 a directory with files needs an index"    says "plans/ has documents but no INDEX.md"
printf '# INDEX\n\n| File | Lines |\n|---|---|\n| [plan-feature-01.md](plan-feature-01.md) | 9 |\n' > "$P/plans/INDEX.md"
run "$D" cleanup
check "16 AC3 a wrong exact line count is reported"     says "plan-feature-01.md has 1 lines, not 9"
run "$D" cleanup --card none
check "32 AC1 drift is not held against one card"       says "findings: 0"
echo x > "$P/plans/b.md"
printf '# INDEX\n\n| File | Cards |\n|---|---|\n| [plan-feature-01.md](plan-feature-01.md) | 6 |\n\n| File | Lines | Status |\n|---|---|---|\n| [b.md](b.md) | 1 | a \\| b, superseded by [plan-feature-01.md](plan-feature-01.md) |\n| [plan-feature-01.md](plan-feature-01.md) | 7 | 3 |\n' > "$P/plans/INDEX.md"
run "$D" cleanup
check "32 AC3 a count of something else is left alone"  silent "lines, not 6"
check "32 AC3 ... and so is a count in another column"  silent "lines, not 3"
check "32 AC3 the Lines column counts anywhere"         says "plan-feature-01.md has 1 lines, not 7"
check "32 AC3 ... for the document the row lists"       silent "b.md has"
printf '# INDEX\n\n| Read when | File | **Lines** |\n|---|---|---|\n| after [plan-feature-01.md](plan-feature-01.md), always | [b.md](b.md) | 5 |\n| x | `plan-feature-01.md` | 99 |\n' > "$P/plans/INDEX.md"
run "$D" cleanup
check "36 AC2 a link in the text is not the document"   says "b.md has 1 lines, not 5"
check "36 AC2 a header in bold, a name without a link"  says "plan-feature-01.md has 1 lines, not 99"
printf '# INDEX\n\n| File | Lines |\n|---|---|\n| [b.md](../b.md) | — |\n| [plan-feature-01.md](plan-feature-01.md) | 99 lines |\n| the plan | 3 |\n| [gone.md](gone.md) | 3 |\n' > "$P/plans/INDEX.md"
run "$D" cleanup
check "36 AC2 a count that is no number is reported"    says "line 6 of projects/ebook-generator/plans/INDEX.md"
check "36 AC2 ... and one that belongs to no document"  says "line 7 of projects/ebook-generator/plans/INDEX.md"
check "36 AC2 ... but not a dash"                       silent "line 5 of"
check "36 AC2 a listed document that is gone"           says "gone.md is listed in"
check "36 AC2 a file of that name elsewhere"            says "b.md is not listed in"
for i in 1 2 3 4 5 6 7 8; do echo x; done > "$P/plans/b.md"
printf '# INDEX\n\n| File | Lines |\n|---|---|\n| [b.md](b.md) | ~08 |\n| [plan-feature-01.md](plan-feature-01.md) | 9 |\n' > "$P/plans/INDEX.md"
run "$D" cleanup
check "36 AC2 ~08 is eight"                             silent "b.md has"
check "36 AC2 ... and the next row is still read"       says "plan-feature-01.md has 1 lines, not 9"
rm "$P/plans/b.md"; echo x > "$P/plans/feature-01.md"
run "$D" cleanup
check "32 AC4 part of a listed name is not listed"      says "feature-01.md is not listed in"
rm "$P/plans/feature-01.md"
mkdir -p "$P/prototypes/pdf" "$P/architecture" "$P/adr"; echo x > "$P/prototypes/pdf/README.md"; echo '{}' > "$P/architecture/book.json"; : > "$P/adr/.gitkeep"
run "$D" cleanup
check "32 AC4 documents in a subdirectory count"        says "prototypes/ has documents but no INDEX.md"
check "32 AC4 ... and so do other kinds of document"    says "architecture/ has documents but no INDEX.md"
check "32 AC4 an empty directory is fine"               silent "adr/ has documents"
rm -r "$P/prototypes" "$P/architecture" "$P/adr"
seq 1 100 > "$P/plans/plan-feature-01.md"
printf '# INDEX\n\n| File | Lines |\n|---|---|\n| [plan-feature-01.md](plan-feature-01.md) | ~95 |\n' > "$P/plans/INDEX.md"
run "$D" cleanup
check "16 AC1 a rounded count within 10% is fine"      silent "plan-feature-01.md has"
sed -i.bak 's/~95/~70/' "$P/plans/INDEX.md"; rm "$P/plans/INDEX.md.bak"
run "$D" cleanup
check "16 AC1 ... and outside it is reported"           says "plan-feature-01.md has 100 lines, not ~70"
seq 1 7 > "$P/plans/my plan.md"
printf '# INDEX\n\n| File | Lines |\n|---|---|\n| [plan](plan-feature-01.md) | ~95 |\n| [my plan](<my plan.md>) | 7 |\n| [a web page](https://example.com/guide.md) | 12 |\n\n```\n| File | Lines |\n|---|---|\n| [x](example.md) | 5 |\n```\n' > "$P/plans/INDEX.md"
run "$D" cleanup
check "44 AC3 a name with a space in angle brackets"    silent "my plan.md"
check "44 AC3 a web page with a count is no document"   silent "guide.md"
check "44 AC3 a table in a fence is an example"         silent "example.md"
sed -i.bak 's/| 7 |/| 8 |/' "$P/plans/INDEX.md"; rm "$P/plans/INDEX.md.bak"; run "$D" cleanup
check "44 AC3 ... and a wrong count is still reported"  says "my plan.md has 7 lines, not 8"
rm "$P/plans/my plan.md"
seq 1 4 > "$P/plans/a07.html"; seq 1 3 > "$P/plans/site.css"
printf '# INDEX\n\n| File | Kind | Lines |\n|---|---|---|\n| [a07.html](a07.html) | HTML, 6 views | 4 |\n| [form](a07.html#s-empty) | HTML | 4 |\n| `site.css` | file | 3 |\n| the plan | file | 3 |\n' > "$P/plans/INDEX.md"
run "$D" cleanup
check "52 AC1 a link with an anchor names the file"      silent "line 6 of projects/ebook-generator/plans/INDEX.md"
check "52 AC1 ... and the HTML row names its document"  silent "line 5 of projects/ebook-generator/plans/INDEX.md"
check "52 AC1 ... and so does the bare name's row"      silent "line 7 of projects/ebook-generator/plans/INDEX.md"
check "52 AC2 a row with no file still names none"       says "line 8 of projects/ebook-generator/plans/INDEX.md"
sed -i.bak 's/HTML, 6 views | 4/HTML, 6 views | 9/' "$P/plans/INDEX.md"; rm "$P/plans/INDEX.md.bak"; run "$D" cleanup
check "52 AC1 a wrong HTML count is reported"            says "a07.html has 4 lines, not 9"
check "52 AC1 no row names a document that is not there" silent "is listed in"
check "52 AC1 ... and the bare name has its own count"    silent "site.css has"
rm "$P/plans/a07.html" "$P/plans/site.css"
echo x > "$P/plans/b.md"; echo x > "$P/plans/my plan.md"; seq 1 3 > "$P/plans/site.css"
printf '# INDEX\n\n| File | Lines |\n|---|---|\n| [b](b.md "a title") | 1 |\n| [my plan](<my plan.md> "t.md") | 1 |\n| [b](b.md \047see x.md\047) | 5 |\n' > "$P/plans/INDEX.md"
run "$D" cleanup
check "53 AC1 a link with a title is the document"      silent "line 5 of projects/ebook-generator/plans/INDEX.md"
check "53 AC1 ... also in angle brackets"                silent "line 6 of projects/ebook-generator/plans/INDEX.md"
check "53 AC1 ... and its count is checked"              says "b.md has 1 lines, not 5"
printf '# INDEX\n\n| File | Link | Lines |\n|---|---|---|\n| `site.css` | [b.md](b.md) | 7 |\n| [b.md](b.md) | `site.css` | 9 |\n' > "$P/plans/INDEX.md"
run "$D" cleanup
check "53 AC4 a bare name in an earlier cell wins"       says "site.css has 3 lines, not 7"
check "53 AC4 ... over a link in a later cell"           silent "b.md has 1 lines, not 7"
check "53 AC4 a link in an earlier cell wins"            says "b.md has 1 lines, not 9"
check "53 AC4 ... over a bare name in a later cell"      silent "site.css has 3 lines, not 9"
rm "$P/plans/b.md" "$P/plans/my plan.md" "$P/plans/site.css"
echo ': "${FACTORY_BRAND_NEW:-1}"' >> "$D/factory/scripts/worktree.sh"
run "$D" cleanup
check "16 AC3 an undocumented variable is reported"     says "FACTORY_BRAND_NEW"

# --- p0f-17: numbers from the environment ---------------------------------------
# A push target with another history, so every push is a genuine non-fast-forward.
git init -q --bare "$TMP/other.git"
git init -q -b master "$TMP/other" && git -C "$TMP/other" commit -q --allow-empty -m other \
  && git -C "$TMP/other" push -q "$TMP/other.git" master || abort "other remote"
clone stuck; S="$TMP/stuck"; git -C "$S" remote set-url --push origin "$TMP/other.git"
for bad in 4x "" 0 -1 1.5 99999999999999999999; do
  claim_bad() { FACTORY_CLAIM_ATTEMPTS="$bad" run "$S" claim race; }
  within 10 claim_bad; code=$?          # the defect was an endless loop
  check "17 AC1 attempts '$bad' is refused"             equal "$code" 1
  check "17 AC1 ... and named"                          says "FACTORY_CLAIM_ATTEMPTS"
done
claim_4x() { FACTORY_CLAIM_ATTEMPTS=4x run "$S" claim race; }
within 30 claim_4x; code=$?
check "17 AC3 a non-numeric limit terminates"           equal "$code" 1
echo edit >> "$S/factory/INDEX.md"; echo new > "$S/factory/new.md"; git -C "$S" add factory/new.md
claim_2() { FACTORY_CLAIM_ATTEMPTS=2 run "$S" claim race; }
within 30 claim_2; code=$?
check "17 AC2 the limit holds against rejections"       equal "$code" 2
check "17 AC2 ... at exactly that many attempts"        says "rejected 2 times"
check "14 AC2 a real rejection is retried as a race"    says "attempt 1/2"
check "15 undoing a lost claim keeps an edited file"    grep -q '^edit$' "$S/factory/INDEX.md"
check "15 ... and a new one that was staged"            test -f "$S/factory/new.md"
git -C "$S" reset -q; git -C "$S" checkout -q -- factory/INDEX.md; rm "$S/factory/new.md"
for s in "cleanup" "release race todo --force-stale -m x"; do
  FACTORY_STALE_HOURS=4x \
  check "17 AC4 stale hours '4x' is refused by ${s%% *}" refused "$S" $s
  check "17 AC4 ... and named"                          says "FACTORY_STALE_HOURS"
done
FACTORY_STALE_HOURS=08 check "17 a leading zero is fine" run "$S" cleanup --card none

# --- p0f-14: say why a push failed ----------------------------------------------
clone deny; N="$TMP/deny"; before="$(git -C "$N" rev-parse HEAD)"
git -C "$N" remote set-url --push origin "$TMP/nowhere.git"
check "14 AC3 an unreachable push target: exit 1"       exits 1 "$N" claim push
check "14 AC1 ... with git's own words"                 says "does not appear to be a git repository"
check "14 AC1 ... and no retry"                         silent "re-checking the board"
check "14 AC1 ... and the claim undone"                 equal "$before" "$(git -C "$N" rev-parse HEAD)"
git -C "$N" remote set-url --push origin "$REMOTE"
printf '#!/bin/sh\necho "this account is read-only" >&2\nexit 1\n' > "$REMOTE/hooks/pre-receive"; chmod +x "$REMOTE/hooks/pre-receive"
check "14 AC3 a refusing hook: exit 1"                  exits 1 "$N" claim push
check "14 AC1 ... with the remote's own words"          says "this account is read-only"
check "14 AC1 ... and no retry"                         silent "re-checking the board"
check "14 AC4 release reports it too"                   refused "$A" release flags todo
check "14 AC4 ... with the remote's own words"          says "this account is read-only"
rm "$REMOTE/hooks/pre-receive"
git -C "$A" push -q || abort "push after the hook"

touch "$REMOTE/refs/heads/master.lock"
stuck_lock() { FACTORY_CLAIM_ATTEMPTS=2 run "$N" claim locked; }
stuck_lock; code=$?
check "33 AC3 a lock that never goes away: exit 2"      equal "$code" 2
check "33 AC3 ... with git's own words"                 says "master.lock"
rm "$REMOTE/refs/heads/master.lock"
git -C "$N" pull -q --rebase; echo mine >> "$N/CLASH"; git -C "$N" add CLASH && git -C "$N" commit -qm clash && git -C "$N" push -q || abort clash
git -C "$A" pull -q --rebase; echo theirs > "$N/CLASH"; git -C "$N" commit -qam clash2 && git -C "$N" push -q || abort clash2
echo ours > "$A/CLASH"
check "33 AC5 edits that git cannot put back: refused"  refused "$A" claim overlap
check "33 AC5 ... the file is named"                    says "CLASH"
check "33 AC5 ... before the card moves"                in_col "$A" todo overlap
check "33 AC5 ... and the edit is safe"                 test "$(git -C "$A" show stash@{0}:CLASH)" = ours
check "36 AC4 asked again, it is refused again"         refused "$A" claim overlap
check "36 AC4 ... for the same reason"                  says "CLASH"
check "36 AC4 ... which is not the board"               silent "on the board"
git -C "$A" reset -q --hard; git -C "$A" stash drop -q
run "$A" claim stale-as || abort stale-as
check "33 AC4 --claimed-as does not break a claim"      refused "$B" release stale-as todo --claimed-as "$(owner "$A" in-progress stale-as)" --force-stale
check "33 AC4 ... and the message names both"           says "--force-stale"

# --- p0f-38: commits and worktrees, the unusual cases ---------------------------
reset_to_origin() { git -C "$1" fetch -q && git -C "$1" reset -q --hard origin/master; }
reset_to_origin "$A"; reset_to_origin "$B"
hook() { printf '#!/bin/sh\n%s\n' "$1" > "$A/.git/hooks/pre-commit"; chmod +x "$A/.git/hooks/pre-commit"; }
hook "echo mine > '$A/$BOARD_REL/todo/draft.md'; exit 1"
check "38 AC1 a split whose commit is refused"          refused "$A" split late-no slug
check "38 AC1 ... says so"                              says "nothing was moved"
check "38 AC1 ... keeps a file saved meanwhile"         test -f "$A/$BOARD_REL/todo/draft.md"
rm -f "$A/$BOARD_REL/todo/draft.md"
check "38 AC1 ... and leaves the board as it was"       equal "$(git -C "$A" status --porcelain)" ""
hook "echo mine > '$A/$BOARD_REL/todo/draft.md'"
echo mine > "$A/$BOARD_REL/todo/draft.md"; git -C "$A" config status.showUntrackedFiles no
check "38 AC1 a draft that git was told to hide: refused" refused "$A" split late-yes slug
git -C "$A" config --unset status.showUntrackedFiles; rm "$A/$BOARD_REL/todo/draft.md"
check "38 AC1 a split while a draft is being saved"     run "$A" split late-yes slug two
check "38 AC1 ... files both cards"                     in_col "$A" todo late-yes.f2-two
check "38 AC1 ... and leaves the draft out"             equal "$(git -C "$A" log --oneline -- "$BOARD_REL/todo/draft.md")" ""
rm "$A/$BOARD_REL/todo/draft.md" "$A/.git/hooks/pre-commit"
clone "my repo"
check "38 AC1 a checkout with a space in its path"      run "$TMP/my repo" split --accept space one two
check "38 AC1 ... both risk cards are committed"        equal "$(git -C "$TMP/my repo" ls-tree --name-only HEAD "$BOARD_REL/todo/" | grep -cE 'risk-[0-9]+-(one|two)')" 2
check "38 AC1 ... and nothing is left over"             equal "$(git -C "$TMP/my repo" status --porcelain)" ""

reset_to_origin "$A"; G="$A/factory/INDEX.md"
run "$B" claim idx-move || abort idx-move
echo v2 >> "$G"; git -C "$A" add "$G"; echo v3 >> "$G"
check "38 AC2 a claim with staged edits, when behind"   run "$A" claim idx-keep
check "38 AC2 ... what was staged stays staged"         equal "$(git -C "$A" show :factory/INDEX.md | tail -n 1)" v2
check "38 AC2 ... and the newer edit is there"          equal "$(tail -n 1 "$G")" v3
git -C "$A" reset -q --hard; run "$B" release idx-move todo || abort idx-move
git -C "$A" commit -q --allow-empty -m own; echo v2 >> "$G"; git -C "$A" add "$G"; echo v3 >> "$G"
run "$A" release idx-keep todo
check "38 AC2 with commits of its own, it warns"        says "came back unstaged"
kept="$(sed -n 's/.* show \([0-9a-f]*\):.*/\1/p' "$TMP/out")"
check "38 AC2 ... and the staged version can be had"    equal "$(git -C "$A" show "$kept:factory/INDEX.md" 2>/dev/null | tail -n 1)" v2
reset_to_origin "$A"

# A git that fails, or is overtaken, at one exact moment.
G_REL=factory/INDEX.md; REAL_GIT="$(command -v git)"; mkdir "$TMP/shim"
shim() { printf '#!/bin/sh\n%s\nexec "%s" "$@"\n' "$1" "$REAL_GIT" > "$TMP/shim/git"; chmod +x "$TMP/shim/git"; }
shimmed() { PATH="$TMP/shim:$PATH" run "$@"; }
not_shimmed() { ! shimmed "$@"; }
shim 'case " $* " in *" add -- "*) [ -n "${GIT_INDEX_FILE:-}" ] || { echo "index.lock exists" >&2; exit 128; } ;; esac'
check "38 AC3 git fails after the card has moved"       not_shimmed "$A" claim add-fails
check "38 AC3 ... and the card is back"                 in_col "$A" todo add-fails
check "38 AC3 ... with nothing left over"               equal "$(git -C "$A" status --porcelain)" ""
check "38 AC3 ... and the script says so"               says "nothing was moved"
shim 'case " $* " in *" commit "*) if [ -n "${GIT_INDEX_FILE:-}" ] && [ ! -e "'"$TMP"'/landed" ]; then
  : > "'"$TMP"'/landed"; ( unset GIT_INDEX_FILE; cd "'"$A"'" && echo x > userwork.txt && "'"$REAL_GIT"'" add userwork.txt && "'"$REAL_GIT"'" commit -qm user -- userwork.txt )
fi ;; esac'
check "38 AC3 a commit lands while the claim is built"  shimmed "$A" claim lands
check "38 AC3 ... and is not taken back"                equal "$(git -C "$A" show HEAD:userwork.txt 2>/dev/null)" x
check "38 AC3 ... and the claim touches only its card"  equal "$(git -C "$A" show --name-only --no-renames --format= HEAD | grep -cv lands)" 0

# Staged edits while a claim is taken back.
staged_v2() { equal "$(git -C "$A" show :factory/INDEX.md 2>/dev/null | tail -n 1)" v2; }
reset_to_origin "$A"; echo v2 >> "$G"; git -C "$A" add "$G"; echo v3 >> "$G"
printf '#!/bin/sh\nexit 1\n' > "$REMOTE/hooks/pre-receive"; chmod +x "$REMOTE/hooks/pre-receive"
check "38 AC2 a claim whose push is refused"            refused "$A" claim staged-a
rm "$REMOTE/hooks/pre-receive"
check "38 AC2 ... keeps what was staged"                staged_v2
check "38 AC2 ... and the card is back"                 in_col "$A" todo staged-a
shim 'case " $* " in *" push "*) [ -e "'"$TMP"'/overtaken" ] || { : > "'"$TMP"'/overtaken"
  "'"$B"'/factory/scripts/claim.sh" staged-b >/dev/null 2>&1; } ;; esac'
check "38 AC2 a claim that is overtaken"                shimmed "$A" claim staged-a
check "38 AC2 ... tried again"                          says "origin moved"
check "38 AC2 ... keeps what was staged"                staged_v2
check "38 AC2 ... and the newer edit"                   equal "$(tail -n 1 "$G")" v3
echo theirs > "$B/in-the-way"; publish "$B" in-the-way || abort in-the-way
echo mine > "$A/in-the-way"
check "38 AC2 an untracked file is in the way"          refused "$A" claim staged-c
if staged_v2; then :; else check "38 AC2 ... staged edits are lost only with a warning" says "came back unstaged"; fi
check "38 AC2 ... and the untracked file is kept"       equal "$(cat "$A/in-the-way")" mine
rm "$A/in-the-way"; reset_to_origin "$A"

# remove never takes away a commit that no branch has, nor another checkout's worktree.
reset_to_origin "$B"; run "$B" claim w-other && run "$B" worktree create w-other || abort w-other
WO="$TMP/ebook-app-wt/b/w-other"; git -C "$WO" checkout -q --detach
echo x > "$WO/loose.js"; git -C "$WO" add loose.js; git -C "$WO" commit -qm loose || abort loose
run "$A" worktree remove w-other || true
check "38 AC4 another checkout's worktree is left alone" test -f "$WO/loose.js"
check "38 AC4 ... and its branch too"                   git -C "$TMP/ebook-app" show-ref --verify --quiet refs/heads/card/w-other
check "38 AC4 a commit on no branch: not removed"       refused "$B" worktree remove w-other
check "38 AC4 ... and the message says how to keep it"  says "branch"
git -C "$WO" branch keep-loose
check "38 AC4 ... once it is on one, it is removed"     run "$B" worktree remove w-other

# --- p0f-44: two things at the same moment, and other rare cases -----------------
reset_to_origin "$A"; reset_to_origin "$B"
H="$BOARD_REL/INDEX.md"
echo theirs >> "$B/$H"; publish "$B" theirs || abort theirs
echo ours >> "$A/$H"; git -C "$A" commit -qam ours
check "44 AC1 commits that cannot be combined: refused" refused "$A" claim c44-a
check "44 AC1 ... and what is left to do is named"      says "rebase --continue"
check "44 AC1 a second try is refused as well"          refused "$A" claim c44-a
check "44 AC1 ... for the same reason"                  says "rebase --continue"
check "44 AC1 ... with git add"                         says "git add"
check "44 AC1 ... and not as an unclean board"          silent "commit or discard"
check "44 AC1 the same for a release"                   refused "$A" release c44-a todo
check "44 AC1 ... says it too"                          says "rebase --continue"
git -C "$A" rebase --abort; reset_to_origin "$A"
echo theirs >> "$B/$G_REL"; publish "$B" theirs-2 || abort theirs-2
echo ours >> "$A/$G_REL"
check "44 AC1 edits that cannot be put back: refused"   refused "$A" claim c44-a
check "44 AC1 ... with git add"                         says "git add"
check "44 AC1 ... on the second try too"                refused "$A" claim c44-a
check "44 AC1 ... with git add as well"                 says "git add"
printf 'both\n' > "$A/$G_REL"; git -C "$A" add "$G_REL"
check "44 AC1 and following it works"                   run "$A" claim c44-a
git -C "$A" reset -q --hard; git -C "$A" stash drop -q

# The card is edited while the script works.
T44="$A/$BOARD_REL/todo"
shim 'case " $* " in *" fetch "*) echo "note while fetching" >> "'"$T44"'/c44-b.md" ;; esac'
check "44 AC2 a card edited during the fetch: refused"  not_shimmed "$A" claim c44-b
check "44 AC2 ... and the edit is kept"                 grep -q "note while fetching" "$T44/c44-b.md"
reset_to_origin "$A"
shim 'case " $* " in *" read-tree "*) [ -e "'"$T44"'/c44-c.md" ] || echo "saved at the old place" > "'"$T44"'/c44-c.md" ;; esac'
check "44 AC2 a card saved again where it was: refused" not_shimmed "$A" claim c44-c
check "44 AC2 ... it is in one column"                  in_col "$A" todo c44-c
check "44 AC2 ... the text is kept, and the place said" grep -q "saved at the old place" "$(sed -n 's/^ *kept: //p' "$TMP/out" | head -n 1)"
check "44 AC2 ... with nothing left over"               equal "$(git -C "$A" status --porcelain)" ""

# "nothing was moved" must be true.
hook 'if [ -n "$GIT_INDEX_FILE" ] && case "$GIT_INDEX_FILE" in *factory-index*) true ;; *) false ;; esac; then
  unset GIT_INDEX_FILE; git commit -q --no-verify -m "everything that is staged"; exit 1; fi'
check "44 AC2 a commit takes the move along: refused"   refused "$A" claim c44-d
check "44 AC2 ... and it is not called unmoved"         silent "nothing was moved"
check "44 AC2 ... but committed and not pushed"         says "not pushed"
rm -f "$A/.git/hooks/pre-commit"; reset_to_origin "$A"

# Our own commit, also when a hook rewrites its subject.
printf '#!/bin/sh\nsed "1s/^/[x] /" "$1" > "$1.n" && mv "$1.n" "$1"\n' > "$A/.git/hooks/commit-msg"; chmod +x "$A/.git/hooks/commit-msg"
rm -f "$TMP/landed"
shim 'case " $* " in *" commit "*) if [ -n "${GIT_INDEX_FILE:-}" ] && [ ! -e "'"$TMP"'/landed" ]; then
  : > "'"$TMP"'/landed"; ( unset GIT_INDEX_FILE; cd "'"$A"'" && echo x > userwork-2.txt && "'"$REAL_GIT"'" add userwork-2.txt && "'"$REAL_GIT"'" commit -qm user -- userwork-2.txt )
fi ;; esac'
check "44 AC2 a commit lands, and a hook edits subjects" shimmed "$A" claim c44-e
check "44 AC2 ... the user's commit is not taken back"  equal "$(git -C "$A" show HEAD:userwork-2.txt 2>/dev/null)" x
rm "$A/.git/hooks/commit-msg"

# An edit, or a commit, while the push runs.
pre_push() { printf '#!/bin/sh\n%s\nexit 1\n' "$1" > "$A/.git/hooks/pre-push"; chmod +x "$A/.git/hooks/pre-push"; }
kept_has() { grep -q -- "$1" "$(sed -n 's/^ *kept: //p' "$TMP/out" | head -n 1)"; }
reset_to_origin "$A"
pre_push "echo typed-while-pushing >> '$A/$BOARD_REL/in-progress/c44-g.md'"
check "44 AC8 an edit during a push that is refused"    refused "$A" claim c44-g
check "44 AC8 ... is kept, and the place is said"       kept_has typed-while-pushing
check "44 AC8 ... and the claim is undone"              in_col "$A" todo c44-g
check "44 AC8 ... with nothing left over"               equal "$(git -C "$A" status --porcelain)" ""
pre_push "unset GIT_DIR GIT_INDEX_FILE; cd '$A' && echo x > mine-3.txt && git add mine-3.txt && git commit -qm mine-3 -- mine-3.txt"
check "44 AC8 a commit during a push that is refused"   refused "$A" claim c44-g
check "44 AC8 ... is not dropped"                       equal "$(git -C "$A" show HEAD:mine-3.txt 2>/dev/null)" x
check "44 AC8 ... and the claim is not called undone"   silent "othing was claimed"
rm "$A/.git/hooks/pre-push"
give_up="$(sed -n 's/^ *To give the move up: //p' "$TMP/out")"
check "44 AC8 ... the printed way to give it up works"  bash -c "${give_up:-false}"
check "44 AC8 ... the card is back"                     in_col "$A" todo c44-g
check "44 AC8 ... and the commit is still there"        equal "$(git -C "$A" show HEAD:mine-3.txt 2>/dev/null)" x
reset_to_origin "$A"
printf '#!/bin/sh\n[ -e mine-4.txt ] && exit 0\nunset GIT_INDEX_FILE\necho x > mine-4.txt; git add mine-4.txt; git commit -qm mine-4 -- mine-4.txt\n' > "$A/.git/hooks/post-commit"; chmod +x "$A/.git/hooks/post-commit"
pre_push :
check "44 AC8 a commit right after ours"                refused "$A" claim c44-g
check "44 AC8 ... is not dropped either"                equal "$(git -C "$A" show HEAD:mine-4.txt 2>/dev/null)" x
rm "$A/.git/hooks/pre-push" "$A/.git/hooks/post-commit"; reset_to_origin "$A"; rm -f "$A/mine-4.txt"

# The undo is tried again when another git holds the index.
rm -f "$TMP/held"
shim 'case " $* " in *" add -- "*) [ -n "${GIT_INDEX_FILE:-}" ] || exit 128 ;;
  *" reset --quiet HEAD -- "*|*" checkout --quiet HEAD -- "*|*" clean "*) n=$(cat "'"$TMP"'/held" 2>/dev/null || echo 0)
    echo $((n+1)) > "'"$TMP"'/held"; [ "$n" -ge 4 ] || exit 128 ;; esac'
check "44 AC2 the undo is blocked for a moment"         not_shimmed "$A" claim c44-f
check "44 AC2 ... and succeeds in the end"              says "nothing was moved"
check "44 AC2 ... with the card back"                   in_col "$A" todo c44-f
check "44 AC2 ... and nothing left over"                equal "$(git -C "$A" status --porcelain)" ""
check "44 AC2 a split never writes over a card"         refused "$A" split there slug
check "44 AC2 ... and says which"                       says "already exists"
check "44 AC2 ... and leaves the board as it was"       equal "$(git -C "$A" status --porcelain)" ""
echo '*.f1-*' > "$A/.git/info/exclude"
check "44 AC2 a new card that git ignores: refused"     refused "$A" split risky slug
check "44 AC2 ... and is not left on disk"              test ! -e "$T44/risky.f1-slug.md"
: > "$A/.git/info/exclude"
check "44 AC2 ... so the split works afterwards"        run "$A" split --accept risky slug
check "44 AC6 a risk card asks for every checklist"     grep -q 'Checked against .*(two kinds: name both) on' "$(ls "$T44"/risk-*-slug.md | tail -n 1)"
check "44 AC6 the steps name all three places"         says "in all three places, the reviewer: field, the Pre-flight line and"

my() { FACTORY_SESSION=me "$@"; }            # the owner named on the seeded cards
check "44 AC5 a round hidden by a closed fence: todo"   my refused "$A" release hidden-2 todo
check "44 AC5 ... and the message names the line"       says "'- Round 2:'"
check "44 AC5 ... and no split"                         my refused "$A" split hidden-2 slug

# A review pasted without a fence quotes the line of its own round, and a verdict.
for v in PASS BLOCKED; do
  c=quote-a; [ $v = PASS ] || c=quote-b
  begin $c; under $c "VERDICT: FAIL

It accepts this card:
- Round 1: x

VERDICT: $v"
  for d in "done" in-progress todo; do
    check "44 AC9 a quoted round line with $v: $d"      refused "$A" release $c "$d"
  done
  check "44 AC9 ... and the message speaks of a quote"  says "quotes"
  check "44 AC9 ... and the round stays counted"        at_round review $c 1
  edit review $c 's/^- Round 1: x$/> - Round 1: x/'
  check "44 AC9 ... out of the way, the FAIL counts"    refused "$A" release $c "done"
  check "44 AC9 ... and the card goes back with it"     run "$A" release $c in-progress
  check "44 AC9 ... as a spent round"                   at_round in-progress $c 1
done
check "44 AC9 a card is split"                          run "$A" split stays slug
printf '\nVERDICT: FAIL\n' >> "$A/$BOARD_REL/review/stays.md"; publish "$A" stays || abort stays
check "44 AC9 ... and stays split, whatever is below"   refused "$A" split stays two
check "44 AC9 ... says so"                              says "split already"
check "44 AC9 ... and can close"                        my run "$A" release stays "done"

{ run "$A" claim park && run "$A" release park review; } || abort park
check "44 AC4 blocked without a verdict: refused"       refused "$A" release park blocked --external -m "waiting on the bank"
check "44 AC4 ... and the command has both flags"       says "blocked --external --ungraded -m"
check "44 AC4 ... which works, whatever the reason says" run "$A" release park blocked --external --ungraded -m "no review yet: waiting on the bank"

# cleanup.sh and a worktree on a detached HEAD.
run "$A" claim loose-live && run "$A" worktree create loose-live || abort loose-live
WL="$TMP/ebook-app-wt/a/loose-live"; git -C "$WL" checkout -q --detach; echo x > "$WL/new.js"
run "$A" cleanup
check "44 AC3 a worktree on a detached HEAD is found"   says "live: $WL"
check "44 AC3 ... and is not called stray"              silent "stray: $WL"
check "44 AC3 the branch of a live card stays"          silent "delete merged branch card/loose-live"

# remove deletes nothing that exists nowhere else.
git -C "$APP" config status.showUntrackedFiles no
check "44 AC8 an untracked file that git was told to hide" refused "$A" worktree remove loose-live
check "44 AC8 ... is still there"                       test -f "$WL/new.js"
git -C "$APP" config --unset status.showUntrackedFiles; rm "$WL/new.js"
for i in 1 2; do echo $i > "$WL/f.txt"; git -C "$WL" add f.txt; git -C "$WL" commit -qm "f$i"; done
git -C "$WL" branch keep-f; echo edit >> "$WL/f.txt"
GIT_SEQUENCE_EDITOR="sed -i.bak '1s/^pick/edit/'" git -C "$WL" -c rebase.autoStash=true rebase -i HEAD~2 >/dev/null 2>&1
check "44 AC8 a rebase in progress: not removed"        refused "$A" worktree remove loose-live
check "44 AC8 ... and the message says why"             says "rebase"
git -C "$WL" rebase --abort
check "44 AC8 ... and the edit comes back"              equal "$(tail -n 1 "$WL/f.txt")" edit
git -C "$WL" checkout -q -- f.txt
# Two worktrees named after the card, neither on its branch: each checkout takes its own.
WM="$TMP/ebook-app-wt/b/loose-live"; git -C "$APP" worktree add -q --detach "$WM" keep-f || abort loose-live-2
echo x > "$WL/own.js"
check "44 AC8 a release looks at its own worktree"      refused "$A" release loose-live review
check "44 AC8 ... and names the file there"             says "own.js"
rm "$WL/own.js"
check "44 AC8 remove takes its own"                     run "$A" worktree remove loose-live
check "44 AC8 ... and only that"                        test ! -d "$WL" -a -d "$WM"
check "44 AC8 asked again, it leaves the other alone"   run "$A" worktree remove loose-live
check "44 AC8 ... which is still there"                 test -d "$WM"
mkdir "$WL"
check "44 AC8 a directory that is no worktree"          refused "$A" worktree remove loose-live
check "44 AC8 ... is called that"                       says "not a worktree"
rmdir "$WL"; git -C "$APP" worktree remove "$WM"

for c in detached no-app many old-link; do run "$A" claim "$c" || abort "claim $c"; done
for c in detached many; do run "$A" worktree create "$c" || abort "worktree $c"; done
WD="$TMP/ebook-app-wt/a/detached"; git -C "$WD" checkout -q --detach; echo x > "$WD/loose.js"
check "38 AC4 a worktree with a detached HEAD is found" refused "$A" release detached review
check "38 AC4 ... and its file is named"                says "loose.js"
FACTORY_APP_ROOT="$TMP/nowhere" \
check "38 AC4 with no app repo, a release is refused"   refused "$A" release no-app review
check "38 AC4 ... naming the setting"                   says "FACTORY_APP_ROOT"
WM="$TMP/ebook-app-wt/a/many"; echo x > "$WM/loose.js"
shim 'case " $* " in *" worktree list --porcelain "*) "'"$REAL_GIT"'" "$@"; i=0
  while [ $i -lt 3000 ]; do printf "worktree /none/%s\nHEAD 0\nbranch refs/heads/x%s\n\n" $i $i; i=$((i+1)); done; exit 0 ;; esac'
check "38 AC4 a long list of worktrees"                 not_shimmed "$A" release many review
check "38 AC4 ... is read to its end"                   says "loose.js"
ln -s "$A" "$TMP/oldlink"
FACTORY_WT_ROOT="$TMP/oldlink" run "$A" cleanup
check "44 AC3 an old shared link: its files are no strays" silent "stray:"
check "44 AC3 ... and the link is named"                says "old link"
FACTORY_WT_ROOT="$TMP/oldlink" \
check "38 AC5 an old shared link is not followed"       refused "$A" worktree create old-link
check "38 AC5 ... and the message says what it is"      says "knowledge-repo checkout"
check "38 AC5 ... and nothing was made in this repo"    equal "$(git -C "$A" status --porcelain)" ""

# --- p0f-46: quoted markers, hooks and kept copies ------------------------------
not_grep() { ! grep -qF -- "$1" "$2"; }
has() { case "$1" in *"$2"*) return 0 ;; esac; return 1; }
reset_to_origin "$A"; reset_to_origin "$B"; rm -f "$A"/.git/factory-kept.*
# A closing heading that a review quotes closes nothing; one the script wrote does.
check "46 AC1 a quoted SPLIT heading: done is refused"   my refused "$A" release q46-done done
check "46 AC1 ... as a card with no closing record"      says "no closing record"
check "46 AC1 ... and the split is not refused"          my run "$A" split q46-split slug
check "46 AC1 ... it writes its own marker"              equal "$(grep -c '^## Review — round 2 outcome: SPLIT$' "$A/$BOARD_REL/review/q46-split.md")" 2
printf '\nVERDICT: FAIL\n' >> "$A/$BOARD_REL/review/q46-split.md"; publish "$A" q46-split || abort q46-split
check "46 AC1 ... the card stays split"                  my refused "$A" split q46-split two
check "46 AC1 ... says so"                               says "split already"
check "46 AC1 ... and can close"                         my run "$A" release q46-split done
check "46 AC1 a quoted ACCEPTED heading: not refused"    my run "$A" split --accept q46-acc slug
check "46m AC2 a quoted log heading, then a quoted SPLIT heading: done is refused" my refused "$A" release q46-hl done
check "46m AC2 ... as a card with no closing record"     says "no closing record"
check "46m AC2 ... and the split is not refused"         my run "$A" split q46-hl slug
check "46m AC2 ... the marker it writes below the real log closes the card" my refused "$A" split q46-hl two

# A hook that changes files must not make the script take a commit of the user's for its own.
reset_to_origin "$A"; rm -f "$TMP/landed-46"
printf '#!/bin/sh\ncase "${GIT_INDEX_FILE:-}" in *factory-index*) echo hooked > hooked.txt; git add hooked.txt ;; esac\n' > "$A/.git/hooks/pre-commit"; chmod +x "$A/.git/hooks/pre-commit"
shim 'case " $* " in *" commit "*) if [ -n "${GIT_INDEX_FILE:-}" ] && [ ! -e "'"$TMP"'/landed-46" ]; then
  : > "'"$TMP"'/landed-46"; ( unset GIT_INDEX_FILE; cd "'"$A"'" && echo x > userwork-46.txt && "'"$REAL_GIT"'" add userwork-46.txt && "'"$REAL_GIT"'" commit -qm user -- userwork-46.txt )
fi ;; esac'
check "46 AC1 a hook edits files, a commit lands first"  shimmed "$A" claim c46-a
check "46 AC1 ... the user's commit is not undone"       equal "$(git -C "$A" show HEAD:userwork-46.txt 2>/dev/null)" x
check "46 AC1 ... nor on origin"                         equal "$(git -C "$A" show origin/master:userwork-46.txt 2>/dev/null)" x
rm "$A/.git/hooks/pre-commit"; reset_to_origin "$A"
# A commit of the user's with no pathspec takes the staged move along, and lands first: its
# paths are the script's, so they cannot tell the two commits apart. Refusing is fine; losing the file is not.
rm -f "$TMP/landed-46"
shim 'case " $* " in *" commit "*) if [ -n "${GIT_INDEX_FILE:-}" ] && [ ! -e "'"$TMP"'/landed-46" ]; then
  : > "'"$TMP"'/landed-46"; ( unset GIT_INDEX_FILE; cd "'"$A"'" && echo x > userwork-46b.txt && "'"$REAL_GIT"'" add userwork-46b.txt && "'"$REAL_GIT"'" commit -qm user )
fi ;; esac'
shimmed "$A" claim c46-f || true; cp "$TMP/out" "$TMP/out-46f"
check "46 AC1 a commit that sweeps up the staged move: the file stays" equal "$(git -C "$A" show HEAD:userwork-46b.txt 2>/dev/null)" x
git -C "$A" fetch -q
check "46 AC1 ... and no way to give up that commit is printed" not_grep "To give the move up" "$TMP/out-46f"
check "46 AC1 ... and origin never loses it"             equal "$(git -C "$A" log origin/master --diff-filter=D --name-only --format= | grep -c userwork-46b)" 0
check "46 AC1 ... and no commit of the script undoes it" equal "$(git -C "$A" log --diff-filter=D --name-only --format= | grep -c userwork-46b)" 0
reset_to_origin "$A"

# A user's commit on top of the script's own, made by a hook or a moment later, must stay in HEAD:
# it may quote the script's message (a note of it, --fixup, -C) and it has the script's paths.
post_commit() { printf '#!/bin/sh\n[ -e %s ] && exit 0\nunset GIT_INDEX_FILE\n%s\n' "$1" "$2" > "$A/.git/hooks/post-commit"; chmod +x "$A/.git/hooks/post-commit"; }
on_top() { # on_top <card> <file> <git commit options...>: the commit that follows ours
  local c="$1" f="$2"; shift 2
  reset_to_origin "$A"; rm -f "$A/$f"
  post_commit "$f" "echo x > $f; git add $f; git commit -q $*"
  check "46 AC1 a commit on top, $*: claim works"     run "$A" claim "$c"
  check "46 AC1 ... the user's file is in HEAD"        equal "$(git -C "$A" show HEAD:$f 2>/dev/null)" x
  check "46 AC1 ... and on origin"                     equal "$(git -C "$A" show origin/master:$f 2>/dev/null)" x
  check "46 AC1 ... with the claim"                    in_col "$A" in-progress "$c"
  check "46 AC1 ... and nothing only staged"           equal "$(git -C "$A" status --porcelain)" ""
  rm "$A/.git/hooks/post-commit"
}
on_top c46-h notes-46.txt -m '"notes for: $(git log -1 --format=%s)"' -- notes-46.txt
on_top c46-i fix-46.txt --fixup=HEAD
on_top c46-j copy-46.txt -C HEAD
reset_to_origin "$A"

# A hook amends the script's own commit and origin moves before the push: the amended commit is
# the user's, not the script's, so the undo must not drop it. (Round 1 of the fix card.)
amended() { # amended <card> <file> <other card for the second session> <amend options...>
  local c="$1" f="$2" bc="$3"; shift 3
  reset_to_origin "$A"; reset_to_origin "$B"; rm -f "$A/$f" "$TMP/overtaken-46"
  printf '#!/bin/sh\ncase "$GIT_INDEX_FILE" in *factory-index*) ;; *) exit 0 ;; esac\n[ -e %s ] && exit 0\nunset GIT_INDEX_FILE\necho x > %s; git add %s\ngit commit -q --amend %s -- %s\n' "$f" "$f" "$f" "$*" "$f" > "$A/.git/hooks/post-commit"; chmod +x "$A/.git/hooks/post-commit"
  shim 'case " $* " in *" push "*) [ -e "'"$TMP"'/overtaken-46" ] || { : > "'"$TMP"'/overtaken-46"; "'"$B"'/factory/scripts/claim.sh" '"$bc"' >/dev/null 2>&1; } ;; esac'
  check "46 AC2 a hook amends our commit ($*), origin moves: refused" not_shimmed "$A" claim "$c"
  check "46 AC2 ... the user's file stays in HEAD"     equal "$(git -C "$A" show HEAD:$f 2>/dev/null)" x
  check "46 AC2 ... and nothing is only staged"        equal "$(git -C "$A" status --porcelain)" ""
  check "46 AC2 ... and the message says the commit was replaced" says "replaced"
  adv="$(sed -n 's/^ *To keep it: //p' "$TMP/out" | head -n 1)"
  rm "$A/.git/hooks/post-commit"
  check "46m AC7 ... and the advice pulls before it pushes" has "$adv" "pull --rebase"
  check "46m AC7 ... and following it publishes the file" bash -c "${adv:-false}"
  check "46m AC7 ... so origin has it"                 equal "$(git -C "$A" show origin/master:$f 2>/dev/null)" x
}
amended c46-l amend-46.txt c46-o1 --no-edit
amended c46-n amend-46b.txt c46-o2 -m '"my words"'
reset_to_origin "$A"

# A commit of the user's that lands before ours with exactly our message must not be taken for ours.
reset_to_origin "$A"; rm -f "$TMP/landed-46"
shim 'case " $* " in *" commit "*) if [ -n "${GIT_INDEX_FILE:-}" ] && [ ! -e "'"$TMP"'/landed-46" ]; then
  : > "'"$TMP"'/landed-46"; ( unset GIT_INDEX_FILE; cd "'"$A"'" && echo x > same-46.txt && "'"$REAL_GIT"'" add same-46.txt && "'"$REAL_GIT"'" commit -qm "claim(c46-p): '"$(id_in "$A")"'" -- same-46.txt )
fi ;; esac'
check "46 AC2 a user's commit with our message lands first" shimmed "$A" claim c46-p
check "46 AC2 ... is kept, with the claim built on it"  equal "$(git -C "$A" show origin/master:same-46.txt 2>/dev/null)" x
check "46 AC2 ... and the claim is on origin"           in_col "$A" in-progress c46-p
reset_to_origin "$A"

# A commit lands before ours, and ours is then amended or has a commit copied on top: ours takes
# the user's file back. If the file is staged and on disk as it landed, the script puts it back in
# HEAD with a commit of its own ("repaired"); if the user has edited it since, it does not touch it
# ("held": see held_after). Either way this run pushes nothing.
landed_then() { # landed_then <card> <file> <hook command> <repaired|held>
  local c="$1" f="$2"
  reset_to_origin "$A"; rm -f "$TMP/landed-46" "$A/$f"
  shim 'case " $* " in *" commit "*) if [ -n "${GIT_INDEX_FILE:-}" ] && [ ! -e "'"$TMP"'/landed-46" ]; then
  : > "'"$TMP"'/landed-46"; ( unset GIT_INDEX_FILE; cd "'"$A"'" && echo x > '"$f"' && "'"$REAL_GIT"'" add '"$f"' && "'"$REAL_GIT"'" commit -qm "before '"$c"'" -- '"$f"' )
fi ;; esac'
  printf '#!/bin/sh\ncase "$GIT_INDEX_FILE" in *factory-index*) ;; *) exit 0 ;; esac\n[ -e %s.v ] && exit 0\nunset GIT_INDEX_FILE\necho x > %s.v; git add %s.v\n%s\n' "$f" "$f" "$f" "$3" > "$A/.git/hooks/post-commit"; chmod +x "$A/.git/hooks/post-commit"
  check "46 AC2 a commit lands first, then ours changes ($3): refused" not_shimmed "$A" claim "$c"
  check "46 AC2 ... the user's commit is still in the history" equal "$(git -C "$A" log --format=%s | grep -c "^before $c\$")" 1
  check "46 AC2 ... and does not advise a bare push"     silent "To keep it: git"
  case "$4" in
    repaired)
      check "46m AC3 ... the user's file is back in HEAD"  equal "$(git -C "$A" show HEAD:$f 2>/dev/null)" x
      check "46m AC3 ... and not only staged"              equal "$(git -C "$A" status --porcelain -- "$f")" ""
      check "46m AC3 ... and the message says it was restored" says "restored"
      check "46m AC3 ... and is not held"                  test ! -e "$A/.git/factory-no-push" ;;
    held)
      check "46 AC2 ... and the message says not to push"   says "Do NOT push"
      check "46m AC3 ... and that it was not repaired"      says "not repaired"
      check "46m AC3 ... and the file is left as the user has it" equal "$(tail -n 1 "$A/$f")" edited
      check "46m AC3 ... and the hold is written"           test -f "$A/.git/factory-no-push" ;;
  esac
  rm "$A/.git/hooks/post-commit"
}
# After a repair, the next script of the checkout runs, and what it pushes has the file.
repaired_after() { # repaired_after <card> <file> <next card> <claim|release>
  local c="$1" f="$2" nc="$3"
  case "$4" in
    claim)   check "46m AC3 the next claim runs"           run "$A" claim "$nc" ;;
    release) check "46m AC3 the next release runs"         run "$A" release "$c" todo ;;
  esac
  git -C "$A" fetch -q
  check "46m AC3 ... and origin's tip has the file"        equal "$(git -C "$A" show origin/master:$f 2>/dev/null)" x
  check "46m AC3 ... with nothing left to push"            equal "$(git -C "$A" rev-list --count origin/master..HEAD)" 0
}
# The refusal must hold for the next script run in that checkout: it pushes whatever HEAD has.
# It stays until the user's file is back in HEAD, or the user lifts it by hand.
held_after() { # held_after <card> <file> <next card> <how the next script is run> <how the user resolves it>
  local c="$1" f="$2" nc="$3" tip
  git -C "$A" fetch -q; tip="$(git -C "$A" rev-parse origin/master)"
  case "$4" in
    claim)   check "46m AC3 the next claim is refused"        refused "$A" claim "$nc" ;;
    release) check "46m AC3 the next release is refused"      refused "$A" release "$c" todo ;;
  esac
  check "46m AC3 ... and says why"                       says "factory-no-push"
  git -C "$A" fetch -q
  check "46m AC3 ... and nothing is pushed"              equal "$(git -C "$A" rev-parse origin/master)" "$tip"
  case "$5" in
    commit) git -C "$A" commit -qm "restore $f"
            check "46m AC3 once the file is back in HEAD, the next script runs" run "$A" claim "$nc"
            git -C "$A" fetch -q
            check "46m AC3 ... and publishes the file"   equal "$(git -C "$A" show origin/master:$f 2>/dev/null)" x ;;
    remove) rm -f "$A/.git/factory-no-push"
            check "46m AC3 once the user lifts it by hand, the next script runs" run "$A" release "$c" todo
            git -C "$A" fetch -q
            check "46m AC3 ... and pushes"               differ "$(git -C "$A" rev-parse origin/master)" "$tip" ;;
  esac
}
landed_then c46-q u32-46.txt "git commit -q -C HEAD -- u32-46.txt.v" repaired
repaired_after c46-q u32-46.txt c46-t1 claim
landed_then c46-r u33-46.txt "git commit -q --amend -m 'my words' -- u33-46.txt.v" repaired
repaired_after c46-r u33-46.txt c46-t2 release
# The user has edited the file since: nothing is repaired over it, and the hold stops the next script.
landed_then c46-qe u34-46.txt "git commit -q -C HEAD -- u34-46.txt.v; echo edited >> u34-46.txt" held
held_after c46-qe u34-46.txt c46-t4 claim commit
landed_then c46-re u35-46.txt "git commit -q --amend -m 'my words' -- u35-46.txt.v; echo edited >> u35-46.txt" held
held_after c46-re u35-46.txt c46-t5 release remove
rm -f "$A/.git/factory-no-push"; reset_to_origin "$A"

# p0f-46.m1-gathered: which commit is ours must not depend on how long HEAD's reflog is, or on
# whether it exists. A hook that amends or copies our commit, and a reflog that is empty, missing
# or trimmed while the script runs, must still leave the user's file in HEAD.
hook46() { # hook46 <body>: runs once, after the script's own commit only
  printf '#!/bin/sh\ncase "${GIT_INDEX_FILE:-}" in *factory-index*) ;; *) exit 0 ;; esac\n[ -e "%s" ] && exit 0\n: > "%s"\nunset GIT_INDEX_FILE\n%s\n' "$TMP/once-46" "$TMP/once-46" "$1" > "$A/.git/hooks/post-commit"; chmod +x "$A/.git/hooks/post-commit"
}
overtaken() { # overtaken <card of the other session>: origin moves just before the first push
  shim 'case " $* " in *" push "*) [ -e "'"$TMP"'/overtaken-46" ] || { : > "'"$TMP"'/overtaken-46"; "'"$B"'/factory/scripts/claim.sh" '"$1"' >/dev/null 2>&1; } ;; esac'
}
age_first_reflog_entry() { local f="$A/.git/logs/HEAD"; awk 'NR==1{ sub(/> [0-9]+ /, "> 1500000000 ") } {print}' "$f" > "$f.t" && mv "$f.t" "$f"; }
fresh46() { reset_to_origin "$A"; reset_to_origin "$B"; rm -f "$TMP/once-46" "$TMP/overtaken-46" "$TMP/landed-46" "$A/.git/factory-no-push" "$A/.git/hooks/post-commit"
            git -C "$A" config --unset core.logAllRefUpdates 2>/dev/null || true; rm -f "$TMP/shim/git"; }
amend_refused() { # amend_refused <name> <card> <file>: refused, the amended commit stays, nothing only staged
  check "46m $1: refused"                       not_shimmed "$A" claim "$2"
  check "46m $1: the file is in HEAD"           equal "$(git -C "$A" show HEAD:$3 2>/dev/null)" x
  check "46m $1: and nothing is only staged"    equal "$(git -C "$A" status --porcelain)" ""
  check "46m $1: and the claim is not on origin" equal "$(git -C "$A" fetch -q; git -C "$A" show origin/master:$BOARD_REL/in-progress/$2.md 2>/dev/null | wc -l | tr -d ' ')" 0
}
AMEND='git commit -q --amend --no-edit -- '

fresh46; rm -f "$A/.git/logs/HEAD"
hook46 "echo x > n12.txt; git add n12.txt; $AMEND n12.txt"; overtaken o46m-12
amend_refused "AC5 HEAD's reflog is missing (S12)" c46m-12 n12.txt

fresh46; git -C "$A" reflog expire --expire=now HEAD
hook46 "echo x > n13.txt; git add n13.txt; $AMEND n13.txt"; overtaken o46m-13
amend_refused "AC5 HEAD's reflog is emptied (S13)" c46m-13 n13.txt

fresh46; age_first_reflog_entry
hook46 "git reflog expire HEAD; echo x > n14.txt; git add n14.txt; git commit -q -C HEAD -- n14.txt"
check "46m AC5 an entry expires during the commit, a copy on top (S14): claim works" run "$A" claim c46m-14
check "46m AC5 ... the user's file is in HEAD"        equal "$(git -C "$A" show HEAD:n14.txt 2>/dev/null)" x
check "46m AC5 ... and on origin"                     equal "$(git -C "$A" show origin/master:n14.txt 2>/dev/null)" x
check "46m AC5 ... with the claim"                    in_col "$A" in-progress c46m-14
check "46m AC5 ... and nothing only staged"           equal "$(git -C "$A" status --porcelain)" ""

fresh46; age_first_reflog_entry
hook46 "git reflog expire HEAD; echo x > n15.txt; git add n15.txt; $AMEND n15.txt"; overtaken o46m-15
amend_refused "AC5 an entry expires during the commit, an amend (S15)" c46m-15 n15.txt

# Our entry is gone too: nothing proves which commit is ours, so none is dropped.
fresh46
hook46 "echo x > n16.txt; git add n16.txt; $AMEND n16.txt; git reflog expire --expire=now --all"; overtaken o46m-u1
amend_refused "AC5 every reflog is wiped after an amend" c46m-u1 n16.txt
check "46m AC5 ... and it says it is not clear which commit is ours" says "not clear which commit"

# The override of core.logAllRefUpdates is what keeps a reflog there to be read.
fresh46; git -C "$A" config core.logAllRefUpdates false; rm -rf "$A/.git/logs"
check "46m AC6 no reflog and logAllRefUpdates=false: a plain claim works" run "$A" claim c46m-pf
check "46m AC6 ... and is on origin"                  equal "$(git -C "$A" fetch -q; git -C "$A" ls-tree --name-only origin/master -- $BOARD_REL/in-progress/c46m-pf.md)" "$BOARD_REL/in-progress/c46m-pf.md"
fresh46; git -C "$A" config core.logAllRefUpdates false; rm -rf "$A/.git/logs"
hook46 "echo x > n21.txt; git add n21.txt; $AMEND n21.txt"; overtaken o46m-21
amend_refused "AC6 logAllRefUpdates=false, no logs, an amend (S21)" c46m-21 n21.txt
fresh46

# Low 4: a token that another commit carries with something added is not ours.
rm -f "$TMP/landed-46"
shim 'case " $* " in *" commit "*) if [ -n "${GIT_INDEX_FILE:-}" ] && [ ! -e "'"$TMP"'/landed-46" ]; then
  : > "'"$TMP"'/landed-46"; for a in "$@"; do tok="$a"; done
  ( unset GIT_INDEX_FILE; cd "'"$A"'" && echo x > u36-46.txt && "'"$REAL_GIT"'" add u36-46.txt && "'"$REAL_GIT"'" commit -qm copy -m "${tok}7" -- u36-46.txt )
fi ;; esac'
check "46m AC4 a commit that holds our token plus a digit lands first: claim works" shimmed "$A" claim c46m-36
check "46m AC4 ... the user's file is in HEAD"        equal "$(git -C "$A" show HEAD:u36-46.txt 2>/dev/null)" x
check "46m AC4 ... and on origin"                     equal "$(git -C "$A" show origin/master:u36-46.txt 2>/dev/null)" x
check "46m AC4 ... with the claim"                    in_col "$A" in-progress c46m-36
fresh46

# A commit lands first and our commit is then amended, with no reflog to prove which is ours: the
# file is put back in HEAD all the same, or, if the user has edited it, the hold stops the next script.
unproven() { # unproven <card> <file> <hook tail>
  fresh46
  shim 'case " $* " in *" commit "*) if [ -n "${GIT_INDEX_FILE:-}" ] && [ ! -e "'"$TMP"'/landed-46" ]; then
  : > "'"$TMP"'/landed-46"; ( unset GIT_INDEX_FILE; cd "'"$A"'" && echo x > '"$2"' && "'"$REAL_GIT"'" add '"$2"' && "'"$REAL_GIT"'" commit -qm before -- '"$2"' )
fi ;; esac'
  hook46 "echo x > $2.v; git add $2.v; $AMEND $2.v; git reflog expire --expire=now --all$3"
}
unproven c46m-u2 u17-46.txt "; echo edited >> u17-46.txt"
check "46m AC3 a commit lands first, ours is amended, no reflog, file edited: refused" not_shimmed "$A" claim c46m-u2
check "46m AC3 ... and not repaired over the edit"      says "not repaired"
held_after c46m-u2 u17-46.txt c46-t3 claim commit
unproven c46m-u3 u18-46.txt ""
check "46m AC3 a commit lands first, ours is amended, no reflog: refused" not_shimmed "$A" claim c46m-u3
check "46m AC3 ... the user's file is back in HEAD"      equal "$(git -C "$A" show HEAD:u18-46.txt 2>/dev/null)" x
check "46m AC3 ... and not only staged"                  equal "$(git -C "$A" status --porcelain -- u18-46.txt)" ""
rm -f "$A/.git/hooks/post-commit"
repaired_after c46m-u3 u18-46.txt c46-t6 claim
fresh46

# p0f-46.m1.f1: the repair for each kind of change that can land first, with names git quotes, and its guards.
# L lands just before ours, and a hook then puts a -C HEAD commit on top of ours: ours takes L back.
( cd "$A" && echo base > mod.txt && echo base > del.txt && echo base > exe.sh && echo base > old.txt && echo base > 'q"t.txt' && echo base > 'q"u.txt' && echo base > mod2.txt && echo base > del2.txt && echo base > mod3.txt && echo base > mod4.txt \
  && git add mod.txt del.txt exe.sh old.txt 'q"t.txt' 'q"u.txt' mod2.txt del2.txt mod3.txt mod4.txt && git commit -qm "files for the repair checks" && git push -q ) >/dev/null 2>&1 || abort "repair files"
reset_to_origin "$B"
rland() { # rland <card> <what L does, a shell script> <hook tail> [<more git shim cases>]
  local c="$1"
  fresh46; rm -f "$TMP/conc-46"
  printf '%s\n' "$2" > "$TMP/L-46.sh"
  shim 'case " $* " in *" commit "*) if [ -n "${GIT_INDEX_FILE:-}" ] && [ ! -e "'"$TMP"'/landed-46" ]; then
  : > "'"$TMP"'/landed-46"; ( unset GIT_INDEX_FILE; cd "'"$A"'" && sh "'"$TMP"'/L-46.sh" )
fi ;; '"${4:-}"' esac'
  hook46 "echo x > v-$c.txt; git add v-$c.txt; git commit -q -C HEAD -- v-$c.txt$3"
  check "46f1 $c: ours is covered, so refused" not_shimmed "$A" claim "$c"
  rm -f "$A/.git/hooks/post-commit"
}
repaired() { # repaired <card> <next card>: HEAD has it all, the next claim runs and pushes it
  check "46f1 $1: ... the message says restored"         says "restored"
  check "46f1 $1: ... nothing is left only staged"       equal "$(git -C "$A" status --porcelain)" ""
  check "46f1 $1: ... and no hold"                       test ! -e "$A/.git/factory-no-push"
}
pushed() { # pushed <card> <next card>
  check "46f1 $1: the next claim runs"                   run "$A" claim "$2"
  git -C "$A" fetch -q
}
held() { # held <card>
  check "46f1 $1: ... the message says it was not repaired" says "not repaired"
  check "46f1 $1: ... and the hold is written"              test -f "$A/.git/factory-no-push"
}
tail1() { git -C "$A" show "$1" 2>/dev/null | tail -n 1; }
mode_of() { git -C "$A" ls-tree "$1" -- "$2" 2>/dev/null | cut -c1-6; }

rland r46-1 'echo changed >> mod.txt; git add mod.txt; git commit -qm L' ""
repaired r46-1 r46n-1
check "46f1 r46-1: a landed modification is in HEAD"    equal "$(tail1 HEAD:mod.txt)" changed
pushed r46-1 r46n-1
check "46f1 r46-1: ... and on origin's tip"            equal "$(tail1 origin/master:mod.txt)" changed

rland r46-2 'git rm -q del.txt; git commit -qm L' ""
repaired r46-2 r46n-2
check "46f1 r46-2: a landed deletion is in HEAD"        equal "$(git -C "$A" ls-tree HEAD -- del.txt)" ""
pushed r46-2 r46n-2
check "46f1 r46-2: ... and on origin's tip"            equal "$(git -C "$A" ls-tree origin/master -- del.txt)" ""

rland r46-3 'chmod +x exe.sh; git add exe.sh; git commit -qm L' ""
repaired r46-3 r46n-3
check "46f1 r46-3: a landed chmod +x is in HEAD"        equal "$(mode_of HEAD exe.sh)" 100755
pushed r46-3 r46n-3
check "46f1 r46-3: ... and on origin's tip"            equal "$(mode_of origin/master exe.sh)" 100755

rland r46-4 'git mv old.txt new.txt; git commit -qm L' ""
repaired r46-4 r46n-4
check "46f1 r46-4: a landed rename is in HEAD: the new name" equal "$(tail1 HEAD:new.txt)" base
check "46f1 r46-4: ... and the old one is gone"        equal "$(git -C "$A" ls-tree HEAD -- old.txt)" ""
pushed r46-4 r46n-4
check "46f1 r46-4: ... and on origin's tip"            equal "$(git -C "$A" ls-tree --name-only origin/master -- old.txt new.txt)" new.txt

# Names that git quotes: a backslash, a quote, a letter outside ASCII.
rland r46-5 'echo x > '"'"'b\s.md'"'"'; echo x > "é.txt"; git add '"'"'b\s.md'"'"' "é.txt"; git commit -qm L' ""
repaired r46-5 r46n-5
check "46f1 r46-5: a landed b\\s.md is in HEAD"        equal "$(tail1 'HEAD:b\s.md')" x
check "46f1 r46-5: ... and é.txt"                      equal "$(tail1 'HEAD:é.txt')" x
pushed r46-5 r46n-5
check "46f1 r46-5: ... and on origin's tip"            equal "$(tail1 'origin/master:b\s.md')" x

rland r46-6 'echo changed >> '"'"'q"t.txt'"'"'; echo x > norm.txt; git add '"'"'q"t.txt'"'"' norm.txt; git commit -qm L' ""
repaired r46-6 r46n-6
check "46f1 r46-6: a landed change of q\"t.txt is in HEAD" equal "$(tail1 'HEAD:q"t.txt')" changed
check "46f1 r46-6: ... and norm.txt"                   equal "$(tail1 HEAD:norm.txt)" x
pushed r46-6 r46n-6
check "46f1 r46-6: ... and on origin's tip"            equal "$(tail1 'origin/master:q"t.txt')" changed

# Edited since, with a quoted name: held, and the hold lifts once the staged file is committed.
rland r46-7 'echo changed >> '"'"'q"u.txt'"'"'; git add '"'"'q"u.txt'"'"'; git commit -qm L' "; echo more >> 'q\"u.txt'"
held r46-7
check "46f1 r46-7: ... the user's edit is left as it is" grep -q more "$A/q\"u.txt"
check "46f1 r46-7: ... the next claim is refused"      refused "$A" claim r46n-7
git -C "$A" commit -qm "restore q"
check "46f1 r46-7: once it is committed, the next claim runs" run "$A" claim r46n-7
git -C "$A" fetch -q
check "46f1 r46-7: ... and origin has the staged change" equal "$(tail1 'origin/master:q"u.txt')" changed

# A commit lands between the repair's read of HEAD and its update-ref: it is not dropped, nothing is repaired.
rland r46-8 'echo cas > cas-L.txt; git add cas-L.txt; git commit -qm L' "" '*" commit-tree "*) [ -e "'"$TMP"'/conc-46" ] || { : > "'"$TMP"'/conc-46"; ( unset GIT_INDEX_FILE GIT_DIR; cd "'"$A"'" && echo c > conc-46.txt && "'"$REAL_GIT"'" add conc-46.txt && "'"$REAL_GIT"'" commit -qm conc -- conc-46.txt ) >/dev/null 2>&1; } ;;'
held r46-8
check "46f1 r46-8: ... the commit that landed meanwhile is in HEAD" equal "$(tail1 HEAD:conc-46.txt)" c
check "46f1 r46-8: ... and is not only staged"         equal "$(git -C "$A" status --porcelain -- conc-46.txt)" ""

# What is staged is not what landed (the disk is): nothing is repaired over it.
rland r46-9 'echo L >> mod2.txt; git add mod2.txt; git commit -qm L' "; echo other > mod2.txt; git add mod2.txt; printf 'base\nL\n' > mod2.txt"
held r46-9
check "46f1 r46-9: ... what the user staged is still staged" equal "$(git -C "$A" show :mod2.txt)" other

# The landed commit deleted a file, and the user has made it again: nothing is repaired over it.
rland r46-10 'git rm -q del2.txt; git commit -qm L' "; echo y > del2.txt; git add del2.txt"
held r46-10
check "46f1 r46-10: ... the file is as the user has it"  equal "$(git -C "$A" show :del2.txt)" y

# The hold file is read strictly: one that cannot be read keeps the hold, and is never deleted by the script.
HOLD="$A/.git/factory-no-push"
oblob="$(printf 'base\n' | git -C "$A" hash-object --stdin)"; nblob="$(printf 'base\nL\n' | git -C "$A" hash-object --stdin)"
unreadable() { # unreadable <what was done to the file>: refused, says so, and the file is still there
  check "46f1 hold: $1: the next claim is refused"     refused "$A" claim "$2"
  check "46f1 hold: $1: ... it says it cannot be read"  says "cannot be read"
  check "46f1 hold: $1: ... and the file is kept"       test -f "$HOLD"
}
rland r46-11 'echo L >> mod3.txt; git add mod3.txt; git commit -qm L' "; echo other > mod3.txt; git add mod3.txt; printf 'base\nL\n' > mod3.txt"
held r46-11
cp "$HOLD" "$TMP/hold-good"
check "46f1 hold: a file that reads is held"            refused "$A" claim r46n-11
check "46f1 hold: ... and says the files are taken back" says "takes these files back"
size="$(wc -c < "$TMP/hold-good" | tr -d ' ')"
head -c $((size - 1)) "$TMP/hold-good" > "$HOLD";                       unreadable "cut before its last NUL" r46n-11
printf '# a header, and nothing else\0' > "$HOLD";                       unreadable "header only" r46n-11
: > "$HOLD";                                                             unreadable "empty" r46n-11
printf '%s 100644 %s\tmod3.txt\0' "$oblob" "$nblob" > "$HOLD";           unreadable "no header" r46n-11
printf '# a header\0not a record\0' > "$HOLD";                           unreadable "a record that is none" r46n-11
{ cat "$TMP/hold-good"; printf '%s 100644 %s\tzz.txt\0' "$oblob" "$nblob"; } > "$TMP/hold-two"
size="$(wc -c < "$TMP/hold-two" | tr -d ' ')"
head -c $((size - 1)) "$TMP/hold-two" > "$HOLD";                         unreadable "two records, the last cut short" r46n-11
cp "$TMP/hold-good" "$HOLD"
check "46f1 hold: put back, it holds as before"         refused "$A" claim r46n-11
rm -f "$HOLD"
check "46f1 hold: deleted by hand, the next claim runs" run "$A" claim r46n-11

# A hold written before this card (one line a record, no NUL) is read, not thrown away.
rland r46-12 'echo L >> mod4.txt; git add mod4.txt; git commit -qm L' "; echo other > mod4.txt; git add mod4.txt; printf 'base\nL\n' > mod4.txt"
held r46-12
printf '# Nothing may push this checkout until the files below are back in HEAD.\n# Commit %s was built without %s and takes back what that changed.\n# Delete this file to push anyway.\n%s\tmod4.txt\n' x y "$oblob" > "$HOLD"
check "46f1 hold: a hold of the old format: the next claim is refused" refused "$A" claim r46n-12
check "46f1 hold: ... it says the files are taken back"  says "takes these files back"
check "46f1 hold: ... and the file is kept"             test -f "$HOLD"
printf '# header\n%s\t"q\\"t.txt"\n' "$oblob" > "$HOLD";                 unreadable "an old record with a quoted path" r46n-12
printf '# header\n%s\tmod4.txt' "$oblob" > "$HOLD";                      unreadable "an old record cut before its newline" r46n-12
printf '# header\n%s\tmod4.txt\n' "$oblob" > "$HOLD"
git -C "$A" commit -qm "what the user staged"
check "46f1 hold: once HEAD no longer takes it back, the next claim runs" run "$A" claim r46n-12
check "46f1 hold: ... and the hold is gone"             test ! -e "$HOLD"
fresh46

# An edit made while the push runs is kept, staged or not; and a copy that fails stops the undo.
reset_to_origin "$A"
pre_push "unset GIT_DIR GIT_INDEX_FILE; cd '$A' && echo staged-by-hook >> '$A/$BOARD_REL/in-progress/c46-b.md' && git add '$A/$BOARD_REL/in-progress/c46-b.md'"
check "46 AC2 an edit that a hook staged: refused"       refused "$A" claim c46-b
check "46 AC2 ... is kept, and the place is said"        kept_has staged-by-hook
check "46 AC2 ... and the claim is undone"               in_col "$A" todo c46-b
check "46 AC2 ... with nothing left over"                equal "$(git -C "$A" status --porcelain)" ""
reset_to_origin "$A"
# Staged, and the file on disk is then saved over with the older text: only the index has it.
pre_push "unset GIT_DIR GIT_INDEX_FILE; cd '$A' && f='$A/$BOARD_REL/in-progress/c46-g.md' && cp \"\$f\" '$TMP/old46' && echo staged-only >> \"\$f\" && git add \"\$f\" && cp '$TMP/old46' \"\$f\""
check "46 AC2 an edit that is only staged: refused"      refused "$A" claim c46-g
check "46 AC2 ... is kept, and the place is said"        kept_has staged-only
check "46 AC2 ... and the claim is undone"               in_col "$A" todo c46-g
check "46 AC2 ... with nothing left over"                equal "$(git -C "$A" status --porcelain)" ""
reset_to_origin "$A"
pre_push "echo typed-3 >> '$A/$BOARD_REL/in-progress/c46-c.md'"
mkdir "$TMP/cpfail"; printf '#!/bin/sh\nexit 1\n' > "$TMP/cpfail/cp"; chmod +x "$TMP/cpfail/cp"
no_cp() { ! PATH="$TMP/cpfail:$PATH" run "$@"; }
check "46 AC2 a copy that cannot be made: refused"       no_cp "$A" claim c46-c
check "46 AC2 ... the edited file is not replaced"       grep -q typed-3 "$A/$BOARD_REL/in-progress/c46-c.md"
check "46 AC2 ... and the message says so"               says "could not be copied"
rm -f "$A/$BOARD_REL/in-progress/c46-c.md" "$A/.git/hooks/pre-push"; reset_to_origin "$A"; rm -rf "$TMP/cpfail"

# Two commits on top of ours: the printed way to give the move up keeps both.
rm -f "$A/mine-5.txt" "$A/mine-6.txt"
printf '#!/bin/sh\n[ -e mine-5.txt ] && exit 0\nunset GIT_INDEX_FILE\necho x > mine-5.txt; echo x > mine-6.txt\ngit add mine-5.txt; git commit -qm mine-5 -- mine-5.txt\ngit add mine-6.txt; git commit -qm mine-6 -- mine-6.txt\n' > "$A/.git/hooks/post-commit"; chmod +x "$A/.git/hooks/post-commit"
pre_push :
check "46 AC3 two commits right after ours: refused"     refused "$A" claim c46-c
rm "$A/.git/hooks/pre-push" "$A/.git/hooks/post-commit"
give_up="$(sed -n 's/^ *To give the move up: //p' "$TMP/out")"
check "46 AC3 ... the printed way to give it up works"   bash -c "${give_up:-false}"
check "46 AC3 ... the card is back"                      in_col "$A" todo c46-c
check "46 AC3 ... and both commits are still there"      equal "$(git -C "$A" show HEAD:mine-5.txt 2>/dev/null)$(git -C "$A" show HEAD:mine-6.txt 2>/dev/null)" xx
reset_to_origin "$A"; rm -f "$A/mine-5.txt" "$A/mine-6.txt"

# A merge with conflicts, a merge that put an edit aside, and a worktree root that is a link.
reset_to_origin "$A"; reset_to_origin "$B"
echo theirs-46 >> "$B/$H"; publish "$B" theirs-46 || abort theirs-46
echo ours-46 >> "$A/$H"; git -C "$A" commit -qam ours-46; git -C "$A" fetch -q; git -C "$A" merge -q origin/master >/dev/null 2>&1
check "46 AC4 a merge that has conflicts: refused"       refused "$A" claim c46-d
check "46 AC4 ... and is called a merge"                 says "merge"
check "46 AC4 ... not an empty stash"                    silent "git stash list"
check "46 AC4 the same for a release"                    refused "$A" release c46-d todo
check "46 AC4 ... says it too"                           silent "git stash list"
git -C "$A" merge --abort; reset_to_origin "$A"
run "$A" worktree create c46-w || abort c46-w
WN="$TMP/ebook-app-wt/a/c46-w"
{ echo a > "$WN/t.txt"; git -C "$WN" add t.txt; git -C "$WN" commit -qm t; git -C "$WN" checkout -q -b side; git -C "$WN" commit -q --allow-empty -m s
  git -C "$WN" checkout -q card/c46-w; git -C "$WN" commit -q --allow-empty -m m; echo edit >> "$WN/t.txt"
  git -C "$WN" merge --autostash --no-commit --no-ff side >/dev/null 2>&1; } || true
[ -e "$(git -C "$WN" rev-parse --absolute-git-dir)/MERGE_AUTOSTASH" ] || abort "no merge autostash"
check "46 AC4 a merge with an autostash: not removed"    refused "$A" worktree remove c46-w
check "46 AC4 ... and the message says why"              says "autostash"
git -C "$WN" merge --abort
check "46 AC4 ... the edit comes back"                   equal "$(tail -n 1 "$WN/t.txt")" edit
git -C "$WN" checkout -q -- t.txt
check "46 AC4 ... and then it is removed"                run "$A" worktree remove c46-w
git -C "$APP" branch -q -D side 2>/dev/null || true
mkdir "$TMP/real-wt"; ln -s "$TMP/real-wt" "$TMP/link-wt"
run "$A" claim c46-s && FACTORY_WT_ROOT="$TMP/link-wt" run "$A" worktree create c46-s || abort c46-s
git -C "$TMP/real-wt/c46-s" checkout -q --detach; echo x > "$TMP/real-wt/c46-s/loose.js"
FACTORY_WT_ROOT="$TMP/link-wt" run "$A" cleanup
check "46 AC4 a root through a link: the worktree is live" says "live: $TMP/real-wt/c46-s"
check "46 AC4 ... and not stray as well"                 silent "stray:"
# Another worktree of that name stands elsewhere, and git lists them by path, so it comes after this
# checkout's own: the own one must still be the one read.
git -C "$APP" worktree add -q --detach "$TMP/zz-wt/c46-s" HEAD || abort "second worktree"
FACTORY_WT_ROOT="$TMP/link-wt" \
check "46 AC4 ... its uncommitted file is found"         refused "$A" release c46-s review
check "46 AC4 ... and named"                             says "loose.js"
rm "$TMP/real-wt/c46-s/loose.js"
git -C "$APP" worktree remove --force "$TMP/zz-wt/c46-s"
FACTORY_WT_ROOT="$TMP/link-wt" run "$A" worktree remove c46-s

# What the script wrote itself is not copied; the copies that are made are listed.
reset_to_origin "$A"; rm -f "$A"/.git/factory-kept.*
shim 'case " $* " in *" add -- "*) [ -n "${GIT_INDEX_FILE:-}" ] || { echo "index.lock exists" >&2; exit 128; } ;; esac'
check "46 AC5 the script's own half-written card"        not_shimmed "$A" claim c46-k
check "46 AC5 ... is undone"                             says "nothing was moved"
check "46 AC5 ... without a copy of it"                  test -z "$(ls "$A"/.git/factory-kept.* 2>/dev/null)"
echo "an edit" > "$A/.git/factory-kept.99.todo.c46-x.md"
run "$A" cleanup
check "46 AC5 cleanup lists a kept copy"                 says "factory-kept.99.todo.c46-x.md"
run "$A" cleanup --apply
check "46 AC5 ... and --apply keeps it"                  test -f "$A/.git/factory-kept.99.todo.c46-x.md"
rm "$A/.git/factory-kept.99.todo.c46-x.md"; run "$A" cleanup
check "46 AC5 ... with none, nothing is listed"          silent "factory-kept"
check "46 AC5 claim-protocol.md says what they are"      grep -q 'factory-kept' "$FACTORY_DIR/standards/claim-protocol.md"
reset_to_origin "$A"

not_in()   { [ ! -f "$A/$BOARD_REL/$1/$2.md" ]; }
# --- p0f-56: a todo card folded into a known-issues list -------------------------
KI=kitest/known-issues-t.md
run "$A" claim fold-claimed || abort "claim fold-claimed"
git -C "$A" pull -q --rebase
check "56 AC2 a card that is not in the list is refused"   refused "$A" release --folded "$KI" -m "folded into known-issues-t.md" fold-nl
check "56 AC2 ... and the card is named"                   says "fold-nl"
check "56 AC2 a longer id is not the card's id"            refused "$A" release --folded "$KI" -m "folded into known-issues-t.md" fold-x1
check "56 AC2 a file not named known-issues-*.md"          refused "$A" release --folded kitest/notes-t.md -m "folded into notes-t.md" fold-1
check "56 AC2 a list that does not exist"                  refused "$A" release --folded kitest/known-issues-none.md -m "folded into known-issues-none.md" fold-1
check "56 AC2 a claimed card"                              refused "$A" release --folded "$KI" -m "folded into known-issues-t.md" fold-claimed
check "56 AC2 a card in review/"                           refused "$A" release --folded "$KI" -m "folded into known-issues-t.md" fold-review
check "56 AC2 a code card"                                 refused "$A" release --folded "$KI" -m "folded into known-issues-t.md" fold-code
check "56 AC2 an unknown card"                             refused "$A" release --folded "$KI" -m "folded into known-issues-t.md" fold-ghost
check "56 AC1 no note is refused"                          refused "$A" release --folded "$KI" fold-1
check "56 AC1 a note that names no list is refused"        refused "$A" release --folded "$KI" -m "done" fold-1
check "56 AC1 --folded needs its value"                    refused "$A" release --folded
check "56 AC1 no card ids is refused"                      refused "$A" release --folded "$KI" -m "folded into known-issues-t.md"
check "56 AC2 one bad id in many moves none"               refused "$A" release --folded "$KI" -m "folded into known-issues-t.md" fold-1 fold-nl
check "56 AC2 ... the good one stays in todo/"             in_col "$A" todo fold-1
check "56 AC2 --folded takes no other destination"         refused "$A" release fold-1 done --folded "$KI" -m "folded into known-issues-t.md"
check "56 AC2 a refusal leaves the checkout clean"         equal "$(git -C "$A" status --porcelain)" ""
before="$(git -C "$A" rev-list --count HEAD)"
check "56 AC3 three cards fold in one call"                run "$A" release --folded "$KI" -m "folded into known-issues-t.md" fold-1 fold-2 fold-3
check "56 AC3 ... one commit"                              equal "$(( $(git -C "$A" rev-list --count HEAD) - before ))" 1
check "56 AC3 ... pushed"                                  equal "$(git -C "$A" rev-parse HEAD)" "$(git -C "$REMOTE" rev-parse master)"
check "56 AC1 ... the card is in done/"                    in_col "$A" done fold-2
check "56 AC1 ... and no longer in todo/"                  not_in todo fold-2
check "56 AC1 ... status says done"                        equal "$(field "$A" done fold-3 status)" "done"
check "56 AC1 ... the closure marker names the list"       grep -qF "## Review — outcome: FOLDED into $KI" "$A/$BOARD_REL/done/fold-1.md"
check "56 AC1 ... the handoff log records the fold"        grep -qE "^- .*folded into $KI" "$A/$BOARD_REL/done/fold-1.md"
check "56 AC1 ... and the claim stays empty"               equal "$(field "$A" done fold-1 claimed_by)" ""
check "56 AC1 ... a fold does not name the other cards"    not_grep "fold-2" "$A/$BOARD_REL/done/fold-1.md"
check "56 AC1 a folded card cannot be folded again"        refused "$A" release --folded "$KI" -m "folded into known-issues-t.md" fold-1
git -C "$B" pull -q --rebase
check "56 AC1 a folded card cannot be claimed"            exits 2 "$B" claim fold-1
check "56 AC1 an absolute list path works"                 run "$A" release --folded "$A/$KI" -m "folded into known-issues-t.md" fold-x10
check "56 AC4 the other session sees the fold"          equal "$(git -C "$B" pull -q --rebase && ls "$B/$BOARD_REL/done" | grep -c "^fold-")" 4


# p0f-56 round 1, High 1: the fold's push can be rejected because a session claimed one of its cards.
# The fold must then be undone and every check run again on what origin holds, never rebased over it.
cat > "$A/.git/hooks/pre-push" <<HOOK
#!/bin/sh
[ -s "$TMP/hookcmd" ] || exit 0
cmd="\$(cat "$TMP/hookcmd")"; : > "$TMP/hookcmd"
unset GIT_DIR GIT_INDEX_FILE GIT_WORK_TREE
eval "\$cmd" >/dev/null 2>&1
exit 0
HOOK
chmod +x "$A/.git/hooks/pre-push"
git -C "$A" pull -q --rebase
claim_between() { printf '"%s/factory/scripts/claim.sh" %s\n' "$B" "$1" > "$TMP/hookcmd"; }
for kind in rb rs; do
  claim_between "$kind-2"
  check "56 R1 $kind: a claim between sync and push refuses the fold" refused "$A" release --folded "$KI" -m "folded into known-issues-t.md" "$kind-1" "$kind-2" "$kind-3"
  check "56 R1 $kind: ... naming the claimed card"         says "$kind-2"
  check "56 R1 $kind: ... leaves no rebase behind"         test ! -d "$A/.git/rebase-merge" -a ! -d "$A/.git/rebase-apply"
  check "56 R1 $kind: ... and a clean checkout"            equal "$(git -C "$A" status --porcelain)" ""
  git -C "$A" fetch -q
  check "56 R1 $kind: ... the claim is on origin"          test -n "$(git -C "$A" ls-tree -r --name-only origin/master | grep "in-progress/$kind-2.md")"
  check "56 R1 $kind: ... the other cards are not folded on origin" equal "$(git -C "$A" ls-tree -r --name-only origin/master | grep -c "done/$kind-")" 0
  check "56 R1 $kind: ... and not folded here"             equal "$(git -C "$A" ls-tree -r --name-only HEAD | grep -c "done/$kind-")" 0
  check "56 R1 $kind: ... nor in the same two columns"     equal "$(git -C "$A" ls-tree -r --name-only origin/master | grep -c "/$kind-2.md")" 1
done
git -C "$A" pull -q --rebase
printf 'cd "%s" && git pull -q --rebase && echo x > kitest/other.txt && git add kitest/other.txt && git commit -qm other && git push -q\n' "$B" > "$TMP/hookcmd"
check "56 R1 an unrelated push in between: the fold is redone" run "$A" release --folded "$KI" -m "folded into known-issues-t.md" ro-1 ro-2 ro-3
check "56 R1 ... all three are on origin in done/"       equal "$(git -C "$A" fetch -q; git -C "$A" ls-tree -r --name-only origin/master | grep -c "done/ro-")" 3
check "56 R1 ... and none left in todo/"                 equal "$(git -C "$A" ls-tree -r --name-only origin/master | grep -c "todo/ro-")" 0
check "56 R1 ... and the checkout is level with origin"  equal "$(git -C "$A" rev-parse HEAD)" "$(git -C "$A" rev-parse origin/master)"
rm -f "$A/.git/hooks/pre-push"

# --- the race itself still has one winner ---------------------------------------
git -C "$B" pull -q --rebase
claim_code() { local r=0; "$1/factory/scripts/claim.sh" "$2" >"$TMP/$3" 2>&1 || r=$?; echo "$r" > "$TMP/$3.code"; }
claim_code "$A" race r1 & claim_code "$B" race r2 & wait
check "RACE one card, two sessions: one winner, one 2"  equal "$(sort "$TMP/r1.code" "$TMP/r2.code" | tr '\n' ' ')" "0 2 "
claim_code "$A" race-x r3 & claim_code "$B" race-y r4 & wait
check "RACE two cards, two sessions: both win"          equal "$(cat "$TMP/r3.code" "$TMP/r4.code" | tr '\n' ' ')" "0 0 "

# --- p0f-29, p0f-35: the records of the gates ------------------------------------
DOD="$FACTORY_DIR/standards/definition-of-done.md"
gates() { printf '%s\n' "$1" > "$TMP/record.md"; "$FACTORY_DIR/scripts/tests/gate-records.sh" "$DOD" "$TMP/record.md" >"$TMP/out" 2>&1; }
not_gates() { ! gates "$1"; }
check "35 AC3 right counts are fine"                    gates "Gates: Research ×3, Design ×2, Spec ×1."
check "35 AC3 a wrong count is found"                   not_gates "Gates: Research ×3, Design ×1."
check "35 AC3 ... and named"                            says "says Design ×1, the standard has ×2"
check "35 AC3 also for a kind with one gate"            not_gates "Gates: Spec ×2, Design ×2."
check "35 AC3 a split gate called clean is found"       not_gates "| **Design** | clean |"
check "36 AC5 a kind with a hyphen is read whole"       not_gates "Gates: Research ×3, Design ×2, End-to-end ×2."
check "36 AC5 ... and named"                            says "says End-to-end ×2, the standard has ×1"
check "36 AC5 ... and its right count is fine"          gates "Gates: Research ×3, End-to-end ×1."
check "35 AC3 a quoted count is not a record"           gates 'It said "Research ×3, Design ×1".'
check "35 AC3 the board agrees with the gates"          "$FACTORY_DIR/scripts/tests/gate-records.sh"

# --- p0f-67 AC5: claim.sh warns about named files outside modules: ------------------------
echo "== p0f-67 AC5: modules checked at claim =="
check "p0f-67 AC5 every named path inside modules: claimed, exit 0" exits 0 "$A" claim scope-in
check "  and no scope warning"                          silent "outside its modules"
check "p0f-67 AC5 named paths outside modules: still claimed, exit 0" exits 0 "$A" claim scope-out
check "  the card is claimed"                           in_col "$A" in-progress scope-out
check "  it warns"                                      says "outside its modules"
check "  naming a test file from the criteria"          says "test/scope-a.test.ts"
check "  ... written with the app's name and a line"    says "test/scope-b.test.ts"
check "  ... tests/PENDING"                             says "tests/PENDING"
check "  naming an app file in Files to load"           says "src/scope-load/index.ts"
check "  not a knowledge-repo file to load"             silent "implementer.md"
check "  not what Out of scope names"                   silent "scope-far"
check "  not a pattern"                                 bash -c '! grep -qF -e "<id>" -e "*.test.ts" "$1/out"' _ "$TMP"
check "  and says how to settle it"                     says "widen"
check "p0f-67 AC5 a knowledge-repo card: no scope warning" exits 0 "$A" claim scope-kr
check "  ..."                                           silent "outside its modules"
# A test on the app's main that imports a declared module, and is not declared itself.
SAPP="$TMP/scope-app"
{ git init -q -b master "$SAPP" && mkdir -p "$SAPP/src/modules/reach" "$SAPP/src/modules/reachx" "$SAPP/test" \
  && printf 'export const r = 1;\n' > "$SAPP/src/modules/reach/index.ts" \
  && printf "import { r } from '../src/modules/reach/index.ts';\n" > "$SAPP/test/reach-own.test.ts" \
  && printf "import { r } from '../src/modules/reach/index.ts';\n" > "$SAPP/test/reach-user.test.ts" \
  && printf "import { x } from '../src/modules/reachx/index.ts';\n" > "$SAPP/test/reachx.test.ts" \
  && git -C "$SAPP" add -A && git -C "$SAPP" commit -qm base \
  && git clone -q --bare "$SAPP" "$TMP/scope-app.git" && git -C "$SAPP" remote add origin "$TMP/scope-app.git" \
  && git -C "$SAPP" fetch -q origin; } || abort "scope app"
FACTORY_APP_ROOT="$SAPP" run "$A" claim scope-reach; rc=$?
check "p0f-67 AC5 a test on main that imports a declared module: claimed, exit 0" equal "$rc" 0
check "  it warns, naming that test"                    says "test/reach-user.test.ts"
check "  not a test that modules: holds"                silent "reach-own"
check "  not a test of a module that only starts alike" silent "reachx.test.ts"
# p0f-65.m2.m1 AC1: the same checks from a folder holding src/app/orders/o, where [orderId] would be "o".
DAPP="$TMP/scope-dyn-app"
{ git init -q -b master "$DAPP" && mkdir -p "$DAPP/src/app/orders/[orderId]" "$DAPP/test/[id]" \
  && printf 'export const p = 1;\n' > "$DAPP/src/app/orders/[orderId]/page.tsx" \
  && printf "import { p } from '../src/app/orders/[orderId]/page.tsx';\n" > "$DAPP/test/orders-id.test.ts" \
  && printf "import { p } from '../../src/app/orders/[orderId]/page.tsx';\n" > "$DAPP/test/[id]/r.test.ts" \
  && git -C "$DAPP" add -A && git -C "$DAPP" commit -qm base \
  && git clone -q --bare "$DAPP" "$TMP/scope-dyn-app.git" && git -C "$DAPP" remote add origin "$TMP/scope-dyn-app.git" \
  && git -C "$DAPP" fetch -q origin && mkdir -p "$GLOBCWD/test/i" && : > "$GLOBCWD/test/i/r.test.ts"; } || abort "scope dyn app"
FACTORY_APP_ROOT="$DAPP" in_glob run "$A" claim scope-dyn; rc=$?
check "65.m2.m1 AC1 a card listing a dynamic route: claimed, exit 0" equal "$rc" 0
check "65.m2.m1 AC1 ... [orderId] is no class: o/page.test.tsx is outside it, and named" says "src/app/orders/o/page.test.tsx (acceptance criteria)"
check "65.m2.m1 AC1 ... the reach list is worked out for the route: a test naming it" says "test/orders-id.test.ts"
check "65.m2.m1 AC1 ... a listed test is written as it is, [id] no class" says "    test/[id]/r.test.ts"
check "65.m2.m1 AC1 ... and not as the path the folder would make of it" silent "test/i/r.test.ts"
check "65.m2.m1 AC1 ... counted as two" says "2 test file(s)"
# AC2: an empty [] or a [^ class is no dynamic route.
i=0
for v in 'src/[]' 'src/[^x]' 'src/a[]b' 'src/[!x]' 'src/[^x]/y.ts' 'src/[]/y.ts'; do
  i=$((i+1))
  check "65.m2.m1 AC2 fm_list refuses $v, in a flow list" unlisted "$(fmcard "cls-$i" "[$v]")"
  check "65.m2.m1 AC2 ... and in a '  - a' list" unlisted "$(fmcard "cls-b$i" "
  - $v")"
done
check "65.m2.m1 AC2 ... while [id] and [[...slug]] are still read" equal "$(listed "$(fmcard cls-ok '[src/[id]/a.ts, src/[[...s]]/b.ts]')")" "src/[id]/a.ts
src/[[...s]]/b.ts"
check "p0f-67 AC5 claim.sh documents the warning and its exit code" \
  bash -c 'sed -n "1,/^source/p" "$1" | grep -q "outside its modules" && sed -n "1,/^source/p" "$1" | grep -q "exit 0"' _ "$FACTORY_DIR/scripts/claim.sh"

# --- p0f-54...l1: release.sh refuses a Pre-flight with no AC-to-evidence table or a missing row ----
for c in ev-none ev-prose ev-missing ev-full ev-prefix; do run "$A" claim "$c" || abort "claim $c"; done
check "54.l1 AC1 no table: refused"                   refused "$A" release ev-none review
check "54.l1 AC1 ... naming both rows"                bash -c 'grep -q AC1 "$1" && grep -q AC2 "$1"' _ "$TMP/out"
check "54.l1 AC1 ... and the card has not moved"      in_col "$A" in-progress ev-none
check "54.l1 AC1 the ACs named in prose are no rows: refused" refused "$A" release ev-prose review
check "54.l1 AC1 one row missing: refused"            refused "$A" release ev-missing review
check "54.l1 AC1 ... naming only AC2"                 bash -c 'grep -q AC2 "$1" && ! grep -q "AC1" "$1"' _ "$TMP/out"
check "54.l1 AC1 a row AC10 is no row for AC1"        refused "$A" release ev-prefix review
check "54.l1 AC1 ... naming AC1 only"                 bash -c 'grep -q AC1 "$1" && ! grep -q "AC2" "$1"' _ "$TMP/out"
check "54.l1 AC2 a complete table releases"           run "$A" release ev-full review
check "54.l1 AC2 ... into review/"                    in_col "$A" review ev-full
rows_named() { [ "$(sed -n 's/.*row for://p' "$TMP/out")" = " $*" ]; }
for c in ev-ticked ev-digits ev-digits-full ev-bold ev-mid ev-handoff ev-review ev-outside; do run "$A" claim "$c" || abort "claim $c"; done
check "54.l1 AC1 ticked criteria, no table: refused"    refused "$A" release ev-ticked review
check "54.l1 AC1 ... all four ids named, ticked or not, in order" rows_named AC1 AC2 AC10 AC12
check "54.l1 AC1 a row for AC10 only: refused"          refused "$A" release ev-digits review
check "54.l1 AC1 ... AC1, AC2 and AC12 named, not AC10" rows_named AC1 AC2 AC12
check "54.l1 AC2 a row for each of AC1, AC2, AC10, AC12 releases" run "$A" release ev-digits-full review
check "54.l1 AC2 bold ids in the rows count"            run "$A" release ev-bold review
check "54.l1 AC1 'x | AC2' in a sentence is no row"     refused "$A" release ev-mid review
check "54.l1 AC1 ... so only AC2 is named"              rows_named AC2
check "54.l1 AC1 a table under Handoff log is no evidence" refused "$A" release ev-handoff review
check "54.l1 AC1 ... nor one under Review"              refused "$A" release ev-review review
check "54.l1 AC2 an AC id outside Acceptance criteria is no criterion" run "$A" release ev-outside review
# p0f-54...m1-template-and-row-forms
for c in ev-comma ev-comma-part ev-tick ev-tick-part ev-noclose ev-boldcrit ev-evcol ev-xac ev-digac; do run "$A" claim "$c" || abort "claim $c"; done
check "54.l1.m1 AC2 a row '| AC1, AC2 |' counts for both ids"  run "$A" release ev-comma review
check "54.l1.m1 AC2 ... into review/"                        in_col "$A" review ev-comma
check "54.l1.m1 AC2 '| AC1, AC2 |' alone: refused"            refused "$A" release ev-comma-part review
check "54.l1.m1 AC2 ... naming AC10 and AC12 only"            rows_named AC10 AC12
check "54.l1.m1 AC2 backticked ids count"                    run "$A" release ev-tick review
check "54.l1.m1 AC2 a backticked AC1 alone: refused"          refused "$A" release ev-tick-part review
check "54.l1.m1 AC2 ... naming AC2, AC10 and AC12"            rows_named AC2 AC10 AC12
check "54.l1.m1 AC2 a row with no closing pipe counts"        run "$A" release ev-noclose review
check "54.l1.m1 AC1 bold criteria ids with no table: refused" refused "$A" release ev-boldcrit review
check "54.l1.m1 AC1 ... naming AC1 and AC2"                   rows_named AC1 AC2
check "54.l1.m1 AC1 an id only in the evidence column is no row"  refused "$A" release ev-evcol review
check "54.l1.m1 AC1 ... naming AC1 only"                      rows_named AC1
check "54.l1.m1 AC1 a row XAC1 is no row for AC1"             refused "$A" release ev-xac review
check "54.l1.m1 AC1 ... naming AC1 only"                      rows_named AC1
check "54.l1.m1 AC1 a row 7AC1 is no row for AC1"             refused "$A" release ev-digac review
check "54.l1.m1 AC1 ... naming AC1 only"                      rows_named AC1


finish
