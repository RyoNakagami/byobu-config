#!/bin/bash
# Install the configuration into ~/.byobu (or BYOBU_CONFIG_DIR).
set -euo pipefail

REPO_ROOT="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
case "$(uname -s)" in
    Linux) PLATFORM=linux ;;
    Darwin) PLATFORM=macos ;;
    *) echo "Error: Unsupported OS: $(uname -s)" >&2; exit 1 ;;
esac
SRC_DIR="${REPO_ROOT}/src/${PLATFORM}"
DEST_DIR="${BYOBU_CONFIG_DIR:-${HOME}/.byobu}"

if [[ ! -d "$SRC_DIR" ]]; then
    echo "Error: Source directory not found: $SRC_DIR" >&2
    exit 1
fi

printf 'Source: %s\nDestination: %s\n' "$SRC_DIR" "$DEST_DIR"
mkdir -p "$DEST_DIR"
cp -Rv "${SRC_DIR}/." "$DEST_DIR/"
chmod +x "$DEST_DIR"/bin/*
echo "Byobu configuration installed successfully."
