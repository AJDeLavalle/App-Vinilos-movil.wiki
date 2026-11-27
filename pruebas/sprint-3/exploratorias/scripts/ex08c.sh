source $CICLO/runs/97/scripts/lib.sh
reset_state; CASE_DIR=$RUN/casos/EX08; SHOT_N=30
adb emu screenrecord start --time-limit 150 --fps 15 $CASE_DIR/EX08c_icono_real.webm >/dev/null 2>&1; sleep 1
adb shell settings put system show_touches 1
adb shell am force-stop $PKG; key KEYCODE_HOME; sleep 2
open_drawer() { adb shell input swipe 540 1800 540 500 300; sleep 2; for i in 1 2 3 4 5 6; do b=$(bounds_of '^Vinilos$'); [ -n "$b" ] && break; adb shell input swipe 540 1700 540 600 300; sleep 1; done; }
open_drawer; tap_text '^Vinilos$'; sleep 4
tap_text '^Coleccionistas$'; sleep 3; tap_text '^Manolo Bellon$'; sleep 3; texts | head -3; shot detalle_ui
key KEYCODE_HOME; sleep 2
open_drawer; tap_text '^Vinilos$'; sleep 3; texts | head -3; shot vuelta_icono_real
adb emu screenrecord stop >/dev/null 2>&1; sleep 3
ffmpeg -loglevel error -y -i $CASE_DIR/EX08c_icono_real.webm -c:v libx264 -crf 28 -preset veryfast -pix_fmt yuv420p -vf scale=-2:960 -an $CASE_DIR/EX08c_icono_real.mp4 && rm $CASE_DIR/EX08c_icono_real.webm
adb shell settings put system show_touches 0
