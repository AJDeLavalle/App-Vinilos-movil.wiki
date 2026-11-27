#!/bin/bash
# Mensajes temporales / errores: HU07 (crear álbum), HU08 (asociar track) y error de carga de listas (modo avión).
# Uso (dentro de with-emulator.sh): mensajes.sh hu07|hu08|carga
source "$(dirname "$0")/lib.sh"; source "$(dirname "$0")/lib_rec.sh"
CASO=$1; mkdir -p $OUT/logs
TSV=$OUT/logs/mensajes_$CASO.tsv; : > $TSV; N=0
case $CASO in hu07) HU=HU07; ROUTE=create_album;; hu08) HU=HU08; ROUTE=albums/100/tracks/new;; carga) HU=carga;; esac
D=$OUT/capturas/mensajes_$CASO; mkdir -p $D
launch() { # ruta o -
  if [ "$1" = "-" ]; then adb shell am start -W -S -n $PKG/.MainActivity >/dev/null; else adb shell am start -W -S -n $PKG/.MainActivity --es start_route "$1" >/dev/null; fi; sleep ${ESPERA:-6}; }
step() { # nombre espera : registra lo que habló TalkBack desde el último logcat -c
  local name=$1 w=${2:-3}; sleep $w; local sp; sp=$(speech); N=$((N+1)); local f=$(printf "%02d_%s.png" $N "$name")
  shot $D/$f; echo -e "$N\t$name\t$sp\tcapturas/mensajes_$CASO/$f" | tee -a $TSV; rec_tick
}
hide_kb() { if adb shell dumpsys input_method | grep -qE 'mInputShown=true|isInputViewShown=true'; then adb shell input keyevent KEYCODE_BACK; sleep 1; fi; }
type_in() { # x y texto
  adb shell input tap $1 $2 </dev/null; sleep 1.5; adb logcat -c; adb shell input text "$3" </dev/null; sleep 1; hide_kb; }
walk() { # recorre con 'next' desde el primer elemento hasta el fin (máx $1 pasos)
  ax clearfocus >/dev/null; sleep 0.5; adb logcat -c; ax focus 0 >/dev/null; step "lectura_1" 2.5
  local i out; for i in $(seq 2 ${1:-16}); do adb logcat -c; out=$(ax next); [ "$out" = "END" ] && break; step "lectura_$i" 2.5; done; }
goto_label() { # enfoca el elemento cuyo habla contiene $1
  ax clearfocus >/dev/null; sleep 0.5; adb logcat -c; ax focus 0 >/dev/null; sleep 2
  local i out sp; for i in $(seq 1 30); do sp=$(speech); echo "$sp" | grep -q "$1" && return 0; adb logcat -c; out=$(ax next); [ "$out" = "END" ] && return 1; sleep 2; done; return 1; }
activate() { adb logcat -c; ax click; }

adb shell am force-stop $TB; adb shell input keyevent KEYCODE_HOME; sleep 1
ax_push; tb_on; sleep 8
rec_init mensajes_$CASO; rec_start; sleep 2

case $CASO in
hu07|hu08)
  if [ $CASO = hu07 ]; then LBL="Guardar álbum"; F1="540 452"; F2="540 1252"; F3="540 1452"; else LBL="Asociar track. Button"; F1="540 442"; F2="540 642"; F3=""; fi
  echo "### $HU formulario vacío"
  adb logcat -c; launch $ROUTE; step "apertura" 1
  goto_label "$LBL"; step "foco_en_enviar" 0.5
  activate; step "enviar_vacio_0s" 1.0
  step "enviar_vacio_3s" 3
  walk 20
  echo "### $HU datos inválidos"
  adb logcat -c; launch $ROUTE; step "apertura2" 1
  if [ $CASO = hu07 ]; then
    type_in $F1 "A"; step "tras_escribir_nombre" 1
    type_in $F2 "2099-01-01"; step "tras_escribir_fecha_futura" 1
    type_in $F3 "abc"; step "tras_escribir_portada_invalida" 1
  else
    type_in $F1 "Track de prueba"; step "tras_escribir_nombre" 1
    type_in $F2 "abc"; step "tras_escribir_duracion_invalida" 1
  fi
  goto_label "$LBL"; step "foco_en_enviar2" 0.5
  activate; step "enviar_invalido_0s" 1.0
  step "enviar_invalido_3s" 3
  walk 20
  ;;
carga)
  trap 'adb shell cmd connectivity airplane-mode disable' EXIT
  adb shell cmd connectivity airplane-mode enable; sleep 4
  echo "airplane_mode=$(adb shell settings get global airplane_mode_on)" | tee -a $TSV
  for r in "-:lista_albumes" "artists_tab:lista_artistas" "albums/100:detalle_album"; do
    ruta=${r%%:*}; nom=${r##*:}
    adb logcat -c; launch $ruta; step "${nom}_error" 3
    ax list > $OUT/logs/carga_${nom}_elementos.txt
    walk 8
  done
  adb shell cmd connectivity airplane-mode disable; sleep 5
  echo "airplane_mode=$(adb shell settings get global airplane_mode_on)" | tee -a $TSV
  # reintentar tras recuperar la red: lista de álbumes
  adb logcat -c; launch -; step "lista_albumes_con_red" 3
  ;;
esac
rec_finish
tb_off; adb shell settings put system show_touches 0
