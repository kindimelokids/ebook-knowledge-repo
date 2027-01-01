#!/usr/bin/env bash
# Report, then optionally remove, the residue a finished card leaves behind.
# Reports by default. Without --apply it changes no file, commit, branch or worktree;
# it only fetches, so that it can say how far behind this board is.
# Usage: cleanup.sh [--card <id>] [--apply]

source "$(dirname "${BASH_SOURCE[0]}")/lib.sh"

APPLY=0; ONLY_CARD=""
while [ $# -gt 0 ]; do
  case "$1" in
    --apply) APPLY=1; shift ;;
    --card) [ $# -ge 2 ] && [ -n "$2" ] || die "--card needs a card id: --card <id>"; ONLY_CARD="$2"; shift 2 ;;
    *) die "unknown argument: $1" ;;
  esac
done
MODE="report"; [ "$APPLY" -eq 1 ] && MODE="apply"
STALE_HOURS="$(env_int FACTORY_STALE_HOURS 24 0)"
export GIT_OPTIONAL_LOCKS=0      # so that even git status leaves the index file alone
findings=0; n=0

# Compare with the real board, so a stale report says that it is one. Never
# rebases: cleanup.sh is exactly what you run when the tree is messy, so it must
# not refuse to run on a dirty working tree.
kr_sync_report "$MODE"

say "cleanup ($MODE) — project: $PROJECT"
say "  knowledge-repo: $KR_ROOT"
say "  app repo:       $APP_ROOT"
say ""

