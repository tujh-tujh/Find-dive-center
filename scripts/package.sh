#!/bin/sh
# Builds dist/dive-shop-finder.zip for upload to claude.ai (Skills section of Claude settings).
# The zip contains the folder dive-shop-finder/ with SKILL.md inside it.
set -eu
cd "$(dirname "$0")/.."
mkdir -p dist
rm -f dist/dive-shop-finder.zip
(cd skills && zip -rq ../dist/dive-shop-finder.zip dive-shop-finder -x '*/profile.md' -x '*/.DS_Store')
echo "Built dist/dive-shop-finder.zip"
