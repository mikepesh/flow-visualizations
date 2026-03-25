#!/bin/bash
set -e

# ── config ──────────────────────────────────────────────────────────────────
REPO="flow-visualizations"
DESCRIPTION="Interactive flow visualizations for the Baymax stack"
# ────────────────────────────────────────────────────────────────────────────

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"

echo "→ Creating GitHub repo: $REPO"
gh repo create "$REPO" \
  --public \
  --description "$DESCRIPTION" \
  --clone

cd "$REPO"

echo "→ Copying files"
cp "$SCRIPT_DIR/index.html" ./index.html
cp "$SCRIPT_DIR/README.md" ./README.md

echo "→ Initial commit"
git add .
git commit -m "Initial commit: OB1 + Idea Incubator flow visualizations"
git push origin main

echo ""
echo "✓ Done! Repo live at: https://github.com/$(gh api user --jq .login)/$REPO"
echo ""
echo "  To enable GitHub Pages (shareable URL):"
echo "  Repo → Settings → Pages → Branch: main / root"
echo "  URL will be: https://$(gh api user --jq .login).github.io/$REPO/"
