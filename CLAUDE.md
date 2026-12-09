# Joel's personal site

Personal brand site for Joel Boese: builds + writing (on X) + experience + links — a custom link-tree.
The site itself is the resume: the words "resume" and "CV" never appear in anything a visitor sees (visible text, page titles, link text, URLs, file names, anchors).
Full plan and milestones: docs/PLAN.md. Read it before every task.

## Rules
- Plain HTML, CSS, vanilla JS. No frameworks, no npm build step, no CSS libraries, no CDNs except one web-font source if chosen in M2.
- I'm learning web dev. Write clean, well-indented code with short comments explaining WHY on anything non-obvious. Prefer simple, readable solutions over clever ones.
- Semantic HTML (header, main, section, article, nav, footer). Accessible: alt text, labels, visible focus, good contrast.
- One stylesheet: css/style.css, organized top to bottom: variables, reset, base, layout, components, utilities. All colors, fonts and spacing live in CSS custom properties at the top.
- Mobile-first, responsive. Must look right at 375px and 1440px.
- Images in assets/img/, WebP, max 1600px wide, always with width/height attributes and loading="lazy" below the fold.
- No tracking scripts. No embeds from X.
- After each milestone: update the Status in docs/PLAN.md, append to docs/LEARNING.md (below), commit with a clear message, push.
- Ideas that come up mid-build go under "Later" in docs/PLAN.md, not into the current milestone.

## docs/LEARNING.md
After each milestone, add a section: files changed, the 3-5 HTML/CSS concepts used and where they are in the code (file + line), and one small exercise I can do by hand in Neovim to practise it.

## Machines
I work on two Arch-based laptops (Apollo: Omarchy, Neo: Arch + SwayFX), synced through this GitHub repo. Install packages with pacman; if a step needs sudo, give me the command to run instead of running it. Remind me to push at the end of a session.

## Structure
index.html (home: one calm column with a typed "hey there"), builds.html, about.html (About page in my voice), css/style.css, js/main.js (only if needed), assets/img/, assets/files/ (joel-boese.pdf, the downloadable version of about.html), work/ (project pages, later), inbox/ (raw files I drop in, gitignored), scripts/, docs/.

## Syncing between machines (see docs/SYNC.md)
- A SessionStart hook pulls from GitHub. If it prints a SYNC warning, deal with that before editing anything.
- End every session with `bash scripts/sync.sh save "message"` so nothing is left on one laptop.
