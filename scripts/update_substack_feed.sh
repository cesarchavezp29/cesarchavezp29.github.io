#!/usr/bin/env bash
# Refresh the saved copy of the Substack feed used by the Writing page when
# Substack refuses requests from GitHub's build servers. Run from the repo root.
set -euo pipefail
curl -sf -A "cesarchavezp29-site/1.0" https://carloschavezp29.substack.com/feed -o assets/substack/feed.xml
echo "Saved $(grep -c '<item>' assets/substack/feed.xml) items to assets/substack/feed.xml"
