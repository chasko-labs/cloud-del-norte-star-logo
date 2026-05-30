#!/usr/bin/env bash
# Publish rendered PNG to S3 dev preview bucket
# Requires: aws cli configured with aerospaceug-admin profile
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
ROOT="$(dirname "$SCRIPT_DIR")"
FILE="$ROOT/renders/cdn-star-logo-clean-1024.png"
S3_DEST="s3://dev.clouddelnorte.org/_previews/cdn-star-logo-clean-1024.png"
PUBLIC_URL="https://dev.clouddelnorte.org/_previews/cdn-star-logo-clean-1024.png"

if [ ! -f "$FILE" ]; then
	echo "ERROR: render not found at $FILE — run render.sh first"
	exit 1
fi

aws s3 cp "$FILE" "$S3_DEST" \
	--content-type "image/png" \
	--cache-control "public, max-age=86400" \
	--profile aerospaceug-admin

echo "Published: $PUBLIC_URL"
curl -sI "$PUBLIC_URL" | head -5
