#!/usr/bin/env bash
# Shared test sandbox. Source this; do not run it.
# Builds throwaway clones of a throwaway bare remote, beside a throwaway app repo,
# so the real scripts run without touching this checkout, its remote or its identity.
#
#   source sandbox.sh          defines the helpers below, sets $TMP and $SEED
#   make_card <col> <id> [k=v ...] < body      put a card in the seed board
#   build_sandbox              commit the seed, create the remote and clones $A and $B

set -uo pipefail
unset FACTORY_SESSION FACTORY_PROJECT FACTORY_APP_ROOT FACTORY_WT_ROOT \
      FACTORY_APP_NAME FACTORY_STALE_HOURS FACTORY_CLAIM_ATTEMPTS FACTORY_MAX_SPLIT_DEPTH
export GIT_AUTHOR_NAME=test GIT_AUTHOR_EMAIL=test@example.invalid
export GIT_COMMITTER_NAME=test GIT_COMMITTER_EMAIL=test@example.invalid

FACTORY_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
# Checked step by step: an empty TMP would point the cleanup below at the caller's
# own directory.
TMP="$(mktemp -d)" && [ -n "$TMP" ] && TMP="$(cd "$TMP" && pwd -P)" && [ -n "$TMP" ] \
  || { echo "ABORT could not create a temp directory" >&2; exit 1; }
trap 'chmod -R u+w "$TMP" 2>/dev/null; rm -rf "$TMP"' EXIT

failures=0
check() { # check <name> <command...>
  local name="$1"; shift
  if "$@"; then printf 'ok   %s\n' "$name"
  else printf 'FAIL %s\n' "$name"; failures=$((failures+1)); fi
}
abort() { printf 'ABORT %s\n' "$*" >&2; exit 1; }
finish() { printf '\n%s failure(s)\n' "$failures"; [ "$failures" -eq 0 ]; }

BOARD_REL=projects/ebook-generator/board
SEED="$TMP/seed"; REMOTE="$TMP/remote.git"; APP="$TMP/ebook-app"
mkdir -p "$SEED" && cp -R "$FACTORY_DIR" "$SEED/factory"
for c in todo in-progress review blocked done; do
  mkdir -p "$SEED/$BOARD_REL/$c"; : > "$SEED/$BOARD_REL/$c/.gitkeep"
done
cp "$FACTORY_DIR/../$BOARD_REL/INDEX.md" "$SEED/$BOARD_REL/INDEX.md"

make_card() {
  local col="$1" id="$2" kv; shift 2
  { printf -- '---\nid: %s\nstatus: %s\n' "$id" "$col"
    case " $* " in *" depends_on="*) ;; *) echo 'depends_on: []' ;; esac
    for kv in "$@"; do printf '%s: %s\n' "${kv%%=*}" "${kv#*=}"; done
    case " $* " in *" claimed_by="*) ;; *) echo 'claimed_by:' ;; esac
    case " $* " in *" claimed_at="*) ;; *) echo 'claimed_at:' ;; esac
    printf 'branch:\n---\n- [x] Checked against the test checklist\n\n'
    cat
    printf '\n## Handoff log\n'
  } > "$SEED/$BOARD_REL/$col/$id.md"
}

build_sandbox() {
  A="$TMP/a"; B="$TMP/b"
  { git init -q -b master "$SEED" && git -C "$SEED" add -A && git -C "$SEED" commit -qm seed \
    && git clone -q --bare "$SEED" "$REMOTE" \
    && git clone -q "$REMOTE" "$A" && git clone -q "$REMOTE" "$B" \
    && git init -q -b master "$APP" && git -C "$APP" commit -q --allow-empty -m init; } \
    || abort "could not build the sandbox"
}

clone()   { git clone -q "$REMOTE" "$TMP/$1" || abort "clone $1"; }
id_in()   { bash -c 'source "$1/factory/scripts/lib.sh"; session_id' _ "$1" 2>/dev/null; }
run()     { local repo="$1" s="$2"; shift 2; "$repo/factory/scripts/$s.sh" "$@" >"$TMP/out" 2>&1; }
refused() { ! run "$@"; }
exits()   { local want="$1" got=0; shift; run "$@" || got=$?; [ "$got" -eq "$want" ]; }
says()    { grep -qF -- "$1" "$TMP/out"; }
silent()  { ! says "$1"; }
in_col()  { [ -f "$1/$BOARD_REL/$2/$3.md" ]; }
field()   { sed -n "s/^$4: *//p" "$1/$BOARD_REL/$2/$3.md"; }
owner()   { field "$1" "$2" "$3" claimed_by; }
same()    { [ -n "$1" ] && [ "$1" = "$2" ]; }
equal()   { [ "$1" = "$2" ]; }
differ()  { [ -n "$1" ] && [ -n "$2" ] && [ "$1" != "$2" ]; }
# Commit and push everything in a clone, as a session does between two steps.
publish() { git -C "$1" add -A && git -C "$1" commit -qm "$2" && git -C "$1" pull -q --rebase && git -C "$1" push -q; }
# Run a command, but give up after <seconds>. macOS has no timeout(1).
within() {
  local limit="$1" pid n=0; shift
  "$@" & pid=$!
  while kill -0 "$pid" 2>/dev/null; do
    sleep 1; n=$((n+1))
    if [ "$n" -ge "$limit" ]; then pkill -P "$pid" 2>/dev/null; kill "$pid" 2>/dev/null; wait "$pid" 2>/dev/null; return 99; fi
  done
  wait "$pid"
}
