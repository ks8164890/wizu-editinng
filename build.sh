#!/bin/bash
# Builds the site into dist/. The 14 older videos and their covers are copied from the first portfolio site.
set -euo pipefail
cd "$(dirname "$0")"
OLD=https://wizuonx.vercel.app
rm -rf dist && mkdir dist
cp -r index.html wizu.webp fonts posters videos dist/
get(){ curl -fsSL --retry 3 --max-time 300 "$1" -o "$2"; }
for n in journey love-gill astra showreel wizu-first bocado panjiri seyu tangem just-ten apply4study abc-nutrition jaipur carjack-city; do
  if [ ! -f "videos/$n.mp4" ]; then
    get "$OLD/videos/$n.mp4" "dist/videos/$n.mp4"
    head -c 12 "dist/videos/$n.mp4" | grep -aq ftyp || { echo "$n is not a video"; exit 1; }
  fi
  if get "$OLD/posters/$n.jpg" "/tmp/$n.jpg" && [ "$(head -c 2 /tmp/$n.jpg | od -An -tx1 | tr -d ' \n')" = ffd8 ]; then cp "/tmp/$n.jpg" "dist/posters/$n.jpg"; fi
done
ls -la dist/videos && du -sh dist
