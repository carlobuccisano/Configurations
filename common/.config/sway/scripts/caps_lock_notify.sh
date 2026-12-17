#!/usr/bin/env bash

# Give led time to update
sleep 0.1

if grep -qx 1 /sys/class/leds/*::capslock/brightness; then
	state="ON"
else
	state="OFF"
fi

notify-send -a "Caps Lock" -t 1500 -i input-keyboard -h string:x-canonical-private-synchronous:capslock "Caps Lock $state" "Caps Lock has been turned ${state,,}."
