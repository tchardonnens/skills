#!/bin/zsh
# Publish an HTML file or a folder with index.html to Catapult. Usage: publish.sh [path] [slug] [notes]
set -euo pipefail
DIR=~/Dev/html-explainers
SRC="${1:-$DIR/$(ls -t "$DIR" | head -1)}"
SRC="${SRC:A}"
[ -e "$SRC" ] || { echo "not found: $SRC" >&2; exit 1; }
SLUG="${2:-$(basename "$SRC" .html)}"
NOTES="${3:-v$(date +%Y-%m-%d-%H%M)}"
[[ "$SLUG" =~ '^[a-z0-9][a-z0-9-]*$' ]] || { echo "bad slug: $SLUG (use a-z, 0-9, -)" >&2; exit 1; }
[ -n "${CATAPULT_API_KEY:-}" ] || source ~/.zshrc >/dev/null 2>&1 || true
[ -n "${CATAPULT_API_KEY:-}" ] || { echo "CATAPULT_API_KEY is not set" >&2; exit 1; }
API=https://catapult-host.cheetah-koi.ts.net/api/v1
AUTH="Authorization: Bearer $CATAPULT_API_KEY"

TMP=$(mktemp -d); trap 'rm -rf "$TMP"' EXIT
if [ -d "$SRC" ]; then
  [ -f "$SRC/index.html" ] || { echo "$SRC has no index.html" >&2; exit 1; }
  (cd "$SRC" && zip -qr "$TMP/site.zip" . -x '.*')
  SCAN="$SRC"
else
  cp "$SRC" "$TMP/index.html"
  # A single page is uploaded alone, so inline the shared icon library it links to.
  ICONS_JS="$DIR/mistral-pixel-icons.js"
  if grep -q '<script src="mistral-pixel-icons.js"></script>' "$TMP/index.html"; then
    python3 -c 'import sys; p,j=sys.argv[1:]; h=open(p).read(); js=open(j).read().replace("</script","<\\/script"); open(p,"w").write(h.replace("<script src=\"mistral-pixel-icons.js\"></script>","<script>"+js+"</script>"))' "$TMP/index.html" "$ICONS_JS"
    echo "inlined mistral-pixel-icons.js"
  fi
  (cd "$TMP" && zip -q site.zip index.html)
  SCAN="$TMP/index.html"
fi

# The CSP blocks anything loaded from another origin; <a href> links are fine.
EXT=$(grep -rhoE '(src=["'"'"']|<link[^>]*href=["'"'"']|@import[^;]*url\(|@import ["'"'"'])https?://[^"'"'"') ]+' "$SCAN" --include='*.html' --include='*.css' 2>/dev/null | sort -u || true)
[ -z "$EXT" ] || { echo "warning: these external resources will be blocked:"; echo "$EXT"; }

CODE=$(curl -s -o "$TMP/out" -w '%{http_code}' -X POST "$API/projects" -H "$AUTH" -H 'Content-Type: application/json' \
  -d "{\"slug\":\"$SLUG\",\"name\":\"$SLUG\",\"expires_at\":null,\"show_in_all_projects\":false}")
case $CODE in 201) echo "created project $SLUG";; 409) ;; *) echo "create failed ($CODE): $(cat "$TMP/out")" >&2; exit 1;; esac

CODE=$(curl -s -o "$TMP/out" -w '%{http_code}' -m 120 -X POST "$API/projects/$SLUG/versions" -H "$AUTH" -F "file=@$TMP/site.zip" -F "notes=$NOTES")
[ "$CODE" = 201 ] || [ "$CODE" = 200 ] || { echo "upload failed ($CODE): $(cat "$TMP/out")" >&2; exit 1; }
VERSION=$(python3 -c 'import json,sys; print(json.load(open(sys.argv[1]))["version_number"])' "$TMP/out")

URL="https://catapult.cheetah-koi.ts.net/$SLUG/"
PAGE=$(curl -s -o /dev/null -w '%{http_code}' "$URL")
echo "published version $VERSION: $URL (HTTP $PAGE)"
[ "$PAGE" = 200 ]

