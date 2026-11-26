#!/bin/sh
# Builds Spotlight from src/: spotlight.html (Claude artifact body) and index.html (GitHub Pages / home-screen app).
# Question banks and the drama script live in src/banks/*.js and are inlined at the /*@@BANKS@@*/ marker.
set -e
cd "$(dirname "$0")"
awk '/\/\*@@BANKS@@\*\//{ system("cat src/banks/bm_bi.js src/banks/pi_sej.js src/banks/sains.js src/banks/story.js"); next } { print }' src/app.html > spotlight.html
{
cat <<'HEAD'
<!doctype html>
<html lang="ms">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width,initial-scale=1,viewport-fit=cover">
<meta name="theme-color" content="#2B0F36">
<meta name="apple-mobile-web-app-capable" content="yes">
<meta name="mobile-web-app-capable" content="yes">
<meta name="apple-mobile-web-app-title" content="Spotlight">
<meta name="apple-mobile-web-app-status-bar-style" content="black-translucent">
<link rel="manifest" href="manifest.webmanifest">
<link rel="apple-touch-icon" href="icon-180.png">
<link rel="icon" type="image/png" href="icon-192.png">
<style>:root{color-scheme:light;padding-top:env(safe-area-inset-top,0px);padding-bottom:env(safe-area-inset-bottom,0px)}body{margin:0;font:14px system-ui,-apple-system,sans-serif}img{max-width:100%}[hidden]{display:none!important}</style>
HEAD
cat spotlight.html
printf '\n</html>\n'
} > index.html
echo "built spotlight.html + index.html"
