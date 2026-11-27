#!/usr/bin/env bash
# Captures the README screenshots from the release web build with headless
# Chrome — no human input. Every state is reached through a deep link
# (?tab=, ?theme=, ?ask=), so no scripted taps are needed.
#   flutter build web --release && tool/capture_web.sh [out-dir]
set -euo pipefail
OUT="${1:-docs/screenshots/web}"
CHROME="${CHROME:-/Applications/Google Chrome.app/Contents/MacOS/Google Chrome}"
PORT=8765
mkdir -p "$OUT"
PROFILE="$(mktemp -d "${TMPDIR:-.}/chrome-profile.XXXXXX")"
python3 -m http.server "$PORT" --directory build/web >/dev/null 2>&1 &
SERVER=$!
trap 'kill $SERVER; rm -rf "$PROFILE"' EXIT
sleep 1

# shot <name> <width> <height> <query>
shot() {
  "$CHROME" --headless=new --use-angle=swiftshader --enable-unsafe-swiftshader --hide-scrollbars \
    --user-data-dir="$PROFILE" --window-size="$2,$3" --force-device-scale-factor=2 --virtual-time-budget=25000 \
    --screenshot="$OUT/$1.png" "http://localhost:$PORT/?$4" >/dev/null 2>&1
  echo "$OUT/$1.png"
}

# Phone layout (headless Chrome's smallest reliable window is 500 px wide).
shot home 500 1000 'tab=home'
shot portfolio 500 1000 'tab=portfolio'
shot software 500 1000 'tab=software'
shot legal 500 1000 'tab=legal'
shot academy 500 1000 'tab=academy'
shot contact 500 1000 'tab=contact'
shot home-light 500 1000 'tab=home&theme=light'
shot portfolio-light 500 1000 'tab=portfolio&theme=light'
shot lab-question 500 1000 'ask=I%20have%20an%20idea%20for%20a%20product'
shot lab-roadmap 500 1000 'ask=I%20want%20to%20modernize%20our%20legacy%20Android%20app'
# Desktop layout.
shot desktop-home 1440 900 'tab=home'
shot desktop-portfolio-light 1440 900 'tab=portfolio&theme=light'
shot desktop-lab 1440 900 'tab=legal&ask=I%27m%20moving%20to%20Costa%20Rica%20and%20need%20residency'
