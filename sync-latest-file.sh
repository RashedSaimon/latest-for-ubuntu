SOURCE="/path/to/source/backup_data"       # ← change this
DEST="/path/to/destination/union"          # ← change this

# Create destination if missing
mkdir -p "$DEST"

# Get the newest file (by modification time)
latest=$(ls -t "$SOURCE"/* 2>/dev/null | head -n1)

if [[ -z "$latest" ]]; then
    echo "No files found in $SOURCE" >&2
    exit 1
fi

# Remove everything in destination
rm -rf "$DEST"/* 2>/dev/null

# Copy newest file
cp -f "$latest" "$DEST/"

echo "Copied: $(basename "$latest")"