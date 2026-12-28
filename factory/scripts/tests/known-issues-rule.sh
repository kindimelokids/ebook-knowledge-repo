#!/usr/bin/env bash
# Does every planning file find every known-issues list? (p0f-55-lean-review.f1-load-every-list)
# The rule lives once, in factory/standards/review-loop.md §Finding every list. Three things drift
# if nobody checks them:
#   1. the rule itself: the heading and its find command must stand in review-loop.md;
#   2. the lists: every known-issues file in the repo must be one the rule's find returns
#      (under projects/<project>/, outside board/, named known-issues-*.md), open with an INDEX
#      and stay at or under 300 lines, or step 2 of the rule cannot read it;
#   3. the planning files (plan-feature, planner, reviewer-plan, orchestrator): each must point
#      to the rule and name no fixed list path, which is how the old copies went stale.
# It first proves on scratch copies that it catches each, then checks the real repo.
# Usage: known-issues-rule.sh [<knowledge-repo-dir>]   default: this checkout
# exit 0 = sound

set -uo pipefail
ROOT="${1:-$(cd "$(dirname "${BASH_SOURCE[0]}")/../../.." && pwd)}"
LINK='review-loop.md#finding-every-list'
PLANNING='factory/skills/plan-feature/SKILL.md factory/agents/planner.md factory/agents/reviewer-plan.md factory/agents/orchestrator.md'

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
  done
  for rel in $PLANNING; do
    f="$r/$rel"
    [ -f "$f" ] || { echo "$rel: missing"; continue; }
    grep -qF "$LINK" "$f" || echo "$rel: does not point to $LINK"
    grep -n -E 'known-issues-[A-Za-z0-9]' "$f" | sed "s|^|$rel:|; s|\$| (a fixed list path; point to the rule instead)|"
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
  printf '# Known issues\n\n## INDEX\n1. a — `jobs`\n' > "$1/projects/p/adr/known-issues-adr.md"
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

# --- the real repo -----------------------------------------------------------------
expect "$ROOT: the rule, every list and the four planning files agree" "$(defects "$ROOT")" none
exit "$fail"
