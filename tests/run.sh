#!/usr/bin/env bash
# The "build" check. Azure Pipelines and every pull request run it.
set -euo pipefail
cd "$(dirname "$0")/.."
for f in scripts/*.sh tests/*.sh; do bash -n "$f"; done
scripts/make-feed.sh tests/products.csv | diff - tests/feed-expected.txt
echo "build: all checks passed"
