source $CICLO/runs/97/scripts/lib.sh
reset_state; CASE_DIR=$RUN/casos/EX20; SHOT_N=20
trap 'adb shell settings put secure ui_night_mode 1; sleep 1; adb shell settings put secure ui_night_mode 0; adb shell settings put system font_scale 1.0; adb shell settings put system show_touches 0' EXIT
adb emu screenrecord start --time-limit 120 --fps 15 $CASE_DIR/EX20b_oscuro.webm >/dev/null 2>&1; sleep 1; adb shell settings put system show_touches 1
adb shell settings put secure ui_night_mode 2; sleep 3; adb shell cmd uimode night
open_route; sleep 3; shot oscuro_catalogo
open_route albums/100; sleep 3; shot oscuro_detalle
open_route create_album; sleep 3; shot oscuro_form
open_route artists_tab; sleep 3; shot oscuro_artistas
net_off; open_route; sleep 4; shot oscuro_error; net_on
adb emu screenrecord stop >/dev/null 2>&1; sleep 3
ffmpeg -loglevel error -y -i $CASE_DIR/EX20b_oscuro.webm -c:v libx264 -crf 28 -preset veryfast -pix_fmt yuv420p -vf scale=-2:960 -an $CASE_DIR/EX20b_oscuro.mp4 && rm $CASE_DIR/EX20b_oscuro.webm
