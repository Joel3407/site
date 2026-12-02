# Site plan

## Decisions
- Stack: hand-written HTML + CSS, vanilla JS only where needed. No build step.
- Hosting: GitHub Pages from a PUBLIC repo named "site", main branch / root. Custom domain added in M4.
- Writing (X, Substack): hand-curated link cards in V1. No X embeds.
- Look (M2): black and white, clean, retro polish: system monospace type, 2px black rules, double-rule dividers, solid offset shadows, links invert on hover. Joel chose one direction to build and tweak, instead of 3 mock-ups.
- No "resume"/"CV" anywhere a visitor sees it: the site is the resume. Long-form page is about.html ("About"), written in first person. Its PDF is assets/files/joel-boese.pdf, offered via a small, quiet "Download as PDF" link.

## Pages
- index.html: a floating menu card centered on the screen (full border + solid shadow on wide screens; full screen on phones), nothing else. Name + one-line "I build X" headline, then the numbered menu: Builds, Writing, About, then Elsewhere: X, Substack, GitHub, Email. Footer.
- builds.html: photo cards (image, title, one line, link): hopper, 3D printers, ledger app, etc.
- writing.html: latest posts (title, source X/Substack, date, link).
- about.html: who I am, what I've built, where I've worked, skills, contact, quiet "Download as PDF" link.
(Changed in M2: the original plan had all of this as sections on one long index.html.)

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

### M3 Content
- Raw material is in inbox/ (photos, CV/work history, notes, links).
- Write scripts/optimize-images.sh (photos to WebP, max 1600px wide) and run it into assets/img/.
- Fill index.html, builds.html, writing.html and about.html with real content, in my voice (story, not CV bullets). Where text is missing or rough, draft it and mark <!-- TODO JOEL -->.
- Generate assets/files/joel-boese.pdf from about.html with headless Chromium.
- List every remaining TODO JOEL before committing.

### M4 Deploy
- Enable GitHub Pages (main / root) with gh; confirm it's live on the github.io URL.
- Ask me for my domain and registrar. Add the CNAME file, give me the exact DNS records (apex + www), wait for me to confirm DNS, then turn on HTTPS.

### M5 Polish
- <title>, meta description, Open Graph + Twitter card tags, 1200x630 og-image.png for every page.
- Favicon (SVG + PNG fallback) matching the design.
- Print stylesheet: about.html prints cleanly on 1-2 Letter pages (this is also what joel-boese.pdf is made from).
- Lighthouse (mobile) on the live URL; fix until all four scores are 95+. Report before/after.

## Later (don't build yet)
- Substack auto-feed: daily GitHub Action reads <name>.substack.com/feed into data/posts.json; Writing section renders the latest few.
- Project pages in work/ (hopper first).
- Cookie-free analytics (Cloudflare Web Analytics).

## Status
- M0 Setup: done (2026-12-02). Public repo github.com/Joel3407/site, branch main.
- M1 Skeleton: done (2026-12-02). index.html + about.html with placeholders, minimal css/style.css, `make serve`.
- M2 Design: done (2026-12-02). One direction (black/white retro) per Joel's notes; home is a floating centered menu card (after M2 feedback); Builds and Writing moved to their own pages. Checked at 375px and 1440px.
