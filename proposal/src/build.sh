#!/bin/bash
# Rebuilds the proposal PDF from proposal.html using headless Chrome.
# Needs: Google Chrome (or Chromium/Edge) and internet access for the Poppins font.
#
#   macOS / Linux:  ./build.sh
#   Windows:        run the same Chrome command from PowerShell, see README.md in this folder's parent.
#
# Output: ../Ascent Networks Proposal - Bay Queue Display Software (rebuilt).pdf
set -e
cd "$(dirname "$0")"

CHROME="${CHROME:-}"
if [ -z "$CHROME" ]; then
  for c in "/Applications/Google Chrome.app/Contents/MacOS/Google Chrome" google-chrome chromium chromium-browser microsoft-edge; do
    if [ -x "$c" ] || command -v "$c" >/dev/null 2>&1; then CHROME="$c"; break; fi
  done
fi
[ -n "$CHROME" ] || { echo "Chrome not found. Set CHROME=/path/to/chrome"; exit 1; }

OUT="$(cd .. && pwd)/Ascent Networks Proposal - Bay Queue Display Software (rebuilt).pdf"
"$CHROME" --headless=new --disable-gpu --no-pdf-header-footer --virtual-time-budget=15000 \
  --print-to-pdf="$OUT" "file://$(pwd)/proposal.html"
echo "Wrote: $OUT"