# 1. stale claims ------------------------------------------------------------
say "## stale claims (> ${STALE_HOURS}h in in-progress/)"
n=0
cutoff=$(( $(date +%s) - STALE_HOURS*3600 ))
for f in "$BOARD"/in-progress/*.md; do
  [ -e "$f" ] || continue
  id="$(basename "$f" .md)"
  [ -n "$ONLY_CARD" ] && [ "$id" != "$ONLY_CARD" ] && continue
  at="$(fm_get "$f" claimed_at)"
  claimed_epoch="$(epoch_of "$at" || true)"
  if [ -z "$claimed_epoch" ]; then
    say "  UNDATED $id is in in-progress/ with no parseable claimed_at ('$at')"
    say "        -> it was hand-moved; always use claim.sh"
    n=$((n+1)); findings=$((findings+1)); continue
  fi
  if [ "$claimed_epoch" -lt "$cutoff" ]; then
    say "  STALE $id (claimed_by $(fm_get "$f" claimed_by), at $at)"
    say "        -> release.sh $id todo --force-stale -m 'reason'   (never automatic)"
    n=$((n+1)); findings=$((findings+1))
  fi
done
[ "$n" -eq 0 ] && say "  none"

# 2. orphaned worktrees (first: a merged branch cannot be deleted while checked out) ------------------------------------------------------
# Every card worktree git knows, whichever checkout made it and wherever it stands.
say ""
say "## worktrees"
n=0; by_name=""
# A merge worktree (merge-card.sh) stands at <worktrees of any knowledge-repo checkout>/merge/<id>:
# this checkout's WT_ROOT/merge/<id>, or another checkout's, which is beside WT_ROOT.
is_merge_wt() { local p; p="$(dirname "$1")"; [ "$(basename "$p")" = merge ] && [ "$(dirname "$(dirname "$p")")" = "$(dirname "$WT_ROOT")" ]; }
while IFS= read -r line; do
  d="${line#* }"; id="${line%% *}"
  # On a detached HEAD (marked by a space at the end) only the directory names the card.
  # A merge worktree (merge-card.sh: WT_ROOT/merge/<id>) is the card's, even if the board has no such card.
  case "$d" in *' ') d="${d% }"
    is_merge_wt "$d" || card_column "$id" >/dev/null || continue
    by_name="$by_name$d
" ;; esac
  [ -d "$d" ] || continue                          # gone: counted below
  [ -n "$ONLY_CARD" ] && [ "$id" != "$ONLY_CARD" ] && continue
  col="$(card_column "$id" || echo none)"
  dirty=""; [ -n "$(git -C "$d" status --porcelain --untracked-files=all 2>/dev/null)" ] && dirty=" (DIRTY)"
  case "$col" in
    done|none)
      # merge-card.sh keeps <worktree>.lock/pid with its PID while it runs: a live merge of a done card
      # (a chain-tip merge) is no orphan. A lock whose PID is dead protects nothing.
      lockpid=""
      if is_merge_wt "$d"; then
        lockpid="$(cat "$d.lock/pid" 2>/dev/null || true)"
        if [ -n "$lockpid" ] && kill -0 "$lockpid" 2>/dev/null; then
          say "  live merge: $d — merge-card.sh (pid $lockpid) is running; left alone"
          n=$((n+1)); continue
        fi
      fi
      say "  orphan: $d — card is in ${col}/${dirty}"
      case "$d" in
        */merge/*) is_merge_wt "$d" && mw=1 || mw=0 ;; *) mw=0 ;;
      esac
      case "$mw" in
        1)                                            # worktree.sh looks for WT_ROOT/<id>, not here
          if [ "$APPLY" -eq 1 ] && [ -z "$dirty" ]; then
            app_git worktree remove "$d" || warn "  could not remove $d"
            rm -f "$d.lock/pid"; rmdir "$d.lock" 2>/dev/null || true
            rmdir "$(dirname "$d")" 2>/dev/null || true
          elif [ -n "$dirty" ]; then
            warn "  refusing to remove a dirty worktree: $d"
          else
            say "        -> git -C $(shquote "$APP_ROOT") worktree remove --force $(shquote "$d")"
          fi ;;
        *)
          if [ "$APPLY" -eq 1 ] && [ -z "$dirty" ]; then
            "$LIB_DIR/worktree.sh" remove "$id" || warn "  could not remove $d"
          elif [ -n "$dirty" ]; then
            warn "  refusing to remove a dirty worktree: $d"
          else
            say "        -> worktree.sh remove $id"
          fi ;;
      esac
      n=$((n+1)); findings=$((findings+1)) ;;
    *) say "  live: $d (card in $col/)"; n=$((n+1)) ;;
  esac
done < <(app_git worktree list --porcelain 2>/dev/null \
  | awk '/^worktree / { p = substr($0, 10) } /^branch refs\/heads\/card\// { print substr($0, 24) " " p }
         /^detached$/ { n = p; sub(/.*\//, "", n); if (n !~ / /) print n " " p " " }')
if [ -z "$ONLY_CARD" ] && [ -e "$WT_ROOT/factory/scripts/lib.sh" ]; then
  say "  old link: $WT_ROOT leads to a knowledge-repo checkout, not to worktrees; remove the link"
  n=$((n+1)); findings=$((findings+1))
elif [ -z "$ONLY_CARD" ]; then
  for d in "$WT_ROOT"/*; do
    [ -d "$d" ] && [ ! -L "$d" ] || continue       # the link is worktree.sh's
    if [ "$d" = "$WT_ROOT/merge" ]; then           # merge-card.sh's: a stray is a directory in it that git does not know
      for c in "$d"/*; do
        case "$c" in *.lock) continue ;; esac     # merge-card.sh's lock directory, not a worktree
        [ -d "$c" ] && ! grep -qxF -- "$c" <<<"$by_name" || continue
        say "  stray: $c — in merge/, but git knows no worktree there; look at it by hand"
        n=$((n+1)); findings=$((findings+1))
      done
      continue
    fi
    ! grep -qxF -- "$d" <<<"$by_name" || continue
    case "$(git -C "$d" symbolic-ref --quiet HEAD 2>/dev/null || true)" in refs/heads/card/*) continue ;; esac
    say "  stray: $d — no card branch is checked out there; look at it by hand"
    n=$((n+1)); findings=$((findings+1))
  done
fi
[ "$n" -eq 0 ] && say "  none"
# Records of worktrees whose directory is already gone.
gone="$(LC_ALL=C app_git worktree prune --dry-run --verbose 2>&1 | grep '^Removing ' || true)"
if [ "$APPLY" -eq 1 ]; then app_git worktree prune 2>/dev/null || true
elif [ -n "$gone" ]; then
  say "  git still lists worktrees that are gone -> --apply forgets them"
  findings=$((findings+1))
fi

# 3. merged branches ---------------------------------------------------------
say ""
say "## merged card branches in the app repo"
n=0
if [ -d "$APP_ROOT/.git" ] && app_git rev-parse --verify --quiet HEAD >/dev/null; then
  base="$(app_git symbolic-ref --quiet --short HEAD || echo master)"
  in_worktrees="$(app_git worktree list --porcelain)"
  for b in $(app_git branch --merged "$base" --format='%(refname:short)' | grep '^card/' || true); do
    id="${b#card/}"
    [ -n "$ONLY_CARD" ] && [ "$id" != "$ONLY_CARD" ] && continue
    # A live card's branch counts as merged until its first commit. Leave it alone.
    case "$(card_column "$id" || echo none)" in done|none) ;; *) continue ;; esac
    if grep -qxF "branch refs/heads/$b" <<<"$in_worktrees"; then
      say "  $b is merged but still checked out in a worktree -> remove the worktree first"
      n=$((n+1)); findings=$((findings+1)); continue
    fi
    if [ "$APPLY" -eq 1 ]; then
      app_git branch -d "$b" >/dev/null && ok "  deleted $b"
    else
      say "  would delete merged branch $b"
    fi
    n=$((n+1)); findings=$((findings+1))
  done
  [ "$n" -eq 0 ] && say "  none"
else
  say "  (app repo has no commits yet)"
fi

# 4. cards pointing at a branch that is gone ---------------------------------
# Code cards only: a knowledge-repo card never has a branch.
say ""
say "## cards whose branch no longer exists"
n=0
for col in in-progress review; do
  for f in "$BOARD/$col"/*.md; do
    [ -e "$f" ] || continue
    id="$(basename "$f" .md)"; br="$(fm_get "$f" branch)"
    [ -z "$br" ] && continue
    is_code_card "$f" || continue
    [ -n "$ONLY_CARD" ] && [ "$id" != "$ONLY_CARD" ] && continue
    if ! app_git show-ref --verify --quiet "refs/heads/$br" 2>/dev/null; then
      say "  $id ($col/) points at missing branch '$br'"
      n=$((n+1)); findings=$((findings+1))
    fi
  done
done
[ "$n" -eq 0 ] && say "  none"

# 4b. copies of edits that a script kept -------------------------------------
# A move that is undone keeps whatever somebody saved meanwhile in the git dir: standards/
# claim-protocol.md#kept-copies. They are never removed here: they hold work.
say ""
say "## kept copies of edits (nothing is auto-deleted)"
n=0
for f in "$(kr_git rev-parse --absolute-git-dir)"/factory-kept.*; do
  [ -f "$f" ] || continue
  [ -z "$ONLY_CARD" ] || case "$f" in *".$ONLY_CARD.md") ;; *) continue ;; esac
  say "  kept: $f"
  say "        -> compare it with the card, keep what you need, then delete the file"
  n=$((n+1)); findings=$((findings+1))
done
[ "$n" -eq 0 ] && say "  none"

# 5. untracked scratch -------------------------------------------------------
say ""
say "## untracked files (review by eye; nothing is auto-deleted)"
kr_git status --porcelain --untracked-files=normal | sed 's/^/  KR  /' || true
[ -d "$APP_ROOT/.git" ] && { app_git status --porcelain --untracked-files=normal | sed 's/^/  APP /' || true; }

# 6. index drift -------------------------------------------------------------
# An INDEX.md must name every document beside it and every directory below it, and
# a number in its Lines column must be right: exactly, or within 10% when written ~N.
# Not for one card: closing it must not wait for somebody else's index.
drift=0
drifted() { say "  drift: $*"; drift=$((drift+1)); }
# names <INDEX.md> <name> [suffix]: the whole name of something beside this index, not a
# part of a longer name, and not a file elsewhere. Of a link, only the target counts.
names() {
  local esc; esc="$(printf '%s' "$2" | sed 's/[][\.*^$+?(){}|]/\\&/g')"
  grep -qE "(^|[^A-Za-z0-9_./-])(\./)?$esc${3:-(\$|[^A-Za-z0-9_-])}" <(sed -E 's/\[[^]]*\]\(/(/g' "$1")
}
# line_counts <INDEX.md> -> for each row with something in a Lines column, "<count> <document>"
# (the document may be any text file, not only .md), or "? <line>" if the count is no number
# or the row names no document.
# The document is the first cell, from the left, that holds nothing but a link or a file
# name; so a bare name in an earlier cell beats a link in a later one. Failing that, the
# first link in the row. A link's title (`[a](a.md "t")`) is not part of its target.
line_counts() {
  awk -v ext='md|html|css|js|json|txt|py|sh|swift|yml|yaml|csv|svg' '
    function cell(s) { gsub(/^[ \t*`]+|[ \t*`]+$/, "", s); return s }
    function target(s) {
      sub(/[ \t]+("[^"]*"|\047[^\047]*\047)[ \t]*\)/, ")", s)
      if (!match(s, "\\]\\(<?[^)#>]+\\.(" ext ")[>#)]")) return ""
      s = substr(s, RSTART, RLENGTH - 1)
      s = substr(s, 3); sub(/^</, "", s); return s }
    /^[ \t]*(```|~~~)/ { fence = !fence }
    fence { table = 0; next }
    !/^[ \t]*\|/ { table = 0; next }
    { row = $0; gsub(/\\\|/, " ", row); n = split(row, c, "|") }
    !table { table = 1; col = 0; for (i = 2; i < n; i++) if (tolower(cell(c[i])) == "lines") col = i; next }
    !col || row ~ /^[ \t|:-]+$/ { next }
    {
      count = cell(c[col]); doc = ""
      if (count == "" || count == "-" || count == "—" || count == "n/a") next
      for (i = 2; i < n && doc == ""; i++) {
        s = cell(c[i])
        if (s ~ /^\[[^]]*\]\([^)]*\)$/) doc = target(s); else if (s ~ ("^[^ \t]+\\.(" ext ")$")) doc = s
      }
      if (doc == "") doc = target(row)
      if (doc ~ /^[a-z]+:\/\// || row ~ /\]\([a-z]+:\/\// && doc == "") next   # a web page
      if (doc == "" || count !~ /^~?[0-9]+$/) print "? " NR; else print count " " doc
    }' "$1"
}
if [ -z "$ONLY_CARD" ]; then
  say ""
  say "## INDEX.md drift"
  while IFS= read -r idx; do
    d="$(dirname "$idx")"; rel="${idx#$KR_ROOT/}"
    for f in "$d"/*.md; do
      [ -e "$f" ] || continue
      b="$(basename "$f")"
      [ "$b" = "INDEX.md" ] || names "$idx" "$b" || drifted "$b is not listed in $rel"
    done
    for f in "$d"/*/; do
      [ -d "$f" ] || continue
      b="$(basename "$f")"
      names "$idx" "$b" / || drifted "$b/ is not listed in $rel"
    done
    while read -r claimed b; do
      [ "$claimed" != "?" ] || { drifted "line $b of $rel has a count that is no number, or names no document"; continue; }
      [ -f "$d/$b" ] || { drifted "$b is listed in $rel but does not exist"; continue; }
      real="$(wc -l < "$d/$b" | tr -d ' ')"
      case "$claimed" in
        '~'*) off=$(( real - 10#${claimed#\~} )); [ $(( (off < 0 ? -off : off) * 10 )) -le "$real" ] && continue ;;
        *)    [ "$claimed" -eq "$real" ] && continue ;;
      esac
      drifted "$b has $real lines, not $claimed, in $rel"
    done < <(line_counts "$idx")
  done < <(find "$KR_ROOT/factory" "$KR_ROOT/projects" -name INDEX.md 2>/dev/null)
  # A project directory that holds any document, at any depth, needs an index.
  for d in "$KR_ROOT"/projects/*/*/; do
    [ -d "$d" ] && [ ! -e "$d/INDEX.md" ] || continue
    [ -n "$(find "$d" -type f ! -name '.*' 2>/dev/null)" ] || continue
    d="${d%/}"; drifted "${d##*/}/ has documents but no INDEX.md (${d#$KR_ROOT/})"
  done
  # Every setting a script reads is documented in one place.
  for v in $(grep -ohE 'FACTORY_[A-Z_]+' "$LIB_DIR"/*.sh | sort -u); do
    grep -qwF "$v" "$KR_ROOT/factory/INDEX.md" || drifted "$v is read by a script but not listed in factory/INDEX.md"
  done
  [ "$drift" -eq 0 ] && say "  none"
fi
findings=$((findings+drift))

say ""
say "findings: $findings   mode: $MODE"
[ "$APPLY" -eq 0 ] && [ "$findings" -gt 0 ] && say "re-run with --apply to perform the safe removals"
exit 0
