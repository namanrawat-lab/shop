#!/usr/bin/env bash
# Deploys the shop on a web server. The pipeline runs it after every build.
# "--check" runs only the safety checks, so you can try it anywhere.
set -euo pipefail
cd "$(dirname "$0")/.."
if grep -n "$(printf '\t')" config/sync/*.yml; then
  echo "Deploy stopped: config/sync has tab characters, and YAML allows spaces only." >&2
  exit 1
fi
echo "Checks passed."
[ "${1:-}" = --check ] && exit 0
echo "Deploying $(git describe --tags --always)"
composer install --no-dev --optimize-autoloader
vendor/bin/drush deploy -y
