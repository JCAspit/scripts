#!/bin/bash
if [[ $(pactl get-source-mute $(pactl get-default-source) | cut -d ' ' -f 2) = "yes" ]]; then
	/opt/scripts/volume.sh
	# Different replace id
	notify-send -t 1990 -r 2594 -u normal "Microphone: Muted"
else
	/opt/scripts/volume.sh
	#notify-send -t 1900 -r 2594 -u normal "Microphone: Unmuted"
	volume=$(pactl get-source-volume @DEFAULT_SOURCE@ | grep -oP '\d+(?=%)' | sed '$d')
    notify-send -t 1990 -r 2594 -u normal -h int:value:"$volume" "Mic Volume: ${volume}%"
fi
