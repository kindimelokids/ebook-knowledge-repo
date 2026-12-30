#!/usr/bin/env bash
# Answer the questions of standards/split-code-cards.md about a split code card's chain.
# Read-only: it changes nothing on the board, and in the app repo it only fetches.
#
# Usage: chain.sh <card-id>               the chain: its root, its closed and its open cards
#        chain.sh --tip <card-id>         the branch a new chain card starts from
#        chain.sh --check-base <card-id>  does HEAD (here: the app checkout or worktree you
#                                         stand in) hold every closed chain card, with the
#                                         root's branch not yet in main?
#        chain.sh --may-merge <card-id>   may the chain merge when this card passes?
#        chain.sh --merged <card-id>      has the chain merged? Yes when the root's branch is
#                                         in main, or is gone from origin after a fetch (with
#                                         --prune) that worked and no card of the chain is
#                                         open; an open card with the root's branch in main
#                                         is still "merged" (that is a base-check fault)
# <card-id> is any card of the chain, on any board column. A chain is a code card that
# split (its root) and every card whose parent: leads back to it, risk- cards and their
# fix cards included; a ".m<n>-<slug>" follow-up card is not part of it.
#
# Output, one fact per line:  root <id> | closed <id> | open <id> <column>
#   --tip         origin/card/<id>
#   --check-base  missing origin/card/<id> | root already on main: origin/card/<id>
#   --may-merge   open <id> <column>
#   --merged      merged: <why> | not merged: <why>
#
# Exit codes:  0  yes, or the answer was printed
#              1  the question could not be answered. Every option: no such card, an unreadable
#                 board (a parent: naming a card on no column, links that loop). By option:
#                 --tip: the chain has no closed card yet, no git checkout, no origin, a
#                 failed fetch, a closed card with no branch on origin, closed branches that
#                 diverge;
#                 --check-base: no git checkout where you stand, no origin, a failed fetch,
#                 or main not found (or a FACTORY_APP_MAIN that names no branch) while the
#                 root's branch is on origin.
#                 A closed card with no branch on origin is exit 2 here (missing
#                 origin/card/<id>), and divergence is not examined: it shows only as a
#                 closed card's commits missing from HEAD, again exit 2;
#                 --merged: no git checkout, no origin, a failed fetch, main not found or not
#                 on origin (or a FACTORY_APP_MAIN that names no branch), the main causes only
#                 while the root's branch is on origin. standards/split-code-cards.md §The
#                 chain and its tip, exit-code list, governs where this summary differs.
#              2  the answer is no: --check-base found a fault, --may-merge found an open card,
#                 --merged found the chain not merged
#              3  the card is in no split-code chain (also: its chain's root is a document card)
# A branch is read as origin/card/<id>, after a fetch of every branch of origin (the refspec
# is given, not the clone's own, so a --single-branch clone sees card branches too). Main is
# FACTORY_APP_MAIN if set, else origin's HEAD, else origin/main, else origin/master; a name
# with no branch behind it is an error (exit 1), never "not on main".
#
# A dangling parent: (a card whose parent: names a card in no column) breaks its own chain.
# This script walks only the asked card's parent: links, so it exits 1 naming the fault only
# for a card of that chain; for any other card it answers as usual, so its exit 0 or 3 does
# not mean the board is free of the fault. claim.sh refuses (exit 1) every card that
# declares a module or a dependency (its guard asks every chain); a card with neither, and
# in no chain, is still claimed. The fix is the parent: line, never a skip: the broken
# chain could hold the very module asked about (p0f-61…m1 AC5; round 1 finding 1).

source "$(dirname "${BASH_SOURCE[0]}")/lib.sh"

usage="usage: chain.sh [--tip | --check-base | --may-merge | --merged] <card-id>"
mode=list
case "${1:-}" in
  --tip) mode=tip; shift ;;
  --check-base) mode=base; shift ;;
  --may-merge) mode=merge; shift ;;
  --merged) mode=merged; shift ;;
  -*) die "$usage" ;;
esac
[ $# -eq 1 ] || die "$usage"
ID="$1"
case "$ID" in -*|'') die "$usage" ;; esac

[ -n "$(card_path "$ID" || true)" ] || die "no card '$ID' on the board"
chain_load
root="$(chain_root_of "$ID")"
members="$(chain_members "$root")"
not_in_chain() { printf 'card %s is not in a split-code chain: %s\n' "'$ID'" "$1" >&2; exit 3; }
[ "$(printf '%s' "$members" | grep -c .)" -gt 1 ] \
  || not_in_chain "it has no parent: and no card names it as parent (a follow-up card, .m<n>, never joins a chain)"
is_code_card "$(card_file "$root")" \
  || not_in_chain "its chain's root '$root' is a document card, which has no branch"

