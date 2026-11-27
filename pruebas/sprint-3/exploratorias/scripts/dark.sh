source $CICLO/runs/97/scripts/lib.sh
adb shell cmd uimode night yes; adb shell cmd uimode night; adb shell settings get secure ui_night_mode
adb shell cmd uimode night no; adb shell cmd uimode night auto
