#!/usr/bin/env bash
# Claim a card: todo/ -> in-progress/, stamped, committed, pushed.
# The commit is the claim. A rejected push means you lost — pick another card.
# Usage: claim.sh <card-id>
#   exit 0 = claimed | exit 1 = refused (dependency/state) | exit 2 = lost the race

source "$(dirname "${BASH_SOURCE[0]}")/lib.sh"

[ $# -eq 1 ] || die "usage: claim.sh <card-id>"
ID="$1"; SESSION="$(session_id)"

require_clean_board
kr_sync                                              # 1. current board

loc="$(card_path "$ID" || true)"
[ -n "$loc" ] || die "no card '$ID' on the board"
col="${loc%%:*}"; src="${loc#*:}"
[ "$col" = "todo" ] || lost "card '$ID' is in $col/, not todo/ — somebody else has it"

# 2. dependencies must all be in done/
for dep in $(fm_list "$src" depends_on); do
  [ -n "$dep" ] || continue
  dcol="$(card_column "$dep" || true)"
  [ "$dcol" = "done" ] || die "dependency '$dep' is in ${dcol:-nowhere}/, not done/"
done

BRANCH="card/$ID"
dst="$BOARD/in-progress/$ID.md"

kr_git mv "$src" "$dst"                              # 3. move
fm_set "$dst" status      "in-progress"              # 4. stamp
fm_set "$dst" claimed_by  "$SESSION"
fm_set "$dst" claimed_at  "$(now)"
fm_set "$dst" branch      "$BRANCH"
handoff_append "$dst" "claimed."

kr_git add -A -- "$BOARD"
kr_git commit --quiet -m "claim($ID): $SESSION"      # 5. the claim

if kr_push; then                                     # 6. publish it
  ok "claimed $ID on branch $BRANCH"
  say "next: factory/scripts/worktree.sh create $ID   (code cards only)"
  exit 0
fi

kr_reset_to_remote                                   # 7. lost: undo everything
lost "push rejected — another session claimed '$ID' first. Pick a different card. Do NOT retry this one."
