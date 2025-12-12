#!/bin/bash
# new_desktop.sh

# Make a new desktop.

# start from count
number=$(($(qdbus org.kde.KWin /VirtualDesktopManager count) + 1))
# start from 1
#number=1
name="Desktop $number"

desktops=$(qdbus --literal org.kde.KWin /VirtualDesktopManager desktops)

# make sure name is not taken, increment up if so
while echo $desktops | grep "$name"; do
    number=$(($number + 1))
    name="Desktop $number"
done

# desktop number assuming that the new desktop is the last one
count=$(qdbus org.kde.KWin /VirtualDesktopManager count)

# fuck me it's zero indexed
qdbus org.kde.KWin /VirtualDesktopManager createDesktop $count "$name"

# switch to new desktop
qdbus org.kde.KWin /KWin setCurrentDesktop $((count + 1))
