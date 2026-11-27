source $CICLO/runs/97/scripts/lib.sh
reset_state; CASE_DIR=$RUN/casos/EX08; SHOT_N=20
adb emu screenrecord start --time-limit 120 --fps 15 $CASE_DIR/EX08b_icono.webm >/dev/null 2>&1; sleep 1
adb shell settings put system show_touches 1
open_route collectors/100; sleep 3; key KEYCODE_HOME; sleep 2
adb shell input swipe 540 1800 540 500 300; sleep 2
for i in 1 2 3 4 5 6; do b=$(bounds_of '^Vinilos$'); [ -n "$b" ] && break; adb shell input swipe 540 1700 540 600 300; sleep 1; done
echo "bounds Vinilos: $b"; shot cajon
tap_text '^Vinilos$'; sleep 3; texts | head -3; shot vuelta_icono
adb emu screenrecord stop >/dev/null 2>&1; sleep 3
ffmpeg -loglevel error -y -i $CASE_DIR/EX08b_icono.webm -c:v libx264 -crf 28 -preset veryfast -pix_fmt yuv420p -vf scale=-2:960 -an $CASE_DIR/EX08b_icono.mp4 && rm $CASE_DIR/EX08b_icono.webm
adb shell settings put system show_touches 0
