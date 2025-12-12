#!/bin/bash
# close_desktop.sh

# Close the current desktop

# find number (index + 1) of current desktop
current_num=$(qdbus org.kde.KWin /KWin currentDesktop)
# find current qstring id
current_id=$(qdbus org.kde.KWin /VirtualDesktopManager current)

qdbus org.kde.KWin /VirtualDesktopManager removeDesktop $current_id

# do a bit of renaming if removed desktop was not last
count=$(qdbus org.kde.KWin /VirtualDesktopManager count)
if [[ $current_num -le $count ]]; then
    desktops=$(qdbus --literal org.kde.KWin /VirtualDesktopManager desktops)

    # iterate through desktops
    for i in $(seq $current_num $count); do
        new_name="Desktop $i"
        current_name=$(echo $desktops | cut -d \" -f $((i * 4)))

        # don't change if not proper name or already correct
        first=$(echo $current_name | cut -d " " -f 1)
        second=$(echo $current_name | cut -d " " -f 2)
        if [ $current_name == $new_name ] || [ $first != "Desktop" ] || [ ${second//[0-9]} ] || [ $second -gt 99 ]; then
            continue
        fi

        # isolate the id
        id=$(echo $desktops | cut -d \" -f $((i * 4 - 2)))
        # rename
        qdbus org.kde.KWin /VirtualDesktopManager setDesktopName "$id" "$new_name"
    done
fi
