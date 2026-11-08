#!/usr/bin/env bash
# Builds the web app from the newest commit on $SOURCE's main into <site>.
set -euo pipefail
site="${1:?site directory required}"

wanted="$(gh api "repos/$SOURCE/commits/main" --jq .sha)"
test -n "$wanted"
echo "wanted: $wanted"

if [ -n "${PAGE_URL:-}" ] && [ "${FORCE:-false}" != true ]; then
  live="$(curl -fsSL --max-time 20 "$PAGE_URL/source-commit.txt" 2>/dev/null || true)"
  if [ "$live" = "$wanted" ]; then
    echo "$wanted is already live"
    echo "changed=false" >>"$GITHUB_OUTPUT"
    exit 0
  fi
fi

src="$(mktemp -d)"
git clone --quiet --filter=blob:none "https://github.com/$SOURCE.git" "$src"
git -C "$src" checkout --quiet "$wanted"
(cd "$src/apps/pcbcraft-web" && trunk build --release)
mkdir -p "$site"
cp -R "$src"/dist/web/. "$site"/
test -s "$site/index.html"
printf '%s' "$wanted" >"$site/source-commit.txt"
echo "changed=true" >>"$GITHUB_OUTPUT"
