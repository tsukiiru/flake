#!/usr/bin/env bash
case "${1:-fullscreen}" in
  window)
    g=$(mmsg get focusing-client | jq -r '"\(.x),\(.y) \(.width)x\(.height)"')
    [ -z "$g" ] && exit 1 
    grim -g "$g" - | wl-copy;;
  region) 
    p=$(mktemp -u).fifo; mkfifo "$p"
    wayfreeze --after-freeze-timeout 100 --after-freeze-cmd "echo > $p" & wp=$!
    read -r < "$p"; g=$(slurp -d)
    if [ -z "$g" ]; then kill "$wp" 2>/dev/null; rm -f "$p"; exit 1; fi
    grim -g "$g" - | wl-copy
    kill "$wp" 2>/dev/null; rm -f "$p" ;;
  *) grim - | wl-copy;;
esac

notify-send -t 2000 "captured screenshot to clipboard!"
