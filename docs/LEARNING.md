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

## M2 Design (black and white, retro)

**Files changed:** css/style.css (rewritten), index.html (now just a menu), builds.html and writing.html (new), about.html, CLAUDE.md, docs/PLAN.md

**Concepts**
1. **Flexbox column with a pinned footer.** `.home__panel` is a `flex-direction: column` box at least as tall as the screen (`min-height: 100vh`), and `.home__footer { margin-top: auto }` (css/style.css:133) pushes the footer to the bottom.
2. **Media query that changes layout.** Below 48em the menu fills the screen. Above it, `.home__panel` gets a fixed width and a right border (css/style.css:137), which is what makes it "the left side".
3. **Pseudo-elements.** `.menu a::after` (css/style.css:218) adds the ▸ pointer with CSS alone (no extra HTML). It stays `visibility: hidden` until hover or focus.
4. **`min()` for widths.** `.container` (css/style.css:116) is "full width minus 1rem each side, capped at 52rem" in one line. No padding means borders line up with the text.
5. **Retro tricks in plain CSS.** `border-bottom: 4px double` (css/style.css:185) draws a double rule. `box-shadow: 4px 4px 0` with no blur gives the solid offset shadow on `.card` (css/style.css:256). `filter: grayscale(1)` keeps photos black and white.

**Exercise:** In Neovim, open css/style.css and find `--shadow` in `:root`. Change it to `6px 6px 0 var(--color-ink)`, save, and reload builds.html. Then try the menu: change `.menu a::after`'s `content: "▸"` to `"<"` or `"*"`, save, and hover the home page links. Undo both with `u` when done.

## M2b Design refresh (Japan tech, simple)

**Files changed:** css/style.css (rewritten), index.html (three sections), builds.html, writing.html, about.html (panel layout, status footer), assets/fonts/ (new), docs/PLAN.md

**Concepts**
1. **`@font-face` and self-hosted fonts.** The four `@font-face` rules (css/style.css:20-23) point at files in assets/fonts/, so the browser never asks another company's server for a font. `font-display: swap` shows text right away in a fallback font.
2. **Themes with custom properties.** Silver is the default in `:root` (css/style.css:~34); Night overrides the same names under `@media (prefers-color-scheme: dark)` (css/style.css:69). Every rule just says `var(--bg)`, so the whole site flips with no other change.
3. **Scroll snapping.** `scroll-snap-type: y mandatory` on `html` (css/style.css:192) plus `scroll-snap-align: start` and `scroll-snap-stop: always` on each section makes the page stop at every full-screen section.
4. **Scroll-driven animation.** `animation-timeline: view()` (css/style.css:221) ties the `rise` animation (css/style.css:247) to how far an element has scrolled into the window, with no JavaScript. It sits inside `@supports` so browsers without it just skip it.
5. **A color inside an SVG background.** A CSS variable can't reach inside an SVG in a `url("data:...")`, so each theme has its own `--hex` value with the line color written in (css/style.css:52 and :64).

**Exercise:** In Neovim, open css/style.css, find `.stage` and change its `place-items: center` to `place-items: start`, then reload the home page and scroll to the bottom to see the card jump to the top of its screen. Then change `translateX(-60vw)` in `@keyframes rise` to `translateX(60vw)` and watch things arrive from the right. Undo both with `u`.


## M2c Background and fluid scaling

**Files changed:** css/style.css, index.html, builds.html, writing.html, about.html (only the `?v=` number), docs/PLAN.md

