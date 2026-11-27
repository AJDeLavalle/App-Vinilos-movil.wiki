source $CICLO/runs/97/scripts/lib.sh
reset_state; case_begin EX06
for r in artists/BAND/100 artists/MUSICIAN/101 artists/BAND/99999 artists/FOO/101 artists/musician/100; do
  echo "=== ruta $r"; adb logcat -b crash -c
  open_route "$r"; sleep 3; alive; texts | head -4; echo "crash: $(adb logcat -d -b crash | grep -c 'FATAL EXCEPTION')"
  shot "ruta_$(echo $r | tr '/' '_')"
done
echo "=== navegación circular álbum→artista→álbum x4 y Atrás repetido"
open_route albums/100; sleep 3
for i in 1 2 3 4; do
  tap_text '^Ver artista'; sleep 2
  tap_text '^Buscando América$' || tap_text '^A Night at the Opera$'; sleep 2
done
shot tras_ciclos; texts | head -3
n=0; for i in 1 2 3 4 5 6 7 8 9 10 11 12; do back; sleep 1; n=$((n+1)); f=$(focus | grep -c vinilos); [ "$f" = 0 ] && break; done
echo "pulsaciones de Atrás hasta salir de la app: $n"; echo "foco: $(focus)"; shot tras_atras_repetido
case_end
