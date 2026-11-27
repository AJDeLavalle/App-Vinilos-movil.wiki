source $CICLO/runs/97/scripts/lib.sh
reset_state; CASE_DIR=$RUN/tmp; SHOT_N=80
adb shell svc wifi disable; adb shell svc data enable; sleep 3
adb emu network delay 3000; adb emu network speed gsm >/dev/null
adb shell dumpsys connectivity | grep -E "Active default network|NetworkAgentInfo.*CONNECTED" | head -3 | cut -c1-160
open_route; for i in 1 2 3 4 5 6 7 8 9 10 11 12; do sleep 1; echo "t=$i: $(texts | head -1)"; done
adb emu network delay none >/dev/null; adb emu network speed full >/dev/null; reset_state
