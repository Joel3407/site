# Site plan

## Decisions
- Stack: hand-written HTML + CSS, vanilla JS only where needed. No build step.
- Hosting: GitHub Pages from a PUBLIC repo named "site", main branch / root. Custom domain added in M4.
- Writing (X, Substack): hand-curated link cards in V1. No X embeds.
- Look: chosen in M2 from 3 mocked-up directions.

## index.html, top to bottom
1. Hero: name, one-line "I build X" headline, photo
2. Primary links: X, Substack, GitHub, email
3. Builds: photo cards (image, title, one line, link) — hopper, 3D printers, ledger app, etc.
4. Writing: latest post cards (title, source X/Substack, date, link)
5. Resume snapshot: recent roles + skills, link to resume.html
6. Footer / contact

## Milestones

### M0 Setup
git init (if needed), .gitignore with inbox/, create PUBLIC GitHub repo "site" with gh, commit, push. Then tell me the one command to clone it on my other laptop.

### M1 Skeleton
- index.html with every section above, placeholder content (3 build cards, 4 post cards, 3 roles).
- resume.html: full resume layout with placeholders and a "Download PDF" link to assets/files/resume.pdf.
- Minimal CSS only: readable type and spacing, nothing decorative.
- A one-line way to run a local server on port 8000 (Makefile `make serve` or a script); tell me how to use it.
- Before committing, walk me through the file tree and HTML outline in plain words.

### M2 Design
- Build 3 genuinely different directions (type, color, layout, mood — not color swaps) as design/a.html, design/b.html, design/c.html, each a full copy of index.html with its own inline <style>. Avoid generic template looks.
- Ask me for taste notes first if I haven't given any.
- Describe each in one line, then STOP and let me pick. Don't pick for me.
- After I pick: move the styles into css/style.css per CLAUDE.md, apply to index.html and resume.html, delete design/, check 375px and 1440px.

### M3 Content
- Raw material is in inbox/ (photos, resume, notes, links).
- Write scripts/optimize-images.sh (photos to WebP, max 1600px wide) and run it into assets/img/.
- Fill index.html and resume.html with real content. Where text is missing or rough, draft it and mark <!-- TODO JOEL -->.
- Generate assets/files/resume.pdf from resume.html with headless Chromium.
- List every remaining TODO JOEL before committing.

### M4 Deploy
- Enable GitHub Pages (main / root) with gh; confirm it's live on the github.io URL.
- Ask me for my domain and registrar. Add the CNAME file, give me the exact DNS records (apex + www), wait for me to confirm DNS, then turn on HTTPS.

### M5 Polish
- <title>, meta description, Open Graph + Twitter card tags, 1200x630 og-image.png for both pages.
- Favicon (SVG + PNG fallback) matching the design.
- Print stylesheet: resume.html prints cleanly on 1-2 Letter pages.
- Lighthouse (mobile) on the live URL; fix until all four scores are 95+. Report before/after.

## Later (don't build yet)
- Substack auto-feed: daily GitHub Action reads <name>.substack.com/feed into data/posts.json; Writing section renders the latest few.
- Project pages in work/ (hopper first).
- Cookie-free analytics (Cloudflare Web Analytics).

## Status
- M0 Setup: done (2026-12-02). Public repo github.com/Joel3407/site, branch main.
- M1 Skeleton: done (2026-12-02). index.html + resume.html with placeholders, minimal css/style.css, `make serve`.
