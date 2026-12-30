#!/usr/bin/env bash
# Apre/chiude un popup, chiudendo prima gli altri
open=$(eww active-windows | cut -d: -f1)

for w in calendar notifications battery wifi bluetooth powermenu; do
  if [[ "$w" != "$1" ]] && grep -qx "$w" <<< "$open"; then
    eww close "$w"
  fi
done

eww open --toggle "$1"
