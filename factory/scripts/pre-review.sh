#!/usr/bin/env bash
# Run before release.sh: catches, mechanically, the defects that most often fail a code
# card's round 1. The review stays as strict as before; this only spares it the easy ones.
# Usage: pre-review.sh <card-id> <app-worktree>
# Exit 0: every check passed. 1: a check failed (each failure is named). 2: bad usage or
# something that could not be read (no such card, not a git worktree, no main branch).
# Checks, on the diff <origin main>...HEAD of the worktree:
#   (a) every changed file lies under one of the card's `modules:` (module_overlap's rule; a
#       module written "ebook-app/<path>" is read as "<path>")
#   (b) no line added under src/ builds a `new URL('./...` or `new URL('../...` (either
#       quote) in a file that uses import.meta.url: the bundler reads that as an asset to
#       resolve. Comment lines (starting //, * or /*) are not read, nor is code already on main
#   (c) tests came first: a commit that touches only test files precedes the first commit
#       that touches src/
#   (d) no `.only(`, `.skip(`, TODO or FIXME is added under src/, test/ or tests/
#   (e) `git status --porcelain` is empty
# The app's main branch is the one chain_main finds (FACTORY_APP_MAIN, else origin's HEAD).
# Reads only: it fetches nothing and writes nothing.

source "$(dirname "${BASH_SOURCE[0]}")/lib.sh"

usage() { printf 'usage: pre-review.sh <card-id> <app-worktree>\n' >&2; exit 2; }
bad() { printf 'ERROR %s\n' "$*" >&2; exit 2; }
[ $# -eq 2 ] || usage
id="$1"; wt="$2"

card="$(card_file "$id")" || bad "no card '$id' on the board"
[ -d "$wt" ] && git -C "$wt" rev-parse --git-dir >/dev/null 2>&1 || bad "'$wt' is not a git worktree"
g() { git -C "$wt" "$@"; }
CHAIN_REPO="$wt"
base="$(chain_main)" || bad "no main branch found in '$wt': set FACTORY_APP_MAIN"
chain_has_ref "$base" || bad "'$base' does not exist in '$wt'"

fails=0
pass() { printf 'PASS (%s) %s\n' "$1" "$2"; }
flag() { printf 'FAIL (%s) %s\n' "$1" "$2"; fails=$((fails+1)); }
is_test() { case "$1" in test/*|tests/*|demo/test/*|*.test.*|*.spec.*|*/__tests__/*) return 0 ;; esac; return 1; }

changed="$(g diff --name-only --no-renames "$base...HEAD")"
mods="$(fm_list "$card" modules)" || bad "the card's modules: list cannot be read"
# A card writes its modules as "<app name>/<path>"; the diff has paths from the app's root.
mods="$(printf '%s\n' "$mods" | sed "s|^$APP_NAME/||")"
shown="$(printf '%s' "$mods" | tr '\n' ' ')"

printf 'pre-review %s: %s...HEAD in %s\n' "$id" "$base" "$wt"

# (a) modules
n=0
while IFS= read -r f; do
  [ -n "$f" ] || continue
  ok=1
  for m in $mods; do module_overlap "$f" "$m" && { ok=0; break; }; done
  [ "$ok" -eq 0 ] || { flag a "$f is not under any of the card's modules (modules: ${shown:-none declared})"; n=$((n+1)); }
done <<EOT
$changed
EOT
[ "$n" -gt 0 ] || pass a "every changed file is under a declared module"

# (b) a relative new URL added in a changed src/ file that uses import.meta.url
n=0
while IFS= read -r f; do
  case "$f" in src/*) ;; *) continue ;; esac
  added="$(g diff -U0 --no-renames "$base...HEAD" -- "$f" | grep '^+' | grep -v '^+++' | sed 's/^+//' \
    | grep -vE '^[[:space:]]*(//|\*|/\*)' || true)"
  printf '%s\n' "$added" | grep -qE "new URL\(['\"]\.\.?/" || continue
  g show "HEAD:$f" 2>/dev/null | grep -vE '^[[:space:]]*(//|\*|/\*)' | grep -qF 'import.meta.url' || continue
  flag b "$f adds a relative new URL(...) and uses import.meta.url: use join(dirname(fileURLToPath(import.meta.url)), ...)"
  n=$((n+1))
done <<EOT
$changed
EOT
[ "$n" -gt 0 ] || pass b "no relative new URL with import.meta.url under src/"

# (c) tests first
test_first=1; seen_test_only=1; first_src=""
for c in $(g log --reverse --no-merges --format=%H "$base..HEAD"); do
  files="$(g diff-tree --no-commit-id --name-only --no-renames -r "$c")"
  [ -n "$files" ] || continue
  if printf '%s\n' "$files" | grep -q '^src/'; then first_src="$c"; break; fi
  only=0
  while IFS= read -r f; do is_test "$f" || { only=1; break; }; done <<EOT
$files
EOT
  [ "$only" -ne 0 ] || seen_test_only=0
done
if [ -z "$first_src" ]; then pass c "no commit touches src/, so there is nothing the tests must precede"
elif [ "$seen_test_only" -eq 0 ]; then pass c "a test-only commit precedes the first commit that touches src/"
else flag c "no commit touching only test files precedes the first commit that touches src/ ($(printf '%.7s' "$first_src")): commit the failing tests first"; fi

# (d) .only( .skip( TODO FIXME added under src/ test/ tests/
hits="$(g diff -U0 --no-renames "$base...HEAD" -- src test tests | awk '
  /^\+\+\+ / { f = substr($0, 7); next }
  /^@@ / { match($0, /\+[0-9]+/); ln = substr($0, RSTART + 1, RLENGTH - 1) + 0; next }
  /^\+/ { line = substr($0, 2)
          if (line ~ /\.only\(|\.skip\(|TODO|FIXME/) printf "%s:%d: %s\n", f, ln, line
          ln++ }')"
if [ -n "$hits" ]; then
  while IFS= read -r h; do flag d "added $h"; done <<EOT
$hits
EOT
else pass d "no .only(, .skip(, TODO or FIXME added under src/, test/ or tests/"; fi

# (e) clean tree
dirty="$(g status --porcelain)"
if [ -n "$dirty" ]; then
  while IFS= read -r h; do flag e "uncommitted: $h"; done <<EOT
$dirty
EOT
else pass e "the working tree is clean"; fi

if [ "$fails" -gt 0 ]; then printf 'FAIL pre-review %s: %s problem(s)\n' "$id" "$fails"; exit 1; fi
printf 'OK pre-review %s: all checks passed\n' "$id"
