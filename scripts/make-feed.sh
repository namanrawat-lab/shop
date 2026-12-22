#!/usr/bin/env bash
# Builds the Google Shopping feed: one line per product, price including 18% GST.
# Usage: scripts/make-feed.sh products.csv   (columns: sku,name,price in paise before GST)
set -euo pipefail
[ -f "${1:-}" ] || { echo "Usage: scripts/make-feed.sh products.csv" >&2; exit 1; }
awk -F, 'NR > 1 {
  paise = int(($3 * 118 + 50) / 100)   # add 18% GST
  printf "%s,%d.%02d\n", $1, paise / 100, paise % 100
}' "$1"
# Merchant Center downloads the feed every night at 02:00 from the pipeline's artifact.
