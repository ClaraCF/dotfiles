#!/bin/bash

SHOW_CLOCK="$(ironbar var get show_clock)"

if [[ $SHOW_CLOCK == "false" ]]
then
    ironbar var set show_clock "true"
    ironbar var set show_date "false"
else
    ironbar var set show_clock "false"
    ironbar var set show_date "true"
fi

