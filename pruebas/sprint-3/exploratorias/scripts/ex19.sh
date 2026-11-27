source $CICLO/runs/97/scripts/lib.sh
reset_state; case_begin EX19
open_route create_album; sleep 3
fill_valid "EX19 segundo plano"; scroll_up; shot lleno_antes; nodes | grep EditText | cut -c1-70 | head -7
echo "--- HOME 5 s y volver por Recientes (proceso vivo)"
key KEYCODE_HOME; sleep 5; key KEYCODE_APP_SWITCH; sleep 2; tap_xy 540 1000; sleep 3; shot vuelta_sin_matar; nodes | grep EditText | cut -c1-70 | head -7
echo "--- HOME + matar proceso + volver por Recientes"
key KEYCODE_HOME; sleep 3; adb shell am kill $PKG; sleep 2; echo "tras kill: $(alive)"
key KEYCODE_APP_SWITCH; sleep 2; shot recientes; tap_xy 540 1000; sleep 4; shot vuelta_tras_kill; echo "$(alive)"
texts | head -4; echo "EditTexts:"; nodes | grep -E "EditText|Spinner" | cut -c1-70 | head -8
echo "--- Atrás tras restauración"; back; sleep 2; texts | head -2; echo "foco: $(adb shell dumpsys activity activities | grep mResumedActivity | head -1 | cut -c1-110)"
case_end
