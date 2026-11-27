source $CICLO/runs/97/scripts/lib.sh
adb shell cmd connectivity airplane-mode disable; adb shell svc wifi enable; adb shell svc data enable
adb shell settings put system accelerometer_rotation 1; adb shell settings put system user_rotation 0
adb shell settings put system font_scale 1.0; adb shell settings put system show_touches 0; adb shell settings delete secure ui_night_mode
adb emu network delay none >/dev/null; adb emu network speed full >/dev/null
adb root >/dev/null 2>&1; sleep 3; echo "reglas iptables 3000: $(adb shell 'iptables -L OUTPUT -n | grep -c 3000')"; adb unroot >/dev/null 2>&1; sleep 3
echo "airplane=$(adb shell settings get global airplane_mode_on) rot_auto=$(adb shell settings get system accelerometer_rotation) font=$(adb shell settings get system font_scale) touches=$(adb shell settings get system show_touches) wifi=$(adb shell settings get global wifi_on)"
adb shell input keyevent KEYCODE_HOME
