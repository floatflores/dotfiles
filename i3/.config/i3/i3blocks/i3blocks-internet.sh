#!/usr/bin/env bash

signal_strength=$(nmcli -t -f IN-USE,SIGNAL dev wifi | grep '^*' | cut -d: -f2)

if [[ -n "$signal_strength" ]]; then
    echo ["󰖩 $signal_strength"%]
    echo [$signal_strength]
    echo "#BED37F"
else
    echo ["󱚼"]
    echo "󱚼"
    echo "#FE2F08"
fi
