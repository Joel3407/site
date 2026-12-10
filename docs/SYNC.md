# Working across machines

GitHub holds the code. Neo (ThinkPad) holds the only real ledger database.

## Every session
- Start: opening `claude` in the repo pulls automatically. Without Claude: `bash scripts/sync.sh start`
- Leave: `bash scripts/sync.sh save "what I did"`. Do this before closing the lid.

## Rules
- Never put a repo or `data/ledger.db` in ~/Sync. Syncthing only carries backup snapshots.
- Real bookkeeping happens only on Neo's copy. Other machines use scratch data.
- `.env` is per machine and never committed.
- Pulls snapshot `data/ledger.db` into `data/pre-pull/` first (last 10 kept), because new code can migrate it.

## New machine
    sudo pacman -S --needed git github-cli uv pango
    gh auth login
    gh repo clone Joel3407/ledger ~/ledger
    gh repo clone Joel3407/site ~/site
    cd ~/ledger && uv sync && cp .env.example .env   # add API key

## From anything else
- Real books: on Neo run `tailscale serve --bg 8420` once, keep `uv run ledger` running, open the https address it prints from any device on your tailnet.
- Build on Neo from a phone or browser: in the repo run
  `systemd-inhibit --what=sleep:handle-lid-switch claude remote-control`
- Preview the site from the other laptop: on Neo run `make serve-tailnet` (in a spare tmux window), then open http://neo:8000 on Apollo. Edit on Neo, refresh on Apollo: no git sync needed.
- Neo off: claude.ai/code works from the GitHub repo. Merge its branch on GitHub; the next start pulls it.
