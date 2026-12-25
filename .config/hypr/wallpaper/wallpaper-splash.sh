set -e

WALL="$HOME/Pictures/Wallpapers/minimalreal.png"
OUT="/tmp/wall-splash.png"
SPLASH="What have you become. A monster?"

FONT=$(fc-match -f '%{file}' monospace)

magick "$WALL" \
  -gravity South \
  -font "$FONT" \
  -pointsize 12 \
  -fill "rgba(255,255,255,0.55)" \
  -annotate +0+60 "$SPLASH" \
  "$OUT"

killall swaybg 2>/dev/null || true
nohup swaybg -i "$OUT" -m fill >/dev/null 2>&1 & disown
