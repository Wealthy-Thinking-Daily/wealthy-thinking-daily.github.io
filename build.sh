#!/bin/sh
# Regenerates the root page and one page per platform from template.html.
# Each copy tags its referral link with utm_source=wtd_<platform>; the wtd_ prefix is the ONLY thing that
# separates this brand from Wired for Wishes in the affiliate dashboard (same ref code), so never drop it.
set -e
cd "$(dirname "$0")"
sed 's/__SRC__/direct/g' template.html > index.html
for p in youtube instagram tiktok x; do
  mkdir -p "$p"
  sed "s/__SRC__/$p/g" template.html > "$p/index.html"
done
