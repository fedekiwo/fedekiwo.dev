#!/bin/sh
# Builds the CV PDFs from the site pages, using their print styles.
# Run it after changing the page content: ./scripts/build-cv.sh
set -eu
cd "$(dirname "$0")/.."

CHROME="${CHROME:-/Applications/Google Chrome.app/Contents/MacOS/Google Chrome}"
mkdir -p cv

build() {
  "$CHROME" --headless --disable-gpu --no-pdf-header-footer \
    --print-to-pdf="$PWD/$2" "file://$PWD/$1" 2>/dev/null
  echo "Wrote $2"
}

build index.html cv/Federico-Kiwowicz-CV.pdf
build es/index.html cv/Federico-Kiwowicz-CV-ES.pdf
