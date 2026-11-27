source $CICLO/runs/97/scripts/lib.sh
adb shell ime list -s; adb shell settings get secure default_input_method
adb shell pm list packages | grep -iE "keyboard|latin|gboard|clip"
adb shell getprop ro.build.version.sdk; adb shell getprop persist.sys.locale; adb shell getprop ro.product.locale
