#!/usr/bin/env bash
set -euo pipefail

repo_root="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$repo_root"

hugo_bin="$repo_root/hugo-bin/hugo.exe"
if [[ ! -x "$hugo_bin" ]]; then
  hugo_bin="hugo"
fi

public_dir="$repo_root/public"
branch="gh-pages"

rm -rf "$public_dir"
git worktree prune >/dev/null 2>&1 || true
git worktree add --force -B "$branch" "$public_dir" HEAD

"$hugo_bin" -d "$public_dir"

cd "$public_dir"
git add --all
if ! git diff --cached --quiet; then
  git commit -m "Deploy $(date +'%Y-%m-%d %H:%M:%S')"
  git push origin "$branch"
else
  echo "No changes to deploy."
fi

