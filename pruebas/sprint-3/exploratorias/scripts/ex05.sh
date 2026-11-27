source $CICLO/runs/97/scripts/lib.sh
reset_state; case_begin EX05
open_route artists_tab; sleep 3; shot lista_artistas; texts | head -12
echo "--- cortar red y abrir Queen"
net_off; tap_text '^Queen$'; sleep 4; shot detalle_sin_red; texts | head -6
echo "--- Atrás con error y entrar otra vez"
back; sleep 2; texts | head -3; shot atras_a_lista
tap_text '^Queen$'; sleep 3; shot reintento_sin_red
echo "--- red vuelve, Reintentar"
net_on; tap_text '^Reintentar$'; sleep 4; shot tras_reintentar; texts | head -8; alive
case_end
