source $CICLO/runs/97/scripts/lib.sh
mkdir -p $RUN/tmp; CASE_DIR=$RUN/tmp; SHOT_N=0
adb shell settings get global airplane_mode_on; adb shell settings get system accelerometer_rotation; adb shell settings get system font_scale; adb shell getprop ro.build.version.release
open_route; sleep 3; shot catalogo; texts | head -40
open_route create_album; sleep 2; shot crear; dump | grep -o 'class="[^"]*"[^>]*text="[^"]*"[^>]*bounds="[^"]*"' | head -40
