# `make serve` starts a local preview at http://localhost:8000
# Python's built-in server is enough for a static site: no install needed.
.PHONY: serve serve-tailnet
serve:
	python3 -m http.server 8000

# `make serve-tailnet` serves on this machine's Tailscale address only,
# so the other laptop can open http://<this-machine>:8000 (e.g. http://neo:8000)
# while the home Wi-Fi can't. `$$` makes Make hand `$(...)` to the shell.
serve-tailnet:
	python3 -m http.server 8000 --bind $$(tailscale ip -4)
