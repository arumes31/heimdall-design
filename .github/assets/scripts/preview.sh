#!/usr/bin/env bash
set -euo pipefail

root="$(cd "$(dirname "$0")/../../.." && pwd)"
out="$root/.github/assets"
browser="${CHROMIUM:-chromium}"
work="$(mktemp -d)"
trap 'rm -rf -- "$work"' EXIT
cp "$root/master-theme/custom.css" "$root/master-theme/custom.js" "$work/"
for mode in before after; do
  style= script=
  if [ "$mode" = after ]; then
    style='<link rel="stylesheet" href="custom.css">'
    script='<script src="custom.js"></script>'
  fi
  cat > "$work/$mode.html" <<HTML
<!doctype html>
<html lang="en"><title>Heimdall fixture</title><meta charset="utf-8">
<style>
body{margin:0;padding:62px;background:#1a222f;color:#eee;font:18px system-ui}
main{max-width:1020px;margin:auto} h1{font-size:38px;line-height:1.2}
p{margin:10px 0 34px}
#sortable{display:grid;grid-template-columns:repeat(3,minmax(0,1fr));gap:20px}
.item{box-sizing:border-box;min-height:110px;border-radius:4px;background:#2c3442}
.item a{display:flex;align-items:center;gap:14px;padding:24px;color:inherit;text-decoration:none}
.item svg{height:42px;width:42px;flex-shrink:0;fill:none;stroke:#84aafa;stroke-width:2}
</style>
$style
<main><header class="appheader"><h1>My dashboard</h1></header>
<p>Six local sample cards. Example layout, not a live installation.</p>
<div id="sortable">
<div class="item"><a href="#"><svg viewBox="0 0 24 24"><path d="M3 5h18v14H3z M6 9h12 M6 13h8"/></svg><span class="title">Notes</span></a></div>
<div class="item"><a href="#"><svg viewBox="0 0 24 24"><path d="M4 4h16v16H4z M4 8h16 M9 11v6 M13 11h4"/></svg><span class="title">Calendar</span></a></div>
<div class="item"><a href="#"><svg viewBox="0 0 24 24"><path d="M3 7l5-3 5 3 8-3v14l-8 3-5-3-5 3z M8 4v14 M13 7v14"/></svg><span class="title">Maps</span></a></div>
<div class="item"><a href="#"><svg viewBox="0 0 24 24"><path d="M4 5h16v14H4z M8 15l4-7 4 7 M10 13h4"/></svg><span class="title">Photos</span></a></div>
<div class="item"><a href="#"><svg viewBox="0 0 24 24"><path d="M3 17h18 M4 14l5-6 4 5 7-8"/></svg><span class="title">Monitor</span></a></div>
<div class="item"><a href="#"><svg viewBox="0 0 24 24"><path d="M3 7h8l2 3h8v9H3z"/></svg><span class="title">Files</span></a></div>
</div></main>
$script
</html>
HTML
  "$browser" --headless --disable-background-networking --disable-dev-shm-usage \
    --no-first-run --no-default-browser-check --window-size=1200,520 \
    --virtual-time-budget=1200 --user-data-dir="$work/chromium" \
    --screenshot="$work/$mode.png" "file://$work/$mode.html"
  ffmpeg -hide_banner -loglevel error -y -i "$work/$mode.png" -quality 84 "$out/preview-$mode.webp"
done
