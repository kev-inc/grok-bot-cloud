#!/bin/sh
export BROWSER=firefox-esr
tint2 &
firefox-esr &
exec "/opt/Grok Bot/grok-bot" --no-sandbox --disable-gpu --password-store=basic
