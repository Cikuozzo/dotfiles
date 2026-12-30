#!/usr/bin/env bash
# Notifica quando la batteria scende al 15% e al 5%
warned=100

while true; do
  cap=$(cat /sys/class/power_supply/BAT0/capacity)
  status=$(cat /sys/class/power_supply/BAT0/status)

  if [[ $status != Discharging ]]; then
    warned=100
  elif (( cap <= 5 && warned > 5 )); then
    notify-send -u critical "Batteria quasi scarica" "${cap}%: collega subito il caricatore"
    warned=5
  elif (( cap <= 15 && warned > 15 )); then
    notify-send -u critical "Batteria scarica" "Rimane il ${cap}%"
    warned=15
  fi

  sleep 60
done
