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
            if (m != "" || x != "") printf "%s: INDEX line %d and its section %s disagree:%s%s\n", rel, k, head[k],
              (m != "" ? " the INDEX line lacks" m : ""), (x != "" ? "; the section'"'"'s Modules line lacks" x : "") } }' "$1"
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
expect() { # <label> <defects> <want: none|some>
  if { [ "$3" = none ] && [ -z "$2" ]; } || { [ "$3" = some ] && [ -n "$2" ]; }; then echo "ok   $1"
  else fail=1; echo "FAIL $1"; [ -z "$2" ] || printf '%s\n' "$2" | sed 's/^/     /'; fi
}

# --- self-test on scratch copies -------------------------------------------------
T="$(mktemp -d)"; trap 'rm -rf "$T"' EXIT
mk() { # <dir>: a sound minimal repo
  mkdir -p "$1/factory/standards" "$1/factory/skills/plan-feature" "$1/factory/agents" \
           "$1/projects/p/adr" "$1/projects/p/board/done"
  printf "## Follow-up cards\n\n### Finding every list\n\n\`find projects/<project> -name 'known-issues-*.md' -not -path '*/board/*'\`\n" \
    > "$1/factory/standards/review-loop.md"
  for rel in $PLANNING; do printf 'Lists: [the rule](../standards/%s).\n' "$LINK" > "$1/$rel"; done
  mkdir -p "$1/projects/p/architecture"
  printf '## Allowed calls\n\n| Module | May call |\n|---|---|\n| `jobs`, `images` (0) | none |\n| `generation` (1) | `jobs` |\n' \
    > "$1/projects/p/architecture/module-map.md"
  printf '# Known issues\n\n## INDEX\n1. [a](#a) — `jobs`, `generation`: a\n2. [b](#b) — b\n\n## a\n\nSource: x. Modules: `jobs`\n(also `generation`; `p4-07`).\n\n| 1 | Medium | Modules: `images` |\n\n## b\n\nSource: y. Module: none.\n' \
    > "$1/projects/p/adr/known-issues-adr.md"
  printf 'see known-issues-adr.md\n' > "$1/projects/p/board/done/c.md"
}
mk "$T/ok"
expect "self-test: a sound repo passes"                              "$(defects "$T/ok")" none
mk "$T/a"; printf 'Load `specs/known-issues-spec.md`. Nothing else.\n' > "$T/a/factory/agents/planner.md"
expect "self-test: a planning file naming a fixed list path fails"   "$(defects "$T/a")" some
mk "$T/b"; printf 'Lists: [the rule](../standards/review-loop.md#follow-up-cards).\n' > "$T/b/factory/agents/orchestrator.md"
expect "self-test: a planning file not pointing to the rule fails"   "$(defects "$T/b")" some
mk "$T/c"; printf '## Follow-up cards\n' > "$T/c/factory/standards/review-loop.md"
expect "self-test: a review-loop.md without the rule fails"          "$(defects "$T/c")" some
mk "$T/d"; mkdir -p "$T/d/factory/notes"; printf '## INDEX\n' > "$T/d/factory/notes/known-issues-x.md"
expect "self-test: a list outside projects/ fails"                   "$(defects "$T/d")" some
mk "$T/e"; printf '## INDEX\n' > "$T/e/projects/p/adr/known_issues_images.md"
expect "self-test: a list the glob misses by name fails"             "$(defects "$T/e")" some
mk "$T/f"; printf '# Known issues\n' > "$T/f/projects/p/adr/known-issues-adr.md"
expect "self-test: a list without an INDEX fails"                    "$(defects "$T/f")" some
mk "$T/g"; sed -i.bak 's/^1\. \[a\](#a) — .*/1. [a](#a) — `jobs`: a/' "$T/g/projects/p/adr/known-issues-adr.md"
expect "self-test: an INDEX line naming fewer modules than its section fails" "$(defects "$T/g")" some
mk "$T/h"; sed -i.bak 's/^2\. \[b\](#b) — b/2. [b](#b) — `images`: b/' "$T/h/projects/p/adr/known-issues-adr.md"
expect "self-test: an INDEX line naming more modules than its section fails"  "$(defects "$T/h")" some

# --- the real repo -----------------------------------------------------------------
expect "$ROOT: the rule, every list and the four planning files agree" "$(defects "$ROOT")" none
exit "$fail"
