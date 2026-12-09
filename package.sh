#!/usr/bin/env bash
# =============================================================================
# package.sh
# Builds Soplos AppImage Manager's .deb and copies it to the shared Descargas
# folder, then empties target/release, so neither old .debs (one new filename
# per version/revision bump) nor the release build pile up there.
#
# Usage: ./package.sh
# =============================================================================

set -e

PROJECT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
DEST_DIR="$HOME/Descargas/SoplosApps"
RELEASE_DIR="$PROJECT_DIR/src-tauri/target/release"
BUNDLE_DIR="$RELEASE_DIR/bundle"

cd "$PROJECT_DIR"
npm run tauri build

mkdir -p "$DEST_DIR"
DEB="$(find "$BUNDLE_DIR/deb" -maxdepth 1 -name '*.deb' -print -quit)"
[[ -n "$DEB" ]] || { echo "ERROR: no .deb found in $BUNDLE_DIR/deb" >&2; exit 1; }

cp "$DEB" "$DEST_DIR/"
echo "Copied: $DEST_DIR/$(basename "$DEB")"

# Everything in target/release goes, the folder itself stays.
find "$RELEASE_DIR" -mindepth 1 -maxdepth 1 -exec rm -rf {} +
echo "Cleaned up: $RELEASE_DIR"
