#!/usr/bin/env bash
# factory/scripts/lib.sh — shared helpers. Source this; do not run it.
# Portable to bash 3.2 (macOS default). No associative arrays, no mapfile.

set -euo pipefail

# --- paths -------------------------------------------------------------------
LIB_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
KR_ROOT="$(cd "$LIB_DIR/../.." && pwd)"                      # knowledge-repo
APP_NAME="${FACTORY_APP_NAME:-ebook-app}"
APP_ROOT="${FACTORY_APP_ROOT:-$(cd "$KR_ROOT/.." && pwd)/$APP_NAME}"
WT_ROOT="${FACTORY_WT_ROOT:-$(cd "$KR_ROOT/.." && pwd)/${APP_NAME}-wt}"
PROJECT="${FACTORY_PROJECT:-ebook-generator}"
BOARD="$KR_ROOT/projects/$PROJECT/board"
COLUMNS="todo in-progress review blocked done"

# --- identity ----------------------------------------------------------------
session_id() {
  if [ -n "${FACTORY_SESSION:-}" ]; then printf '%s' "$FACTORY_SESSION"
  else printf '%s-%s' "$(hostname -s 2>/dev/null || echo host)" "$$"; fi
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
fm_set() {
  local file="$1" key="$2" val="$3" tmp
  tmp="$(mktemp)"
  awk -v k="$key" -v v="$val" '
    NR==1 && $0=="---" { print; inside=1; next }
    inside && $0=="---" { if (!done) { print k ": " v; done=1 } print; inside=0; next }
    inside && index($0, k ":") == 1 { print k ": " v; done=1; next }
    { print }' "$file" > "$tmp"
  mv "$tmp" "$file"
}
# depends_on: [a, b] -> "a b"   (fm_get has already removed any inline comment)
fm_list() {
  fm_get "$1" "$2" | sed -e 's/^\[//' -e 's/\]$//' -e 's/,/ /g' -e "s/['\"]//g"
}

# --- handoff log -------------------------------------------------------------
handoff_append() {
  local file="$1" line="$2"
  grep -q '^## Handoff log' "$file" || printf '\n## Handoff log\n' >> "$file"
  printf -- '- %s %s: %s\n' "$(today)" "$(session_id)" "$line" >> "$file"
}

# --- git ---------------------------------------------------------------------
kr_git() { git -C "$KR_ROOT" "$@"; }
app_git() { git -C "$APP_ROOT" "$@"; }
kr_branch() { kr_git rev-parse --abbrev-ref HEAD; }
kr_has_remote() { kr_git remote get-url origin >/dev/null 2>&1; }

# Sync the board. No remote => local-only mode, loudly announced once.
kr_sync() {
  if kr_has_remote; then
    kr_git fetch --quiet origin || die "cannot reach origin"
    if kr_git rev-parse --verify --quiet "origin/$(kr_branch)" >/dev/null; then
      kr_git pull --rebase --quiet origin "$(kr_branch)" \
        || die "rebase conflict on the board; resolve by hand, then retry"
    fi
  else
    warn "no origin remote: running in LOCAL-ONLY mode; claims are not race-safe"
  fi
}

# Read-only sync for reporting tools. Never rebases, never fails the caller.
# Prints how far behind the local board is, so a report says if it may be stale.
kr_sync_report() {
  kr_has_remote || { warn "no origin remote: reporting on the local board only"; return 0; }
  kr_git fetch --quiet origin 2>/dev/null || { warn "cannot reach origin: reporting on the local board only"; return 0; }
  local up behind
  up="origin/$(kr_branch)"
  kr_git rev-parse --verify --quiet "$up" >/dev/null || return 0
  if [ -z "$(kr_git status --porcelain -- "projects/$PROJECT/board")" ]; then
    kr_git merge --ff-only --quiet "$up" 2>/dev/null || true
  fi
  behind="$(kr_git rev-list --count "HEAD..$up" 2>/dev/null || echo 0)"
  [ "$behind" -gt 0 ] && warn "local board is $behind commit(s) behind $up; report may be stale"
  return 0
}

# Push. Returns 1 on rejection so callers can decide.
kr_push() {
  kr_has_remote || return 0
  kr_git push --quiet -u origin "$(kr_branch)" 2>/dev/null
}

# Rewind to a specific commit, leaving every other local commit intact.
# Used to undo a claim attempt whose push was rejected. Never reset to
# origin/<branch> here: that would also destroy unpushed work this session
# committed before it tried to claim.
kr_reset_to() {
  local sha="$1"
  [ -n "$sha" ] || die "kr_reset_to: no commit given"
  kr_git reset --hard --quiet "$sha"
}

# Commit the staged board move, after asserting the index holds nothing else.
# `git commit --only -- <paths>` cannot be used (a staged deletion matches no
# pathspec), so instead: every path in the index must be one this operation
# touched. If another session shares this checkout, this fails loudly rather
# than sweeping that session's staged board move into our commit.
# Note git reports a detected rename as its destination path only, so the index
# is a SUBSET of the paths we pass, not an exact match. A passed path may be a
# directory, which allows anything staged beneath it.
kr_commit_paths() {
  local msg="$1"; shift
  local allowed=" " p rel extra=""
  for p in "$@"; do allowed="$allowed${p#$KR_ROOT/} "; done
  local staged
  staged="$(kr_git diff --cached --name-only)"
  [ -n "$staged" ] || die "nothing staged to commit for: $msg"
  while IFS= read -r rel; do
    [ -n "$rel" ] || continue
    local okpath=0 a
    for a in $allowed; do
      # exact match, or the staged path sits under an allowed directory
      case "$rel" in "$a"|"$a"/*) okpath=1; break ;; esac
    done
    [ "$okpath" -eq 1 ] || extra="$extra  $rel
"
  done <<EOF
$staged
EOF
  if [ -n "$extra" ]; then
    die "refusing to commit: the index holds paths this operation did not stage:
$extra  Another session is probably sharing this checkout — see
  factory/standards/claim-protocol.md#one-checkout-per-session"
  fi
  kr_git commit --quiet -m "$msg"
}

require_clean_board() {
  if [ -n "$(kr_git status --porcelain -- "projects/$PROJECT/board")" ]; then
    die "board has uncommitted changes; commit or discard them first"
  fi
}
