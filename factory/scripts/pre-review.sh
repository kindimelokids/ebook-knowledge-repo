#!/usr/bin/env bash
# Run before release.sh: catches, mechanically, the defects that most often fail a code
# card's round 1. The review stays as strict as before; this only spares it the easy ones.
# Usage: pre-review.sh <card-id> <app-worktree>
# Exit 0: every check passed. 1: a check failed (each failure is named). 2: bad usage or
# something that could not be read (no such card, not a git worktree, no main branch).
# Checks, on the diff <origin main>...HEAD of the worktree:
#   (a) every changed file lies under one of the card's `modules:` (module_overlap's rule; a
#       module written "ebook-app/<path>" is read as "<path>")
#   (b) no line added under src/ builds a `new URL('./...` or `new URL('../...` (any quote,
#       spaces and line breaks allowed) in a file that uses import.meta.url: the bundler
#       reads that as an asset to resolve. Comments are not read (line and block, also after
#       code), nor is code already on main
#   (c) tests came first: a commit that touches only test files precedes the first commit
#       that touches src/ (tests/PENDING does not count as a test file), or a card in
#       `depends_on:` that is done and has `agent: test-writer` put the tests on main
#   (d) no `.only(`, `.skip(`, `.todo(`, `.only.each`-style call, `{ only: true }`-style
#       option, TODO or FIXME is added under src/, test/ or tests/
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

# (b) a relative new URL added in a changed src/ file that uses import.meta.url.
# The awk program blanks comments, then looks for the pattern across line breaks, and names
# the line it starts on when any line it spans was added. It prints nothing, and exits 1,
# when the file has no import.meta.url outside comments.
B_AWK='
BEGIN { n = split(added, a, ","); for (i = 1; i <= n; i++) isadd[a[i] + 0] = 1
        sq = "\047"; bt = sprintf("%c", 96)
        re = "new[[:space:]]+URL[[:space:]]*\\([[:space:]]*[" sq "\"" bt "]\\.\\.?/" }
{ line = $0; out = ""; q = ""; i = 1; len = length(line)
  while (i <= len) {
    c = substr(line, i, 1); d = substr(line, i, 2)
    if (inblock) { if (d == "*/") { inblock = 0; i += 2; out = out " " } else i++; continue }
    if (q != "") { out = out c; if (c == "\\") { out = out substr(line, i + 1, 1); i += 2; continue }
                   if (c == q) q = ""; i++; continue }
    if (d == "//") break
    if (d == "/*") { inblock = 1; i += 2; out = out " "; continue }
    if (c == sq || c == "\"" || c == bt) q = c
    out = out c; i++ }
  off[NR] = length(text) + 1; text = text out "\n"; last = NR }
END { if (text !~ /import\.meta\.url/) exit 1
      rest = text; base = 0
      while (match(rest, re)) {
        s = base + RSTART; e = s + RLENGTH - 1
        for (l = 1; l < last && off[l + 1] <= s; l++) ;
        for (m = l; m < last && off[m + 1] <= e; m++) ;
        for (k = l; k <= m; k++) if (k in isadd) { print l; exit 0 }
        base += RSTART; rest = substr(rest, RSTART + 1) }
      exit 1 }'
n=0
while IFS= read -r f; do
  case "$f" in src/*) ;; *) continue ;; esac
  addl="$(g diff -U0 --no-renames "$base...HEAD" -- "$f" | awk '
    /^@@ / { match($0, /\+[0-9]+(,[0-9]+)?/); r = substr($0, RSTART + 1, RLENGTH - 1)
             c = split(r, p, ","); from = p[1] + 0; cnt = (c > 1) ? p[2] + 0 : 1
             for (i = 0; i < cnt; i++) printf "%d,", from + i }')"
  at="$(g show "HEAD:$f" 2>/dev/null | awk -v added="$addl" "$B_AWK")" || continue
  flag b "$f:$at adds a relative new URL(...) and the file uses import.meta.url: use join(dirname(fileURLToPath(import.meta.url)), ...)"
  n=$((n+1))
done <<EOT
$changed
EOT
[ "$n" -gt 0 ] || pass b "no relative new URL with import.meta.url under src/"

# (c) tests first, or from a done test-writer card this card depends on
tw=""
for d in $(fm_list "$card" depends_on || true); do
  cp="$(card_path "$d")" || continue
  [ "${cp%%:*}" = done ] && [ "$(fm_get "${cp#*:}" agent)" = test-writer ] && { tw="$d"; break; }
done
seen_test_only=1; first_src=""
for c in $(g log --reverse --no-merges --format=%H "$base..HEAD"); do
  # tests/PENDING lists tests still to pass: emptying it is not writing a test
  files="$(g diff-tree --no-commit-id --name-only --no-renames -r "$c" | grep -vx 'tests/PENDING' || true)"
  [ -n "$files" ] || continue
  if printf '%s\n' "$files" | grep -q '^src/'; then first_src="$c"; break; fi
  only=0
  while IFS= read -r f; do is_test "$f" || { only=1; break; }; done <<EOT
$files
EOT
  [ "$only" -ne 0 ] || seen_test_only=0
done
if [ -n "$tw" ]; then pass c "the failing tests came from $tw, a done test-writer card this card depends on"
elif [ -z "$first_src" ]; then pass c "no commit touches src/, so there is nothing the tests must precede"
elif [ "$seen_test_only" -eq 0 ]; then pass c "a test-only commit precedes the first commit that touches src/"
else flag c "no commit touching only test files precedes the first commit that touches src/ ($(printf '%.7s' "$first_src")): commit the failing tests first (tests/PENDING does not count; tests a done test-writer card in depends_on put on main do)"; fi

# (d) skipped, exclusive or unfinished tests, TODO and FIXME added under src/ test/ tests/
hits="$(g diff -U0 --no-renames "$base...HEAD" -- src test tests | awk '
  /^\+\+\+ / { f = substr($0, 7); next }
  /^@@ / { match($0, /\+[0-9]+/); ln = substr($0, RSTART + 1, RLENGTH - 1) + 0; next }
  /^\+/ { line = substr($0, 2)
          if (line ~ /\.(only|skip|todo)[[:space:]]*(\(|\.each)|(^|[{,[:space:]])(only|skip|todo)[[:space:]]*:[[:space:]]*true|TODO|FIXME/) printf "%s:%d: %s\n", f, ln, line
          ln++ }')"
if [ -n "$hits" ]; then
  while IFS= read -r h; do flag d "added $h"; done <<EOT
$hits
EOT
else pass d "no .only, .skip, .todo, only/skip/todo option, TODO or FIXME added under src/, test/ or tests/"; fi

# (e) clean tree
dirty="$(g status --porcelain)"
if [ -n "$dirty" ]; then
  while IFS= read -r h; do flag e "uncommitted: $h"; done <<EOT
$dirty
EOT
else pass e "the working tree is clean"; fi

if [ "$fails" -gt 0 ]; then printf 'FAIL pre-review %s: %s problem(s)\n' "$id" "$fails"; exit 1; fi
printf 'OK pre-review %s: all checks passed\n' "$id"
