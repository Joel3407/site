# Site plan

## Decisions
- One page (decided 2026-12-10): the whole site is index.html. No sub-pages: builds.html, about.html and writing.html are gone, and so is the PDF. The only outside links are X and GitHub (no Email). The About is a short section on the home page. The one project shown is Ledger, with a short description. The Editorial look stays as it is.
- Stack: hand-written HTML + CSS, vanilla JS only where needed. No build step.
- Hosting: GitHub Pages from the PUBLIC repo "Joel3407.github.io" (renamed from "site" on 2026-12-11 so the address has no /site on the end), main branch / root. Live at https://joel3407.github.io. A custom domain can come later (see Later).
- Writing: no Writing page for now (decided 2026-12-10). The header has an "X" link and the home Elsewhere row has X, both going to Joel's X profile; the home Contents list is just Builds and About. No X embeds. Substack waits; a Writing page comes back with it (see Later).
- Projects: Ledger is the one project shown ("Current project" block on the home page). Update it when the focus changes.
- Look (M2): black and white, clean, retro polish. Joel chose one direction to build and tweak, instead of 3 mock-ups.
- Look (M2d, current): "Editorial", chosen by Joel from three takes (A, B, C) on 2026-12-09. Cream/Scandinavian: warm paper (#F3EEE4), warm near-black ink, one forest-green accent (#46634D), hairline rules, lots of air, one narrow 40rem column. Newsreader (serif) for big words and stories, Hanken Grotesk (sans) for small labels and menus. Self-hosted in assets/fonts/. Light theme only: no dark mode. No background pattern. Replaces the M2b "Japan tech" look, its Plex fonts, the plane-sketch background and the Night theme. Sizes are in rem with a fluid root size (from M2c).
- Name: "Joel Boese" is the logo (a serif wordmark in the header of every page). The home page's big headline is just "hey there", so the name isn't shouted twice.
- Motion (M2d): calm. A slow fade-and-rise when a page loads, staggered with a `--i` custom property, plus gentle hover states. No snap scrolling, no slide-ins, no page transitions. All of it is off under "reduce motion". No JavaScript.
- Taken from Takes B and C, for possible later use: B's photo-led tiles (for builds with real photos), C's hand-drawn line.
- No "resume"/"CV" anywhere a visitor sees it: the site is the resume. The About is a short first-person section on the home page.

## Page
- index.html, the only page: header with the "Joel Boese" logo and X / GitHub links. Then a big typed "hey there", the one-line tagline, a short About, a "Current project" block (Ledger + one line), and a plain "© 2026 Joel Boese" footer.
(History: M2 split the site into Builds / Writing / About pages; on 2026-12-10 it went back to one page.)

## Milestones

### M0 Setup
git init (if needed), .gitignore with inbox/, create PUBLIC GitHub repo "site" with gh, commit, push. Then tell me the one command to clone it on my other laptop.

### M1 Skeleton
- index.html with every section above, placeholder content (3 build cards, 4 post cards, 3 roles).
- about.html: About page (who I am, what I've built, experience, skills) in first person with placeholders, "← Home" link, and a small "Download as PDF" link to assets/files/joel-boese.pdf. (Originally built as resume.html; renamed after M1.)
- Minimal CSS only: readable type and spacing, nothing decorative.
- A one-line way to run a local server on port 8000 (Makefile `make serve` or a script); tell me how to use it.
- Before committing, walk me through the file tree and HTML outline in plain words.

### M2 Design
- Build 3 genuinely different directions (type, color, layout, mood — not color swaps) as design/a.html, design/b.html, design/c.html, each a full copy of index.html with its own inline <style>. Avoid generic template looks.
- Ask me for taste notes first if I haven't given any.
- Describe each in one line, then STOP and let me pick. Don't pick for me.
- After I pick: move the styles into css/style.css per CLAUDE.md, apply to index.html and about.html, delete design/, check 375px and 1440px.

### M2c Background and aesthetic tweaks (replaced by M2d)
The plane-sketch background and the spec-sheet look were replaced in M2d. Fluid rem scaling was kept. The tweak ideas that are still open went to "Later".

### M2d Redesign: cream / Scandinavian (done)
Joel wanted the brand to feel aesthetic rather than "tech". Built three takes (A Editorial, B Gallery, C Linen and oak) as design/a.html, b.html, c.html. Joel picked A and asked for "hey there" instead of his name as the headline, with the name as the logo. Applied to all four pages, then design/ and the Plex fonts were deleted.
Still open (small): Joel's further tweaks after living with it; 375px/1440px were checked on all four pages, keyboard focus rings and text contrast (all at least 4.97:1) were checked, and "resume"/"CV" appear nowhere.

### M3 Content
- Raw material is in inbox/ (photos, CV/work history, notes, links).
- Write scripts/optimize-images.sh (photos to WebP, max 1600px wide) and run it into assets/img/.
- Fill index.html with real content, in my voice (story, not CV bullets). Where text is missing or rough, draft it and mark <!-- TODO JOEL -->.
- List every remaining TODO JOEL before committing.

### M4 Deploy
- Enable GitHub Pages (main / root) with gh; confirm it's live on the github.io URL.
- Ask me for my domain and registrar. Add the CNAME file, give me the exact DNS records (apex + www), wait for me to confirm DNS, then turn on HTTPS.

### M5 Polish
- <title>, meta description, Open Graph + Twitter card tags, 1200x630 og-image.png for the page.
- Favicon (SVG + PNG fallback) matching the design.
- Lighthouse (mobile) on the live URL; fix until all four scores are 95+. Report before/after.

## Later (don't build yet)
- A Writing page again, once Substack is ready (it was deleted in favor of an X link). Use the Substack auto-feed below.
- Ideas floated in M2c, not used in M2d: a Japanese accent label such as 作品 for Builds, a theme toggle button (only if a dark mode ever comes back), a "latest post" line on the home page.
- Photo-led build tiles (from take B) once there are real photos.
- Substack auto-feed: daily GitHub Action reads <name>.substack.com/feed into data/posts.json; Writing section renders the latest few.
- Project pages (hopper first), only if sub-pages come back.
- Other builds (local AI, hopper, 3D printers) and a longer About, if the single page ever grows.
- Cookie-free analytics (Cloudflare Web Analytics).
- Custom domain (the second half of M4): buy one, add a CNAME file, DNS records, HTTPS.
- The rest of M5: a Lighthouse (mobile) pass on the live URL, all four scores 95+.

## Status
- M0 Setup: done (2026-12-02). Public repo github.com/Joel3407/site, branch main.
- M1 Skeleton: done (2026-12-02). index.html + about.html with placeholders, minimal css/style.css, `make serve`.
- M2 Design: done (2026-12-02). One direction (black/white retro) per Joel's notes; home is a floating centered menu card (after M2 feedback); Builds and Writing moved to their own pages. Checked at 375px and 1440px.
- M2b Design refresh: done (2026-12-06), merged to main. "Japan tech, simple" look on all four pages, hexagon background, three-section scrolling home page, slide-in and page transitions. Added a "Builds: Locally hosted AI" card and filled the About page from Joel's notes.
- M2c Background and scaling: done (2026-12-07). Joel tried three backgrounds and chose C, the "spec frame", then swapped its dot field for an original plane sketch (top view + side view) after the dots felt too busy; edge rulers and corner crop marks stay. Whole site now sizes in rem with a fluid root size, so it scales from phone to big monitor. Joel's own aesthetic tweaks: still to come after he has used the site.
- M2d Redesign: done (2026-12-09). Cream "Editorial" look (take A) on all four pages; the name is the logo and the home headline is "hey there". Light theme only. Old spec-sheet look, Plex fonts, background and Night theme removed. Next: M3 Content (Joel fills docs/CONTENT-NOTES.md and drops photos in inbox/).
- Content pass 1 (2026-12-10): deleted writing.html, X link in the header and Writing link on the home page (X URL still a TODO JOEL), Substack removed, Now line and Builds order changed to Ledger (current) then local AI (next).
- One-page simplification (2026-12-10): builds.html and about.html deleted, About and Ledger now on the home page, links cut to X and GitHub. Look unchanged. X link added later the same day (x.com/Joel43_07).
- Removed the "Now" line (2026-12-10): it repeated the Ledger block.
- M4 Deploy, github.io part (2026-12-11): repo renamed to Joel3407.github.io, which switched Pages on (main / root). Live at https://joel3407.github.io. Added .nojekyll. Custom domain moved to Later.
- M5 Polish, sharing part (2026-12-11): Open Graph + X card tags, a 1200x630 og-image.png in the Editorial look, canonical link, a green "J" favicon (SVG + 32px PNG), rel="me" on the X link. The unused old logo.svg was deleted. Lighthouse pass moved to Later.
