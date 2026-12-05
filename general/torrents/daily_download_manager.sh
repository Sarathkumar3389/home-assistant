
#!/bin/bash
set -euo pipefail

SRC="/mnt/sda1/download_done"
ACTIVE="/mnt/sda1/download"
DEST="/mnt/usb/storage1/movies"

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"

RENAME_SCRIPT="$SCRIPT_DIR/rename_file.sh"
RSYNC_SCRIPT="$SCRIPT_DIR/move_file.sh"

LOG_DIR="$HOME/logs"
LOG_FILE="$LOG_DIR/torrent_download_manager.log"

mkdir -p "$LOG_DIR"

# exec >> "$LOG_FILE" 2>&1 # append the log
exec > >(tee "$LOG_FILE") 2>&1

echo
echo "========================================"
echo "Download Manager started: $(date)"
echo "========================================"

# Check source and destination mounts
if ! mountpoint -q /mnt/sda1; then
    echo "ERROR: Source drive /mnt/sda1 is not mounted"
    exit 1
fi

if ! mountpoint -q /mnt/usb/storage1; then
    echo "ERROR: Destination drive /mnt/usb/storage1 is not mounted"
    exit 1
fi

# Check directories
if [[ ! -d "$SRC" || ! -d "$ACTIVE" || ! -d "$DEST" ]]; then
    echo "ERROR: Required directory missing"
    exit 1
fi

# Ensure source and active download directories differ
if [[ "$(realpath "$SRC")" == "$(realpath "$ACTIVE")" ]]; then
    echo "ERROR: Source and active download directories are identical"
    exit 1
fi

# Check scripts
if [[ ! -x "$RENAME_SCRIPT" || ! -x "$RSYNC_SCRIPT" ]]; then
    echo "ERROR: Rename or rsync script is missing/not executable"
    exit 1
fi

# Step 1: Rename completed downloads
echo
echo "STEP 1: Renaming download files"
"$RENAME_SCRIPT"  "$SRC"

# Step 2: Move files to destination
echo
echo "STEP 2: Moving downloads to destination"
"$RSYNC_SCRIPT" "$SRC" "$DEST"

echo
echo "SUCCESS: Download management completed"
echo "Finished: $(date)"
echo "========================================"
