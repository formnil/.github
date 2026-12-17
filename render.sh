#!/bin/sh
set -eu
cd "$(dirname "$0")/profile"
rsvg-convert -w 2400 formnil.svg > formnil.png
# Keep the legacy dark URL on the same porcelain artwork.
cp formnil.png formnil-dark.png
python3 ../render-motion.py
rsvg-convert avatar.svg > avatar.png
