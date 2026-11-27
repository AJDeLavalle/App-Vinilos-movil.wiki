#!/bin/bash
# Activa "Display speech output" y Log output level = VERBOSE en TalkBack (persisten en sus preferencias).
source "$(dirname "$0")/lib.sh"
texts() { dump | grep -oE 'text="[^"]+"' | sort -u | cut -c1-100 | tr '\n' '|'; echo; }
adb shell am force-stop $TB
adb shell am start -n $TB/com.android.talkback.TalkBackPreferencesActivity >/dev/null; sleep 3
adb shell input swipe 540 1800 540 600 300; sleep 1
tap_text "Advanced settings"; sleep 2
adb shell input swipe 540 1800 540 600 300; sleep 1
tap_text "Developer settings"; sleep 2
tap_text "Log output level"; sleep 1
texts
tap_text "^VERBOSE$"; sleep 1
echo "tras elegir:"; texts
tap_text "Yes, enable verbose logging"; sleep 1
echo "final:"; texts
