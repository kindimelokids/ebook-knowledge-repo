#!/usr/bin/env bash
# Regression tests for session identity (lib.sh: session_id).
# Runs the real scripts against throwaway clones of a throwaway bare remote;
# never touches this checkout's board, its remote, or its identity.
# Usage: factory/scripts/tests/session-identity.sh      exit 0 = all passed

set -uo pipefail
unset FACTORY_SESSION FACTORY_PROJECT FACTORY_APP_ROOT FACTORY_WT_ROOT \
      FACTORY_APP_NAME FACTORY_STALE_HOURS FACTORY_CLAIM_ATTEMPTS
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

# --- sandbox -----------------------------------------------------------------
BOARD_REL=projects/ebook-generator/board
SEED="$TMP/seed"
mkdir -p "$SEED" && cp -R "$FACTORY_DIR" "$SEED/factory"
for c in todo in-progress review blocked done; do
  mkdir -p "$SEED/$BOARD_REL/$c"; : > "$SEED/$BOARD_REL/$c/.gitkeep"
done
make_card() { # make_card <id>
  cat > "$SEED/$BOARD_REL/todo/$1.md" <<CARD
---
id: $1
status: todo
depends_on: []
claimed_by:
claimed_at:
branch:
---
- [x] Checked against the test checklist

## Handoff log
CARD
}
for c in ac1 ac2-a ac2-b ac4 env-a env-b bad; do make_card "$c"; done
{ git init -q "$SEED" && git -C "$SEED" add -A && git -C "$SEED" commit -qm seed \
  && git clone -q --bare "$SEED" "$TMP/remote.git" \
  && git clone -q "$TMP/remote.git" "$TMP/a" \
  && git clone -q "$TMP/remote.git" "$TMP/b"; } || abort "could not build the sandbox"
A="$TMP/a"; B="$TMP/b"

id_in()   { bash -c 'source "$1/factory/scripts/lib.sh"; session_id' _ "$1" 2>/dev/null; }
run()     { local repo="$1" s="$2"; shift 2; "$repo/factory/scripts/$s.sh" "$@" >"$TMP/out" 2>&1; }
refused() { ! run "$@"; }
says()    { grep -qF -- "$1" "$TMP/out"; }
in_col()  { [ -f "$1/$BOARD_REL/$2/$3.md" ]; }
owner()   { sed -n 's/^claimed_by: //p' "$1/$BOARD_REL/$2/$3.md"; }
same()    { [ -n "$1" ] && [ "$1" = "$2" ]; }
differ()  { [ -n "$1" ] && [ -n "$2" ] && [ "$1" != "$2" ]; }

# --- AC1: claim then release, as two commands, nothing exported ---------------
check "AC1 claim with FACTORY_SESSION unset"        run "$A" claim ac1
check "AC1 release by the same session succeeds"    run "$A" release ac1 review
check "AC1 card reached review/"                    in_col "$A" review ac1

# --- AC3: byte-identical across separate processes ----------------------------
i1="$(id_in "$A")"; i2="$(id_in "$A")"; i3="$(id_in "$A")"
check "AC3 process 1 and 2 agree"                   same "$i1" "$i2"
check "AC3 process 2 and 3 agree"                   same "$i2" "$i3"
check "AC3 the claim was stamped with it"           same "$i1" "$(owner "$A" review ac1)"
check "AC3 the checkout stays clean"                test -z "$(git -C "$A" status --porcelain)"

git clone -q "$TMP/remote.git" "$TMP/race" || abort "clone"
for n in 1 2 3 4 5 6 7 8; do id_in "$TMP/race" > "$TMP/race.$n" & done; wait
distinct="$(for n in 1 2 3 4 5 6 7 8; do cat "$TMP/race.$n"; echo; done | sort -u | wc -l | tr -d ' ')"
check "AC3 simultaneous first runs agree"           same "$distinct" 1

# --- AC2: two checkouts, two identities, no cross-release ---------------------
check "AC2 identities differ between checkouts"     differ "$(id_in "$A")" "$(id_in "$B")"
check "AC2 session A claims"                        run "$A" claim ac2-a
check "AC2 session B claims"                        run "$B" claim ac2-b
check "AC2 A cannot release B's card"               refused "$A" release ac2-b todo
check "AC2 ... because of ownership"                says "is claimed by"
check "AC2 B cannot release A's card"               refused "$B" release ac2-a todo
check "AC2 ... because of ownership"                says "is claimed by"
check "AC2 B cannot force a live claim"             refused "$B" release ac2-a todo --force-stale -m x
git -C "$A" worktree add -q "$TMP/a-wt" -b wt 2>/dev/null || abort "worktree"
check "AC2 a git worktree gets its own identity"    differ "$(id_in "$A")" "$(id_in "$TMP/a-wt")"

# --- AC4: a live claim held under an old PID-shaped identity ------------------
FACTORY_SESSION=Old-Host.local-81332 run "$A" claim ac4 || abort "could not set up ac4"
check "AC4 plain release is refused"                refused "$A" release ac4 todo
check "AC4 the refusal names the way out"           says "FACTORY_SESSION='Old-Host.local-81332'"
FACTORY_SESSION=Old-Host.local-81332 \
check "AC4 that way out works, without 24h"         run "$A" release ac4 todo
check "AC4 card is back in todo/"                   in_col "$A" todo ac4

# --- FACTORY_SESSION still works as an explicit name --------------------------
FACTORY_SESSION=sess-a \
check "ENV claim under an explicit name"            run "$A" claim env-a
check "ENV the name is on the card"                 same "$(owner "$A" in-progress env-a)" sess-a
FACTORY_SESSION=sess-a \
check "ENV release under the same name"             run "$A" release env-a review

# --- AC5: unresolvable identity fails loudly and changes nothing --------------
before="$(git -C "$A" rev-parse HEAD)"
for bad in 'two words' 'a # b' '-dash' $'two\nlines' 'back\slash' ' '; do
  FACTORY_SESSION="$bad" \
  check "AC5 refuses FACTORY_SESSION=$(printf '%q' "$bad")" refused "$A" claim bad
  check "AC5 ... and names the fix"                 says "export FACTORY_SESSION="
done
check "AC5 nothing was committed"                   same "$before" "$(git -C "$A" rev-parse HEAD)"

git clone -q "$TMP/remote.git" "$TMP/ro" || abort "clone"
chmod a-w "$TMP/ro/.git"
check "AC5 refuses when it cannot store an id"      refused "$TMP/ro" claim bad
check "AC5 ... and names the fix"                   says "export FACTORY_SESSION="
chmod u+w "$TMP/ro/.git"

git clone -q "$TMP/remote.git" "$TMP/empty" || abort "clone"
: > "$TMP/empty/.git/factory-session"
check "AC5 refuses a damaged identity file"         refused "$TMP/empty" claim bad
check "AC5 ... and names the file"                  says "factory-session"

# Copying a checkout copies its .git: the copy must not inherit the identity.
cp -R "$A" "$TMP/copy"
check "AC5 refuses in a copied checkout"            refused "$TMP/copy" claim bad
check "AC5 ... and says copied or moved"            says "copied or moved"
check "AC5 card 'bad' was never claimed"            in_col "$TMP/copy" todo bad

printf '\n%s failure(s)\n' "$failures"
[ "$failures" -eq 0 ]
