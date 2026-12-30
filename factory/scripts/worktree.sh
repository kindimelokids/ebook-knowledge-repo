#!/usr/bin/env bash
# One session = one worktree = one branch, in the APP repo only.
# Usage: worktree.sh create <card-id> | remove <card-id> | list

source "$(dirname "${BASH_SOURCE[0]}")/lib.sh"

[ $# -ge 1 ] || die "usage: worktree.sh create|remove|list [card-id]"
CMD="$1"; ID="${2:-}"
[ -d "$APP_ROOT/.git" ] || die "app repo not found at $APP_ROOT"

case "$CMD" in
  list)
    app_git worktree list
    ;;
  create)
    [ -n "$ID" ] || die "usage: worktree.sh create <card-id>"
    BRANCH="card/$ID"; DIR="$WT_ROOT/$ID"
    [ -e "$DIR" ] && die "worktree already exists: $DIR"
    # The app repo reaches this one as ../knowledge-repo (its router, and each tool's links
    # and settings: .claude/ for Claude Code, a flag such as Codex's --add-dir), so
    # its worktrees need the same neighbour: a link to the checkout that made them.
    # Never point an existing link elsewhere. The worktrees beside it would silently
    # work on another session's checkout, under that session's name.
    # Before 2026-12-20 one link, shared by all checkouts, stood where the directory is now.
    [ ! -e "$WT_ROOT/factory/scripts/lib.sh" ] || die "$WT_ROOT is a knowledge-repo checkout, or a link to one, not a directory
  for worktrees. If it is a link left by an older version of this script, remove the link."
    LINK="$WT_ROOT/knowledge-repo"
    if [ -e "$LINK" ]; then
      [ "$LINK" -ef "$KR_ROOT" ] || die "$WT_ROOT belongs to another checkout: its knowledge-repo is
  $(cd "$LINK" 2>/dev/null && pwd -P || echo "not a directory")
  Set FACTORY_WT_ROOT to a directory that only this checkout uses, or unset it."
    else
      mkdir -p "$WT_ROOT"
      ln -sfn "$KR_ROOT" "$LINK"
    fi
    if app_git show-ref --verify --quiet "refs/heads/$BRANCH"; then
      # An existing branch is kept as it is: a chain card makes its own first, at chain.sh --tip.
      base="$BRANCH"
      app_git worktree add "$DIR" "$BRANCH" >/dev/null
    elif app_git rev-parse --verify --quiet HEAD >/dev/null; then
      # A new branch starts at origin's main after a fetch, never at the app checkout's
      # local HEAD: nobody pulls that checkout, so it goes stale (bug-worktree-stale-base).
      if app_git remote get-url origin >/dev/null 2>&1; then
        fetched=1
        app_git fetch -q origin 2>/dev/null \
          || { fetched=""; warn "could not fetch origin in $APP_ROOT; using origin's main as last fetched"; }
        if ! { base="$(chain_main)" && app_git rev-parse -q --verify "refs/remotes/$base^{commit}" >/dev/null; }; then
          [ -n "$fetched" ] || die "the fetch of origin failed in $APP_ROOT, and origin's main was never fetched; get the fetch working and try again"
          die "main branch of $APP_ROOT not found on origin. Set FACTORY_APP_MAIN to its name."
        fi
      else
        warn "app repo $APP_ROOT has no origin; starting $BRANCH at its local HEAD"
        base="$(app_git symbolic-ref --quiet --short HEAD || echo HEAD)"
      fi
      app_git worktree add --no-track -b "$BRANCH" "$DIR" "$base" >/dev/null
    else
      die "app repo has no commits yet; make an initial commit before using worktrees"
    fi
    ok "worktree $DIR on branch $BRANCH"
    say "base $(app_git rev-parse "$BRANCH") ($base)"
    say "cd $DIR"
    ;;
  remove)
    [ -n "$ID" ] || die "usage: worktree.sh remove <card-id>"
    BRANCH="card/$ID"; DIR="$(card_worktree "$ID")"
    # Found by its name alone, not by its branch, it may belong to another checkout.
    [ -n "$DIR" ] && [ "$(git -C "$DIR" symbolic-ref --quiet HEAD || true)" = "refs/heads/$BRANCH" ] || DIR="$WT_ROOT/$ID"
    if [ -d "$DIR" ]; then
      [ "$(git -C "$DIR" rev-parse --show-toplevel 2>/dev/null)" -ef "$DIR" ] \
        || die "$DIR is not a worktree of the app repo; look at it by hand"
      gitdir="$(git -C "$DIR" rev-parse --absolute-git-dir)"
      # An edit that a rebase has put aside is in no status and on no branch.
      [ ! -d "$gitdir/rebase-merge" ] && [ ! -d "$gitdir/rebase-apply" ] \
        || die "a rebase is in progress in worktree $DIR; finish it or abort it first"
      # So is an edit that 'git merge --autostash' has put aside until the merge is committed.
      [ ! -e "$gitdir/MERGE_AUTOSTASH" ] \
        || die "a merge with an autostash is in progress in worktree $DIR; commit the merge or run 'git merge --abort' there first"
      # --untracked-files: a setting of the user may hide them, and they would be deleted.
      if [ -n "$(git -C "$DIR" status --porcelain --untracked-files=all)" ]; then
        die "worktree $DIR has uncommitted changes; commit or discard them first"
      fi
      [ -n "$(git -C "$DIR" for-each-ref --count=1 --contains HEAD refs/heads refs/remotes refs/tags)" ] \
        || die "worktree $DIR has commits that are on no branch, so removing it would lose them.
  Put them on one first: git -C $(shquote "$DIR") branch <name>"
      app_git worktree remove "$DIR" || die "could not remove worktree $DIR"
      ok "removed worktree $DIR"
    else
      warn "no worktree at $DIR"
    fi
    app_git worktree prune
    # Delete the branch only if it is merged. Never force-delete.
    DIR="$(card_worktree "$ID")"
    if [ -n "$DIR" ]; then
      warn "branch $BRANCH left in place: $DIR is still there, and not in this checkout's $WT_ROOT"
    elif app_git show-ref --verify --quiet "refs/heads/$BRANCH"; then
      if app_git branch -d "$BRANCH" >/dev/null 2>&1; then
        ok "deleted merged branch $BRANCH"
      else
        warn "branch $BRANCH is not merged; left in place (never force-deleted)"
      fi
    fi
    ;;
  *) die "unknown command '$CMD' (create|remove|list)" ;;
esac
