#!/usr/bin/env bash
# Claim a card: todo/ -> in-progress/, stamped, committed, pushed.
# The commit is the claim. A rejected push means you lost — pick another card.
# Usage: claim.sh <card-id>
#   exit 0 = claimed | exit 1 = refused (dependency/state) | exit 2 = lost the race

source "$(dirname "${BASH_SOURCE[0]}")/lib.sh"

[ $# -eq 1 ] || die "usage: claim.sh <card-id>"
ID="$1"; SESSION="$(session_id)"
ATTEMPTS="${FACTORY_CLAIM_ATTEMPTS:-4}"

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
  for dep in $(fm_list "$src" depends_on); do
    [ -n "$dep" ] || continue
    dcol="$(card_column "$dep" || true)"
    [ "$dcol" = "done" ] || die "dependency '$dep' is in ${dcol:-nowhere}/, not done/"
  done

  # Remember exactly where we were, so a rejected push can be undone without
  # touching any other local commit this session may be carrying.
  pre_claim="$(kr_git rev-parse HEAD)"

  BRANCH="card/$ID"
  dst="$BOARD/in-progress/$ID.md"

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

  if kr_push; then                                   # 5. the claim is published
    ok "claimed $ID on branch $BRANCH"
    say "next: factory/scripts/worktree.sh create $ID   (code cards only)"
    exit 0
  fi

  # A rejected push means only that origin moved — which happens whenever ANY
  # session claims, releases, or commits. It does not mean we lost this card.
  # Undo our attempt precisely, then look again: if the card is still in todo/,
  # nobody took it and we retry.
  kr_reset_to "$pre_claim"
  if [ "$attempt" -ge "$ATTEMPTS" ]; then
    lost "push rejected $attempt times while claiming '$ID'; the board is busy. Pick a different card or retry later."
  fi
  warn "origin moved while claiming '$ID' (attempt $attempt/$ATTEMPTS); re-checking the board"
done
