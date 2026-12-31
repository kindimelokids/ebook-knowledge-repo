#!/usr/bin/env bash
# Claim a card: todo/ -> in-progress/, stamped, committed, pushed.
# The commit is the claim. A rejected push means you lost — pick another card.
# Usage: claim.sh <card-id>
# Exit codes: factory/standards/claim-protocol.md#exit-codes
#   3 (HELD) is also given for a split-code chain (chain.sh): the card holds one of the
#   modules of a chain that has not merged (also when every card of it is closed), or depends
#   on a closed card of one, or is itself a chain card while another card of its chain is in
#   in-progress/ or review/. A chain counts as merged only when origin shows it (its root in
#   main, or its branch gone after a fetch that worked); with no origin, or a fetch that
#   fails, the card is held. The refusal says what to do.
# A code card is also checked for paths outside its modules (p0f-67), before the claim, so they
# can be settled before work starts rather than by a claim, a release and a claim again:
#   - an app path it names in backticks in its Files to load, or a test file (tests/PENDING
#     included) in its acceptance criteria, that no module in modules: holds;
#   - a test file on the app's origin main (as it was last fetched) that reaches a module it
#     declares (lib.sh's app_tests_reaching) and that modules: does not hold; skipped when the
#     app repo or its main cannot be read.
#   Each prints a WARN naming the paths "outside its modules" and how to settle it. A warning
#   does not stop the claim and does not change the exit code: exit 0, claimed.

source "$(dirname "${BASH_SOURCE[0]}")/lib.sh"

