#!/bin/sh
# Builds the link preview images and the iPhone home screen icon.
# Run it after changing the name, title or numbers in the templates:
# ./scripts/build-images.sh
set -eu
cd "$(dirname "$0")/.."

CHROME="${CHROME:-/Applications/Google Chrome.app/Contents/MacOS/Google Chrome}"
mkdir -p assets

shot() {
  "$CHROME" --headless --disable-gpu --hide-scrollbars --force-device-scale-factor=1 \
    --window-size="$2" --screenshot="$PWD/$3" "file://$PWD/$1" 2>/dev/null
  echo "Wrote $3"
}

shot "scripts/templates/og.html?lang=en" 1200,630 assets/og-en.png
shot "scripts/templates/og.html?lang=es" 1200,630 assets/og-es.png
shot scripts/templates/touch-icon.html 180,180 apple-touch-icon.png
