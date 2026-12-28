#!/usr/bin/env bash

ssid="$1"

if nmcli device wifi connect "$ssid" >/dev/null 2>&1; then
  exit 0
else
  foot nmcli device wifi connect "$ssid" --ask &
fi