[ $# -eq 1 ] || die "usage: claim.sh <card-id>"
ID="$1"; SESSION="$(session_id)"
ATTEMPTS="$(env_int FACTORY_CLAIM_ATTEMPTS 4 1)"

# scope_warnings <card-file>: the WARNs of the header's scope check. Never fails the claim.
scope_warnings() {
  local f="$1" mods where p m held named="" main reach="" n=0 modlist=()
  mods="$(fm_list "$f" modules | sed "s|^$APP_NAME/||")"
  while read -r where p; do
    [ -n "$p" ] || continue
    [ "$where" = load ] || app_is_test "$p" || continue
    held=1
    while IFS= read -r m; do
      [ -n "$m" ] && module_overlap "$p" "$m" && { held=0; break; }
    done <<EOT
$mods
EOT
    [ "$held" -eq 1 ] || continue
    if [ "$where" = load ]; then where="Files to load"; else where="acceptance criteria"; fi
    named="$named
    $p ($where)"
  done <<EOT
$(card_named_app_paths "$f")
EOT
  [ -z "$named" ] || warn "card '$ID' names paths outside its modules:$named
  If the card must change one, widen modules: now, before work starts (no card in flight may hold
  it), or release the card to todo/ for a re-cut. A file it only reads needs nothing."
  if [ -e "$APP_ROOT/.git" ] && main="$(chain_main 2>/dev/null)" && chain_has_ref "$main"; then
    # one entry and one path per line, never a glob (module_holder): "[orderId]" is not "o"
    while IFS= read -r m; do
      [ -z "$m" ] || modlist+=("$m")
    done <<EOT
$mods
EOT
    [ "${#modlist[@]}" -eq 0 ] || while IFS= read -r p; do
      [ -n "$p" ] || continue
      held=1
      for m in "${modlist[@]}"; do module_overlap "$p" "$m" && { held=0; break; }; done
      [ "$held" -eq 1 ] || continue
      n=$((n+1)); [ "$n" -gt 15 ] || reach="$reach
    $p"
    done <<EOT
$(app_tests_reaching "$APP_ROOT" "$main" "${modlist[@]}")
EOT
    [ "$n" -le 15 ] || reach="$reach
    ... and $((n-15)) more"
    [ "$n" -eq 0 ] || warn "card '$ID': $n test file(s) on $main reach a module it declares and lie outside its modules:$reach
  If the card changes what that module does, they may need changing too: widen modules: now
  (no card in flight may hold them), or release the card to todo/ for a re-cut."
  fi
  return 0
}

require_clean_board

attempt=0
while :; do
  attempt=$((attempt+1))
  kr_sync                                            # 1. current board

  loc="$(card_path "$ID" || true)"
  [ -n "$loc" ] || die "no card '$ID' on the board"
  col="${loc%%:*}"; src="${loc#*:}"
  # Somebody else holds it. This is the only real "you lost" condition.
  [ "$col" = "todo" ] || lost "card '$ID' is in $col/, not todo/ — somebody else has it"

  # 2. dependencies must all be in done/
  require_lists "$src"
  for dep in $(fm_list "$src" depends_on); do
    [ -n "$dep" ] || continue
    dcol="$(card_column "$dep" || true)"
    [ "$dcol" = "done" ] || die "dependency '$dep' is in ${dcol:-nowhere}/, not done/"
  done

  # No card in flight may hold one of its modules. The planner keeps such cards
  # apart; a bug card goes straight to todo/ and never met the planner.
  require_lists_in_flight "$src"
  if holder="$(module_holder "$src")"; then
    read -r h_card h_mine h_theirs <<< "$holder"   # <card> <this card's module> <the holder's module>
    held "card '$ID' needs module '$h_mine', which card '$h_card' is working on$(module_as "$h_theirs" "$h_mine").
  Wait until that card leaves in-progress/ and review/, or pick a different card."
  fi

  # A split-code chain's passed scope is off main until the chain merges, so a card that
  # holds the chain's modules, or depends on its closed cards, would be built without it.
  # chain_claim_refusal says why it refused (0), or that nothing does (1), or fails (2).
  rc=0; why="$(chain_claim_refusal "$src")" || rc=$?
  case "$rc" in
    0) held "$why" ;;
    1) ;;
    *) exit 1 ;;
  esac

  BRANCH=""; is_code_card "$src" && BRANCH="card/$ID"
  [ -z "$BRANCH" ] || [ "$attempt" -gt 1 ] || scope_warnings "$src"
  dst="$BOARD/in-progress/$ID.md"

  kr_begin_move "$src" "$dst"                        # undone if anything below fails
  kr_git mv "$src" "$dst"                            # 3. move
  fm_set "$dst" status      "in-progress"            # 4. stamp
  fm_set "$dst" claimed_by  "$SESSION"
  fm_set "$dst" claimed_at  "$(now)"
  fm_set "$dst" branch      "$BRANCH"
  handoff_append "$dst" "claimed."

  # `git mv` already staged both sides of the rename; only the destination needs
  # re-staging after fm_set rewrote it. Never `add -A` the board: that would
  # sweep up a concurrent session's staged move if two sessions shared a checkout.
  kr_git add -- "$dst"
  kr_commit_paths "claim($ID): $SESSION" "$src" "$dst"

  pushed=0; kr_push || pushed=$?
  if [ "$pushed" -eq 0 ]; then                       # 5. the claim is published
    ok "claimed $ID${BRANCH:+ on branch $BRANCH}"
    [ -z "$BRANCH" ] || say "next: factory/scripts/worktree.sh create $ID"
    exit 0
  fi

  # A rejected push means only that origin moved — which happens whenever ANY
  # session claims, releases, or commits. It does not mean we lost this card.
  # Undo our attempt precisely, then look again: if the card is still in todo/,
  # nobody took it and we retry.
  kr_take_back "$src" "$dst"
  [ "$pushed" -eq 1 ] || die "could not push the claim on '$ID', and not because another session was faster.
  Nothing was claimed. Trying again will not help until this is fixed. git said:
$KR_PUSH_ERR"
  if [ "$attempt" -ge "$ATTEMPTS" ]; then
    lost "push rejected $attempt times while claiming '$ID'; the board is busy. Pick a different card or retry later. git said:
$KR_PUSH_ERR"
  fi
  warn "origin moved while claiming '$ID' (attempt $attempt/$ATTEMPTS); re-checking the board"
done
