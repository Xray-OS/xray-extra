#!/bin/bash
set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
TARGET_DIR="$SCRIPT_DIR/x86_64"
REPO_NAME=$(basename "$SCRIPT_DIR")

echo "==> Clearing old database assets..."
# Step 1: Wipe any existing db/files links or archives completely.
# This instantly solves the 'deleted package' tracking issue without logs.
rm -f "$TARGET_DIR/${REPO_NAME}".db* "$TARGET_DIR/${REPO_NAME}".files*

echo "==> Generating fresh repository metadata..."
cd "$TARGET_DIR"

# Step 2: Run repo-add cleanly.
repo-add "${REPO_NAME}.db.tar.gz" *.pkg.tar.zst

echo "==> Flattening extensions and removing symlinks..."
# Step 3: Delete the symlinks repo-add just created
rm -f "${REPO_NAME}.db" "${REPO_NAME}.files"

# Step 4: Rename the actual tar.gz archives down to flat .db and .files extensions
mv "${REPO_NAME}.db.tar.gz" "${REPO_NAME}.db"
mv "${REPO_NAME}.files.tar.gz" "${REPO_NAME}.files"

echo "==> Success! Your repository index is perfectly clean."
