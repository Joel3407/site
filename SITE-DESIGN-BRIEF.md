# Site design brief — "Japan tech, simple"

Drop this file into the website repo (as `DESIGN.md`, or reference it from that repo's `CLAUDE.md`).
It tells Claude Code how to restyle the site. It was exported from Joel's Ledger app, which uses the same look.

## Task for Claude Code
Restyle this website to follow the design below. Rules:
- **Change styling only.** Keep all content, copy, URLs, page structure and HTML semantics.
- Keep the current stack. No framework, no Node build step, and no new dependencies unless I approve.
- Self-host the fonts (IBM Plex Sans + Mono, SIL OFL). Don't load them from a CDN.
- Support both themes (Silver and Night) and follow `prefers-color-scheme`.
- Keep it fast, accessible (contrast, visible focus, keyboard use) and responsive.
- If something here conflicts with the existing site or is ambiguous, stop and ask. Don't guess.
- Read the whole site first, then propose a short plan. Work one page at a time and show me the result.

## Direction
**A plain, fast website dressed as a 90s Japanese consumer-electronics spec sheet.**
It is text, hard lines, tables and simple buttons, square everywhere. Labels are spaced-out uppercase mono.
Things invert on hover. The colours are silver, orange and cyan.

**Never use:** rounded corners, drop shadows, gradients, bevels, glassmorphism, blur, emoji as decoration, stock
illustrations or real company logos. Every border-radius is `0`. Every line is 1px. Marks and icons are original:
1.5px line icons in the text colour, or small solid squares.

## Tokens (copy as-is)
```css
@font-face { font-family: "Plex Sans"; font-weight: 400;     font-display: swap; src: url("fonts/ibm-plex-sans-latin-400-normal.woff2") format("woff2"); }
@font-face { font-family: "Plex Sans"; font-weight: 600 700; font-display: swap; src: url("fonts/ibm-plex-sans-latin-600-normal.woff2") format("woff2"); }
@font-face { font-family: "Plex Mono"; font-weight: 400;     font-display: swap; src: url("fonts/ibm-plex-mono-latin-400-normal.woff2") format("woff2"); }
@font-face { font-family: "Plex Mono"; font-weight: 600 700; font-display: swap; src: url("fonts/ibm-plex-mono-latin-600-normal.woff2") format("woff2"); }

:root {
  --fs: 14px;            /* base size; 16px is fine for long reading */
  --gap: 8px;
  --pad: 12px;
  --btn-h: 34px;
  --btn-px: 14px;
  --input-h: 34px;
  --fast: .1s;
  --font: "Plex Sans", "Noto Sans CJK JP", system-ui, sans-serif;
  --mono: "Plex Mono", "Noto Sans Mono CJK JP", ui-monospace, "DejaVu Sans Mono", monospace;
}

/* Silver (light) — default */
:root, [data-theme="silver"] {
  color-scheme: light;
  --bg: #e6e6e2; --panel: #f5f5f2; --field: #fbfbf9;
  --ink: #161616; --muted: #5c5c57; --disabled: #9c9c95;
  --line: #c4c4bd; --row-alt: #f0f0ec; --hover: #e3e3dd;
  --orange: #ff5f1f; --on-orange: #161616; --cyan: #0096b8; --amber: #c97f00;
  --select: #161616; --select-text: #ffffff;
  --link: #00708a;
  --warn-bg: #ffe6c2; --info-bg: #dcecee; --error-bg: #f8d7d1;
}
/* Night (dark) */
[data-theme="night"] {
  color-scheme: dark;
  --bg: #111214; --panel: #1a1b1e; --field: #141517;
  --ink: #e4e4de; --muted: #9a9b96; --disabled: #5c5e62;
  --line: #2c2e32; --row-alt: #18191c; --hover: #24262a;
  --orange: #ff7a2e; --on-orange: #111214; --cyan: #3cc4e0; --amber: #f0b040;
  --select: #3cc4e0; --select-text: #0c1416;
  --link: #6fd4ea;
  --warn-bg: #3a2a14; --info-bg: #14292e; --error-bg: #3d1c18;
}
/* Follow the OS unless the visitor picked a theme */
@media (prefers-color-scheme: dark) {
  :root:not([data-theme="silver"]) { /* repeat the Night values here */ }
}

* { box-sizing: border-box; border-radius: 0; }
body { margin: 0; background: var(--bg); color: var(--ink); font: var(--fs)/1.5 var(--font); -webkit-font-smoothing: antialiased; }
a { color: var(--link); text-underline-offset: .18em; }
p a:hover { background: var(--ink); color: var(--bg); text-decoration: none; }   /* links invert on hover */
::selection { background: var(--orange); color: var(--on-orange); }
:focus-visible { outline: 2px solid var(--cyan); outline-offset: -2px; }
code, kbd { font: 12px var(--mono); }
```
Fonts live in `static/vendor/fonts/` in the Ledger repo (`ibm-plex-{sans,mono}-latin-{400,600}-normal.woff2`).
Copy them and the two `LICENSE-ibm-plex-*.txt` files next to them.

## Colour use
- **Silver/Night** is the surface. Page = `--bg`, cards and panels = `--panel`, inputs = `--field`.
- **Orange** is the single accent: primary button fill, active-page underline, text selection, small marker squares.
  Use it sparingly, as a mark and not as a surface.
- **Cyan** is for focus rings, links, selected state and thin decorative stripes.
- **Status colours** are used only when they mean something: amber for pending, green for done, red for error.
- Body text is `--ink`. Secondary text and labels are `--muted`. Don't use any other greys.

## Type
- **IBM Plex Sans** for headings and body. Weights are 400 and 600 only.
- **IBM Plex Mono** for labels, nav group names, dates, codes, numbers, tags and the footer line.
  Mono labels are **uppercase, 11–12px, with letter-spacing of about `.12em`**, in `--muted`. This is the signature detail.
- Numbers and dates are mono, tabular (`font-variant-numeric: tabular-nums`).
- Japanese accents (e.g. `取引`, `作品`, `連絡`) use the system Noto CJK font. They work as small secondary labels next to
  an English title. They are decoration, not translation. Keep them short and correct, and ask me before adding any.
- Headings are plain, large and left-aligned, with no ornament.

## Signature motifs
1. **Header.** A single row with a small solid orange square and the site name in bold mono caps. Page links are plain
   text, grouped under tiny mono labels if there are many. The active page is bold with a 2px orange underline.
2. **Spec strip** under the header, 28px high and one line. It holds a page code (`SITE-01`, `SITE-02`, …), the page
   title, an optional Japanese label, two short stripes (orange and cyan, about 24×4px) and an optional action on the
   right. Each page gets a stable code.
3. **Sections.** A 1–2px `--ink` rule on top, then a small mono uppercase label, then content. Don't put boxes inside
   boxes. Separate things with rules and space.
4. **Buttons.** Square, 1px `--ink` border, transparent fill, mono or sans 13–14px. **Hover inverts**
   (`background: var(--ink); color: var(--bg)`). Primary = orange fill, `--on-orange` text, same 1px ink border.
5. **Inputs.** 1px `--line` border on `--field`. Focus = 2px cyan outline.
6. **Tables and lists.** Mono uppercase column headings over a 1px ink rule, 1px `--line` row separators, about 31px
   rows, numbers right-aligned. Selected row = filled with `--select`.
7. **Status line footer.** One line of mono uppercase text in `--muted`, such as
   `■ ONLINE · LAST UPDATED DEC 06 2026 · VANCOUVER · ● READY`. Use real facts only (last update, location, build).
8. **Tags and badges.** 1px border, mono uppercase 11px, square. No pill shapes.
9. **Images.** Square-cornered with a 1px `--line` border. Optional small mono caption underneath, like `FIG. 03`.
10. **Motion.** Almost none. Hover transitions are `var(--fast)` at most. Respect `prefers-reduced-motion`.

## Layout
- Plain document flow. Content width is about 70–80ch for prose and up to about 1100px for grids and tables.
- Spacing is a multiple of 4px (the base unit is `--gap: 8px`, with `--pad: 12px` inside blocks).
- Mobile: the same look, with one column, the header wrapping onto two lines, and tables scrolling horizontally.
- A "plain website" feel comes first. The spec-sheet details are seasoning, so if a page feels busy, remove decoration
  before removing content.

## Checklist before calling a page done
- [ ] No `border-radius`, `box-shadow`, `text-shadow`, gradient or `backdrop-filter` anywhere.
- [ ] Both themes look right, and text contrast is at least 4.5:1.
- [ ] Every interactive element has a visible cyan focus ring and works with the keyboard.
- [ ] Mono uppercase labels are used for metadata only, not for body text.
- [ ] Orange appears as an accent only.
- [ ] Fonts are self-hosted and the page works offline.
- [ ] Content, URLs and SEO tags are unchanged.
