#!/usr/bin/env bash
export LC_ALL=C.UTF-8   # output di nmcli in inglese

if ! nmcli radio wifi | grep -q 'enabled'; then
  echo '[]'
  exit 0
fi

# read senza -r: toglie le barre con cui nmcli protegge i ':'
nmcli -t -f BSSID,SSID,SECURITY,SIGNAL,ACTIVE device wifi list | while IFS=: read bssid ssid security signal active; do
  [ -z "$ssid" ] && continue
  jq -cn --arg bssid "$bssid" --arg ssid "$ssid" --arg security "$security" --argjson signal "$signal" --arg active "$active" \
    '{bssid: $bssid, ssid: $ssid, security: $security, signal: $signal, active: ($active=="yes")}'
done | jq -s 'group_by(.ssid) | map(max_by([.active, .signal])) | sort_by([.active, .signal]) | reverse'
