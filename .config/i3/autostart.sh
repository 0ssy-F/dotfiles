#!/bin/bash
setxkbmap -layout us,ara -option 'grp:alt_shift_toggle,lv3:ralt_switch'
xmodmap -e "keycode 108 = Alt_R Meta_R"
