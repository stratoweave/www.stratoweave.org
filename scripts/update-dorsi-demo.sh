#!/usr/bin/env sh
# Build the DORSI webui interactive demo and stage it under static/demo/dorsi/.
#
# Used both locally (for `zola serve` previews) and by CI (which checks out
# dorsi and points DORSI_DIR at it). static/demo/ is gitignored — the demo is
# built fresh on every site deploy, never committed.
#
#   DORSI_DIR  dorsi checkout (default: ../dorsi next to this repo)
set -eu

SITE_DIR="$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)"
DORSI_DIR="${DORSI_DIR:-$SITE_DIR/../dorsi}"
# dorsi builds its demo into build-demo/: build/ is what the dorsi binary embeds
DEMO_OUT="build-demo"
DEST="$SITE_DIR/static/demo/dorsi"

if [ ! -d "$DORSI_DIR/webui" ]; then
    echo "error: no webui/ in DORSI_DIR ($DORSI_DIR) — clone dorsi next to this repo or set DORSI_DIR" >&2
    exit 1
fi

cd "$DORSI_DIR/webui"
bun install --frozen-lockfile
bun run build:demo

if [ ! -f "$DEMO_OUT/index.html" ]; then
    echo "error: $DEMO_OUT/index.html not found after build:demo" >&2
    exit 1
fi

rm -rf "$DEST"
mkdir -p "$(dirname "$DEST")"
cp -R "$DEMO_OUT" "$DEST"

echo "Demo staged in static/demo/dorsi:"
du -sh "$DEST"
find "$DEST" -type f | wc -l
