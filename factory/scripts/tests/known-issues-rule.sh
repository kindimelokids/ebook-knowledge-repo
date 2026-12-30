#!/usr/bin/env bash
# Does every planning file find every known-issues list? (p0f-55-lean-review.f1-load-every-list)
# The rule lives once, in factory/standards/review-loop.md §Finding every list. Three things drift
# if nobody checks them:
#   1. the rule itself: the heading and its find command must stand in review-loop.md;
#   2. the lists: every known-issues file in the repo must be one the rule's find returns
#      (under projects/<project>/, outside board/, named known-issues-*.md), open with an INDEX
#      and stay at or under 300 lines, or step 2 of the rule cannot read it;
#   3. the planning files (plan-feature, planner, reviewer-plan, orchestrator): each must point
#      to the rule and name no fixed list path, which is how the old copies went stale;
#   4. the tags: a section's INDEX line must name the same modules as the section's own
#      `Module:`/`Modules:` paragraph (module names as in that project's module-map.md
#      §Allowed calls), or a planner who selects by INDEX skips it (round 1 High 1).
# It first proves on scratch copies that it catches each, then checks the real repo.
# Usage: known-issues-rule.sh [<knowledge-repo-dir>]   default: this checkout
# exit 0 = sound

set -uo pipefail
ROOT="${1:-$(cd "$(dirname "${BASH_SOURCE[0]}")/../../.." && pwd)}"
LINK='review-loop.md#finding-every-list'
PLANNING='factory/skills/plan-feature/SKILL.md factory/agents/planner.md factory/agents/reviewer-plan.md factory/agents/orchestrator.md'

# modules <module-map>: the module names, from the first column of §Allowed calls
modules() {
  awk '/^## /{on=($0 ~ /^## Allowed calls/)} on && /^\| `/{split($0,c,"|"); s=c[2]
       while (match(s,/`[^`]+`/)) { print substr(s,RSTART+1,RLENGTH-2); s=substr(s,RSTART+RLENGTH) }}' "$1" | sort -u
}
# tags <list> <rel> <module names>: one line per section whose INDEX line and own tag paragraph
# name different modules. The tag paragraph runs from the section's first non-table line with
# `Module:` or `Modules:` to the next blank line; only module names in it count.
tags() {
  awk -v mods="$3" -v rel="$2" '
    BEGIN { n = split(mods, a, " "); for (i = 1; i <= n; i++) M[a[i]] = 1 }
    function names(str, set,   t) {
      while (match(str, /`[^`]+`/)) { t = substr(str, RSTART + 1, RLENGTH - 2)
        if (t in M && index(set " ", " " t " ") == 0) set = set " " t; str = substr(str, RSTART + RLENGTH) }
      return set }
    function missing(x, y,   k, n2, b, out) { n2 = split(x, b, " ")
      for (k = 1; k <= n2; k++) if (index(y " ", " " b[k] " ") == 0) out = out " `" b[k] "`"
      return out }
    /^## INDEX/ { inidx = 1; seen = 1; next }
    /^## / { inidx = 0; if (seen) { sec++; head[sec] = $0; intag = 0; done = 0 }; next }
    inidx && /^[0-9]+\. / { idx[$1 + 0] = names($0, ""); next }
    sec && intag { if ($0 ~ /^[[:space:]]*$/) { intag = 0; done = 1 } else body[sec] = names($0, body[sec]); next }
    sec && !done && $0 !~ /^\|/ && /Modules?:/ { has[sec] = 1; intag = 1; l = $0; sub(/.*Modules?:/, "", l); body[sec] = names(l, ""); next }
    END { for (k = 1; k <= sec; k++) if (has[k]) {
            m = missing(body[k], idx[k]); x = missing(idx[k], body[k])
            if (m != "") printf "%s: INDEX line %d and its section %s disagree: the INDEX line lacks%s\n", rel, k, head[k], m
            if (x != "") printf "%s: INDEX line %d and its section %s disagree: the section'"'"'s Modules line lacks%s\n", rel, k, head[k], x } }' "$1"
}
# Prints one line per defect in repo $1; prints nothing when it is sound.
defects() {
  local r="$1" f rel std="$1/factory/standards/review-loop.md"
  if [ ! -f "$std" ]; then echo "$std: missing"
  else
    grep -q '^### Finding every list$' "$std" || echo "$std: no '### Finding every list' section"
    grep -qF "find projects/<project> -name 'known-issues-*.md'" "$std" || echo "$std: the rule's find command is missing"
  fi
  # every file that looks like a list, anywhere but .git and the test scripts
  find "$r" -path "$r/.git" -prune -o -path "$r/factory/scripts/tests" -prune -o -type f -iname '*known*issues*' -print |
  while IFS= read -r f; do
    rel="${f#"$r"/}"
    case "$rel" in
      */board/*) continue ;;   # card records quote list names; they are not lists
      projects/*/*known-issues-*.md) ;;
      *) echo "$rel: a list the rule's find does not return (it must be projects/<project>/**/known-issues-*.md)"; continue ;;
    esac
    case "$(basename "$rel")" in known-issues-*.md) ;; *) echo "$rel: not named known-issues-*.md"; continue ;; esac
    grep -q '^## INDEX' "$f" || echo "$rel: no '## INDEX', so the rule's step 2 cannot read it"
    [ "$(wc -l < "$f")" -le 300 ] || echo "$rel: over 300 lines (continue it in a -part2 file)"
    map="$r/$(printf '%s' "$rel" | cut -d/ -f1-2)/architecture/module-map.md"
    [ -f "$map" ] && tags "$f" "$rel" "$(modules "$map" | tr '\n' ' ')"
  done
  for rel in $PLANNING; do
    f="$r/$rel"
    [ -f "$f" ] || { echo "$rel: missing"; continue; }
    grep -qF "$LINK" "$f" || echo "$rel: does not point to $LINK"
    grep -n -E 'known-issues-[A-Za-z0-9][A-Za-z0-9-]*\.md' "$f" | sed "s|^|$rel:|; s|\$| (a fixed list path; point to the rule instead)|"
  done
}

