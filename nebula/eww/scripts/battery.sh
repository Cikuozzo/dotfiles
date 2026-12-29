#!/usr/bin/env bash

UEVENT=$(cat /sys/class/power_supply/BAT*/uevent 2>/dev/null)

status=$(awk -F= '/^POWER_SUPPLY_STATUS=/{print $2}' <<< "$UEVENT")
cap=$(awk -F= '/^POWER_SUPPLY_CAPACITY=/{print $2}' <<< "$UEVENT")
now=$(awk -F= '/^POWER_SUPPLY_ENERGY_NOW=/{print $2}' <<< "$UEVENT")
full=$(awk -F= '/^POWER_SUPPLY_ENERGY_FULL=/{print $2}' <<< "$UEVENT")
design=$(awk -F= '/^POWER_SUPPLY_ENERGY_FULL_DESIGN=/{print $2}' <<< "$UEVENT")
power=$(awk -F= '/^POWER_SUPPLY_POWER_NOW=/{print $2}' <<< "$UEVENT")

case "$status" in
  Charging) status_it="In carica" ;;
  Discharging) status_it="Scarica" ;;
  Full) status_it="Carica completa" ;;
  "Not charging") status_it="Non in carica" ;;
  *) status_it="$status" ;;
esac

now_wh=$(awk -v n="$now" 'BEGIN{printf "%.1f", n/1000000}')
full_wh=$(awk -v f="$full" 'BEGIN{printf "%.1f", f/1000000}')
design_wh=$(awk -v d="$design" 'BEGIN{printf "%.1f", d/1000000}')
power_w=$(awk -v p="$power" 'BEGIN{printf "%.1f", p/1000000}')

echo "Stato: $status_it"
echo "Capacità: ${cap}%"
echo "Energia: ${now_wh} / ${full_wh} Wh (design ${design_wh} Wh)"
echo "Potenza: ${power_w} W"

if [[ "$status" == "Discharging" || "$status" == "Charging" ]] && (( ${power:-0} > 0 )); then
  rem=$(awk -v now="$now" -v full="$full" -v p="$power" -v st="$status" 'BEGIN{
    r = (st=="Discharging") ? now/p : (full-now)/p;
    printf "%dh %02dm", int(r), int((r-int(r))*60)
  }')
  echo "Tempo stimato: $rem"
fi
