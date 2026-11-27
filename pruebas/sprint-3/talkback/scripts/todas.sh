#!/bin/bash
# Recorre HU01..HU08
cd "$(dirname "$0")"
for p in "HU01 -" "HU02 albums/100" "HU03 artists_tab" "HU04 artists/BAND/101" "HU05 collectors_tab" "HU06 collectors/100" "HU07 create_album" "HU08 albums/100/tracks/new"; do
  set -- $p; echo "##### $1 ($2)"; bash ./hu.sh $1 $2 2>&1 | cut -c1-300
done
