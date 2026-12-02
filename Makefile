# `make serve` starts a local preview at http://localhost:8000
# Python's built-in server is enough for a static site: no install needed.
.PHONY: serve
serve:
	python3 -m http.server 8000
