#!/usr/bin/env bash
# record-toggle.sh
# Toggles wf-recorder screen recording on/off. Recordings are saved to ~/Videos.
set -euo pipefail

VIDEOS_DIR="$HOME/Videos"

if pgrep -x wf-recorder >/dev/null 2>&1; then
    pkill -x wf-recorder
else
    mkdir -p "$VIDEOS_DIR"
    TIMESTAMP=$(date +%Y-%m-%d_%H-%M-%S)
    OUTPUT="$VIDEOS_DIR/recording_$TIMESTAMP.mp4"
    wf-recorder -f "$OUTPUT" >/dev/null 2>&1 &
fi
