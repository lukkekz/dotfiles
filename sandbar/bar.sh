#!/bin/sh
#https://github.com/lukkekz/dotfiles
#sandbar bar.sh

while true; do
    echo "all status Battery $(cat /sys/class/power_supply/BAT0/capacity)%|$(date '+%a %b %d  %I:%M %p')"
    sleep $((60 - $(date +%-S)))
done | sandbar -bottom -no-title -no-mode -no-layout \
    -font 'sans:size=11' -vertical-padding 4 \
    -inactive-fg-color '#ffffff' -inactive-bg-color '#000000' \
    -title-bg-color '#000000'
