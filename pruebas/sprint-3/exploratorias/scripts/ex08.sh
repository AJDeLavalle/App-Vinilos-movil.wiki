source $CICLO/runs/97/scripts/lib.sh
reset_state; case_begin EX08
open_route collectors/100; sleep 3; shot detalle; texts | head -5
scroll_down; sleep 1
echo "--- HOME y matar proceso en segundo plano"
key KEYCODE_HOME; sleep 2; adb shell am kill $PKG; sleep 2; echo "tras kill: $(alive)"
shot launcher
key KEYCODE_APP_SWITCH; sleep 2; shot recientes
tap_xy 540 1000; sleep 4; shot vuelve_de_recientes; echo "$(alive)"; texts | head -6
echo "--- Atrás tras restauración"
back; sleep 2; texts | head -3; shot atras_tras_restauracion
echo "--- HOME y volver tocando el ícono Vinilos del launcher (sin matar)"
open_route collectors/100; sleep 3; key KEYCODE_HOME; sleep 2
adb shell input swipe 540 1800 540 500 300; sleep 2; shot cajon_apps
tap_text '^Vinilos$'; sleep 3; texts | head -3; shot vuelta_icono
echo "--- Atrás en detalle, 5 veces rápido (toques de Atrás seguidos)"
open_route collectors/100; sleep 3
adb shell 'input keyevent KEYCODE_BACK; input keyevent KEYCODE_BACK; input keyevent KEYCODE_BACK; input keyevent KEYCODE_BACK; input keyevent KEYCODE_BACK'; sleep 2
echo "foco: $(adb shell dumpsys activity activities | grep mResumedActivity | head -1)"; alive; shot atras_rafaga
case_end
