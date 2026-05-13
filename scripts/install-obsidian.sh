#!/usr/bin/env bash
# Install Obsidian desktop app (Linux amd64)
# Requires: curl, dpkg, apt-get

set -euo pipefail

OBSIDIAN_VERSION="${OBSIDIAN_VERSION:-1.12.7}"
DEB_URL="https://github.com/obsidianmd/obsidian-releases/releases/download/v${OBSIDIAN_VERSION}/obsidian_${OBSIDIAN_VERSION}_amd64.deb"
TMP_DEB="$(mktemp /tmp/obsidian_XXXXXX.deb)"

cleanup() { rm -f "$TMP_DEB"; }
trap cleanup EXIT

echo "Downloading Obsidian v${OBSIDIAN_VERSION}..."
curl -fsSL -o "$TMP_DEB" "$DEB_URL"

echo "Installing..."
dpkg -i "$TMP_DEB" 2>/dev/null || true
apt-get install -f -y 2>/dev/null | tail -5 || true
dpkg -i "$TMP_DEB"

echo "Obsidian $(obsidian --no-sandbox --version 2>&1 | head -1 || echo 'installed') at $(which obsidian)"
