#!/bin/sh

RED="\033[38;2;255;0;0m"
RESET="\033[m"

error() {
	echo -e "${RED}$1${RESET}"
	exit 0
}

if [ -n $(command -v i3-msg) ]; then
	WID=$(xwininfo -root -tree | grep swap_speaker | awk '{ print $1 }')
	i3-msg "[id=$WID] focus" &> /dev/null

	i3-msg floating enable &> /dev/null
fi

SINKS=$(pactl list | grep -A 2 'Sink #' | grep 'Name' | cut -d ' ' -f 2)
CURRENT_SINK=$(pactl get-default-sink)
SINKS=${SINKS[@]/$CURRENT_SINK} # Remove current default speaker from list

echo "Current default speaker: $CURRENT_SINK"
CHOICE=$(gum choose $SINKS) > /dev/null

if [ -z $CHOICE ]; then
	error "No speaker selected."
fi

pactl set-default-sink $CHOICE
echo "Set default speaker to: $CHOICE"

# TODO: Exit and re-enter gum if speaker is added/removed
if [ -n "$(pactl list | grep -A 2 'Sink #' | grep 'Name' | cut -d ' ' -f 2 | grep "$CHOICE")" ]; then
	pactl set-default-sink $CHOICE
	echo "Set default speaker to: $CHOICE"
else
	error "Error setting default speaker."
fi
