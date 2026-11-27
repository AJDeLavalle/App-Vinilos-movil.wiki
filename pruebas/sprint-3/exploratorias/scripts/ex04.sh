source $CICLO/runs/97/scripts/lib.sh
reset_state; case_begin EX04
for r in albums/99999 albums/0 albums/-5 albums/abc albums/2147483648 albums/1e3; do
  echo "=== ruta $r"; adb logcat -c; adb logcat -b crash -c
  open_route "$r"; sleep 3; echo "$(alive)"; texts | head -3; echo "crash: $(adb logcat -d -b crash | grep -c 'FATAL EXCEPTION')"
  shot "ruta_$(echo $r | tr '/-' '__')"
done
echo "=== Atrás desde detalle inexistente"; open_route albums/99999; sleep 3; back; sleep 2; texts | head -2; shot atras_desde_no_existe
case_end
