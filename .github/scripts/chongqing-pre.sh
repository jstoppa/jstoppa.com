#!/bin/bash
# Turns a copy of the Chongqing page into the test page: marked as such, hidden from search engines,
# and with its own saved settings, so a crash there does not lower the graphics of the live page.
# Usage: chongqing-pre.sh static/chongqing-pre
set -euo pipefail
page="$1/index.html"

read -r -d '' head <<'HTML' || true
<meta name="robots" content="noindex, nofollow">
<style>header h1::after,#begin h2::after{content:"TEST";margin-left:.4em;padding:.1em .35em;border-radius:3px;background:#d9a441;color:#14201d;font-size:.55em;vertical-align:middle}</style>
<script>for(const k of ['getItem','setItem','removeItem']){const f=Storage.prototype[k];Storage.prototype[k]=function(n,...a){return f.call(this,'pre:'+n,...a);};}</script>
HTML

HEAD="$head" perl -0pi -e '
  s/<meta name="robots"[^>]*>\n?//g; s/<link rel="canonical"[^>]*>\n?//g; s/<script type="application\/ld\+json">.*?<\/script>\n?//gs;
  s/<title>/<title>TEST: /; s/(<meta charset="utf-8">)/$1\n$ENV{HEAD}/;' "$page"

# never publish a test page that search engines could list
grep -q 'content="noindex, nofollow"' "$page"
if grep -q 'content="index, follow"' "$page"; then exit 1; fi
