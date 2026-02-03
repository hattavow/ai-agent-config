#!/bin/bash

# Claude Code notification hook
# This script is called when Claude Code events occur (Stop, PermissionRequest, Notification)

# Detect OS
OS="$(uname -s)"

# Notification message from environment variable or default
MESSAGE="${NOTIFICATION_MESSAGE:-Check Claude Code notification}"

# Play sound and show notification based on OS
case "$OS" in
    Linux*)
        # Linux: use pw-play (PipeWire) and notify-send
        if command -v pw-play &> /dev/null; then
            # Use system default sound if available
            SOUND_FILE="/usr/share/sounds/freedesktop/stereo/dialog-information.oga"
            if [ -f "$SOUND_FILE" ]; then
                pw-play "$SOUND_FILE" &> /dev/null &
            fi
        fi

        if command -v notify-send &> /dev/null; then
            notify-send -i dialog-information "Claude Code" "$MESSAGE"
        fi
        ;;

    Darwin*)
        # macOS: use afplay and osascript
        if command -v afplay &> /dev/null; then
            # Use system sound
            afplay /System/Library/Sounds/Glass.aiff &> /dev/null &
        fi

        if command -v osascript &> /dev/null; then
            osascript -e "display notification \"$MESSAGE\" with title \"Claude Code\""
        fi
        ;;

    *)
        # Unknown OS - no notification
        ;;
esac
