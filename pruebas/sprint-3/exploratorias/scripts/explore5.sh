source $CICLO/runs/97/scripts/lib.sh
CASE_DIR=$RUN/tmp; SHOT_N=40
open_route create_album; sleep 2
tap_xy 540 490; sleep 2
adb shell input swipe 865 2050 865 2050 900; sleep 1; shot longdot
back; sleep 1; 
adb shell input swipe 990 2050 990 2050 900; sleep 1; shot longenter
adb shell input swipe 108 1840 108 1840 900; sleep 1; shot long_a
