#!/usr/bin/env sh
# Refresh the spec from the app repo. Usage: ./sync.sh ../path/to/agro-sentinel-lite
set -e
APP="${1:?give the path to the agro-sentinel-lite checkout}"
(cd "$APP" && npm run -s openapi)
cp "$APP/docs/openapi.json" "$APP/docs/openapi.yaml" "$APP/docs/API.md" .
cp "$APP/docs/API_TESTING.md" TESTING.md
echo "Spec copied. Review with git diff, then commit and push; Vercel redeploys on push."
