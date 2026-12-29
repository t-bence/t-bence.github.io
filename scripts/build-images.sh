#!/bin/sh
# Rebuild the LinkedIn / Open Graph preview image and the PNG icon with headless Chrome.
set -e
cd "$(dirname "$0")/.."
CHROME="${CHROME:-/Applications/Google Chrome.app/Contents/MacOS/Google Chrome}"
"$CHROME" --headless=new --disable-gpu --hide-scrollbars --window-size=1200,630 \
  --screenshot="$PWD/img/og-image.png" "file://$PWD/scripts/og-image.html"
"$CHROME" --headless=new --disable-gpu --hide-scrollbars --window-size=512,512 \
  --screenshot="$PWD/img/apple-touch-icon.png" "file://$PWD/img/favicon.svg"
sips -z 180 180 "$PWD/img/apple-touch-icon.png" >/dev/null
