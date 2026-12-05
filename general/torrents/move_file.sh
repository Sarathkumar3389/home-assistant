
#!/bin/bash
set -euo pipefail

# Usage: ./move_file.sh /source/folder /destination/folder

if [[ $# -ne 2 ]]; then
    echo "Usage: $0 /source/folder /destination/folder"
    exit 1
fi

SRC="$1"
DEST="$2"

# Validate source
if [[ ! -d "$SRC" ]]; then
    echo "ERROR: Source directory '$SRC' does not exist."
    exit 1
fi

# Validate destination
if [[ ! -d "$DEST" ]]; then
    echo "ERROR: Destination directory '$DEST' does not exist."
    exit 1
fi

# Prevent source and destination from being identical
if [[ "$(realpath "$SRC")" == "$(realpath "$DEST")" ]]; then
    echo "ERROR: Source and destination cannot be the same directory."
    exit 1
fi


echo
echo "========================================"
echo "FILES TO BE MOVED"
echo "========================================"

# Count files
FILE_COUNT=$(find "$SRC" -type f | wc -l)

# Calculate total size
TOTAL_SIZE=$(du -sh "$SRC" | awk '{print $1}')

echo "Source      : $SRC"
echo "Destination : $DEST"
echo "Total files : $FILE_COUNT"
echo "Total size  : $TOTAL_SIZE"
echo

if [[ "$FILE_COUNT" -eq 0 ]]; then
    echo "No files available to move."
    exit 0
fi

echo "File list:"
echo "----------------------------------------"

find "$SRC" -type f -printf '%P\n' | sort

echo "----------------------------------------"
echo "Starting file transfer..."
echo

# Copy and remove successfully transferred source files
rsync -a --partial --inplace --remove-source-files \
    --info=progress2 --human-readable "$SRC"/ "$DEST"/

echo
echo "Copy complete!"

# Remove empty directories inside source, preserving source itself
find "$SRC" -mindepth 1 -depth -type d -empty -delete

echo "All empty folders inside '$SRC' have been removed."
echo "SUCCESS: Transfer completed."
