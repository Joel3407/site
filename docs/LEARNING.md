# Learning log

One section per milestone: what changed, the concepts used, and a small hand exercise.

## M0 Setup

**Files changed:** .gitignore, docs/PLAN.md, docs/LEARNING.md

**Concepts**
1. `git init -b main` — creates the repo with `main` as the branch name (GitHub's default), instead of your global default `master`.
2. `.gitignore` (.gitignore:1-2) — any path listed there is invisible to git. `inbox/` holds raw files you don't want public.
3. Remotes — `gh repo create site --public --source=. --push` made the GitHub repo, added it as the `origin` remote, and pushed. See it with `git remote -v`.

**Exercise:** In Neovim, add a line `scratch.txt` to .gitignore, then run `touch scratch.txt && git status` — it should not appear. Remove the line, run `git status` again and watch it show up. Delete the file and undo the edit.

## M1 Skeleton

**Files changed:** index.html, resume.html, css/style.css, Makefile, assets/img/placeholder.svg, .gitkeep files in assets/files/, work/, scripts/

**Concepts**
1. **Semantic landmarks** — `<header>`, `<nav>`, `<main>`, `<section>`, `<article>`, `<footer>` (index.html:16, 29, 27, 39, 110). Screen readers and search engines use these to understand the page; `aria-labelledby` (index.html:39) names each section after its `<h2>`.
2. **Custom properties** — all colors/fonts/spacing in `:root` (css/style.css:12), used with `var(--name)`. Change one value, the whole site follows.
3. **Mobile-first media queries** — the default is one column; `@media (min-width: 40em)` (css/style.css:110) adds columns only when the screen is wide enough.
4. **CSS Grid** — `.card-grid` with `grid-template-columns: repeat(2, 1fr)` (css/style.css:112): two equal columns, with `gap` for spacing.
5. **Images that don't jump** — `width`/`height` attributes plus `loading="lazy"` (index.html:44). The browser reserves space before the image loads, and skips loading it until you scroll near it.

**Exercise:** In Neovim, open index.html and add a fourth build card by copying one `<article class="card">…</article>` block (in Normal mode: put the cursor on `<article`, `vat` selects the tag, `y` yanks, move below, `p` pastes). Change its title and alt text, run `make serve`, and resize the browser to see the grid reflow from 1 → 2 → 3 columns.

### After M1: resume.html → about.html
The site itself is the resume, so that word never shows up for visitors. `git mv resume.html about.html` renames the file while git keeps its history (`git log --follow about.html`). The home page section is now `#experience`, and the PDF link is a small `.meta` line on about.html (about.html, "Say hi" section).
