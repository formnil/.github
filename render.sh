#!/bin/sh
set -eu
cd "$(dirname "$0")/profile"
rsvg-convert -w 2400 formnil.svg > formnil.png
sed 's/#f7f7f4/#151619/g; s/fill="#151619" font-weight/fill="#f7f7f4" font-weight/g; s/#e64b20/#ff6337/g' formnil.svg | rsvg-convert -w 2400 > formnil-dark.png
rsvg-convert avatar.svg > avatar.png
