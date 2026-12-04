#!/usr/bin/env bash
# Keeps this repo in step between laptops.
#   scripts/sync.sh start          before working: pull the latest
#   scripts/sync.sh save ["msg"]   before leaving: commit everything and push
#   scripts/sync.sh check          warn if commits haven't been pushed
set -u
cd "$(dirname "$0")/.." || exit 1
export GIT_TERMINAL_PROMPT=0
export GIT_SSH_COMMAND="${GIT_SSH_COMMAND:-ssh -o BatchMode=yes -o ConnectTimeout=8}"

die() { echo "SYNC: $*" >&2; exit 1; }
branch=$(git symbolic-ref --short -q HEAD) || die "not on a branch. Run: git switch main"

# Copy the database aside before new code (and its migrations) can touch it.
snapshot_db() {
  [ -f data/ledger.db ] || return 0
  python3 - <<'PY' || die "database snapshot failed, nothing pulled."
import os, sqlite3, time
os.makedirs("data/pre-pull", exist_ok=True)
src = sqlite3.connect("data/ledger.db")
dst = sqlite3.connect(time.strftime("data/pre-pull/%Y%m%d-%H%M%S.db"))
src.backup(dst); dst.close(); src.close()
for old in sorted(os.listdir("data/pre-pull"))[:-10]:
    os.remove(os.path.join("data/pre-pull", old))
PY
}

pull() {
  git fetch -q origin || die "can't reach GitHub (offline, or run: ssh-add). You may be behind."
  read -r ahead behind < <(git rev-list --left-right --count "HEAD...origin/$branch")
  dirty=$(git status --porcelain)
  if [ "$behind" -gt 0 ]; then
    [ -z "$dirty" ] || die "$behind new commit(s) on GitHub, but this laptop has uncommitted changes. Run: scripts/sync.sh save"
    [ "$ahead" -eq 0 ] || die "both sides have new commits. Run: scripts/sync.sh save"
    snapshot_db
    git merge -q --ff-only "origin/$branch" || die "pull failed."
    echo "SYNC: pulled $behind commit(s)."
  else
    echo "SYNC: up to date with GitHub."
  fi
  [ "$ahead" -eq 0 ] || echo "SYNC: $ahead commit(s) here are NOT pushed."
  [ -z "$dirty" ] || echo "SYNC: uncommitted changes on this laptop."
}

save() {
  git add -A || die "git add failed."
  if ! git diff --cached --quiet; then
    git commit -q -m "${1:-wip from $(uname -n)}" || die "commit failed."
  fi
  git fetch -q origin || die "committed locally, but can't reach GitHub. NOT pushed."
  if [ "$(git rev-list --count "HEAD..origin/$branch")" -gt 0 ]; then
    snapshot_db
    if ! git rebase -q "origin/$branch"; then
      git rebase --abort
      die "both laptops changed the same lines. Nothing lost. Open claude and say: rebase on origin/$branch and resolve the conflicts."
    fi
  fi
  git push -q origin "$branch" || die "push failed. NOT synced."
  echo "SYNC: saved and pushed. Safe to switch laptops."
}

check() {
  n=$(git rev-list --count "origin/$branch..HEAD" 2>/dev/null || echo 0)
  [ "$n" -eq 0 ] || printf '{"systemMessage":"%s commit(s) not pushed. Before switching laptops: scripts/sync.sh save"}\n' "$n"
}

case "${1:-}" in
  start) pull ;;
  save)  save "${2:-}" ;;
  check) check ;;
  hook)  msg=$(pull 2>&1); python3 -c 'import json,sys; m=sys.argv[1]; print(json.dumps({"systemMessage":m,"hookSpecificOutput":{"hookEventName":"SessionStart","additionalContext":m}}))' "$msg" ;;
  *)     echo "usage: scripts/sync.sh start | save [message] | check" ;;
esac
