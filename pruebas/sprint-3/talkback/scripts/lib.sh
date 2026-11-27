#!/bin/bash
# Funciones comunes (bash). Requiere ANDROID_SERIAL ya fijado (with-emulator.sh).
PKG=co.edu.uniandes.vinilos
TB=com.google.android.marvin.talkback
TBSVC=$TB/com.google.android.marvin.talkback.TalkBackService
OUT=${OUT:-$HOME/Development/miso/moviles/.ciclo-vinilos/runs/92/talkback}
adb_() { adb "$@" | tr -d '\r'; }
dump() { adb shell uiautomator dump /data/local/tmp/ui.xml >/dev/null 2>&1; adb exec-out cat /data/local/tmp/ui.xml; }
# toca el primer nodo cuyo text/content-desc case con la regex $1
tap_text() {
  local xy="" i
  for i in 1 2 3 4 5 6; do
    xy=$(dump | python3 -I "$(dirname "${BASH_SOURCE[0]}")/uitap.py" "$1") && break; xy=""; sleep 1
  done
  [ -z "$xy" ] && { echo "NO ENCONTRADO: $1" >&2; return 1; }
  adb shell input tap $xy
}
shot() { adb exec-out screencap -p > "$1"; }
tb_on() {
  adb shell settings put secure enabled_accessibility_services $TBSVC
  adb shell settings put secure accessibility_enabled 1
}
tb_off() {
  adb shell settings delete secure enabled_accessibility_services
  adb shell settings put secure accessibility_enabled 0
}

speech() { adb logcat -d | grep -o 'Speaking fragment text="[^"]*"' | sed 's/^Speaking fragment text="//; s/"$//' | awk 'BEGIN{ORS=" ¦ "}{print}' | sed 's/ ¦ $//'; }

# Ayudante UiAutomation (helper/ax.jar): list|all|next|prev|focus N|at X Y|click|scroll|focused
ax_push() { adb push "$OUT/helper/ax.jar" /data/local/tmp/ax.jar >/dev/null; }
ax() { adb shell "CLASSPATH=/data/local/tmp/ax.jar app_process /system/bin Ax $*" 2>&1 </dev/null | tr -d '\r'; }
