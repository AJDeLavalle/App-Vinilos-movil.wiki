source $CICLO/runs/97/scripts/lib.sh
CASE_DIR=$RUN/tmp; SHOT_N=50
open_route create_album; sleep 2
tap_text '^Descripción'; sleep 2; shot desc_kb; nodes | grep -i edittext
adb shell input swipe 985 2050 985 2050 1000; sleep 1; shot longenter_desc