fail=0
# expect <label> <defects> <want>: want is `none`, or `only:<ERE>`: at least one defect, and every
# defect line matches the ERE, so a self-test passes only for the defect it plants (a stray file or
# a second defect makes it fail instead of passing for the wrong reason).
expect() {
  local ok=no
  case "$3" in
    none) [ -z "$2" ] && ok=yes ;;
    only:*)
      # grep exits 2 on a malformed ERE; `! grep -v` would read that as "every line matches"
      printf '' | grep -q -E -- "${3#only:}"; [ $? -ne 2 ] || { echo "FAIL $1: malformed only: pattern '${3#only:}'"; fail=1; return; }
      [ -n "$2" ] && ! printf '%s\n' "$2" | grep -q -v -E -- "${3#only:}" && ok=yes ;;
    *) echo "FAIL $1: unknown want '$3'"; fail=1; return ;;
  esac
  if [ "$ok" = yes ]; then echo "ok   $1"
  else fail=1; echo "FAIL $1 (want $3)"; [ -z "$2" ] || printf '%s\n' "$2" | sed 's/^/     /'; fi
}

# --- self-test on scratch copies -------------------------------------------------
T="$(mktemp -d)"; trap 'rm -rf "$T"' EXIT
# re <text>: the text as an ERE that matches it literally (the scratch dir's path goes into patterns)
re() { printf '%s' "$1" | sed 's/[][\\.*^$+?(){}|]/\\&/g'; }
RT="$(re "$T")"
# adr_list <dir> <INDEX text 1> <INDEX text 2>: writes the scratch module list. Its §a is tagged
# `jobs` and `generation` over two lines (a table row naming `images` must not count); §b's tag
# names no module; §c has no tag, only a table row saying `Modules:`, which is no tag.
# Self-tests rewrite the whole file through here, never edit it in place.
adr_list() {
  printf '# Known issues\n\n## INDEX\n1. [a](#a) — %s\n2. [b](#b) — %s\n3. [c](#c) — c\n\n## a\n\nSource: x. Modules: `jobs`\n(also `generation`; `p4-07`).\n\n| 1 | Medium | Modules: `images` |\n\n## b\n\nSource: y. Module: none.\n\n## c\n\n| 1 | Low | Modules: `images` |\n' \
    "$2" "$3" > "$1/projects/p/adr/known-issues-adr.md"
}
mk() { # <dir>: a sound minimal repo
  mkdir -p "$1/factory/standards" "$1/factory/skills/plan-feature" "$1/factory/agents" \
           "$1/projects/p/adr" "$1/projects/p/board/done"
  printf "## Follow-up cards\n\n### Finding every list\n\n\`find projects/<project> -name 'known-issues-*.md' -not -path '*/board/*'\`\n" \
    > "$1/factory/standards/review-loop.md"
  for rel in $PLANNING; do printf 'Lists: [the rule](../standards/%s).\n' "$LINK" > "$1/$rel"; done
  mkdir -p "$1/projects/p/architecture"
  printf '## Allowed calls\n\n| Module | May call |\n|---|---|\n| `jobs`, `images` (0) | none |\n| `generation` (1) | `jobs` |\n' \
    > "$1/projects/p/architecture/module-map.md"
  adr_list "$1" '`jobs`, `generation`: a' 'b'
  printf 'see known-issues-adr.md\n' > "$1/projects/p/board/done/c.md"
}
mk "$T/ok"
expect "self-test: a sound repo passes"                              "$(defects "$T/ok")" none
got="$(modules "$T/ok/projects/p/architecture/module-map.md" | tr '\n' ' ')"
expect "self-test: modules() reads the module map's §Allowed calls" \
  "$([ "$got" = 'generation images jobs ' ] || echo "modules() returned '$got', not 'generation images jobs '")" none
