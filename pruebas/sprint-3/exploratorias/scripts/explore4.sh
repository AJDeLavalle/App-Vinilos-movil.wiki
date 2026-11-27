source $CICLO/runs/97/scripts/lib.sh
CASE_DIR=$RUN/tmp; SHOT_N=30
open_route create_album; sleep 2
tap_xy 540 490; sleep 2
adb shell input swipe 210 2050 210 2050 900; sleep 1; shot longcomma
