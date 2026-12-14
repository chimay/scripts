#!/bin/sh

file=screenshot-$(date +"%Y-%m-%d-%H-%M-%S")

echo file : $file
echo

file=$(zenity --entry \
    --title="Filename" \
    --text="Enter a filename:" \
	--entry-text="$file")

if [ -n "$WAYLAND_DISPLAY" ]
then
	zenity --question \
		--title="Confirmation" \
		--text="Select geometry ?"
	if [ $? -eq 0 ]
	then
		grim -g "$(slurp)" ~/racine/pictura/screenshot/grim/$file.png
	else
		sleep 1
		grim ~/racine/pictura/screenshot/grim/$file.png
	fi
elif [ -n "$DISPLAY" ]
then
	delay=$1
	shift
	scrot -d $delay -c -s "$@" ~/racine/pictura/screenshot/scrot/$file.png
fi
