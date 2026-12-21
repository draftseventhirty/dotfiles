#!/usr/bin/env bash

power=$(bluetoothctl show | grep "Powered:" | awk '{print $2}')

if [ "$power" != "yes" ]; then
  echo '{"text":"󰂲 off","tooltip":"Bluetooth disabled"}'
  exit 0
fi

connected=$(bluetoothctl devices Connected | wc -l)

if [ "$connected" -gt 0 ]; then
  devices=$(bluetoothctl devices Connected | sed 's/Device [^ ]* //')
  echo "{\"text\":\"󰂱 $connected\",\"tooltip\":\"$devices\"}"
else
  echo '{"text":"󰂯 on","tooltip":"No devices connected"}'
fi

