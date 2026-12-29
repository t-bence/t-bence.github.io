#!/bin/sh
# Rebuild the CV PDF from cv.html with headless Chrome.
set -e
cd "$(dirname "$0")/.."
CHROME="${CHROME:-/Applications/Google Chrome.app/Contents/MacOS/Google Chrome}"
"$CHROME" --headless=new --disable-gpu --no-pdf-header-footer \
  --print-to-pdf="$PWD/Bence_Toth_Databricks_Trainer_CV.pdf" "file://$PWD/cv.html"
