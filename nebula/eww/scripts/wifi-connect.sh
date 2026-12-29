#!/usr/bin/env bash
# Riceve il BSSID; se serve la password apre un terminale
bssid="$1"

nmcli device wifi connect "$bssid" >/dev/null 2>&1 ||
  foot nmcli --ask device wifi connect "$bssid"