# expect itself (round 2 Medium 1): a malformed only: pattern must fail the self-test, not pass it
# (grep exits 2 on a bad ERE); a well-formed one must still pass. Run in a subshell so the probe's
# failure does not fail the real run.
probe="$( fail=0; expect 'probe' 'anything' 'only:abc(' 2>&1; echo "rc=$fail" )"
expect "self-test: expect fails a malformed only: pattern" \
  "$([[ $probe == *FAIL*rc=1 ]] || echo "expect did not fail a malformed pattern: $probe")" none
probe="$( fail=0; expect 'probe' 'a' 'only:^a$' 2>&1; echo "rc=$fail" )"
expect "self-test: expect passes a well-formed only: pattern" \
  "$([[ $probe == *rc=0 ]] || echo "expect failed a well-formed pattern: $probe")" none
# Each self-test below plants exactly one defect and accepts only the message of the one check it
# targets, anchored at both ends, so disabling that check alone turns it red. The c1-c3 messages
# start with the scratch repo's absolute path, so their patterns start with it too (RT, escaped).
mk "$T/a"; printf 'Lists: [the rule](../standards/%s). Load `specs/known-issues-spec.md`.\n' "$LINK" > "$T/a/factory/agents/planner.md"
expect "self-test: a planning file naming a fixed list path fails"   "$(defects "$T/a")" \
  'only:^factory/agents/planner\.md:1:.*`specs/known-issues-spec\.md`.* \(a fixed list path; point to the rule instead\)$'
mk "$T/b"; printf 'Lists: [the rule](../standards/review-loop.md#follow-up-cards).\n' > "$T/b/factory/agents/orchestrator.md"
expect "self-test: a planning file not pointing to the rule fails"   "$(defects "$T/b")" \
  'only:^factory/agents/orchestrator\.md: does not point to review-loop\.md#finding-every-list$'
mk "$T/b2"; rm "$T/b2/factory/agents/planner.md"
expect "self-test: a missing planning file fails"                    "$(defects "$T/b2")" \
  'only:^factory/agents/planner\.md: missing$'
mk "$T/c1"; printf "## Follow-up cards\n\n\`find projects/<project> -name 'known-issues-*.md' -not -path '*/board/*'\`\n" > "$T/c1/factory/standards/review-loop.md"
P1="only:^$RT/c1/factory/standards/review-loop\.md: no '### Finding every list' section\$"
expect "self-test: a review-loop.md without the rule's heading fails" "$(defects "$T/c1")" "$P1"
mk "$T/c2"; printf '## Follow-up cards\n\n### Finding every list\n\nFind the lists.\n' > "$T/c2/factory/standards/review-loop.md"
P2="only:^$RT/c2/factory/standards/review-loop\.md: the rule's find command is missing\$"
expect "self-test: a review-loop.md without the find command fails"  "$(defects "$T/c2")" "$P2"
mk "$T/c3"; rm "$T/c3/factory/standards/review-loop.md"
P3="only:^$RT/c3/factory/standards/review-loop\.md: missing\$"
expect "self-test: a missing review-loop.md fails"                   "$(defects "$T/c3")" "$P3"
# The `^` before $RT (round 1 Low 2): a message with a prefix before the scratch path must not match
# the c1-c3 patterns; with the `^` dropped it would, and these go red. expect runs in a subshell.
for n in 1 2 3; do
  case $n in 1) pat="$P1"; msg="no '### Finding every list' section" ;;
             2) pat="$P2"; msg="the rule's find command is missing" ;;
             3) pat="$P3"; msg="missing" ;; esac
  probe="$( fail=0; expect 'probe' "prefix $T/c$n/factory/standards/review-loop.md: $msg" "$pat" 2>&1; echo "rc=$fail" )"
  expect "self-test: the c$n pattern is anchored at the start of the path" \
    "$([[ $probe == *FAIL*rc=1 ]] || echo "a prefixed message matched the c$n pattern: $probe")" none
