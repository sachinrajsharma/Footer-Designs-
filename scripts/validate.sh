#!/usr/bin/env bash
# Verifies that every footer folder follows the project conventions.
set -euo pipefail

cd "$(dirname "$0")/.."
status=0

for dir in footers/*/; do
  name="${dir%/}"
  for file in index.html style.css; do
    if [[ ! -f "$dir$file" ]]; then
      echo "::error::$name is missing $file"; status=1
    fi
  done
  [[ -f "$dir/index.html" ]] || continue
  grep -qi '<!DOCTYPE html>' "$dir/index.html" || { echo "::error::$name/index.html lacks a doctype"; status=1; }
  grep -qi '<html lang=' "$dir/index.html"       || { echo "::error::$name/index.html lacks a lang attribute"; status=1; }
  grep -q 'style.css' "$dir/index.html"          || { echo "::error::$name/index.html does not link style.css"; status=1; }
  grep -qi '<script' "$dir/index.html"           && { echo "::warning::$name uses <script>; footers should be dependency-free"; }
  grep -qiE 'https?://(fonts|cdn|unpkg|cdnjs)' "$dir"* && { echo "::error::$name loads an external resource"; status=1; }
  [[ -f "docs/screenshots/$(basename "$name").png" ]] || { echo "::error::$name has no screenshot in docs/screenshots"; status=1; }
done

if [[ $status -eq 0 ]]; then echo "All footers passed validation."; fi
exit $status
