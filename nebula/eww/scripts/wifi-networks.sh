#!/usr/bin/env bash

if ! nmcli radio wifi | grep -q 'enabled'; then
  echo '[]'
  exit 0
fi

nmcli -t -f SSID,SECURITY,SIGNAL,ACTIVE device wifi list | while IFS=: read -r ssid security signal active; do
  [ -z "$ssid" ] && continue
  jq -cn --arg ssid "$ssid" --arg security "$security" --argjson signal "$signal" --arg active "$active" \
    '{ssid: $ssid, security: $security, signal: $signal, active: ($active=="yes")}'
done | jq -s '.'
