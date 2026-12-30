#!/usr/bin/env bash
# Uso: osd.sh volume up|down|mute   oppure   osd.sh brightness up|down
sink=@DEFAULT_AUDIO_SINK@

case "$1 $2" in
  "volume up")       wpctl set-volume -l 1 $sink 5%+ ;;
  "volume down")     wpctl set-volume $sink 5%- ;;
  "volume mute")     wpctl set-mute $sink toggle ;;
  "brightness up")   brightnessctl -q set 5%+ ;;
  "brightness down") brightnessctl -q set 5%- ;;
  *) exit 1 ;;
esac

if [[ $1 == volume ]]; then
  value=$(wpctl get-volume $sink | awk '/MUTED/ {print 0; next} {printf "%d", $2 * 100}')
else
  value=$(( $(brightnessctl get) * 100 / $(brightnessctl max) ))
fi

pipe="$XDG_RUNTIME_DIR/wob.sock"
[[ -p "$pipe" ]] && echo "$value" > "$pipe"
