#!/bin/sh
export BROWSER=firefox-esr
tint2 &
firefox-esr &
exec "/opt/Grok Bot/grok-bot" \
  --no-sandbox \
  --disable-gpu \
  --password-store=basic \
  --remote-debugging-port=9222 \
  --remote-debugging-address=127.0.0.1 \
  --remote-allow-origins='*'