#!/usr/bin/env bash
# factory/scripts/lib.sh — shared helpers. Source this; do not run it.
# Portable to bash 3.2 (macOS default). No associative arrays, no mapfile.

set -euo pipefail

# --- paths -------------------------------------------------------------------
# -P: a worktree reaches this repo through a link. Everything below is found relative
# to where the repo really is, not to where the link stands.
LIB_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd -P)"
KR_ROOT="$(cd "$LIB_DIR/../.." && pwd)"                      # knowledge-repo
APP_NAME="${FACTORY_APP_NAME:-ebook-app}"
APP_ROOT="${FACTORY_APP_ROOT:-$(cd "$KR_ROOT/.." && pwd)/$APP_NAME}"
# One directory of worktrees per checkout, because each holds a link to its checkout.
WT_ROOT="${FACTORY_WT_ROOT:-$(cd "$KR_ROOT/.." && pwd)/${APP_NAME}-wt/$(basename "$KR_ROOT")}"
# git lists worktrees by their real paths, so a root that runs through a link is read as its
# real path, as far as it exists.
wt_tail=""
while [ ! -d "$WT_ROOT" ] && [ "$WT_ROOT" != "/" ] && [ "$WT_ROOT" != "." ]; do wt_tail="/$(basename "$WT_ROOT")$wt_tail"; WT_ROOT="$(dirname "$WT_ROOT")"; done
WT_ROOT="$(cd "$WT_ROOT" && pwd -P)$wt_tail"; unset wt_tail
PROJECT="${FACTORY_PROJECT:-ebook-generator}"
BOARD="$KR_ROOT/projects/$PROJECT/board"
COLUMNS="todo in-progress review blocked done"
MAX_ROUNDS=2                                                 # standards/review-loop.md

# --- identity ----------------------------------------------------------------
# Who holds a claim. FACTORY_SESSION if set, otherwise an identity minted once per
# checkout and kept in its git dir: stable across commands, never committed, and
# distinct between sessions because each parallel session has its own checkout.
# There is no fallback. If neither works this dies, because an identity that
# quietly changes leaves a card nobody can release.
# Callers must assign the result (sid="$(session_id)"): set -e ignores a failure
# inside an argument such as printf '%s' "$(session_id)".
session_id() {
  local sid
  if [ -n "${FACTORY_SESSION:-}" ]; then
    sid="$FACTORY_SESSION"
    valid_session_id "$sid" || die "FACTORY_SESSION='$sid' is not usable as a session name.
  Use letters, digits and . _ @ : - only, starting with a letter or digit:
    export FACTORY_SESSION=<name>"
  else
    sid="$(checkout_session_id)" || exit 1
  fi
  printf '%s' "$sid"
}

# The name must survive a round trip through card frontmatter (see fm_get/fm_set).
valid_session_id() {
  case "$1" in ''|[!A-Za-z0-9]*|*[!A-Za-z0-9._@:-]*) return 1 ;; esac
}

# The identity file holds two lines: the id, and the checkout it was minted for.
# The second line exists because copying a checkout copies its git dir too, and
# two checkouts with one identity could release each other's cards.
checkout_session_id() {
  local gitdir file root tmp host rand sid="" minted_for=""
  root="$(cd "$KR_ROOT" && pwd -P)" || die "cannot resolve the checkout path $KR_ROOT"
  # Per git worktree, not shared between them.
  gitdir="$(kr_git rev-parse --absolute-git-dir 2>/dev/null)" \
    || die "cannot resolve a session identity: $KR_ROOT is not a git checkout.
  Name this session yourself: export FACTORY_SESSION=<name>"
  file="$gitdir/factory-session"

  if [ ! -e "$file" ]; then
    host="$(hostname -s 2>/dev/null | tr -cd 'A-Za-z0-9-')" || true
    rand="$(od -An -N4 -tx1 /dev/urandom | tr -d ' \n')" || true
    [ "${#rand}" -eq 8 ] || die "cannot generate a session identity.
  Name this session yourself: export FACTORY_SESSION=<name>"
    tmp="$(mktemp "$file.XXXXXX" 2>/dev/null)" \
      && printf '%s\n%s\n' "s-${host:-host}-$rand" "$root" > "$tmp" \
      || die "cannot store a session identity in $gitdir.
  Make it writable, or name this session yourself: export FACTORY_SESSION=<name>"
    # ln publishes the whole file or fails because another process got there
    # first; either way the file read below is the one everybody uses.
    ln "$tmp" "$file" 2>/dev/null || true
    rm -f "$tmp"
    [ -e "$file" ] || die "cannot store a session identity in $gitdir
  (that filesystem may not support hard links).
  Name this session yourself: export FACTORY_SESSION=<name>"
  fi

  { IFS= read -r sid && IFS= read -r minted_for; } 2>/dev/null < "$file" || true
  if ! valid_session_id "$sid" || [ -z "$minted_for" ]; then
    die "the session identity file is missing or damaged: $file
  Delete it to get a new identity, or name this session yourself:
    export FACTORY_SESSION=<name>
  Cards already claimed from here keep the old name in claimed_by; see
  factory/standards/claim-protocol.md#session-identity"
  fi
  # -ef asks whether both paths are one directory, so another letter case or a
  # symlink is not mistaken for a copy.
  [ "$minted_for" -ef "$root" ] || die "this checkout was copied or moved: its session identity '$sid'
  was made for $minted_for, not $root.
  Delete $file to get a new identity.
  If it was moved and '$sid' still holds cards, release them with
    FACTORY_SESSION='$sid' factory/scripts/release.sh <card-id> <column>"
  printf '%s' "$sid"
}
today() { date +%Y-%m-%d; }
now()   { date +%Y-%m-%dT%H:%M:%S%z; }

# epoch_of <iso8601>  -> seconds since epoch, or nothing if unparseable.
# Works on BSD date (macOS) and GNU date. Never use file mtime for this:
# git checkout rewrites mtimes, so a claim made days ago looks fresh in a clone.
epoch_of() {
  local v="$1"
  [ -n "$v" ] || return 1
  date -j -f "%Y-%m-%dT%H:%M:%S%z" "$v" +%s 2>/dev/null && return 0
  date -d "$v" +%s 2>/dev/null && return 0
  return 1
}

# --- output ------------------------------------------------------------------
say()  { printf '%s\n' "$*"; }
ok()   { printf 'OK   %s\n' "$*"; }
warn() { printf 'WARN %s\n' "$*" >&2; }
die()  { printf 'FAIL %s\n' "$*" >&2; exit 1; }
# exit 2 is reserved: "you lost the claim race, pick another card"
lost() { printf 'LOST %s\n' "$*" >&2; exit 2; }
# exit 3 is reserved: "nobody has this card, but its module is in use"
held() { printf 'HELD %s\n' "$*" >&2; exit 3; }

# shquote <text> -> the text as one single-quoted shell word, for printed commands
shquote() { printf "'%s'" "$(printf '%s' "$1" | sed "s/'/'\\\\''/g")"; }

