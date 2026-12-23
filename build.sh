#!/usr/bin/env bash
# Build the jensng.com site and make the output readable by Caddy.
set -euo pipefail

cd /srv/jensng.com

zola build "$@"

# zola writes with the caller's umask (700/600); Caddy runs as its own user.
find public -type d -exec chmod 755 {} +
find public -type f -exec chmod 644 {} +

echo "Built $(find public -type f | wc -l) files -> /srv/jensng.com/public"
