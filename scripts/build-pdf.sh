#!/bin/sh
# Rebuild Toth_Bence_CV.pdf from index.html with headless Chrome.
set -e
cd "$(dirname "$0")/.."
CHROME="${CHROME:-/Applications/Google Chrome.app/Contents/MacOS/Google Chrome}"
"$CHROME" --headless=new --disable-gpu --no-pdf-header-footer \
  --print-to-pdf="$PWD/Toth_Bence_CV.pdf" "file://$PWD/index.html"