# env_int <name> <default> <minimum> -> the variable's value, checked.
# [ "$x" -ge 4x ] is an error, not false, so an unchecked limit never limits.
env_int() {
  local v
  if eval "[ -z \"\${$1+set}\" ]"; then printf '%s' "$2"; return 0; fi
  eval "v=\"\$$1\""
  case "$v" in
    ''|*[!0-9]*|??????????*) die "$1='$v' is not usable: it must be a whole number, $3 or more (default $2)" ;;
  esac
  v=$((10#$v))
  [ "$v" -ge "$3" ] || die "$1='$v' is not usable: it must be a whole number, $3 or more (default $2)"
  printf '%s' "$v"
}

# --- board -------------------------------------------------------------------
# card_path <id> -> prints "<column>:<path>" for the single column holding it
card_path() {
  local id="$1" col f
  for col in $COLUMNS; do
    f="$BOARD/$col/$id.md"
    [ -f "$f" ] && { printf '%s:%s' "$col" "$f"; return 0; }
  done
  return 1
}
card_column() { card_path "$1" | cut -d: -f1; }
card_file()   { card_path "$1" | cut -d: -f2-; }

# --- frontmatter -------------------------------------------------------------
# Operates only between the first '---' and the next '---'.
# Reads a frontmatter value, stripping any trailing " # comment" and surrounding
# whitespace. The shipped templates document fields with inline comments, so a
# parser that keeps them turns every templated card into garbage.
fm_get() {
  local file="$1" key="$2"
  awk -v k="$key" '
    NR==1 && $0=="---" { inside=1; next }
    inside && $0=="---" { exit }
    inside {
      if (index($0, k ":") == 1) {
        sub("^" k ":[ \t]*", "")
        sub("[ \t]+#.*$", "")        # drop an inline comment
        sub("^#.*$", "")              # a value that is only a comment is empty
        sub("[ \t]+$", "")           # drop trailing whitespace
        print; exit
      }
    }' "$file"
}
# kr_own <file>...: note what this script has written to a file, so that an undo knows its
# own work from an edit that somebody saved meanwhile (see kr_put_back).
KR_OWN=""
kr_own() {
  local f
  for f in "$@"; do
    [ ! -f "$f" ] || KR_OWN="$KR_OWN$(cksum < "$f")
"
  done
  return 0
}
fm_set() {
  local file="$1" key="$2" val="$3" tmp
  tmp="$(mktemp)"
  awk -v k="$key" -v v="$val" '
    NR==1 && $0=="---" { print; inside=1; next }
    inside && $0=="---" { if (!done) { print k ": " v; done=1 } print; inside=0; next }
    inside && index($0, k ":") == 1 { print k ": " v; done=1; next }
    { print }' "$file" > "$tmp"
  mv "$tmp" "$file"
  kr_own "$file"
}
# fm_list <card-file> <key> -> the items of a list, one per line. Reads "[a, b]", a
# single name, and one "  - a" per line with comments and blank lines between. Returns 1
# if anything under the key has another form, after printing the items it could read.
# An item may hold "[" and "]" in pairs, as a Next.js dynamic route does
# ("src/app/orders/[orderId]/page.tsx", "[[...slug]]"), but not start with "[": that is
# a list inside the list. A flow list's own brackets are its first and last character.
# An empty "[]" and a class "[^" are no route: refused ("[!" holds a "!", refused below).
fm_list() {
  awk -v k="$2" -v q="'" '
    function paired(s,   i, c, d) {
      d = 0
      for (i = 1; i <= length(s); i++) {
        c = substr(s, i, 1)
        if (c == "[") d++; else if (c == "]" && --d < 0) return 0
      }
      return d == 0
    }
    function item(s) {
      gsub(/^[ \t]+|[ \t]+$/, "", s)
      if (s ~ /^".*"$/ || (substr(s, 1, 1) == q && substr(s, length(s)) == q)) s = substr(s, 2, length(s) - 2)
      if (s == "" || s ~ /[{}:,|>&*!"# \t]/ || index(s, q) || substr(s, 1, 1) == "[" || index(s, "[]") || index(s, "[^") || !paired(s)) bad = 1; else print s
    }
    { sub(/\r$/, "") }
    NR==1 && $0=="---" { inside=1; next }
    !inside || $0=="---" { exit }
    /^[ \t]*(#.*)?$/ { next }
    $0 ~ ("^[\"" q "]?" k "[\"" q "]?[ \t]*:") && index($0, k ":") != 1 { bad = 1 }   # "key :"
    on && /^[ \t]*-([ \t]|$)/ {
      if (inline) bad = 1
      sub(/^[ \t]*-[ \t]*/, ""); sub(/(^|[ \t]+)#.*$/, ""); item($0); next }
    on && !/^[A-Za-z_"][^:]*:/ { bad = 1; next }          # goes on in a form not known here
    { on = (index($0, k ":") == 1) }
    on {
      v = substr($0, length(k) + 2); sub(/(^|[ \t]+)#.*$/, "", v); gsub(/^[ \t]+|[ \t]+$/, "", v)
      inline = (v != "")
      if (v ~ /^\[.*\]$/) v = substr(v, 2, length(v) - 2); else if (v ~ /^\[/) { bad = 1; v = "" }
      n = split(v, part, ",")
      for (i = 1; i <= n; i++) if (part[i] !~ /^[ \t]*$/) item(part[i])
    }
    END { exit bad }' "$1"
}
# require_lists <card-file>: a list that cannot be read whole is refused, here and on
# every card in flight, which may hold a module that this card needs.
require_lists() {
  local k
  for k in depends_on modules; do
    fm_list "$1" "$k" >/dev/null || die "card '$(basename "$1" .md)': the list in '$k' cannot be read whole.
  Write it as $k: [a, b], closed on its line, or with one '  - a' per line."
  done
}
require_lists_in_flight() { # <card-file>: nothing to compare if it needs no module
  local f
  [ -n "$(fm_list "$1" modules)" ] || return 0
  for f in "$BOARD"/in-progress/*.md "$BOARD"/review/*.md; do
    [ ! -e "$f" ] || [ "$f" = "$1" ] || require_lists "$f"
  done
}

# A card that changes the app repo has a branch and a worktree there. A
# knowledge-repo card, or one that names no repo, has neither.
is_code_card() {
  case "$(fm_get "$1" repo)" in ''|knowledge-repo) return 1 ;; esac
}

# module_tidy <variable>: rewrites the module entry held in it in one spelling of its
# path: no "./" in front, no "/" or "/." at the end, and "//" and "/./" inside cut to
# "/". So "./a//b/./c/" is "a/b/c". It sets the variable, so it costs no subshell; its own
# local has a name no caller uses, so a caller's variable of any other name is set.
module_tidy() {
  local __mt_p="${!1}"
  while :; do
    case "$__mt_p" in
      ./*) __mt_p="${__mt_p#./}" ;;
      */) __mt_p="${__mt_p%/}" ;;
      */.) __mt_p="${__mt_p%/.}" ;;
      *//*) __mt_p="${__mt_p%%//*}/${__mt_p#*//}" ;;
      */./*) __mt_p="${__mt_p%%/./*}/${__mt_p#*/./}" ;;
      *) break ;;
    esac
  done
  printf -v "$1" '%s' "$__mt_p"
}

# module_overlap <a> <b> -> 0 if two module entries name the same path or one holds the
# other: equal, or one is a folder of the other, compared on whole path segments, so
# "a/b" holds "a/b/c.ts" and not "a/bc.ts". Both are compared as module_tidy writes
# them, so "a/b/", "./a/b" and "a//b" are "a/b". An entry that is empty once tidied
# overlaps nothing. The entries are text, never patterns: "a/?" does not hold "a/b".
module_overlap() {
  local a="$1" b="$2"
  module_tidy a; module_tidy b
  [ -n "$a" ] && [ -n "$b" ] || return 1
  [ "$a" = "$b" ] && return 0
  case "$a/" in "$b/"*) return 0 ;; esac
  case "$b/" in "$a/"*) return 0 ;; esac
  return 1
}

# module_as <held> <asked> -> " as '<held>'" when the entry that holds the module is not
# written as the entry that asks for it, so a message names both.
module_as() { [ "$1" = "$2" ] || printf " as '%s'" "$1"; }

# module_holder <card-file> -> "<card-id> <this card's module> <the holder's module>" for
# the first card in flight that declares a module that overlaps one of this card's
# (module_overlap). review/ counts: a round-1 FAIL sends the card straight back to
# in-progress/ without a new claim. The entries are read one per line, never as a glob:
# "src/app/orders/[orderId]" is not "src/app/orders/o" where the caller stands.
module_holder() {
  local mine theirs m t f col
  mine="$(fm_list "$1" modules)"
  for col in in-progress review; do
    for f in "$BOARD/$col"/*.md; do
      [ -e "$f" ] && [ "$f" != "$1" ] || continue
      theirs="$(fm_list "$f" modules)"
      while IFS= read -r m; do
        [ -n "$m" ] || continue
        while IFS= read -r t; do
          [ -n "$t" ] || continue
          module_overlap "$m" "$t" && { printf '%s %s %s' "$(basename "$f" .md)" "$m" "$t"; return 0; }
        done <<EOT
$theirs
EOT
      done <<EOT
$mine
EOT
    done
  done
  return 1
}

# --- a code card's paths in the app (p0f-67) ------------------------------------
# app_is_test <path>: test code, to pre-review.sh's check (c) and claim.sh's warning.
app_is_test() { case "$1" in test/*|tests/*|demo/test/*|*.test.*|*.spec.*|*/__tests__/*) return 0 ;; esac; return 1; }
# app_runnable_test <path>: a file a test runner is given, "*.test.*" or "*.spec.*".
app_runnable_test() { case "${1##*/}" in *.test.*|*.spec.*) return 0 ;; esac; return 1; }

# card_named_app_paths <card-file> -> "<criteria|load> <path>" per app path the card names in
# backticks in its "## Acceptance criteria" or "## Files to load" section: one written
# "<app name>/<path>", or starting src/, test/ or tests/, read from the app's root, with a
# ":<line>" or "#<anchor>" after it cut off. A pattern ("<id>", "*", a space) is no path.
card_named_app_paths() {
  awk -v app="$APP_NAME/" '
    /^## / { sec = ""
             if ($0 ~ /^## Acceptance criteria/) sec = "criteria"; else if ($0 ~ /^## Files to load/) sec = "load"
             next }
    sec != "" { line = $0
      while (match(line, /`[^`]+`/)) {
        tok = substr(line, RSTART + 1, RLENGTH - 2); line = substr(line, RSTART + RLENGTH)
        if (index(tok, app) == 1) tok = substr(tok, length(app) + 1)
        else if (tok !~ /^(src|test|tests)\//) continue
        sub(/:[0-9].*$/, "", tok); sub(/#.*$/, "", tok)
        if (tok == "" || tok ~ /[][ <>*?{}()|,;:]/) continue
        print sec " " tok } }' "$1" | sort -u
}

# module_ref_pattern <module> -> an ERE that finds the module's path in an import, whatever
# relative prefix leads to it: the path without its first segment ("src/modules/orders" is
# "modules/orders", "test/helpers/h.ts" is "helpers/h"), with a path boundary on each side,
# so "modules/orders" is not found in "modules/ordersx".
module_ref_pattern() {
  local m="$1" t
  module_tidy m
  case "$m" in */*) t="${m#*/}" ;; *) t="$m" ;; esac
  case "${t##*/}" in ?*.*) t="${t%.*}" ;; esac
  t="$(printf '%s' "$t" | sed 's/[][\.*^$+?(){}|]/\\&/g')"
  printf "(^|[/\"'\`@])%s([/.\"'\`]|\$)" "$t"
}
# app_tests_reaching <repo> <rev> <module>... -> the runnable test files under test/ and
# tests/ at <rev> that reach one of the modules, one per line, sorted. A file reaches a module
# when it names the module's path (module_ref_pattern), or imports by a relative path a file of
# the module or any other file that is not a test and reaches it, however deep: a helper
# (test/helpers/, a suite's support.ts) or an app source file (p0f-67.m6: a test importing
# src/app/composition.ts, which imports ../modules/orders/index.ts, reaches src/modules/orders).
# A test that starts the running app reaches every module under src/app and
# every module with a .tsx file (under src/modules, the whole of src/modules/<name>): one that
# imports, however deep, a helper named server.* or one that runs next (next/dist/bin/next).
# A module that is not on <rev>, or is a file of no code (tests/PENDING), names none.
app_tests_reaching() {
  local repo="$1" rev="$2" m kind unit re="" ui=0 mods=()
  shift 2
  for m in "$@"; do
    module_tidy m
    kind="$(git -C "$repo" cat-file -t "$rev:$m" 2>/dev/null || true)"
    case "$kind" in
      tree) ;;
      blob) case "$m" in *.ts|*.tsx|*.js|*.jsx|*.mjs|*.cjs|*.mts|*.cts) ;; *) continue ;; esac ;;
      *) continue ;;
    esac
    re="$re${re:+|}($(module_ref_pattern "$m"))"
    mods+=("$m")
    [ "$ui" -eq 0 ] || continue
    case "$m" in src/app|src/app/*|*.tsx) ui=1; continue ;; esac
    unit="$m"; case "$m" in src/modules/*/*) unit="$(printf '%s' "$m" | cut -d/ -f1-3)" ;; esac
    # grep without -q reads to the end: an early exit would fail git's side under pipefail
    if git -C "$repo" ls-tree -r --name-only "$rev" -- "$unit" | grep '\.tsx$' >/dev/null; then ui=1; fi
  done
  [ -n "$re" ] || return 0
  {
    { git -C "$repo" grep -l -E -e "$re" "$rev" -- test tests 2>/dev/null || true; } | sed "s|^$rev:|seed |"
    if [ "$ui" -eq 1 ]; then
      { git -C "$repo" grep -l -F -e 'next/dist/bin/next' "$rev" -- test tests 2>/dev/null || true; } | sed "s|^$rev:|seed |"
      git -C "$repo" ls-tree -r --name-only "$rev" -- test tests | grep -E '/server\.[a-z]+$' | sed 's|^|seed |' || true
    fi
    # one argument per module, never a glob; ls-tree reads a path as written, "[orderId]" too
    git -C "$repo" ls-tree -r --name-only "$rev" -- "${mods[@]}" | sed 's|^|mod |'
    # each line of a code file that names from, import or require, and the 4 after it: an import
    # may span lines (p0f-67.m6 round 1 L4). -z puts a NUL after the file name, made \001 here;
    # "--" stands between runs of lines.
    { git -C "$repo" grep -z -A4 -E -e 'from|import|require' "$rev" -- \
        '*.ts' '*.tsx' '*.js' '*.jsx' '*.mjs' '*.cjs' '*.mts' '*.cts' 2>/dev/null || true; } \
      | tr '\000' '\001' | sed -e "s|^$rev:|line |" -e 's|^--$|gap|'
  } | awk '
    function norm(p,   n, a, i, k, o, s) {
      n = split(p, a, "/"); k = 0
      for (i = 1; i <= n; i++) {
        if (a[i] == "" || a[i] == ".") continue
        if (a[i] == "..") { if (k > 0) k--; continue }
        o[++k] = a[i]
      }
      s = ""; for (i = 1; i <= k; i++) s = s (i > 1 ? "/" : "") o[i]
      return s
    }
    function key(p) { sub(/\.(ts|tsx|js|jsx|mjs|cjs|mts|cts)$/, "", p); sub(/\/index$/, "", p); return p }
    function runnable(p,   b) { b = p; sub(/.*\//, "", b); return b ~ /\.(test|spec)\./ }
    function take(f) { if (f in R) return 0; R[f] = 1; if (!runnable(f)) K[key(f)] = 1; return 1 }
    $1 == "seed" { take(substr($0, 6)); next }
    $1 == "mod" { K[key(substr($0, 5))] = 1; next }
    # scan: the relative imports of the file just read, its lines joined, so a call split across
    # lines is one; a /* comment */ may stand before the path, as in import(/* c */ "./x").
    # A gap between runs of lines is a \001 line, which no import spans.
    function scan(   t, s, d) {
      if (cur == "") return
      t = buf; d = cur; if (!sub(/\/[^\/]*$/, "", d)) d = ""
      while (match(t, /(from|import|require)[[:space:]]*[(]?[[:space:]]*(\/[*][^*]*[*]+([^\/*][^*]*[*]+)*\/[[:space:]]*)*["\047][.][.]?\/[^"\047\n]+["\047]/)) {
        s = substr(t, RSTART, RLENGTH); t = substr(t, RSTART + RLENGTH)
        match(s, /["\047][^"\047]+["\047]$/)
        n++; EF[n] = cur; ET[n] = key(norm(d "/" substr(s, RSTART + 1, RLENGTH - 2)))
      }
    }
    $1 == "gap" { buf = buf "\001\n"; next }
    $1 == "line" {
      line = substr($0, 6); i = index(line, "\001"); f = substr(line, 1, i - 1)
      if (f != cur) { scan(); cur = f; buf = "" }
      buf = buf substr(line, i + 1) "\n"; next
    }
    END {
      scan()
      do { ch = 0; for (i = 1; i <= n; i++) if ((ET[i] in K) && take(EF[i])) ch = 1 } while (ch)
      for (f in R) if (runnable(f) && f ~ /^tests?\//) print f
    }' | sort
}

# --- review record -----------------------------------------------------------
# card_verdicts <card-file> -> one word per line, in order: PASS, FAIL or BLOCKED
# for each review round, SPLIT or ACCEPTED for split.sh's markers.
# A SPLIT or ACCEPTED marker counts only below the last "## Handoff log" heading (outside a
# fence), where split.sh writes it: a review above that heading may quote one, and may quote
# a "## Handoff log" line before it. (The first pass finds that heading: ask "log".)
# A verdict counts only on a line of its own (it may be indented) inside a
# "## Review" section, and only the first after that heading or after each
# "- Round N:" line: whatever follows it in the same round is the reviewer's text,
# which may quote another card. Headings and rounds inside a code fence are quotes.
# In a section with "- Round N:" lines, what stands above the first one is evidence.
# The second argument asks for something else instead:
#   open      the line of a fence that is never closed
#   end       the last line of the last Review section
#   <number>  "<line> <verdict> <count>": the last "- Round <number>:" line, the verdict
#             under it ("-" for none), and how many such lines there are
card_verdicts() {
  local logat=0
  if [ -z "${2:-}" ]; then
    logat="$(awk -v ask=log -v logat=0 "$KR_VERDICTS_AWK" "$1")"
    [ "${logat:-0}" -gt 0 ] || logat=999999999        # no log heading: no marker counts
  fi
  awk -v ask="${2:-}" -v logat="${logat:-0}" "$KR_VERDICTS_AWK" "$1"
}
KR_VERDICTS_AWK='
    function out(word) { if (ask == "") print word }
    function settle() { if (above != "" && !rounds) out(above); above = "" }
    # The fence on this line: its character, how many, and whether text follows.
    function fence_at(line,   c, n) {
      sub(/^[ \t]+/, "", line); c = substr(line, 1, 1)
      if (c != "`" && c != "~") return 0
      for (n = 1; substr(line, n + 1, 1) == c; n++) ;
      F_char = c; F_rest = substr(line, n + 1)
      return (n >= 3 && !(c == "`" && index(F_rest, "`"))) ? n : 0
    }
    { sub(/[ \t\r]+$/, ""); n = fence_at($0) }
    n && !open { open = n; char = F_char; at = NR; next }
    n && F_char == char && n >= open && F_rest == "" { open = 0; next }
    !open && /^## / { if (review) end = NR - 1
                      settle(); review = /^## Review/; waiting = review; rounds = round = 0 }
    !open && /^## Handoff log/ { lastlog = NR }
    !open && NR > logat && /^## Review — round 2 outcome: SPLIT$/ { out("SPLIT") }
    !open && NR > logat && /^## Review — round 2 outcome: ACCEPTED LIMITATION$/ { out("ACCEPTED") }
    !open && /^## Review — outcome: FOLDED into [^ ]/ { out("FOLDED") }
    !open && review && /^[ \t]*- Round [0-9]+:/ {
      waiting = rounds = 1; round = $0; sub(/^[ \t]*- Round /, "", round); round += 0
      if (round == ask) { line = NR; verdict = "-"; count++ } }
    review && waiting && /^[ \t]*VERDICT: (PASS|FAIL|BLOCKED)$/ {
      if (rounds) out($2); else above = $2
      if (rounds && round == ask) verdict = $2
      waiting = 0 }
    END { settle(); if (ask == "open" && open) print at
          if (ask == "end") print (review ? NR : end + 0)
          if (ask == "log") print lastlog + 0
          if (line) print line " " verdict " " count }'

# A fence that is never closed hides every round and marker below it.
require_closed_fences() {
  local at; at="$(card_verdicts "$1" open)"
  [ -z "$at" ] || die "card '$(basename "$1" .md)' has a code fence that is never closed, so nothing after line $at is read.
  Most often a pasted review has a fence inside it. Put a longer one around the whole
  review (\`\`\`\`), then commit and push the card. See factory/standards/review-loop.md#the-verdict"
}
last_verdict()  { card_verdicts "$1" | tail -n 1; }
# this_round <card-file> -> "<line> <verdict>" of the round the card is in. Only what
# stands under its own line counts, so neither an old verdict nor one that cannot be
# read is taken for this one. A number can have several lines: a round that was given
# back comes again. release.sh notes on the card how many there were on entering review/
# (review_lines). If one is gone, the last line left belongs to an older round; if there is
# one more, a pasted review quotes it, and what follows is no verdict of this card. So the
# answer is "0 ?". "0 <last verdict>" for a card from before rounds were counted.
this_round() {
  local n want at; n="$(fm_get "$1" review_round)"
  case "$n" in
    ''|0|*[!0-9]*) at="$(last_verdict "$1")"; printf '0 %s' "${at:--}"; return 0 ;;
  esac
  want="$(fm_get "$1" review_lines)"; case "$want" in *[!0-9]*) want="" ;; esac
  at="$(card_verdicts "$1" "$n")"
  [ -n "$at" ] && [ "${at##* }" -eq "${want:-${at##* }}" ] || at="0 ? 0"
  printf '%s' "${at% *}"
}
require_round_line() {
  local n want have; n="$(fm_get "$1" review_round)"
  [ "$(this_round "$1")" = "0 ?" ] || return 0
  want="$(fm_get "$1" review_lines)"; have="$(card_verdicts "$1" "$n")"; have="${have##* }"
  [ "${have:-0}" -le "${want:-1}" ] || die "card '$(basename "$1" .md)' has $have lines '- Round $n:', and had $want when it entered review/.
  So it is not clear which verdict is the one of this round. If the pasted review quotes such a
  line, put the whole review in a code fence that is longer than any inside it (\`\`\`\`). If you
  added a line for the round, delete the empty one. Then commit and push.
  See factory/standards/review-loop.md#the-verdict"
  die "a line '- Round $n:' is missing on card '$(basename "$1" .md)'. It was there when the card entered
  review/, and the verdict of this round is read under the last one, so nothing is moved.
  Write it back above the reviewer's block and below every older '- Round N:' line, outside every code fence, beginning exactly with
- Round $n:
  then commit and push. See factory/standards/review-loop.md#the-verdict"
}
# insert_after <file> <line> <text>
insert_after() {
  local tmp; tmp="$(mktemp)"
  TEXT="$3" awk -v n="$2" '{ print } NR == n { print ENVIRON["TEXT"] }' "$1" > "$tmp" && cat "$tmp" > "$1"
  rm -f "$tmp"
  kr_own "$1"
}
# open_round <card-file> <n>: the card enters round n. See that it has a line for it with
# no verdict yet: the one from the template, or a new one at the end of the section.
open_round() {
  local at; at="$(card_verdicts "$1" "$2")"
  case "$at" in *' - '*) return 0 ;; esac
  at="$(card_verdicts "$1" end)"
  if [ "$at" -eq 0 ]; then
    at="$(grep -n '^## Handoff log' "$1" | tail -n 1 | cut -d: -f1 || true)"
    [ -n "$at" ] && at=$((at-1)) || at="$(wc -l < "$1" | tr -d ' ')"
    insert_after "$1" "$at" "## Review

- Round $2: pending
"
  else
    insert_after "$1" "$at" "- Round $2: pending
"
  fi
}
# card_closure <card-file> -> PASS, SPLIT, ACCEPTED or FOLDED if the last record closes the card
card_closure() {
  # A split, an accepted finding or a fold closes the card for good, whatever is written below it.
  case "$(card_verdicts "$1" | grep -E '^(SPLIT|ACCEPTED|FOLDED)$' | tail -n 1; last_verdict "$1")" in
    SPLIT*) printf SPLIT ;; ACCEPTED*) printf ACCEPTED ;; FOLDED*) printf FOLDED ;; PASS) printf PASS ;; *) return 1 ;;
  esac
}

# --- handoff log -------------------------------------------------------------
# The record of a split stands below this heading, so a review that quotes one above it
# closes nothing (card_verdicts).
handoff_log_heading() { grep -q '^## Handoff log' "$1" || printf '\n## Handoff log\n' >> "$1"; }
handoff_append() {
  local file="$1" line="$2" sid
  sid="$(session_id)" || exit 1
  handoff_log_heading "$file"
  printf -- '- %s %s: %s\n' "$(today)" "$sid" "$line" >> "$file"
  kr_own "$file"
}

# --- git ---------------------------------------------------------------------
kr_git() { git -C "$KR_ROOT" "$@"; }
app_git() { git -C "$APP_ROOT" "$@"; }
# card_worktree <id> -> the path of the worktree that has card/<id> checked out, in
# whichever directory it stands; nothing if there is none. During a rebase, or with a
# detached HEAD, no branch is checked out; then the directory named after the card, this
# checkout's own before any other.
card_worktree() {
  app_git worktree list --porcelain 2>/dev/null | OWN="$WT_ROOT/$1" awk -v b="branch refs/heads/card/$1" -v dir="/$1" '
    /^worktree / { p = substr($0, 10)
                   if (substr(p, length(p) - length(dir) + 1) == dir && named != ENVIRON["OWN"]) named = p }
    $0 == b { found = p }                       # read to the end: closing the pipe is an error
    END { print (found != "" ? found : named) }'
}
kr_branch() { kr_git rev-parse --abbrev-ref HEAD; }
kr_has_remote() { kr_git remote get-url origin >/dev/null 2>&1; }

# Files that git left in conflict stop every move, also on the second try.
require_no_conflict() {
  local files dir; files="$(kr_git diff --name-only --diff-filter=U | sed 's/^/    /')"
  [ -n "$files" ] || return 0
  dir="$(kr_git rev-parse --absolute-git-dir)"
  if [ -d "$dir/rebase-merge" ] || [ -d "$dir/rebase-apply" ]; then
    die "commits of this checkout and of origin change the same files, and git could not combine them:
$files
  Settle these files and 'git add' them, then: git -C $(shquote "$KR_ROOT") rebase --continue"
  fi
  if [ -e "$dir/MERGE_HEAD" ]; then
    die "a merge is in progress, and git could not combine these files:
$files
  Settle them and 'git add' them, then: git -C $(shquote "$KR_ROOT") commit
  Or give the merge up: git -C $(shquote "$KR_ROOT") merge --abort"
  fi
  die "origin changed files that you are editing, and git could not combine the two:
$files
  Your version is safe: git stash list. Settle these files and 'git add' them, then run this again."
}

# Sync the board. No remote => local-only mode, loudly announced once.
kr_sync() {
  local up err staged=""
  require_no_conflict
  kr_has_remote || { warn "no origin remote: running in LOCAL-ONLY mode; claims are not race-safe"; return 0; }
  kr_git fetch --quiet origin || die "cannot reach origin"
  up="origin/$(kr_branch)"
  kr_git rev-parse --verify --quiet "$up" >/dev/null || return 0
  # Claiming or abandoning a card must work with edits in progress. Moving forward
  # leaves them alone, staged or not. It is not possible when this checkout has
  # commits of its own, or when origin changed a file that is being edited.
  kr_git merge --ff-only --quiet "$up" >/dev/null 2>&1 && return 0
  kr_git diff --cached --quiet || staged="$(kr_git write-tree 2>/dev/null || true)"
  err="$(kr_git pull --rebase --autostash --quiet origin "$(kr_branch)" 2>&1)" \
    || { [ -z "$staged" ] || [ "$(kr_git write-tree 2>/dev/null || true)" = "$staged" ] || staged_note "$staged"
         require_no_conflict; die "could not bring in the commits of origin. git said:
$err"; }
  # git calls the pull a success even when it could not put the edits back.
  require_no_conflict
  [ -z "$staged" ] || staged_note "$staged"
}
staged_note() {
  warn "edits that were staged came back unstaged. The staged version of a file:
    git -C $(shquote "$KR_ROOT") show $1:<path>"
}

# Look at origin for a reporting tool. Never rebases, never fails the caller, and
# says how far behind the local board is, so a report tells when it may be stale.
# kr_sync_report apply also fast-forwards a clean board; a plain report never
# moves HEAD, the index or a file.
kr_sync_report() {
  kr_has_remote || { warn "no origin remote: reporting on the local board only"; return 0; }
  kr_git fetch --quiet origin 2>/dev/null || { warn "cannot reach origin: reporting on the local board only"; return 0; }
  local up behind
  up="origin/$(kr_branch)"
  kr_git rev-parse --verify --quiet "$up" >/dev/null || return 0
  if [ "${1:-}" = apply ] && [ -z "$(kr_git status --porcelain -- "projects/$PROJECT/board")" ]; then
    kr_git merge --ff-only --quiet "$up" >/dev/null 2>&1 || true
  fi
  behind="$(kr_git rev-list --count "HEAD..$up" 2>/dev/null || echo 0)"
  [ "$behind" -gt 0 ] && warn "local board is $behind commit(s) behind $up; report may be stale"
  return 0
}

# Push. Returns 0 published, 1 origin moved (pull and try again), 2 anything else:
# no access, a refusing hook, no network. KR_PUSH_ERR keeps what git said.
KR_PUSH_ERR=""
kr_push() {
  kr_has_remote || return 0
  kr_hold_check
  KR_PUSH_ERR="$(LC_ALL=C git -C "$KR_ROOT" push --quiet -u origin "$(kr_branch)" 2>&1)" && return 0
  case "$KR_PUSH_ERR" in
    # The second line is two pushes landing at the same moment.
    *'[rejected]'*) return 1 ;;
    *'cannot lock ref'*|*'failed to update ref'*|*'incorrect old value'*) return 1 ;;
  esac
  return 2
}

# kr_publish <what>: push a move that nobody else can be racing for, trying once
# more if origin moved meanwhile.
kr_publish() {
  local rc=0
  kr_push || rc=$?
  if [ "$rc" -eq 1 ]; then
    ( kr_sync ) || die "$1 is committed in this checkout but not pushed. After settling the above:
    git -C $(shquote "$KR_ROOT") push"
    rc=0; kr_push || rc=$?
  fi
  [ "$rc" -eq 0 ] || die "could not push $1. git said:
$KR_PUSH_ERR
  It is committed in this checkout but nobody else can see it. Fix the cause, then:
    git -C $(shquote "$KR_ROOT") push"
}

# The command that publishes a commit that origin refused because it had moved: origin's commits
# come in first, or the push is refused again.
kr_keep_it() { printf 'git -C %s pull --rebase --autostash && git -C %s push' "$(shquote "$KR_ROOT")" "$(shquote "$KR_ROOT")"; }

# kr_take_back <path>...: undo the move that kr_commit_paths just committed and that
# could not be pushed. Only these paths are touched: other commits stay, and so does
# whatever else is edited or staged. (A reset to the commit before would unstage it.)
KR_MOVE_COMMIT=""
kr_take_back() {
  kr_git merge-base --is-ancestor "$KR_MOVE_COMMIT" HEAD 2>/dev/null \
    || die "the commit of the move was replaced in this checkout (amended?) and is not pushed. Nothing was dropped.
  git said: $KR_PUSH_ERR
  What the script committed is $KR_MOVE_COMMIT; HEAD has what replaced it.
  To keep it: $(kr_keep_it)
  If origin has moved, somebody may have the card: look there before you choose."
  kr_git update-ref HEAD "$KR_MOVE_COMMIT^" "$KR_MOVE_COMMIT" 2>/dev/null \
    || die "the move is committed in this checkout but not pushed, and another commit was made on top of it.
  Nothing is lost. git said: $KR_PUSH_ERR
  To keep both: $(kr_keep_it)
  To give the move up: git -C $(shquote "$KR_ROOT") rebase --quiet --autostash --onto $KR_MOVE_COMMIT^ $KR_MOVE_COMMIT
  If origin has moved, somebody may have the card: look there before you choose."
  MOVE_PATHS=("$@"); MOVE_BASE="$(kr_git rev-parse HEAD)"; trap kr_undo_move EXIT
  kr_put_back || exit 1                      # the trap tries again, and reports
  trap - EXIT
}

# kr_begin_move <path>...: call this before the first change. Until kr_commit_paths has
# committed these paths, a script that ends for any reason puts them back to what HEAD
# has: a move is either committed or it did not happen. Name files, never a directory:
# whatever else is in it would be undone too. Callers have checked that the board was
# clean, so nothing but the move itself is lost.
MOVE_PATHS=(); MOVE_BASE=""; KR_NO_PUSH=""
kr_begin_move() {
  # The board was clean when the script started. Somebody may have saved a file since.
  [ -z "$(kr_git status --porcelain --untracked-files=all -- "$@")" ] \
    || die "a card of this move was edited while the script was running. Commit or discard that, then try again"
  MOVE_PATHS=("$@"); MOVE_BASE="$(kr_git rev-parse HEAD)"; trap kr_undo_move EXIT
  kr_own "$@"                                # clean: this is what HEAD has
}
kr_undo_move() {
  local code=$?
  trap - EXIT
  if [ -n "$KR_NO_PUSH" ]; then
    warn "$KR_NO_PUSH"
  elif ! kr_git diff --quiet "$MOVE_BASE" HEAD -- "${MOVE_PATHS[@]}"; then
    warn "the move is committed in this checkout, by this script or with another commit, but not pushed.
  To keep it: $(kr_keep_it)
  To drop it, undo that commit first: git -C $(shquote "$KR_ROOT") log -2"
  elif kr_put_back; then warn "nothing was moved: the board is as it was"
  else warn "the move is half done, and git would not let it be undone. See:
    git -C $(shquote "$KR_ROOT") status"; fi
  [ "$code" -ne 0 ] || code=1
  exit "$code"
}
# Give MOVE_PATHS the state they have in HEAD. Another git program may hold the index
# for a moment, so try for a few seconds.
# What this script wrote is in KR_OWN (kr_own). Anything else, on disk or staged, was saved by
# somebody meanwhile: keep a copy before it is replaced. A path whose copy cannot be made is
# left as it is, and the answer is 1.
kr_put_back() {
  local p dir sha tries=0 left=0 ok restore=()
  dir="$(kr_git rev-parse --absolute-git-dir)"
  for p in "${MOVE_PATHS[@]}"; do
    ok=1
    if [ -f "$p" ] && ! kr_is_own "$(cksum < "$p")"; then kr_keep "$p" "$dir" cp "$p" || ok=0; fi
    sha="$(kr_git ls-files -s -- "$p" | awk '{ print $2 }')"
    if [ -n "$sha" ] && ! kr_is_own "$(kr_git cat-file blob "$sha" | cksum)"; then
      kr_keep "$p" "$dir" kr_blob_to "$sha" || ok=0
    fi
    if [ "$ok" -eq 1 ]; then restore+=("$p"); else left=1; fi
  done
  [ "${#restore[@]}" -gt 0 ] || return "$left"
  while :; do
    kr_git reset --quiet HEAD -- "${restore[@]}" >/dev/null 2>&1 || true
    kr_git clean --quiet -fdx -- "${restore[@]}" >/dev/null 2>&1 || true
    for p in "${restore[@]}"; do
      [ -z "$(kr_git ls-tree HEAD -- "$p")" ] || kr_git checkout --quiet HEAD -- "$p" 2>/dev/null || true
    done
    [ -n "$(kr_git status --porcelain --untracked-files=all -- "${restore[@]}")" ] || return "$left"
    tries=$((tries+1)); [ "$tries" -lt 5 ] || return 1
    sleep 1
  done
}
kr_is_own() { case "
$KR_OWN" in *"
$1
"*) return 0 ;; esac; return 1; }
kr_blob_to() { kr_git cat-file blob "$1" > "$2"; }
# kr_keep <path> <git dir> <command...>: the command copies something of <path> to the file it is
# given, in the git dir, under a name nobody else uses. Say where it is, or that it failed.
kr_keep() {
  local p="$1" dir="$2" copy n=0; shift 2
  while :; do
    copy="$dir/factory-kept.$$.$n.$(basename "$(dirname "$p")").$(basename "$p")"
    [ ! -e "$copy" ] && break
    n=$((n+1))
  done
  "$@" "$copy" 2>/dev/null || {
    rm -f "$copy"
    warn "$(basename "$p") was not as this script left it, and could not be copied, so it is
    left as it is. Look at it by hand: $p"
    return 1; }
  warn "$(basename "$p") was not as this script left it. A copy is
    kept: $copy"
}

# kr_commit_paths <message> <file>...: commit the board move, and nothing else.
# The commit is built from HEAD plus these files, in an index of its own, so whatever
# else is staged here stays staged and stays out. (`git commit --only -- <paths>`
# cannot do this: a staged deletion matches no pathspec.)
moved_once() { # an editor that saves a card where it was would put it in two columns
  local p
  for p in "$@"; do
    [ ! -e "$p" ] || [ -n "$(kr_git ls-files -- "$p")" ] \
      || { echo "(not git) $(basename "$p") was saved again in $(basename "$(dirname "$p")")/ while it was being moved" >&2; return 1; }
  done
}
# kr_own_commit <token>: the exact id of the commit the script just made, or nothing.
# A hook may amend it, or add commits on either side, so HEAD does not say. The reflog of HEAD
# does: the token is made up for this one commit, so the oldest entry whose commit holds it as a
# whole line is ours, as it was when it was made (an amend keeps the token, and comes later).
# The whole reflog is read, not a window of it: how many entries there were before, or whether
# some expired meanwhile, does not matter. No entry is no proof, and then nothing is ours.
kr_own_commit() {
  local c; c="$(kr_git log -g --format=%H --grep="^$1\$" HEAD 2>/dev/null | tail -n 1)"
  [ -n "$c" ] && printf '%s' "$c"
}
# kr_refuse_taken <commit> <landed> <base> <token>: the commit takes back what landed before it
# (<landed> is its parent, <base> what it was built on). Two things, in this order:
#  1. Repair. If every path that landed is, in the index and on disk, exactly as it landed (the user's
#     file, staged and not edited since), put them back with one commit of its own on top of HEAD
#     (the tree of HEAD with those paths as they landed), so nothing user's is left only staged.
#     KR_REPAIRED is that commit.
#  2. Otherwise hold. Write down, in a file of this checkout, each path that landed changed and the blob
#     that <base> had of it, which is what the commit leaves in HEAD; KR_HOLD_WHY says what stopped the
#     repair. kr_hold_check lets the next script go on once HEAD has none of those states, whichever
#     way the user got there (restored the file, rebased, dropped the commit).
# Paths are read from git with -z and kept NUL-terminated, so a name with a quote, a backslash, a
# tab or a newline is never quoted or split. A record is "<base blob> <mode that landed> <blob that
# landed><TAB><path>", ending in NUL.
KR_HOLD_FILE=""; KR_REPAIRED=""; KR_HOLD_WHY=""
kr_hold_file() { printf '%s/factory-no-push' "$(kr_git rev-parse --absolute-git-dir)"; }
kr_refuse_taken() {
  local moved="" p list meta path ob nm nb st n=0 tab; tab="$(printf '\t')"
  for p in "${MOVE_PATHS[@]}"; do moved="$moved${p#"$KR_ROOT"/}
"; done
  list="$(kr_git rev-parse --absolute-git-dir)/factory-landed.$$"; : > "$list"
  while IFS= read -r -d '' meta && IFS= read -r -d '' path; do
    printf '%s' "$moved" | grep -qxF -- "$path" && continue
    IFS=' ' read -r _ nm ob nb st <<< "$meta"
    printf '%s %s %s%s%s\0' "$ob" "$nm" "$nb" "$tab" "$path" >> "$list"; n=$((n+1))
  done < <(kr_git diff-tree -r -z --no-renames --raw "$3" "$2")
  [ "$n" -gt 0 ] || { rm -f "$list"; return 0; }
  if kr_repair "$1" "$2" "$4" "$list"; then rm -f "$list"; return 0; fi
  { printf '# Nothing may push this checkout until the files below are back in HEAD.\n'
    printf '# Commit %s was built without %s and takes back what that changed.\n' "$1" "$2"
    printf '# Delete this file to push anyway. Records end in NUL (tr "\\0" "\\n" to read).\0'
    cat "$list"; } > "$(kr_hold_file)"
  rm -f "$list"
  KR_HOLD_FILE="$(kr_hold_file)"
}
# kr_repair <commit> <landed> <token> <list>: see kr_refuse_taken. Fails, changing nothing, if any
# path differs from what landed in the index or on disk, or HEAD moved meanwhile.
kr_repair() {
  local head tmp rec info path ob nm nb have bad="" tree new="" tab; tab="$(printf '\t')"
  head="$(kr_git rev-parse HEAD)"
  tmp="$(kr_git rev-parse --absolute-git-dir)/factory-repair.$$"
  rm -f "$tmp"; GIT_INDEX_FILE="$tmp" kr_git read-tree "$head" || { rm -f "$tmp"; return 1; }
  while IFS= read -r -d '' rec; do
    info="${rec%%"$tab"*}"; path="${rec#*"$tab"}"
    IFS=' ' read -r ob nm nb <<< "$info"
    have="$(kr_git --literal-pathspecs ls-files -s -z -- "$path" | tr '\0' '\n' | awk 'NR == 1 { print $1, $2, $3 }')"
    if [ "$nm" != 000000 ]; then
      [ "$have" = "$nm $nb 0" ] || { bad="$bad
    $path: what is staged is not what landed"; continue; }
      [ -f "$KR_ROOT/$path" ] && [ "$(kr_git hash-object -- "$path")" = "$nb" ] \
        || { bad="$bad
    $path: the file on disk is not what landed (edited since?)"; continue; }
      GIT_INDEX_FILE="$tmp" kr_git update-index --add --cacheinfo "$nm" "$nb" "$path" || bad="$bad
    $path: could not be put back"
    else
      { [ -z "$have" ] && [ ! -e "$KR_ROOT/$path" ]; } || { bad="$bad
    $path: it landed deleted, and it is back here"; continue; }
      GIT_INDEX_FILE="$tmp" kr_git update-index --force-remove -- "$path" || bad="$bad
    $path: could not be put back"
    fi
  done < "$4"
  if [ -z "$bad" ]; then
    tree="$(GIT_INDEX_FILE="$tmp" kr_git write-tree 2>/dev/null)" \
      && new="$(kr_git commit-tree "$tree" -p "$head" -m "restore what landed before $1" -m "$3")" \
      && kr_git update-ref -m "restore what landed before $1" HEAD "$new" "$head" 2>/dev/null \
      || bad="
    HEAD changed while it was being put back"
  fi
  rm -f "$tmp"
  [ -z "$bad" ] || { KR_HOLD_WHY="$bad"; return 1; }
  KR_REPAIRED="$new"
}
# kr_hold_check: die while a refused commit still takes a landed file back in HEAD; else clear it.
# The file is read strictly, and is deleted only after it was read cleanly and holds nothing any
# more. A file that cannot be read (empty, cut short, no header, a record that is none) keeps the
# hold and says so; only the user deletes it then. Two formats read: the current one (records end
# in NUL) and the one before it (one record a line, "<blob><TAB><path>", a path git had quoted is
# not read: it stays held).
kr_hold_check() {
  local f rec info path ob cur still="" bad="" n=0 first=1 old=0 last rx stream tab zeros
  tab="$(printf '\t')"; zeros=0000000000000000000000000000000000000000
  f="$(kr_hold_file)"; [ -f "$f" ] || return 0
  rx='^[0-9a-f]{40}( [0-7]{6} [0-9a-f]{40})?$'
  stream="$(kr_git rev-parse --absolute-git-dir)/factory-hold-read.$$"
  last="$(tail -c 1 "$f" | od -An -tx1 | tr -d ' \n')"
  if [ "$(tr -d '\0' < "$f" | wc -c | tr -d ' ')" -ne "$(wc -c < "$f" | tr -d ' ')" ]; then
    [ "$last" = 00 ] || bad="the last record is cut short"
    cp "$f" "$stream"
  else
    old=1
    [ "$last" = 0a ] || bad="it is empty, or its last line is cut short"
    tr '\n' '\0' < "$f" > "$stream"
  fi
  while IFS= read -r -d '' rec; do
    if [ "$first" -eq 1 ]; then
      first=0; case "$rec" in '#'*) ;; *) bad="it has no header" ;; esac
    fi
    case "$rec" in '#'*) continue ;; esac
    info="${rec%%"$tab"*}"; path="${rec#*"$tab"}"
    if [ "$info" = "$rec" ] || [ -z "$path" ] || ! [[ "$info" =~ $rx ]]; then bad="a record is none: $rec"; continue; fi
    if [ "$old" -eq 1 ]; then case "$path" in '"'*) bad="a path was quoted by the older format: $path"; continue ;; esac; fi
    n=$((n+1)); ob="${info%% *}"
    cur="$(kr_git rev-parse --verify --quiet "HEAD:$path" 2>/dev/null || true)"; [ -n "$cur" ] || cur="$zeros"
    [ "$cur" != "$ob" ] || still="$still
    $path"
  done < "$stream"
  rm -f "$stream"
  [ "$n" -gt 0 ] || [ -n "$bad" ] || bad="it has no record"
  [ -z "$bad" ] || die "the hold file $f cannot be read ($bad), so it is kept and nothing is pushed.
  An earlier move in this checkout was refused; this file said which files it takes back. Look: tr '\\0' '\\n' < $(shquote "$f")
  Check git -C $(shquote "$KR_ROOT") log -5 and the files, then delete it to go on."
  [ -n "$still" ] || { rm -f "$f"; return 0; }
  die "an earlier move in this checkout was refused, and HEAD still has it: it takes these files back
  from commits that landed before it, so nothing is pushed:$still
  See $f. Put the files back and commit (git -C $(shquote "$KR_ROOT") log -5 shows the commits), then run this again.
  To push anyway, delete $f."
}
# What kr_refuse_taken did, for the message of the refusal.
kr_taken_note() {
  if [ -n "$KR_REPAIRED" ]; then
    printf '\n  The files that landed are restored in HEAD by commit %s, so nothing of yours is left only staged.\n  This run pushes nothing; the next claim, release or split of this checkout pushes it all.' "$KR_REPAIRED"
  elif [ -n "$KR_HOLD_FILE" ]; then
    printf '\n  Do NOT push. It was not repaired, because:%s\n  No script of this checkout pushes until the files are back in HEAD: see %s.' "$KR_HOLD_WHY" "$KR_HOLD_FILE"
  fi
}
kr_commit_paths() {
  local msg="$1" idx err base token head ours tries=0; shift
  idx="$(kr_git rev-parse --absolute-git-dir)/factory-index.$$"
  kr_own "$@"
  while :; do
    base="$(kr_git rev-parse HEAD)"
    token="Factory-Move: $$-$tries-$RANDOM$RANDOM"
    err="$( { GIT_INDEX_FILE="$idx" kr_git read-tree "$base" \
           && moved_once "$@" && GIT_INDEX_FILE="$idx" kr_git add -A -- "$@" \
           && GIT_INDEX_FILE="$idx" kr_git -c core.logAllRefUpdates=always commit --quiet -m "$msg" -m "$token"; } 2>&1 )" \
      || { rm -f "$idx" "$idx.lock"; die "git refused the commit. git said:
$err"; }
    rm -f "$idx"
    ours="$(kr_own_commit "$token")" || {
      # Nothing proves which commit is ours (its reflog entry is gone). It may be one that a hook
      # amended, so none is dropped. If the newest holder of the token stands on commits that landed
      # first, it takes them back: hold the checkout.
      head="$(kr_git rev-list -n 30 --grep="^$token\$" HEAD 2>/dev/null | tail -n 1)"
      [ -z "$head" ] || [ "$(kr_git rev-parse --verify --quiet "$head^" || true)" = "$base" ] \
        || kr_refuse_taken "$head" "$head^" "$base" "$token"
      die "the move is committed in this checkout, but it is not clear which commit it is. Nothing is pushed, and nothing was dropped.$(kr_taken_note)
  Look: git -C $(shquote "$KR_ROOT") log -5"; }
    # Ours was built on $base. If another commit landed before it, it takes that commit back:
    # drop it, if it is still the newest, and build it again. If not, it must not be pushed.
    [ "$(kr_git rev-parse --verify --quiet "$ours^")" != "$base" ] || break
    if [ "$ours" != "$(kr_git rev-parse HEAD)" ]; then
      kr_refuse_taken "$ours" "$(kr_git rev-parse "$ours^")" "$base" "$token"
      KR_NO_PUSH="commit $ours holds the move but was built without commits that landed before it, and would take their
  changes back.$(kr_taken_note)
  Nothing was dropped. Look: git -C $(shquote "$KR_ROOT") log -5"
      die "the move was committed in this checkout after another commit landed, and then changed or covered.
  $KR_NO_PUSH"
    fi
    tries=$((tries+1))
    kr_git update-ref HEAD "$ours^" "$ours"
    [ "$tries" -lt 5 ] || die "other commits keep landing in this checkout. One checkout per session: see
  factory/standards/claim-protocol.md#one-checkout-per-session"
  done
  KR_MOVE_COMMIT="$ours"
  trap - EXIT
}

require_clean_board() {
  kr_hold_check                               # before anything pulls, rebases or pushes
  require_no_conflict                         # it says what to do; "discard" would be bad advice
  # --untracked-files: a setting of the user may hide them, and they matter here.
  if [ -n "$(kr_git status --porcelain --untracked-files=all -- "projects/$PROJECT/board")" ]; then
    die "board has uncommitted changes; commit or discard them first"
  fi
}

# The output a reviewer will grade must be committed, or the round is spent on
# nothing. Looks at the repo the card says it changes: this one outside the board
# (require_clean_board covers the board), the app repo, or both.
require_committed_output() {
  local id="$1" file="$2" repo left="" app
  repo="$(fm_get "$file" repo)"
  case "$repo" in
    ''|knowledge-repo|both)
      left="$(kr_git status --porcelain --untracked-files=all -- . ":(exclude)projects/$PROJECT/board")" ;;
  esac
  if is_code_card "$file"; then
    [ -e "$APP_ROOT/.git" ] || die "card '$id' changes the app repo, and there is none at $APP_ROOT,
  so its output cannot be checked. Clone it there, or set FACTORY_APP_ROOT."
    app="$(card_worktree "$id")"; [ -d "$app" ] || app="$APP_ROOT"
    if [ -e "$app/.git" ]; then
      app="$(git -C "$app" status --porcelain --untracked-files=all)"
      left="$left${left:+${app:+
}}$app"
    fi
  fi
  [ -z "$left" ] || die "card '$id' has output that is not committed, so a reviewer would not see it:
$left
  Commit it, or remove what does not belong to this card, then release again."
}

# --- split-code chains --------------------------------------------------------
# standards/split-code-cards.md. A chain is a code card that split (its root) and every
# card whose parent: leads back to it, risk- cards and their fix cards included. A
# ".m<n>-<slug>" follow-up card is never one of its cards: its link up is not followed,
# so it is a card of its own, and the root of a chain of its own if it is split.
# Call chain_load first, in the shell that asks (a subshell would lose what it loads).
CHAIN_IDX=""            # one line per card with a parent: "<card> <parent>"
CHAIN_FETCHED=""        # chain_fetch has tried (it only warns)
CHAIN_FETCHED_STRICT="" # chain_fetch_or_die has fetched; a failed lenient fetch never sets it

chain_followup() { # <id>: is it a ".m<n>-<slug>" card?
  local seg="${1##*.}" n
  [ "$seg" != "$1" ] || return 1
  case "$seg" in m*-*) n="${seg%%-*}"; n="${n#m}" ;; *) return 1 ;; esac
  case "$n" in ''|*[!0-9]*) return 1 ;; esac
  return 0
}
chain_load() {
  local f id p
  CHAIN_IDX=""
  for f in $(grep -l '^parent:' "$BOARD"/*/*.md 2>/dev/null || true); do
    id="$(basename "$f" .md)"
    chain_followup "$id" && continue
    p="$(fm_get "$f" parent)"
    [ -z "$p" ] || CHAIN_IDX="$CHAIN_IDX$id $p
"
  done
}
chain_parent_of() { printf '%s' "$CHAIN_IDX" | awk -v id="$1" '$1 == id { print $2; exit }'; }
# chain_root_of <id> -> the card at the top of its parent: links
chain_root_of() {
  local cur="$1" p n=0
  while :; do
    p="$(chain_parent_of "$cur")"
    [ -n "$p" ] || { printf '%s' "$cur"; return 0; }
    card_path "$p" >/dev/null || die "card '$cur' names parent '$p', which is in no column of the board.
  Correct its 'parent:' line, or put the card back."
    cur="$p"; n=$((n+1))
    [ "$n" -le 40 ] || die "the parent: links above card '$1' loop, or run deeper than 40 cards"
  done
}
# chain_members <root> -> every card of its chain, one per line, the root first
chain_members() {
  local todo="$1" seen="" cur kids
  while [ -n "$todo" ]; do
    cur="$(printf '%s\n' "$todo" | sed -n 1p)"
    todo="$(printf '%s\n' "$todo" | sed 1d)"
    case "
$seen" in *"
$cur
"*) continue ;; esac
    seen="$seen$cur
"
    kids="$(printf '%s' "$CHAIN_IDX" | awk -v p="$cur" '$2 == p { print $1 }')"
    [ -z "$kids" ] || todo="$todo
$kids"
    todo="$(printf '%s\n' "$todo" | sed '/^$/d')"
  done
  printf '%s' "$seen"
}
# chain_roots -> the root of every chain of a code card, one per line
# (Inside $( ) a failure does not stop the script, so each one is passed up by hand.)
chain_roots() {
  local c r out=""
  for c in $(printf '%s' "$CHAIN_IDX" | awk '{ print $1 }'); do
    r="$(chain_root_of "$c")" || return 1
    is_code_card "$(card_file "$r")" || continue
    case "
$out" in *"
$r
"*) ;; *) out="$out$r
" ;; esac
  done
  printf '%s' "$out"
}
# chain_hops <id> -> how many parent: links lie between the card and its root
chain_hops() {
  local cur="$1" p n=0
  while p="$(chain_parent_of "$cur")" && [ -n "$p" ] && [ "$n" -lt 40 ]; do cur="$p"; n=$((n+1)); done
  printf '%s' "$n"
}
# chain_open <members> -> "<id> <column>" of each member that is not in done/
chain_open() {
  local m col
  for m in $1; do
    col="$(card_column "$m")"
    [ "$col" = "done" ] || printf '%s %s\n' "$m" "$col"
  done
}
# chain_modules <members> -> the modules of every member, once each
chain_modules() {
  local m f
  for m in $1; do
    f="$(card_file "$m")"
    require_lists "$f"
    fm_list "$f" modules
  done | sort -u
}

# The app repo's side. CHAIN_REPO is where the questions are asked: the app repo, or for
# the base check the checkout the session stands in. Branches are read as origin/card/<id>.
CHAIN_REPO=""
chain_git() { git -C "${CHAIN_REPO:-$APP_ROOT}" "$@"; }
chain_require_repo() {
  chain_git rev-parse --git-dir >/dev/null 2>&1 \
    || die "${CHAIN_REPO:-$APP_ROOT} is not a git checkout, so the branches of a chain cannot be read.
  Run it in the app repo or one of its worktrees, or set FACTORY_APP_ROOT."
}
# No live caller today (release.sh calls only chain_load); kept as the lenient counterpart of chain_fetch_or_die.
# Once per run: a branch pushed a minute ago is not in a stale clone. A failed fetch is
# said, and the refs already here are used.
chain_fetch() {
  [ -z "$CHAIN_FETCHED" ] || return 0
  CHAIN_FETCHED=1
  chain_git remote get-url origin >/dev/null 2>&1 || return 0
  chain_git fetch -q origin 2>/dev/null || warn "could not fetch origin in ${CHAIN_REPO:-$APP_ROOT}; using the branches it already has"
}
# chain_fetch_or_die <what>: fetch origin, or stop with exit 1. <what> ends "so <what> cannot
# be read". For --tip and --check-base: an answer from refs a failed fetch left stale is no
# answer (p0f-61…m1 AC7), unlike chain_fetch above, which only warns.
chain_fetch_or_die() {
  local err repo="${CHAIN_REPO:-$APP_ROOT}"
  [ -z "$CHAIN_FETCHED_STRICT" ] || return 0
  chain_git remote get-url origin >/dev/null 2>&1 \
    || die "the app repo $repo has no origin, so $1 cannot be read."
  err="$(chain_fetch_all)" || die "cannot fetch origin in $repo, so $1 cannot be read (git said: $err)
  Get the fetch working and ask again: refs from an earlier fetch may be stale."
  CHAIN_FETCHED_STRICT=1
}
# chain_fetch_all: fetch every branch of origin into origin/<name>, pruning the ones origin no
# longer has; on failure, print git's first line and return 1. The refspec is given here, not
# taken from the clone: a --single-branch or --depth clone's own leaves out refs/heads/card/*,
# and after its fetch a card branch would look gone from origin when it is not (p0f-61…m1 AC6).
chain_fetch_all() {
  local err
  err="$(chain_git fetch -q --prune origin '+refs/heads/*:refs/remotes/origin/*' 2>&1)" && return 0
  printf '%s' "$err" | sed -n 1p
  return 1
}
chain_has_ref() { chain_git rev-parse -q --verify "refs/remotes/$1^{commit}" >/dev/null 2>&1; }
# The app's main branch, as origin/<name>: FACTORY_APP_MAIN, else origin's own HEAD,
# else origin/main, else origin/master. A FACTORY_APP_MAIN with no branch behind it (a typo)
# returns 1, never a ref that every ancestry question answers "no" (p0f-61…m1 AC1);
# chain_main_missing says why. (A dangling origin/HEAD is caught by chain_in.)
chain_main() {
  local ref n
  if [ -n "${FACTORY_APP_MAIN:-}" ]; then
    chain_has_ref "origin/$FACTORY_APP_MAIN" || return 1
    printf 'origin/%s' "$FACTORY_APP_MAIN"; return 0
  fi
  ref="$(chain_git symbolic-ref -q refs/remotes/origin/HEAD 2>/dev/null || true)"
  if [ -n "$ref" ]; then printf '%s' "${ref#refs/remotes/}"; return 0; fi
  for n in main master; do chain_has_ref "origin/$n" && { printf 'origin/%s' "$n"; return 0; }; done
  return 1
}
# chain_main_missing: why chain_main found no main, for a die.
chain_main_missing() {
  local repo="${CHAIN_REPO:-$APP_ROOT}"
  if [ -n "${FACTORY_APP_MAIN:-}" ]; then
    printf "FACTORY_APP_MAIN is '%s', but %s has no branch origin/%s, so it cannot be seen what is on main.\n  Correct FACTORY_APP_MAIN, or unset it to use origin's HEAD." \
      "$FACTORY_APP_MAIN" "$repo" "$FACTORY_APP_MAIN"
  else
    printf "cannot tell which branch of %s is main: it has no origin/main or origin/master.\n  Set FACTORY_APP_MAIN to its name." "$repo"
  fi
}
# chain_in <ref> <main>: is <ref> in <main>? 0 yes, 1 no; any other git answer stops with exit 1,
# so an error is never read as "not on main".
chain_in() {
  local rc=0
  chain_git merge-base --is-ancestor "$1" "$2" 2>/dev/null || rc=$?
  case "$rc" in
    0|1) return "$rc" ;;
    *) die "git cannot tell whether $1 is in $2 in ${CHAIN_REPO:-$APP_ROOT} (merge-base exit $rc)" ;;
  esac
}
# chain_unmerged <root> <members> -> says why the chain is not on main yet and returns 0;
# returns 3 only on positive evidence that it is on main. (Not 1: that is what die returns.)
# A card still open means it is not merged. Otherwise origin decides, and what cannot be
# seen counts as not merged: no origin, or a fetch that failed, is a reason, never a "gone".
# Merged is: the root's branch is in main, or a fetch of every branch that succeeded just
# now (chain_fetch_all, whatever the clone's own refspec) shows it is no longer on origin
# (deleted when the chain merged).
chain_unmerged() {
  local open main repo err
  open="$(chain_open "$2" | sed -n 1p)"
  if [ -n "$open" ]; then printf "card '%s' of the chain is still open (in %s/)" "${open% *}" "${open#* }"; return 0; fi
  chain_require_repo
  repo="${CHAIN_REPO:-$APP_ROOT}"
  if ! chain_git remote get-url origin >/dev/null 2>&1; then
    printf "the app repo %s has no origin, so it cannot be seen whether the chain's branches are on main" "$repo"
    return 0
  fi
  if ! err="$(chain_fetch_all)"; then
    printf "cannot fetch origin in %s, so it cannot be seen whether the chain's branches are on main (git said: %s)" \
      "$repo" "$err"
    return 0
  fi
  chain_has_ref "origin/card/$1" || return 3
  main="$(chain_main)" || die "$(chain_main_missing)"
  if chain_in "origin/card/$1" "$main"; then return 3; fi
  printf "its root's branch origin/card/%s is not in %s" "$1" "$main"
  return 0
}

# chain_merge_advice <root> -> what a session does about a chain that is closed and has not
# merged: merge it (split-code-cards.md rule 5), or, if it cannot, leave it held; which card
# to file, if any, follows what merge-card.sh stopped on (rule 5's table). The refusal comes
# before any merge is tried, so it names every row of that table.
chain_merge_advice() {
  printf "  The chain is closed: merge it first. Any session may (split-code-cards.md rule 5): merge the tip, \`chain.sh --tip %s\`, into main and record it in HANDOFF.\n  If the merge cannot be finished, leave the chain held and pick a card off the chain's modules; which card to file, if any, follows what merge-card.sh stopped on (split-code-cards.md rule 5's table):\n  - a conflict that needs review (exit 4 \"merge conflict\"), or tests that fail only on the merge (exit 5): file a reconcile card (rule 6), naming the failing tests;\n  - an install or suite failure that is not the chain's (exit 5): file a bug card for it; if both kinds fail, file both, the reconcile card depending on the bug card;\n  - git could not make the merge commit (exit 4): file no card: add \`merge waits: git cannot make the merge commit\` to the HANDOFF chain line and tell the owner;\n  - no right to push main (exit 6): file no card: add \`merge waits for someone who may push main\` to the HANDOFF chain line and tell the owner;\n  - exit 7: file nothing, run it again; after the same stop twice add \`merge waits: merge-card.sh exit 7\` to the HANDOFF chain line and tell the owner;\n  - exit 1: file nothing, fix the cause, then run it again; after the same stop twice add \`merge waits: merge-card.sh exit 1, <the cause>\` to the HANDOFF chain line and tell the owner." "$1"
}

# chain_claim_refusal <card-file> -> says why a chain stops the claim, and returns 0;
# returns 1 if none does, 2 if the chains could not be read (it has said why). Stopped:
# (1) the card is of a chain and another card of that chain is in in-progress/ or review/,
# whatever their modules: two cards of one chain built at once start from the same tip and
# diverge; (2) it holds a module of another chain that has not merged, whether a card of
# that chain is open or every one is closed; (3) it depends on a closed card of another
# chain that has not merged. In (2) and (3) the chain's passed scope is off main, and the
# card would be built without it. A card of a chain is never stopped by (2) or (3) of its own.
chain_claim_refusal() {
  local f="$1" id mods deps roots r members open chain_mods m d why rc own own_root c mine t
  id="$(basename "$f" .md)"
  mods="$(fm_list "$f" modules)" || return 2
  deps="$(fm_list "$f" depends_on)" || return 2
  chain_load
  own_root="$(chain_root_of "$id")" || return 2
  if is_code_card "$(card_file "$own_root")"; then
    own="$(chain_open "$(chain_members "$own_root")" | awk -v id="$id" '$1 != id && ($2 == "in-progress" || $2 == "review")' | sed -n 1p)"
    if [ -n "$own" ]; then
      printf "card '%s' is a card of split-code chain '%s', and its card '%s' is in %s/.\n  One card of a chain at a time: both would start from the same tip and diverge. Wait until '%s' is merged to main or released to done/, or pick a different card." \
        "$id" "$own_root" "${own% *}" "${own#* }" "${own% *}"
      return 0
    fi
  fi
  [ -n "$mods$deps" ] || return 1
  roots="$(chain_roots)" || return 2
  for r in $roots; do
    members="$(chain_members "$r")"
    case "
$members
" in *"
$id
"*) continue ;; esac
    open="$(chain_open "$members" | sed -n 1p)"
    if [ -n "$mods" ]; then
      chain_mods="$(chain_modules "$members")" || return 2
      # one entry per line, never a glob (module_holder); fd 3, so nothing below reads the list
      while IFS= read -r m <&3; do
        [ -n "$m" ] || continue
        mine=""
        while IFS= read -r t; do
          [ -n "$t" ] && module_overlap "$t" "$m" && { mine="$t"; break; }
        done <<EOT
$mods
EOT
        [ -n "$mine" ] || continue
        if [ -n "$open" ]; then
          printf "card '%s' needs module '%s', which split-code chain '%s' holds%s: its card '%s' is open (in %s/).\n  The chain's passed scope stays off main until it merges. Claim '%s' first, or pick a different card." \
            "$id" "$mine" "$r" "$(module_as "$m" "$mine")" "${open% *}" "${open#* }" "${open% *}"
          return 0
        fi
        rc=0; why="$(chain_unmerged "$r" "$members")" || rc=$?
        case "$rc" in
          0) printf "card '%s' needs module '%s', which split-code chain '%s' holds%s: every card of it is closed, but it has not merged: %s.\n  Its scope is not on main, so the card would build without it.\n%s" \
               "$id" "$mine" "$r" "$(module_as "$m" "$mine")" "$why" "$(chain_merge_advice "$r")"
             return 0 ;;
          3) ;;
          *) return 2 ;;
        esac
        break
      done 3<<EOT
$chain_mods
EOT
    fi
    for d in $deps; do
      case "
$members
" in *"
$d
"*) ;; *) continue ;; esac
      rc=0; why="$(chain_unmerged "$r" "$members")" || rc=$?
      case "$rc" in
        0) if [ -n "$open" ]; then c="  Its scope is not on main, so the card would build without it. Wait for the chain to merge, or pick a different card."
           else c="  Its scope is not on main, so the card would build without it.
$(chain_merge_advice "$r")"; fi
           printf "card '%s' depends on '%s', a closed card of split-code chain '%s', which has not merged: %s.\n%s" \
             "$id" "$d" "$r" "$why" "$c"
           return 0 ;;
        3) ;;
        *) return 2 ;;
      esac
    done
  done
  return 1
}
