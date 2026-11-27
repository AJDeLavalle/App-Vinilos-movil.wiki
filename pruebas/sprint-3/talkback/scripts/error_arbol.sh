#!/bin/bash
# Árbol de accesibilidad del estado de error de carga (modo avión) y prueba de enfocar/activar "Reintentar".
source "$(dirname "$0")/lib.sh"
trap 'adb shell cmd connectivity airplane-mode disable; tb_off' EXIT
adb shell am force-stop $TB; adb shell input keyevent KEYCODE_HOME; sleep 1
ax_push; tb_on; sleep 8
adb shell cmd connectivity airplane-mode enable; sleep 4
adb shell am start -W -S -n $PKG/.MainActivity >/dev/null; sleep 6
ax all > $OUT/logs/carga_lista_albumes_arbol.txt
dump > $OUT/logs/carga_lista_albumes_uia.xml
python3 -I - <<PY
import re
x=open("$OUT/logs/carga_lista_albumes_uia.xml").read()
for m in re.finditer(r'<node [^>]*>', x):
    t=m.group(0)
    if 'co.edu.uniandes' in t and ('Reintentar' in t or 'conectarnos' in t): print(t[:400])
PY
adb logcat -c; ax at 540 1200 ; sleep 3; echo "habla al enfocar centro: $(speech)"
shot $OUT/capturas/mensajes_carga/error_lista_albumes.png
