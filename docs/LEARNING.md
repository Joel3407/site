# Learning log

One section per milestone: what changed, the concepts used, and a small hand exercise.

## M0 Setup

**Files changed:** .gitignore, docs/PLAN.md, docs/LEARNING.md

**Concepts**
1. `git init -b main` — creates the repo with `main` as the branch name (GitHub's default), instead of your global default `master`.
2. `.gitignore` (.gitignore:1-2) — any path listed there is invisible to git. `inbox/` holds raw files you don't want public.
3. Remotes — `gh repo create site --public --source=. --push` made the GitHub repo, added it as the `origin` remote, and pushed. See it with `git remote -v`.

**Exercise:** In Neovim, add a line `scratch.txt` to .gitignore, then run `touch scratch.txt && git status` — it should not appear. Remove the line, run `git status` again and watch it show up. Delete the file and undo the edit.