closed=""; open=""
for m in $members; do
  if [ "$(card_column "$m")" = "done" ]; then closed="$closed$m
"; else open="$open$m $(card_column "$m")
"; fi
done

# The commit of origin/card/<id> in CHAIN_REPO, or nothing.
branch_sha() { chain_git rev-parse -q --verify "refs/remotes/origin/card/$1^{commit}" 2>/dev/null || true; }

case "$mode" in
list)
  say "root $root"
  for c in $closed; do say "closed $c"; done
  printf '%s' "$open" | sed -n 's/^\(.*\)$/open \1/p'
  ;;

tip)
  [ -n "$closed" ] || die "chain '$root' has no closed card yet, so it has no tip"
  chain_require_repo; chain_fetch_or_die "the branches of chain '$root'"
  gone=""
  for c in $closed; do [ -n "$(branch_sha "$c")" ] || gone="$gone origin/card/$c"; done
  [ -z "$gone" ] || die "closed card(s) of chain '$root' with no branch on origin:$gone
  A closed chain card's branch is pushed, never deleted before the chain merges."
  # A head is a closed card that no closed card with another commit contains. One commit
  # among the heads means a tip; two, and the chain was started from the wrong branch.
  heads=""; headshas=""
  for c in $closed; do
    sc="$(branch_sha "$c")"; dominated=""
    for o in $closed; do
      so="$(branch_sha "$o")"
      [ "$so" != "$sc" ] || continue
      if chain_git merge-base --is-ancestor "$sc" "$so"; then dominated=1; break; fi
    done
    [ -n "$dominated" ] && continue
    heads="$heads$c
"
    case "
$headshas" in *"
$sc
"*) ;; *) headshas="$headshas$sc
" ;; esac
  done
  if [ "$(printf '%s' "$headshas" | grep -c .)" -gt 1 ]; then
    list=""; for c in $heads; do list="$list origin/card/$c"; done
    die "the closed cards of chain '$root' diverge: no branch holds the others. Heads:$list
  A chain card must start from the tip. File a card naming these branches."
  fi
  best=""; bn=-1
  for c in $heads; do
    n="$(chain_hops "$c")"
    [ "$n" -gt "$bn" ] && { best="$c"; bn="$n"; }
  done
  say "origin/card/$best"
  ;;

base)
  CHAIN_REPO="$PWD"
  chain_require_repo; chain_fetch_or_die "the branches of chain '$root'"
  bad=0
  for c in $closed; do
    if [ -z "$(branch_sha "$c")" ] || ! chain_in "origin/card/$c" HEAD; then
      say "missing origin/card/$c"; bad=1
    fi
  done
  if [ -n "$(branch_sha "$root")" ]; then
    main="$(chain_main)" || die "$(chain_main_missing)"
    if chain_in "origin/card/$root" "$main"; then
      say "root already on main: origin/card/$root"; bad=1
    fi
  fi
  if [ "$bad" -ne 0 ]; then
    warn "HEAD is not a sound base for chain '$root': each line above is a finding (a High). Start the card from the tip: chain.sh --tip $ID"
    exit 2
  fi
  say "ok: HEAD holds every closed card of chain '$root'"
  ;;

merge)
  others="$(printf '%s' "$open" | awk -v id="$ID" '$1 != id')"
  if [ -n "$others" ]; then
    printf '%s\n' "$others" | sed 's/^/open /'
    warn "chain '$root' may not merge: the card(s) above are still open. The card that passes last merges the chain."
    exit 2
  fi
  say "ok: no other card of chain '$root' is open"
  ;;

merged)
  chain_require_repo
  repo="${CHAIN_REPO:-$APP_ROOT}"
  chain_git remote get-url origin >/dev/null 2>&1 \
    || die "the app repo $repo has no origin, so it cannot be seen whether chain '$root' is on main."
  if ! err="$(chain_fetch_all)"; then
    die "cannot fetch origin in $repo, so it cannot be seen whether chain '$root' is on main (git said: $err)"
  fi
  if [ -z "$(branch_sha "$root")" ]; then
    # A chain merges when its last card passes, so with a card open the branch never reached
    # origin (a root whose session died before its push), or went for another reason.
    first="$(printf '%s' "$open" | sed -n 1p)"
    if [ -n "$first" ]; then
      say "not merged: origin has no branch card/$root, but card '${first% *}' of the chain is open (in ${first#* }/)"
      exit 2
    fi
    say "merged: origin has no branch card/$root (deleted when the chain merged)"
    exit 0
  fi
  main="$(chain_main)" || die "$(chain_main_missing)"
  if chain_in "origin/card/$root" "$main"; then
    say "merged: origin/card/$root is in $main"
    exit 0
  fi
  say "not merged: origin/card/$root is not in $main"
  exit 2
  ;;
esac