done
mk "$T/d"; mkdir -p "$T/d/factory/notes"; printf '## INDEX\n' > "$T/d/factory/notes/known-issues-x.md"
expect "self-test: a list outside projects/ fails"                   "$(defects "$T/d")" \
  "only:^factory/notes/known-issues-x\.md: a list the rule's find does not return \(it must be projects/<project>/\*\*/known-issues-\*\.md\)\$"
mk "$T/e"; printf '## INDEX\n' > "$T/e/projects/p/adr/known_issues_images.md"
expect "self-test: a list the glob misses by name fails"             "$(defects "$T/e")" \
  "only:^projects/p/adr/known_issues_images\.md: a list the rule's find does not return \(it must be projects/<project>/\*\*/known-issues-\*\.md\)\$"
mk "$T/e2"; printf '## INDEX\n' > "$T/e2/projects/p/adr/old-known-issues-adr.md"
expect "self-test: a list whose name does not start known-issues- fails" "$(defects "$T/e2")" \
  'only:^projects/p/adr/old-known-issues-adr\.md: not named known-issues-\*\.md$'
mk "$T/f"; printf '# Known issues\n' > "$T/f/projects/p/adr/known-issues-adr.md"
expect "self-test: a list without an INDEX fails"                    "$(defects "$T/f")" \
  "only:^projects/p/adr/known-issues-adr\.md: no '## INDEX', so the rule's step 2 cannot read it\$"
mk "$T/f2"; { printf '# Known issues\n\n## INDEX\n'; seq 1 298 | sed 's/^/- entry /'; } > "$T/f2/projects/p/adr/known-issues-big.md"
expect "self-test: a list of 301 lines fails"                        "$(defects "$T/f2")" \
  'only:^projects/p/adr/known-issues-big\.md: over 300 lines \(continue it in a -part2 file\)$'
mk "$T/f3"; { printf '# Known issues\n\n## INDEX\n'; seq 1 297 | sed 's/^/- entry /'; } > "$T/f3/projects/p/adr/known-issues-big.md"
expect "self-test: a list of exactly 300 lines passes"               "$(defects "$T/f3")" none
mk "$T/g"; adr_list "$T/g" '`jobs`: a' 'b'
expect "self-test: an INDEX line naming fewer modules than its section fails" "$(defects "$T/g")" \
  'only:^projects/p/adr/known-issues-adr\.md: INDEX line 1 and its section ## a disagree: the INDEX line lacks `generation`$'
mk "$T/h"; adr_list "$T/h" '`jobs`, `generation`: a' '`images`: b'
expect "self-test: an INDEX line naming more modules than its section fails"  "$(defects "$T/h")" \
  "only:^projects/p/adr/known-issues-adr\.md: INDEX line 2 and its section ## b disagree: the section's Modules line lacks \`images\`\$"
mk "$T/i"; adr_list "$T/i" '`generation`, `jobs`: a (order does not matter; `p4-07` is no module)' 'b'
expect "self-test: the same modules in another order, with a non-module name, pass" "$(defects "$T/i")" none
mk "$T/j"; printf 'see the list\n' > "$T/j/projects/p/board/done/p0f-x.known-issues-gathered.md"
expect "self-test: a board card named like a list is not a list"      "$(defects "$T/j")" none

# --- the real repo -----------------------------------------------------------------
expect "$ROOT: the rule, every list and the four planning files agree" "$(defects "$ROOT")" none
exit "$fail"
