#!/usr/bin/env bash
# Inattività: blocco dopo 5 minuti, sospensione dopo 10
pattern='(^|/)swayidle -w timeout'

start() {
  pgrep -f "$pattern" >/dev/null && return
  setsid -f swayidle -w \
    timeout 300 'swaylock -f' \
    timeout 600 'systemctl suspend' >/dev/null 2>&1
}

case "$1" in
  on) start ;;
  toggle) if pgrep -f "$pattern" >/dev/null; then pkill -f "$pattern"; else start; fi ;;
  status) pgrep -f "$pattern" >/dev/null && echo false || echo true ;;   # true = caffeina attiva
esac
