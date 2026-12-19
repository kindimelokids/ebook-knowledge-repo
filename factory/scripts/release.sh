#!/usr/bin/env bash
# Move a claimed card to its next column. Only the claim holder may do this,
# unless the claim is stale and --force-stale is given.
# Valid sources: in-progress/, review/, and blocked/ (Amit resolved the blocker).
# Usage: release.sh <card-id> <todo|in-progress|review|blocked|done> [-m "note"] [--force-stale]
#   in-progress -> review       author work complete, awaiting a reviewer
#   review      -> in-progress  round-1 FAIL; author fixes Critical/High
#   review      -> done         review PASS recorded on the card
#   in-progress|review -> blocked   EXTERNAL dependency only (--external); never a
#                               review outcome — a failed round 2 splits instead,
#                               see split.sh and standards/review-loop.md
#   blocked     -> todo         the blocker is resolved; reason required; any session
#   in-progress|review -> todo  abandoned cleanly; claim dropped

source "$(dirname "${BASH_SOURCE[0]}")/lib.sh"

[ $# -ge 2 ] || die "usage: release.sh <card-id> <todo|in-progress|review|blocked|done> [-m note] [--force-stale]"
ID="$1"; DEST="$2"; shift 2
NOTE=""; FORCE_STALE=0; EXTERNAL=0
while [ $# -gt 0 ]; do
  case "$1" in
    -m) [ $# -ge 2 ] || die "-m needs a note: -m \"why\""; NOTE="$2"; shift 2 ;;
    --force-stale) FORCE_STALE=1; shift ;;
    --external) EXTERNAL=1; shift ;;
    *) die "unknown argument: $1" ;;
  esac
done
case "$DEST" in todo|in-progress|review|blocked|done) ;; *) die "destination must be todo|in-progress|review|blocked|done" ;; esac

SESSION="$(session_id)"
require_clean_board
kr_sync

loc="$(card_path "$ID" || true)"
[ -n "$loc" ] || die "no card '$ID' on the board"
col="${loc%%:*}"; src="${loc#*:}"
case "$col" in
  in-progress|review|blocked) ;;
  *) die "card '$ID' is in $col/; only in-progress/, review/ and blocked/ cards can be released" ;;
esac
[ "$col" = "$DEST" ] && die "card '$ID' is already in $DEST/"

# blocked/ is an escalation, not a grave. Once Amit resolves the blocker the card
# must be able to return to the pool, and the session that escalated it is long
# gone — so ownership is not required, but a reason is.
if [ "$col" = "blocked" ]; then
  [ "$DEST" = "todo" ] || die "a blocked card can only be released to todo/ (got '$DEST')"
  [ -n "$NOTE" ] || die "unblocking requires the resolution: release.sh $ID todo -m 'amit decided ...'"
fi

owner="$(fm_get "$src" claimed_by)"
if [ "$col" != "blocked" ] && [ "$owner" != "$SESSION" ]; then
  if [ "$FORCE_STALE" -ne 1 ]; then
    die "card '$ID' is claimed by '$owner', not you ($SESSION).
  If this session made that claim under its earlier name, release it with that name:
    FACTORY_SESSION='$owner' factory/scripts/release.sh $ID $DEST
  Never do that to another session's card. If its session is gone, use
  --force-stale, which only works on a claim older than ${FACTORY_STALE_HOURS:-24}h."
  fi
  # --force-stale breaks someone else's claim. Prove it is actually stale first:
  # without this check any session can evict a live claim and two sessions end up
  # working the same card.
  stale_hours="${FACTORY_STALE_HOURS:-24}"
  at="$(fm_get "$src" claimed_at)"
  claimed_epoch="$(epoch_of "$at" || true)"
  if [ -n "$claimed_epoch" ]; then
    if [ "$claimed_epoch" -ge $(( $(date +%s) - stale_hours*3600 )) ]; then
      die "claim on '$ID' by '$owner' is only $(( ( $(date +%s) - claimed_epoch ) / 60 )) minute(s) old, not stale (>${stale_hours}h). Refusing to break a live claim."
    fi
  else
    warn "card '$ID' has no parseable claimed_at ('$at'); treating it as hand-moved"
  fi
  [ -n "$NOTE" ] || die "--force-stale requires a reason: -m 'why this claim is being broken'"
