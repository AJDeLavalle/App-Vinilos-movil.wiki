#!/bin/bash
source "$(dirname "$0")/lib.sh"
texts() { dump | grep -oE 'text="[^"]+"' | sort -u | cut -c1-100 | tr '\n' '|'; echo; }
adb shell am force-stop $TB
adb shell am start -n $TB/com.android.talkback.TalkBackPreferencesActivity >/dev/null; sleep 3
tap_text "Display speech output"; sleep 1
echo "switch:"; dump | grep -oE 'switchWidget"[^>]*checked="[a-z]+"' | grep -oE 'checked="[a-z]+"'
adb shell input swipe 540 1800 540 600 300; sleep 1
tap_text "Advanced settings"; sleep 2
adb shell input swipe 540 1800 540 600 300; sleep 1
tap_text "Developer settings"; sleep 2
texts
adb shell input swipe 540 1800 540 600 300; sleep 1
texts
shot $OUT/logs/dev.png
