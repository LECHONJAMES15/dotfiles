#!/bin/bash
exec 9>/tmp/resize-watcher.lock
flock -n 9 || exit 0
last=""
while true; do
  cur=$(xrandr | awk '/\*/{print $1; exit}')
  if [ "$cur" != "$last" ] && [ -n "$last" ]; then
    sleep 1
    i3-msg '[class="Xfce4-terminal" title="^(?!lava$).*"] resize set 92 ppt 65 ppt, move position center' >/dev/null
    i3-msg '[title="^lava$"] resize set width 25 ppt' >/dev/null
  fi
  last="$cur"
  feh --bg-fill "$HOME/Downloads/wp14089557-emo-dark-wallpapers.jpg" >/  dev/null 2>&1
  sleep 2
done


