#!/bin/bash

TARGET_DIR="/home/radded/Pictures/Screenshots"

# Count files older than 30 days
FILES=$(find "$TARGET_DIR" -type f -mtime +30)
COUNT=$(echo "$FILES" | wc -l)

# Move them to GNOME trash
if [ "$COUNT" -gt 0 ]; then
    echo "$FILES" | while read -r f; do
        gio trash "$f"
    done
fi

# Send notification
notify-send-all "~/Scripts/delete-old-screenshots.sh" "Moved $COUNT screenshots to trash"