fi

# A card may only reach done/ from review/, with a recorded PASS.
# done/ is reached by passing review, or by a recorded split / accepted
# limitation — both of which are closures, not failures left hanging.
if [ "$DEST" = "done" ]; then
  [ "$col" = "review" ] || die "card '$ID' must pass through review/ before done/ (it is in $col/)"
  if ! grep -q 'VERDICT: PASS' "$src" \
     && ! grep -q 'round 2 outcome: SPLIT' "$src" \
     && ! grep -q 'round 2 outcome: ACCEPTED LIMITATION' "$src"; then
    die "card '$ID' has no recorded 'VERDICT: PASS', and no split or accepted
  limitation. If round 2 failed, run:
    factory/scripts/split.sh $ID <slug-per-surviving-finding>
  See factory/standards/review-loop.md"
  fi
fi
# blocked/ is for dependencies outside the factory's reach, never for a review
# result. A round-2 failure splits into narrower cards (split.sh) or, at the
# decomposition limit, is accepted and recorded. Work never parks on a review.
if [ "$DEST" = "blocked" ]; then
  [ -n "$NOTE" ] || die "blocked/ requires a reason: release.sh $ID blocked --external -m 'waiting on <what>'"
  if [ "$EXTERNAL" -ne 1 ]; then
    die "blocked/ is only for an EXTERNAL dependency, and needs --external.
  If a review failed, do NOT park the card:
    factory/scripts/split.sh $ID <slug-per-surviving-finding>
  At the decomposition limit, accept and proceed instead:
    factory/scripts/split.sh --accept $ID <slug>
  See factory/standards/review-loop.md#the-split"
  fi
  case "$NOTE" in
    *review*|*round*|*Critical*|*High*|*finding*)
      die "that reason reads like a review outcome, which never parks a card.
  Use split.sh instead — see factory/standards/review-loop.md#the-split" ;;
  esac
fi

# A review round is expensive and there are only two per card, so it is never
# spent on something the reviewer's own checklist would have caught.
if [ "$DEST" = "review" ] && [ "$col" = "in-progress" ]; then
  grep -qE '^[[:space:]]*-[[:space:]]*\[[xX]\][[:space:]]*Checked against|^Pre-flight:' "$src" \
    || die "card '$ID' has no completed pre-flight.
  Walk the checklist in the reviewer agent file this card names, fix what it
  catches, then tick the card's Pre-flight item. See
  factory/standards/review-loop.md#pre-flight"
fi

dst="$BOARD/$DEST/$ID.md"
kr_git mv "$src" "$dst"
fm_set "$dst" status "$DEST"
if [ "$DEST" = "todo" ]; then                 # back to the pool: drop the claim
  fm_set "$dst" claimed_by ""
  fm_set "$dst" claimed_at ""
fi
if [ "$col" = "blocked" ]; then
  handoff_append "$dst" "UNBLOCKED by $SESSION. $NOTE"
elif [ "$FORCE_STALE" -eq 1 ] && [ "$owner" != "$SESSION" ]; then
  handoff_append "$dst" "STALE CLAIM BROKEN by $SESSION (was '$owner'). $NOTE"
else
  handoff_append "$dst" "released to $DEST/. ${NOTE:-}"
fi

kr_git add -- "$dst"
kr_commit_paths "release($ID): -> $DEST ($SESSION)" "$src" "$dst"

# Releases do not race: only the holder releases. Retry once on a stale ref.
if ! kr_push; then
  kr_sync
  kr_push || die "could not push the release; resolve by hand"
fi
ok "released $ID -> $DEST/"
[ "$DEST" = "done" ] && say "next: factory/scripts/cleanup.sh --card $ID --apply"
exit 0
