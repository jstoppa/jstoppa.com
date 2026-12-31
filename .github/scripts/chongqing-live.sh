#!/bin/bash
# Stops the build, so the site stays as it was, if the live Chongqing page is not a released version:
# it must come from the main branch and carry none of the test page's marks.
# Usage: chongqing-live.sh projects/chongqing static/chongqing
set -euo pipefail
stop() { echo "::error::Chongqing live page: $1. Nothing was published."; exit 1; }

git -C "$1" merge-base --is-ancestor HEAD origin/main || stop "this version is not on the main branch"
grep -q 'content="index, follow"' "$2/index.html" || stop "it is hidden from search engines"
if grep -qE 'noindex|TEST|pre:' "$2/index.html"; then stop "it carries the marks of the test page"; fi
echo "Chongqing live page: a released version, without test marks."
