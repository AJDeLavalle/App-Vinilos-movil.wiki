source $CICLO/runs/97/scripts/lib.sh
reset_state; case_begin EX01
net_off; echo "airplane=$(adb shell settings get global airplane_mode_on)"
open_route; sleep 4; shot sin_red_arranque; texts
net_on; sleep 2; shot red_vuelve_sin_tocar; texts | head -5
tap_text '^Reintentar$'; sleep 4; shot tras_reintentar; texts | head -8
echo "--- red off con la lista ya cargada, volver a pestaña"
net_off; tap_text '^Artistas$'; sleep 4; shot artistas_sin_red; texts | head; tap_text '^Álbumes$'; sleep 3; shot albumes_sin_red_cache; texts | head -6
net_on; alive
case_end
