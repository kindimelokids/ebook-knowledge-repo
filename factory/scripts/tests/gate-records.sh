#!/usr/bin/env bash
# Do the cards that count the gates still match definition-of-done.md? A rework of the
# gates leaves older records behind. This finds two shapes of that:
#   "Research ×3, Design ×1"    two or more kinds with a count in one paragraph, one wrong
#   | **Design** | clean ...    a sweep-table row clearing a gate that was later split
# It compares numbers only. It cannot see a count that stands alone in its paragraph
# ("Design ×1" may mean one card), a renamed gate, one that a record leaves out, or a
# wrong description with the right number.
# Quoted text ("..." or a > block) is a finding about a record, not a record.
# Usage: gate-records.sh [<definition-of-done.md> <card.md>...]   exit 0 = all agree
# With no arguments: this repo's standard, and every card and report on the board.

set -uo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/../../.." && pwd)"
if [ $# -ge 2 ]; then DOD="$1"; shift
elif [ $# -eq 0 ]; then
  DOD="$ROOT/factory/standards/definition-of-done.md"
  set -- "$ROOT"/projects/*/board/*.md "$ROOT"/projects/*/board/*/*.md
else echo "usage: gate-records.sh [<definition-of-done.md> <card.md>...]" >&2; exit 1; fi

# "Research=3 Spec=1 Design=2 ..." from the bold headings between the two sections.
counts="$(awk '/^## Per-card-kind gates/{on=1;next} /^## /{on=0}
  on && /^\*\*[A-Z]/ { k=$0; sub(/^\*\*/,"",k); sub(/[^A-Za-z-].*/,"",k); n[k]++ }
  END { for (k in n) printf "%s=%d ", k, n[k] }' "$DOD")"
[ -n "$counts" ] || { echo "FAIL no gate headings found in $DOD" >&2; exit 1; }

bad=0; seen=0
for f in "$@"; do
  [ -f "$f" ] || continue
  seen=$((seen+1))
  out="$(sed 's/^>.*//' "$f" | awk -v counts="$counts" '
    BEGIN { RS=""; m=split(counts,a," "); for(i=1;i<=m;i++){split(a[i],p,"="); want[p[1]]=p[2]} }
    { text=$0; gsub(/"[^"]*"/,"",text)
      named=0; split("",got)
      for (k in want) if (match(text, k " (×|x)[0-9]+")) {
        v=substr(text,RSTART,RLENGTH); sub(/.*[^0-9]/,"",v); got[k]=v; named++ }
      if (named >= 2) for (k in want) {
        if (!(k in got)) continue
        else if (got[k] != want[k]) printf "says %s ×%d, the standard has ×%d\n", k, got[k], want[k] }
      for (k in want) if (want[k] > 1 && match(text, "\\| \\*\\*" k "\\*\\* \\| clean"))
        printf "calls %s clean, but the standard splits it in %d kinds\n", k, want[k]
    }')"
  [ -z "$out" ] || { bad=$((bad+1)); printf '%s\n' "$out" | sed "s|^|FAIL ${f#$ROOT/}: |"; }
done
[ "$seen" -gt 0 ] || { echo "FAIL no cards to check" >&2; exit 1; }
[ "$bad" -eq 0 ] && echo "ok   $seen file(s) agree with the gates: $counts"
[ "$bad" -eq 0 ]
