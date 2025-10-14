#!/bin/sh

option=$(printf "shutdown\nrestart\nlock" | wofi --dmenu)

case "$option" in
  "shutdown")
    shutdown now
    ;;
  "restart")
    shutdown -r now
    ;;
  "lock")
    echo "Not implemented"
    exit 1
    ;;
  *)
    echo "Unknown option."
    exit 1
    ;;
esac