**Concepts**
1. **`mask-image` with an SVG.** `body::before` (css/style.css:200) is a box filled with one flat color; `mask-image: var(--pattern)` cuts the plane drawing out of it. The color comes from a CSS variable, so one SVG works in both themes (this replaced the three copies of `--hex`).
2. **A fixed layer behind the page.** `position: fixed; inset: 0; z-index: -1` (css/style.css:200-210) pins the pattern to the window so it stays still while you scroll, and `pointer-events: none` lets clicks pass through it.
3. **Several masks in one layer.** `body::after` (css/style.css:216) stacks seven masks (two rulers, four crop marks, the plane's side view) in a comma-separated `mask-image` list. `mask-position` and `mask-repeat` are lists in the same order.
4. **`clamp()` for fluid sizing.** `html { font-size: clamp(100%, .8rem + .4vw, 1.25rem) }` (css/style.css:90) is "at least 16px, at most 20px, growing with the window in between".
5. **rem units.** Spacing, widths and small text are in rem (css/style.css:26-42), so changing the one root size scales the whole site. A `@media (max-width: 40em)` rule hides the rulers on phones.

**Exercise:** In Neovim, open css/style.css and find `html { font-size: ... }`. Change the `1.25rem` maximum to `2rem`, reload the home page, and widen the window to see everything grow. Then change `opacity: .8` in `body::before` to `.3` to fade the plane. Undo both with `u`.


## M2d Redesign (cream, Scandinavian, "Editorial")

**Files changed:** css/style.css (rewritten), index.html, builds.html, writing.html, about.html (new shared header with the name as a logo, new classes, no status footer), assets/fonts/ (Newsreader + Hanken Grotesk in, IBM Plex out), docs/PLAN.md. The `design/` folder with the three takes was deleted after you picked A.

**Concepts**
1. **`min()` for a page width.** `.container` (css/style.css:93) is `width: min(100% - 2 * var(--gutter), var(--col))`: "the full window minus a gutter each side, but never wider than 40rem". It uses width instead of padding so the header and footer rules end exactly where the text does.
2. **`clamp()` twice, for two jobs.** The root size (css/style.css:62) makes the whole site grow with the window, and the huge greeting (css/style.css:161) has its own `clamp(3.75rem, 15vw, 7rem)` so "hey there" fills a 1440px screen but still fits a 375px phone.
3. **Small caps for labels.** `.label` (css/style.css:143) uses `font-variant-caps: all-small-caps` plus `letter-spacing`. That one pair of lines is most of the "magazine" look.
4. **`aria-current="page"` as a style hook.** The nav link for the page you are on carries the attribute in the HTML, and `.site-nav a[aria-current="page"]` (css/style.css:135) colors it. Screen readers also announce it, so one attribute does two jobs.
5. **A staggered fade-in with one custom property.** `@keyframes rise` (css/style.css:258) and `.rise` (css/style.css:262) animate opacity and a small slide. Each element sets its own `--i` in the HTML (`style="--i:2"`), and `animation-delay: calc(var(--i) * 110ms)` makes them arrive one after another. The `prefers-reduced-motion` block (css/style.css:268) turns it all off for people who ask their system for less motion.

**Exercise:** In Neovim, open css/style.css and go to line 262 (`:262`). Change `110ms` in the `animation-delay` to `400ms` and reload the home page to see the slow, staggered arrival. Then go to `:46` and change the `--ease` curve to `linear` and compare how it feels. Finally, at `:219`, delete `font-style: italic;` to see the menu hover without the italic. Undo all three with `u`.


## M2d tweak: typed-out "hey there" and a bigger "Now"

**Files changed:** css/style.css, index.html (the `<h1>` and the `--i` numbers), the `?v=` number on all four pages

**Concepts**
1. **Typing with `clip-path` and `steps()`.** `@keyframes type` (css/style.css:191) grows a clip window from the left, and `animation: type 1.2s steps(9)` (css/style.css:177
302) makes it jump one chunk per character instead of sliding smoothly. No JavaScript, and the words stay in the HTML so screen readers read them normally.
2. **A cursor made from a pseudo-element.** `.typed::after` is an empty box with a background color. Its `left` moves from 0 to 100% in the same steps, so it stays at the end of the typed text, and a second animation (`cursor-blink`) makes it blink 6 times and then disappear. One element can run several animations at once, separated by commas.
3. **Waiting your turn with `--i`.** The lead, "Now" line and sections use big `--i` numbers on the home page (index.html), so `calc(var(--i) * 110ms)` delays them until the typing is finished.
4. **Reduced motion.** The block at css/style.css:303 switches the typing and cursor off, so people who ask for less motion simply see "hey there".

**Exercise:** In Neovim, open css/style.css, go to line 177
302 and change `1.2s` to `4s` to see the typing in slow motion. Then change `steps(9)` to `steps(3)` and reload: it types in three big chunks. Finally, at line 206, change `1.2rem` to `2rem` to see the "Now" line grow. Undo with `u`.


## One page: the site becomes just the home page

**Files changed:** index.html (Builds/About/Contents/Elsewhere out, a short About and a "Current project" block in, header links are now X and GitHub), css/style.css (styles for the deleted pages removed, `.project` added), builds.html, about.html, assets/img/placeholder.svg, assets/files/ and work/ deleted, CLAUDE.md, docs/PLAN.md

**Concepts**
1. **Heading levels follow the page outline.** "hey there" is the one `<h1>`, the section labels are `<h2>`, and "Ledger" is an `<h3>` (index.html:46) because it sits inside the "Current project" section. Screen reader users jump between headings, so the levels should nest like an outline, not be picked for their size (the CSS decides the size).
2. **`<article>` for something that stands on its own.** The Ledger block is an `<article class="project">` (index.html:45): it would still make sense if you lifted it out of the page. A second project later would just be a second `<article>`.
3. **`aria-label` on a `<nav>`.** The header links are a `<nav aria-label="Elsewhere">` (index.html:19). A page can have several navs, and the label is how a screen reader tells them apart ("Elsewhere navigation").
4. **The adjacent-sibling selector `+` for spacing.** `.prose p + p` (css/style.css:200) adds space only between two paragraphs that follow each other, so there is never stray space above the first one or below the last one.
5. **Deleting CSS is part of the job.** When the pages went, their styles (`.card`, `.entry`, `.contents`, `.page-header`...) went too. Dead CSS still downloads and confuses you later when you can't tell what's in use.

**Exercise:** In Neovim, open index.html and copy the whole `<article class="project">...</article>` block (put the cursor on line 45, type `V`, press `j` until `</article>` is selected, then `y`). Paste it below with `p`, change "Ledger" to "Local AI" and write your own one-line description. Reload and see the second project appear in the same style without touching the CSS. Undo with `u` (or keep it, if you like it).


## Going live: GitHub Pages, the X card and a favicon

**Files changed:** index.html (new tags in `<head>`, `rel="me"` on the X link), assets/img/og-image.png, assets/img/favicon.svg, assets/img/favicon-32.png (new), assets/img/logo.svg (deleted, it was unused), .nojekyll (new, empty), docs/PLAN.md. The GitHub repo was renamed from "site" to "Joel3407.github.io".

**Concepts**
1. **Open Graph tags build the link preview.** When someone pastes your URL into X, X's server downloads the page and reads the `<meta property="og:...">` tags (index.html:19-26) to build the card: title, description, image. `twitter:card` set to `summary_large_image` (index.html:28) asks for the big wide card. Without these tags, the link shows up as a bare URL.
2. **Absolute vs relative URLs.** On the page itself, `assets/img/favicon.svg` is relative: the browser adds it to the page's address. `og:image` (index.html:23) is absolute (`https://...`) because X's server fetches the image separately and wouldn't know which address to start from.
3. **`<link rel="...">` says how a file relates to the page.** `rel="canonical"` (index.html:10) names the one real address, `rel="icon"` (index.html:13-14) is the favicon, and `type=` lets the browser skip a format it can't use and move on to the next one.
4. **`rel="me"` on a link** (index.html:43) says "the profile on the other end is also me". It costs nothing and ties the site to your X account.
5. **A special repo name.** A repo called `<username>.github.io` is served at the root of `https://<username>.github.io`. The empty `.nojekyll` file tells GitHub to serve the files exactly as they are, without running its Jekyll tool on them first.

**Exercise:** In Neovim, open index.html and go to line 21 (`:21`). Copy the `og:title` line with `yy`, paste it with `p`, and change it into an `og:site_name` tag with the content "Joel Boese". Then pretend a second page exists: in a scratch buffer (`:enew`), write by hand the five og tags (type, url, title, description, image) for `https://joel3407.github.io/ledger.html`, with absolute URLs everywhere. Throw the buffer away with `:bd!`.
