#!/usr/bin/env bash
# Release a card out of in-progress/. Only the claim holder may do this,
# unless the claim is stale and --force-stale is given.
# Usage: release.sh <card-id> <todo|review|blocked|done> [-m "note"] [--force-stale]

source "$(dirname "${BASH_SOURCE[0]}")/lib.sh"

[ $# -ge 2 ] || die "usage: release.sh <card-id> <todo|review|blocked|done> [-m note] [--force-stale]"
ID="$1"; DEST="$2"; shift 2
NOTE=""; FORCE_STALE=0
while [ $# -gt 0 ]; do
  case "$1" in
    -m) NOTE="${2:-}"; shift 2 ;;
    --force-stale) FORCE_STALE=1; shift ;;
    *) die "unknown argument: $1" ;;
  esac
done
case "$DEST" in todo|review|blocked|done) ;; *) die "destination must be todo|review|blocked|done" ;; esac

SESSION="$(session_id)"
require_clean_board
kr_sync

loc="$(card_path "$ID" || true)"
[ -n "$loc" ] || die "no card '$ID' on the board"
col="${loc%%:*}"; src="${loc#*:}"
[ "$col" = "in-progress" ] || die "card '$ID' is in $col/, not in-progress/"

owner="$(fm_get "$src" claimed_by)"
if [ "$owner" != "$SESSION" ] && [ "$FORCE_STALE" -ne 1 ]; then
  die "card '$ID' is claimed by '$owner', not you ($SESSION). Use --force-stale only for a claim older than 24h."
fi

# A card may only reach done/ after a PASS is recorded on it.
if [ "$DEST" = "done" ] && ! grep -qi 'PASS' "$src"; then
  die "card '$ID' has no recorded review PASS; see standards/review-loop.md. Release to review/ instead."
fi
if [ "$DEST" = "blocked" ] && [ -z "$NOTE" ]; then
  die "blocked/ requires a reason: release.sh $ID blocked -m 'surviving Critical: ...'"
fi

dst="$BOARD/$DEST/$ID.md"
kr_git mv "$src" "$dst"
fm_set "$dst" status "$DEST"
if [ "$DEST" = "todo" ]; then                 # back to the pool: drop the claim
  fm_set "$dst" claimed_by ""
  fm_set "$dst" claimed_at ""
fi
if [ "$FORCE_STALE" -eq 1 ] && [ "$owner" != "$SESSION" ]; then
  handoff_append "$dst" "STALE CLAIM BROKEN by $SESSION (was '$owner'). ${NOTE:-no reason given}"
else
  handoff_append "$dst" "released to $DEST/. ${NOTE:-}"
fi

kr_git add -A -- "$BOARD"
kr_git commit --quiet -m "release($ID): -> $DEST ($SESSION)"

# Releases do not race: only the holder releases. Retry once on a stale ref.
if ! kr_push; then
  kr_sync
  kr_push || die "could not push the release; resolve by hand"
fi
ok "released $ID -> $DEST/"
[ "$DEST" = "done" ] && say "next: factory/scripts/cleanup.sh --card $ID --apply"
exit 0
