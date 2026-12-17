#!/usr/bin/bash

# Wallpaper directory
WP_FOLDER=/home/carlo/Wallpapers

# Time in seconds to change wallpaper
WAIT_TIME=3599
LAST_WP=""
CURRENT_WP=""

while true; do
    PID=$(pidof swaybg)
    echo "Killing previous swaybg instance $PID" && kill "$PID"
	
	while [[ $CURRENT_WP == $LAST_WP ]]; do
		echo "Changing current wallpaper $CURRENT_WP..."
    	CURRENT_WP=$(find "$WP_FOLDER" -type f -name '*.png' -o -name '*.jpg' | shuf -n1)
	done

    swaybg -i "$CURRENT_WP" -m fill &
	LAST_WP=$CURRENT_WP
    sleep 1
    sleep "$WAIT_TIME"
done

