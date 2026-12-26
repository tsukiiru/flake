#!/usr/bin/env bash
p=$(slurp -p)
[ -z $p ] && exit 1
cc=$(grim -g "$p" -t ppm - | magick - -format '#%[hex:u.p{0,0}]\n' info:)
wl-copy "$cc"
notify-send -t 2000 "picked color $cc!"
