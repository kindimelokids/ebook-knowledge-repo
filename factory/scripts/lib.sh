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
# fm_list <card-file> <key> -> the items of a list, one per line. Reads "[a, b]", a
# single name, and one "  - a" per line with comments and blank lines between. Returns 1
# if anything under the key has another form, after printing the items it could read.
fm_list() {
  awk -v k="$2" -v q="'" '
    function item(s) {
      gsub(/^[ \t]+|[ \t]+$/, "", s)
      if (s ~ /^".*"$/ || (substr(s, 1, 1) == q && substr(s, length(s)) == q)) s = substr(s, 2, length(s) - 2)
      if (s == "" || s ~ /[][{}:,|>&*!"# \t]/ || index(s, q)) bad = 1; else print s
    }
    { sub(/\r$/, "") }
    NR==1 && $0=="---" { inside=1; next }
    !inside || $0=="---" { exit }
    /^[ \t]*(#.*)?$/ { next }
    on && /^[ \t]*-([ \t]|$)/ {
      if (inline) bad = 1
      sub(/^[ \t]*-[ \t]*/, ""); sub(/(^|[ \t]+)#.*$/, ""); item($0); next }
    on && /^[ \t-]/ { bad = 1; next }          # goes on in a form not known here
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
# require_lists <card-file>: a list that cannot be read whole is refused.
require_lists() {
  local k
  for k in depends_on modules; do
    fm_list "$1" "$k" >/dev/null || die "card '$(basename "$1" .md)': the list in '$k' cannot be read whole.
  Write it as $k: [a, b], closed on its line, or with one '  - a' per line."
  done
}

# A card that changes the app repo has a branch and a worktree there. A
# knowledge-repo card, or one that names no repo, has neither.
is_code_card() {
  case "$(fm_get "$1" repo)" in ''|knowledge-repo) return 1 ;; esac
}

# module_holder <card-file> -> "<card-id> <module>" for the first card in flight
# that declares one of this card's modules. review/ counts: a round-1 FAIL sends
# the card straight back to in-progress/ without a new claim.
module_holder() {
  local mine theirs m t f col
  mine="$(fm_list "$1" modules)"
  for col in in-progress review; do
    for f in "$BOARD/$col"/*.md; do
      [ -e "$f" ] && [ "$f" != "$1" ] || continue
      theirs="$(fm_list "$f" modules)"
      for m in $mine; do
        for t in $theirs; do
          [ "$m" = "$t" ] && { printf '%s %s' "$(basename "$f" .md)" "$m"; return 0; }
        done
      done
    done
  done
  return 1
}

# --- review record -----------------------------------------------------------
# card_verdicts <card-file> -> one word per line, in order: PASS, FAIL or BLOCKED
# for each review round, SPLIT or ACCEPTED for split.sh's markers.
# A verdict counts only on a line of its own (it may be indented) inside a
# "## Review" section, and only the first after that heading or after each
# "- Round N:" line: whatever follows it in the same round is the reviewer's text,
# which may quote another card. Headings and rounds inside a code fence are quotes.
card_verdicts() {
  awk '
    # The fence on this line: its character, how many, and whether text follows.
    function fence_at(line,   c, n) {
      sub(/^[ \t]+/, "", line); c = substr(line, 1, 1)
      if (c != "`" && c != "~") return 0
      for (n = 1; substr(line, n + 1, 1) == c; n++) ;
      F_char = c; F_rest = substr(line, n + 1)
      return (n >= 3 && !(c == "`" && index(F_rest, "`"))) ? n : 0
    }
    { sub(/[ \t\r]+$/, ""); n = fence_at($0) }
    n && !open { open = n; char = F_char; next }
    n && F_char == char && n >= open && F_rest == "" { open = 0; next }
    !open && /^## / { review = /^## Review/; waiting = review }
    !open && /^## Review — round 2 outcome: SPLIT$/ { print "SPLIT" }
    !open && /^## Review — round 2 outcome: ACCEPTED LIMITATION$/ { print "ACCEPTED" }
    !open && review && /^[ \t]*- Round [0-9]+:/ { waiting = 1 }
    review && waiting && /^[ \t]*VERDICT: (PASS|FAIL|BLOCKED)$/ { print $2; waiting = 0 }' "$1"
}
# More graded verdicts than rounds means that one of them is a quote, and then
# nobody can tell which. Cards from before rounds were counted have no number.
require_countable_verdicts() {
  local rounds graded; rounds="$(fm_get "$1" review_round)"; graded="$(graded_rounds "$1")"
  case "$rounds" in ''|*[!0-9]*) return 0 ;; esac
  [ "$graded" -le "$rounds" ] || die "card '$(basename "$1" .md)' shows $graded verdicts after $rounds review round(s), so one of them is
  probably a quote. Put each pasted review in a fence longer than any inside it
  (\`\`\`\`). See factory/standards/review-loop.md#the-verdict"
}
last_verdict()  { card_verdicts "$1" | tail -n 1; }
review_records() { card_verdicts "$1" | awk '/^(PASS|FAIL|BLOCKED)$/ { n++ } END { print n+0 }'; }
# this_rounds_verdict <card-file> -> PASS, FAIL or BLOCKED as recorded since the card
# entered review/, or nothing. release.sh noted on the way in how many records there
# were; a card without that note is taken to have one for each earlier round.
this_rounds_verdict() {
  local had; had="$(fm_get "$1" review_records)"
  case "$had" in ''|*[!0-9]*) had=$(( $(fm_get "$1" review_round) - 1 )) ;; esac
  [ "$(review_records "$1")" -le "$had" ] || card_verdicts "$1" | grep -E '^(PASS|FAIL|BLOCKED)$' | tail -n 1
}
# unread_verdicts <card-file>: are there lines in the Review section that look like a
# PASS or FAIL to a person, but that card_verdicts does not count?
unread_verdicts() {
  local looks
  looks="$(awk '/^## Review/ { on=1 }
    on && /^[ \t>*_#|-]*VERDICT:[ \t*_]*(PASS|FAIL)/ { n++ } END { print n+0 }' "$1")"
  [ "$looks" -gt "$(graded_rounds "$1")" ]
}
graded_rounds() { card_verdicts "$1" | awk '/^(PASS|FAIL)$/ { n++ } END { print n+0 }'; }
# card_closure <card-file> -> PASS, SPLIT or ACCEPTED if the last record closes the card
card_closure() {
  case "$(last_verdict "$1")" in
    PASS) printf PASS ;; SPLIT) printf SPLIT ;; ACCEPTED) printf ACCEPTED ;; *) return 1 ;;
  esac
}

# --- handoff log -------------------------------------------------------------
handoff_append() {
  local file="$1" line="$2" sid
  sid="$(session_id)" || exit 1
  grep -q '^## Handoff log' "$file" || printf '\n## Handoff log\n' >> "$file"
  printf -- '- %s %s: %s\n' "$(today)" "$sid" "$line" >> "$file"
}

# --- git ---------------------------------------------------------------------
kr_git() { git -C "$KR_ROOT" "$@"; }
app_git() { git -C "$APP_ROOT" "$@"; }
# card_worktree <id> -> the path of the worktree that has card/<id> checked out, in
# whichever directory it stands; nothing if there is none.
card_worktree() {
  app_git worktree list --porcelain 2>/dev/null | awk -v b="branch refs/heads/card/$1" '
    /^worktree / { p = substr($0, 10) } $0 == b { print p; exit }'
}
kr_branch() { kr_git rev-parse --abbrev-ref HEAD; }
kr_has_remote() { kr_git remote get-url origin >/dev/null 2>&1; }

# Sync the board. No remote => local-only mode, loudly announced once.
kr_sync() {
  if kr_has_remote; then
    kr_git fetch --quiet origin || die "cannot reach origin"
    if kr_git rev-parse --verify --quiet "origin/$(kr_branch)" >/dev/null; then
      # --autostash: claiming or abandoning a card must work with edits in progress.
      kr_git pull --rebase --autostash --quiet origin "$(kr_branch)" \
        || die "rebase conflict on the board; resolve by hand, then retry"
      # git calls the pull a success even when it could not put the edits back.
      [ -z "$(kr_git ls-files --unmerged)" ] || die "origin changed files that you are editing, and git could not combine the two:
$(kr_git diff --name-only --diff-filter=U | sed 's/^/    /')
  Your version is safe: git stash list. Settle these files, then run this again."
    fi
  else
    warn "no origin remote: running in LOCAL-ONLY mode; claims are not race-safe"
  fi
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

# Rewind to a specific commit, leaving every other local commit intact.
# Used to undo a claim attempt whose push was rejected. Never reset to
# origin/<branch> here: that would also destroy unpushed work this session
# committed before it tried to claim. --keep, not --hard: edits in progress stay.
kr_reset_to() {
  local sha="$1"
  [ -n "$sha" ] || die "kr_reset_to: no commit given"
  kr_git reset --keep --quiet "$sha"
}

# kr_commit_paths <message> <path>...: commit the board move, and nothing else.
# The commit is built from HEAD plus these paths, in an index of its own, so whatever
# else is staged here stays staged and stays out. (`git commit --only -- <paths>`
# cannot do this: a staged deletion matches no pathspec.) A path may be a directory.
# If git refuses the commit, the paths go back to what HEAD has: a move is either
# committed or it did not happen. Callers have checked that the board was clean, so
# nothing but the move itself is undone.
kr_commit_paths() {
  local msg="$1" idx err="" p; shift
  idx="$(kr_git rev-parse --absolute-git-dir)/factory-index.$$"
  if err="$( { GIT_INDEX_FILE="$idx" kr_git read-tree HEAD \
            && GIT_INDEX_FILE="$idx" kr_git add -A -- "$@" \
            && GIT_INDEX_FILE="$idx" kr_git commit --quiet -m "$msg"; } 2>&1 )"; then
    rm -f "$idx"; return 0
  fi
  rm -f "$idx" "$idx.lock"
  kr_git reset --quiet HEAD -- "$@" || true
  kr_git clean --quiet -fd -- "$@" || true
  for p in "$@"; do
    if [ -n "$(kr_git ls-tree HEAD -- "$p")" ]; then kr_git checkout --quiet HEAD -- "$p" || true; fi
  done
  die "git refused the commit, so nothing was moved. git said:
$err"
}

require_clean_board() {
  if [ -n "$(kr_git status --porcelain -- "projects/$PROJECT/board")" ]; then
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
