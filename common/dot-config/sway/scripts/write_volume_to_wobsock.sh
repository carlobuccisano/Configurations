#!/usr/bin/bash

LINE=$(wpctl get-volume @DEFAULT_AUDIO_SINK@)
WOBSOCK="$XDG_RUNTIME_DIR/wob.sock"
if [[ $LINE == *MUTED* ]]; then
	vol=0
else
	vol=$(awk '{ printf "%d", $2 * 100 }' <<< "$LINE")
fi
echo $vol > $WOBSOCK
