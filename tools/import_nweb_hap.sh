#!/usr/bin/env bash

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"

ENTRY_DIR="$PROJECT_ROOT/entry"
ENTRY_RESFILE_DIR="$ENTRY_DIR/src/main/resource/resfile"

if [ $# -ne 1 ]; then
    echo "Usage: $0 <path_to_NWeb-rk3568_64.hap>"
    exit 1
fi

HAP_PATH="$1"

if [ ! -f "$HAP_PATH" ]; then
    echo "ERROR: File not found: $HAP_PATH"
    exit 1
fi

TMPDIR="$(mktemp -d)"
echo "Using temp directory: $TMPDIR"

echo "Extracting HAP..."
unzip -q "$HAP_PATH" -d "$TMPDIR"

if [ ! -d "$TMPDIR/libs" ]; then
    echo "ERROR: libs/ directory not found in HAP. Wrong build?"
    exit 1
fi

echo "Copying Chromium libs → $ENTRY_DIR/libs ..."
rm -rf "$ENTRY_DIR/libs"
mkdir -p "$ENTRY_DIR"
mv "$TMPDIR/libs" "$ENTRY_DIR/"

echo "Repacking files into nweb.hap..."

pushd "$TMPDIR" >/dev/null
    # libs/ was removed, zip the rest
    zip -qr "$TMPDIR/nweb.hap" ./*
popd >/dev/null

mkdir -p "$ENTRY_RESFILE_DIR"

echo "Copying webeb.hap → $ENTRY_RESFILE_DIR/"
cp "$TMPDIR/nweb.hap" "$ENTRY_RESFILE_DIR/"

rm -rf "$TMPDIR"

echo "--------------------------------------------"
echo "Import completed!"
echo "Chromium libs placed at: $ENTRY_DIR/libs"
echo "nweb.hap stored at:       $ENTRY_RESFILE_DIR/nweb.hap"
echo "--------------------------------------------"

