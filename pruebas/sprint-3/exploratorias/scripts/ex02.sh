source $CICLO/runs/97/scripts/lib.sh
reset_state; case_begin EX02
open_route; sleep 3
echo "--- 30 toques rapidos alternando pestañas (sin pausa)"
adb shell 'for i in 1 2 3 4 5 6 7 8 9 10; do input tap 540 2038; input tap 907 2038; input tap 173 2038; done'
sleep 3; alive; shot tras_toques_pestanas; texts | head -4
echo "--- doble toque en tarjeta 1"
adb logcat -c
adb shell 'input tap 540 480; input tap 540 480'; sleep 3; shot tras_doble_toque
adb logcat -d -s VinilosNav:I | sed 's/^/  /'
texts | head -4
back; sleep 2; shot tras_un_atras; texts | head -3; echo "foco: $(focus)"
echo "--- triple toque en Ver detalles de tarjeta 2"
adb logcat -c
adb shell 'input tap 540 770; input tap 540 770; input tap 540 770'; sleep 3; adb logcat -d -s VinilosNav:I | sed 's/^/  /'
back; sleep 2; texts | head -3; echo "foco: $(focus)"; shot tras_atras_triple
back; sleep 2; echo "foco tras 2o atras: $(focus)"
case_end
