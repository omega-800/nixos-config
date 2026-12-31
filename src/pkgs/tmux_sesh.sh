#!/usr/bin/env bash

socket="/tmp/tmux-$(id -u)/default"

tm() {
  if [ -f "$socket" ]; then 
    tmux -S "$socket" "$@"
  else
    tmux "$@"
  fi
}

create_nix() {
  if tm has-session -t nix; then
    echo "nix exists"
  else 
    tm new -s nix -c ~/ws/nixos-config \; split-window -h -p 70 \; new-window \; select-window -t 1 \; detach
  fi
}

create_pers() {
  if tm has-session -t pers; then
    echo "pers exists"
  else 
    tm new -s pers -c ~/doc     \; send-keys rmpc     C-m \; \
      new-window                \; send-keys tickrs   C-m \; \
      new-window                \; send-keys rtorrent C-m \; \
      new-window                \; select-window -t 1     \; \
      detach
  fi
}

create_ws() {
  if tm has-session -t ws; then
    echo "ws exists"
  else 
    tm new -s ws -c ~/ws/code \; split-window -h -p 70 \; new-window \; select-window -t 1 \; detach
  fi
}

create_school() {
  local s m doc ws sum r
  s=HS
  [ $(( $(date +%m) < 7 )) ] && s=FS
  m="$(date +%y)_$s"
  doc="$HOME/doc/school/modules/$m"
  ws="$HOME/ws/school/modules/$m"
  sum="$HOME/ws/school/zusammenfassungen"
  r="$HOME/ws/school/bsc-se-ost"
  if tm has-session -t school; then
    echo "school exists"
  else 
    tm new -s school        -c "$ws"  \;                                                                \
      new-window            -c "$r"   \; swap-window -t -1 \; select-window -t -1 \;                    \
      split-window -h -p 70 -c "$r"   \; send-keys 'nvim notes/todos.md' C-m      \; resize-pane -Z     \
      new-window            -c "$doc" \; swap-window -t -1 \; select-window -t -1 \; send-keys y C-m \; \
      split-window -h       -c "$doc" \;                                                                \
      split-window -v       -c "$ws"  \; select-pane -t 1  \;                                           \
      split-window -v       -c "$ws"  \; send-keys y C-m   \;                                           \
      new-window            -c "$sum" \; swap-window -t -1 \; select-window -t -1 \;                    \
      split-window -h -p 70 -c "$sum" \;                                                                \
      select-window -t -1             \; send-keys 'khal list today' C-m          \;                    \
      new-window \; new-window \; select-window -t 1 \; detach
  fi
}

create_school_ws() {
  if tm has-session -t school-ws; then
    echo "school-ws exists"
  else 
    tm new -s school-ws -c ~/ws/code/school \; new-window \; new-window \; select-window -t 1 \; detach
  fi
}

create_social() {
  if tm has-session -t social; then
    echo "social exists"
  else 
    tm new -s social -c ~/ws/pers                  \; \
      send-keys 'iamb -P school' C-m \; new-window \; \
      send-keys iamb             C-m \; new-window \; \
      send-keys aerc             C-m \; new-window \; \
      send-keys siggy            C-m \; new-window \; \
      send-keys matterhorn       C-m \; new-window \; \
      send-keys nom              C-m \; new-window \; \
      select-window -t 1             \; detach
  fi
}

rm_default() {
  tm has-session -t 0 && tm kill-session -t 0
}

create_nix
create_pers
create_ws
create_school
create_school_ws
create_social
rm_default

if [[ -z $1 ]] || [[ ${1:0:1} == '-' ]]; then
  tm a "$@"
else
  tm a -t "$@"
fi
