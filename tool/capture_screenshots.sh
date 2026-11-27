#!/usr/bin/env bash
# Captures the screenshot set on an iOS simulator — no human input.
#   tool/capture_screenshots.sh <simulator-udid> [out-dir]
# integration_test/screenshots_test.dart prints `SHOT <name> <epoch-ms>` while it
# holds each state still; this loop reads that output live and takes a native
# screenshot the moment each line appears.
set -euo pipefail
DEVICE="${1:?usage: capture_screenshots.sh <simulator-udid> [out-dir]}"
OUT="${2:-docs/screenshots/ios}"
mkdir -p "$OUT"
flutter test integration_test/screenshots_test.dart -d "$DEVICE" 2>&1 | while IFS= read -r line; do
  echo "$line"
  if [[ "$line" =~ SHOT\ ([a-z0-9-]+)\ [0-9]+ ]]; then
    name="${BASH_REMATCH[1]}"
    [[ "$name" == start || "$name" == end ]] && continue
    xcrun simctl io "$DEVICE" screenshot --type=png "$OUT/$name.png" >/dev/null 2>&1 && echo "  -> $OUT/$name.png"
  fi
done
