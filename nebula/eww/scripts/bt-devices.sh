#!/usr/bin/env bash

if ! bluetoothctl show 2>/dev/null | grep -q 'Powered: yes'; then
  echo '[]'
  exit 0
fi

bluetoothctl devices 2>/dev/null | while read -r line; do
  mac=$(awk '{print $2}' <<< "$line")
  name=$(cut -d' ' -f3- <<< "$line")
  [ -z "$mac" ] && continue
  if bluetoothctl info "$mac" 2>/dev/null | grep -q 'Connected: yes'; then
    connected="true"
  else
    connected="false"
  fi
  jq -cn --arg mac "$mac" --arg name "$name" --argjson connected "$connected" \
    '{mac: $mac, name: $name, connected: $connected}'
done | jq -s '.'
