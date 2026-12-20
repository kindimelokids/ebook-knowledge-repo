#!/usr/bin/env bash
# Regression tests for session identity (lib.sh: session_id).
# Runs the real scripts against throwaway clones of a throwaway bare remote;
# never touches this checkout's board, its remote, or its identity.
# Usage: factory/scripts/tests/session-identity.sh      exit 0 = all passed

source "$(dirname "${BASH_SOURCE[0]}")/sandbox.sh"

NOW="$(date +%Y-%m-%dT%H:%M:%S%z)"
for c in ac1 ac2-a ac2-b ac4 env-a env-b bad; do make_card todo "$c" </dev/null; done
make_card in-progress spaced 'claimed_by=amit laptop' "claimed_at=$NOW" </dev/null
make_card in-progress quoted "claimed_by=amit's mac" "claimed_at=$NOW" </dev/null
make_card in-progress unowned "claimed_at=$NOW" </dev/null
make_card in-progress external claimed_by=old-name "claimed_at=$NOW" </dev/null
build_sandbox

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

# --- p0f-23: which checkout is this? ------------------------------------------
clone CaseTest; id1="$(id_in "$TMP/CaseTest")"
if [ -d "$TMP/casetest" ]; then
  check "23 AC1 another letter case is the same checkout" same "$id1" "$(id_in "$TMP/casetest")"
else echo "skip 23 AC1: this volume tells letter case apart"; fi
ln -s "$TMP/CaseTest" "$TMP/link"
check "23 AC1 so is a symlink to it"                same "$id1" "$(id_in "$TMP/link")"
mv "$TMP/CaseTest" "$TMP/moved"
check "23 a moved checkout is refused"              refused "$TMP/moved" claim bad
check "23 ... and says copied or moved"             says "copied or moved"
check "23 AC2 the limit of this check is written down" \
  grep -q 'same path on another machine' "$FACTORY_DIR/standards/claim-protocol.md"

clone nolink; mkdir "$TMP/bin"; printf '#!/bin/sh\nexit 1\n' > "$TMP/bin/ln"; chmod +x "$TMP/bin/ln"
no_links() { PATH="$TMP/bin:$PATH" refused "$TMP/nolink" claim bad; }
check "23 AC3 refuses when hard links do not work"  no_links
check "23 AC3 ... says it could not store it"       says "cannot store a session identity"
check "23 AC3 ... and calls nothing damaged"        silent "damaged"
check "23 AC3 ... and leaves no temp file"          equal "$(ls "$TMP/nolink/.git" | grep -c factory-session)" 0

# --- p0f-25: the printed recovery command runs as printed ---------------------
# Runs the last printed release command in the checkout it was printed in.
follow_advice() {
  local cmd; cmd="$(grep -E 'factory/scripts/release\.sh' "$TMP/out" | tail -1)"
  [ -n "$cmd" ] && (cd "$1" && eval "$cmd") >"$TMP/out2" 2>&1
}
git -C "$A" pull -q --rebase
check "25 AC1 a name with a space is refused first" refused "$A" release spaced todo
check "25 AC1 ... its printed command works"        follow_advice "$A"
check "25 AC1 ... and the card is released"         in_col "$A" todo spaced
check "25 AC1 a name with a quote is refused first" refused "$A" release quoted todo -m "it's late"
check "25 AC1 ... its printed command works"        follow_advice "$A"
check "25 AC3 ... and kept the note"                grep -qF "it's late" "$A/$BOARD_REL/todo/quoted.md"
check "25 a wrong name releases nothing"            refused "$A" release external todo --claimed-as someone
check "25 AC3 a blocked release is refused first"   refused "$A" release external blocked --external -m "waiting on keys"
check "25 AC3 ... its printed command works"        follow_advice "$A"
check "25 AC3 ... and the card is in blocked/"      in_col "$A" blocked external
check "25 AC2 a card nobody holds is refused"       refused "$A" release unowned todo
check "25 AC2 ... without suggesting an empty name" silent "FACTORY_SESSION=''"
check "25 AC2 ... nor an empty --claimed-as"        silent "--claimed-as ''"
check "25 AC2 ... and says it is empty"             says "claimed_by is empty"

finish
