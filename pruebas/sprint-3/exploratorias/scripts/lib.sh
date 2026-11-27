#!/usr/bin/env bash
# Funciones comunes de las pruebas exploratorias (issue #97). Se carga dentro de with-emulator.sh
# (ANDROID_SERIAL ya apunta a Vinilos_API29). Uso: source lib.sh
PKG=co.edu.uniandes.vinilos
CICLO=${CICLO:-$HOME/Development/miso/moviles/.ciclo-vinilos}
RUN=$CICLO/runs/97
A() { adb "$@" | tr -d '\r'; }
sh_() { adb shell "$@" | tr -d '\r'; }
W=1080; H=2280

# --- ciclo de un caso ---
# case_begin EX01  -> prepara carpeta, limpia logcat, empieza grabación
case_begin() {
  EX=$1; D=$RUN/casos/$EX; mkdir -p "$D"; CASE_DIR=$D; SHOT_N=0
  adb shell settings put system show_touches 1
  adb logcat -c; adb logcat -b crash -c
  adb emu screenrecord start --time-limit 180 --fps 15 "$D/$EX.webm" >/dev/null 2>&1
  sleep 1
}
# case_end -> detiene grabación, convierte, guarda logcat y crashes
case_end() {
  sleep 1
  adb emu screenrecord stop >/dev/null 2>&1; sleep 3
  adb logcat -d -b crash > "$CASE_DIR/crash.log" 2>&1
  adb logcat -d -v time AndroidRuntime:E VinilosNav:I '*:S' > "$CASE_DIR/logcat.log" 2>&1
  [ -s "$CASE_DIR/crash.log" ] || rm -f "$CASE_DIR/crash.log"
  if [ -f "$CASE_DIR/$EX.webm" ]; then
    ffmpeg -loglevel error -y -i "$CASE_DIR/$EX.webm" -c:v libx264 -crf 28 -preset veryfast -pix_fmt yuv420p -vf scale=-2:960 -an "$CASE_DIR/$EX.mp4" && rm -f "$CASE_DIR/$EX.webm"
  fi
  adb shell settings put system show_touches 0
  echo "== $EX terminado; crash.log: $([ -f "$CASE_DIR/crash.log" ] && echo SI || echo no)"
}
# shot nombre -> captura numerada
shot() { SHOT_N=$((SHOT_N+1)); adb exec-out screencap -p > "$CASE_DIR/$(printf %02d $SHOT_N)_$1.png"; }

# --- interacción ---
dump() { adb shell uiautomator dump /sdcard/ui.xml >/dev/null 2>&1; adb shell cat /sdcard/ui.xml | tr -d '\r'; }
# bounds_of <regex-texto> -> "x1 y1 x2 y2" del primer nodo cuyo text/content-desc coincide
bounds_of() {
  dump | python3 -I -c '
import sys,re
pat=re.compile(sys.argv[1]); xml=sys.stdin.read()
for m in re.finditer(r"<node [^>]*>", xml):
    n=m.group(0)
    t=re.search(r"\btext=\"([^\"]*)\"",n); c=re.search(r"content-desc=\"([^\"]*)\"",n)
    vals=[(t.group(1) if t else ""),(c.group(1) if c else "")]
    if any(v and pat.search(v) for v in vals):
        b=re.search(r"bounds=\"\[(\d+),(\d+)\]\[(\d+),(\d+)\]\"",n)
        print(*b.groups()); break
' "$1"
}
# tap_text <regex> -> toca el centro; devuelve 1 si no lo encuentra
tap_text() {
  local b; b=$(bounds_of "$1"); [ -z "$b" ] && { echo "NO ENCONTRADO: $1" >&2; return 1; }
  set -- $b; adb shell input tap $(( ($1+$3)/2 )) $(( ($2+$4)/2 ))
}
tap_xy() { adb shell input tap "$1" "$2"; }
# type_text "hola mundo" -> input text (espacios como %s); ASCII solamente
type_text() { local t=${1// /%s}; t=${t//\'/\'\\\'\'}; adb shell "input text '$t'"; }
# errors -> lista los mensajes de error visibles arriba y abajo del formulario
ERR_RE='admite|válid|Ingresa|Selecciona|futura|Revisa|pudimos|inesperado'
errors() { hide_kb; sleep 2; scroll_up; scroll_up; texts | grep -E "$ERR_RE" | sort -u; scroll_down; scroll_down; texts | grep -E "$ERR_RE" | sort -u; }
key() { adb shell input keyevent "$@"; }
back() { adb shell input keyevent KEYCODE_BACK; }
# ime -> imprime si el teclado está visible
kb_shown() { adb shell dumpsys input_method | grep -c 'mInputShown=true'; }
# open_route [ruta]  -> arranque en frío en esa pantalla (sin ruta: catálogo)
open_route() {
  if [ -n "${1:-}" ]; then adb shell am start -W -S -n $PKG/.MainActivity --es start_route "$1" >/dev/null
  else adb shell am start -W -S -n $PKG/.MainActivity >/dev/null; fi
  sleep 2
}
# visible_texts -> lista de textos/content-desc no vacíos de la pantalla (para decidir resultados)
texts() {
  dump | python3 -I -c '
import sys,re
xml=sys.stdin.read()
for n in re.findall(r"<node [^>]*>", xml):
    t=re.search(r"\btext=\"([^\"]*)\"",n); c=re.search(r"content-desc=\"([^\"]*)\"",n)
    for v in ((t.group(1) if t else ""),(c.group(1) if c else "")):
        if v.strip(): print(v)
'
}
rotate_land() { adb shell settings put system accelerometer_rotation 0; adb shell settings put system user_rotation 1; }
rotate_port() { adb shell settings put system accelerometer_rotation 0; adb shell settings put system user_rotation 0; }
net_off() { adb shell cmd connectivity airplane-mode enable; sleep 3; }
net_on()  { adb shell cmd connectivity airplane-mode disable; sleep 4; }
alive() { adb shell pidof $PKG >/dev/null 2>&1 && echo "proceso vivo" || echo "PROCESO MUERTO"; }
focus() { adb shell dumpsys window | grep -E 'mCurrentFocus' | head -1; }
# estado limpio al terminar cada caso
reset_state() {
  ensure_apk
  net_on_quiet=$(adb shell cmd connectivity airplane-mode disable 2>&1); adb shell svc wifi enable; adb shell svc data enable
  rotate_port; adb shell settings put system accelerometer_rotation 1
  adb shell settings put system font_scale 1.0; adb shell settings put system show_touches 0
  adb shell settings put system user_rotation 0
}
# nodes -> clase | texto | desc | clickable | bounds, de la pantalla actual
nodes() {
  dump | python3 -I -c '
import sys,re
xml=sys.stdin.read()
for n in re.findall(r"<node [^>]*>", xml):
    g=lambda k:(re.search(k+r"=\"([^\"]*)\"",n) or [0,""])[1]
    print(g("class").split(".")[-1],"|",g("text"),"|",g("content-desc"),"|click=",g("clickable"),"|",g("bounds"))
'
}

# --- formulario crear álbum: índices de EditText 0=Nombre 1=Artista 2=Género 3=Sello 4=Fecha 5=URL 6=Descripción ---
edit_bounds() {
  dump | python3 -I -c '
import sys,re
xml=sys.stdin.read(); i=int(sys.argv[1]); k=0
for n in re.findall(r"<node [^>]*>", xml):
    if "EditText" in n:
        if k==i:
            b=re.search(r"bounds=\"\[(\d+),(\d+)\]\[(\d+),(\d+)\]\"",n); print(*b.groups()); break
        k+=1
' "$1"
}
edit_tap() { local b i=0; sleep 0.5; b=$(edit_bounds "$1")
  while [ -z "$b" ] && [ $i -lt 3 ]; do scroll_down; b=$(edit_bounds "$1"); i=$((i+1)); done
  [ -z "$b" ] && { echo "NO EditText $1" >&2; return 1; }
  set -- $b; adb shell input tap $(( ($1+$3)/2 )) $(( ($2+$4)/2 )); sleep 1; }
# pick idx "texto": abre el desplegable y elige la opción
pick() { edit_tap "$1"; sleep 1; tap_text "^$2\$"; sleep 1; }
fill_name() { edit_tap 0; type_text "$1"; }
fill_date() { edit_tap 4; type_text "$1"; }
fill_cover() { edit_tap 5; type_text "$1"; }
fill_desc() { edit_tap 6; type_text "$1"; }
COVER_OK=https://i.pinimg.com/564x/aa/5f/ed/aa5fed7fac61cc8f41d1e79db917a7cd.jpg
fill_valid() { # name
  fill_name "$1"; hide_kb
  pick 1 Queen; pick 2 Rock; pick 3 EMI
  fill_date 01/01/2020; hide_kb
  fill_cover $COVER_OK; hide_kb
  fill_desc "Descripcion de prueba exploratoria"; hide_kb
}
scroll_down() { adb shell input swipe 540 1700 540 600 300; sleep 1; }
scroll_up() { adb shell input swipe 540 600 540 1700 300; sleep 1; }
album_count() { curl -s http://localhost:3000/albums | python3 -I -c 'import sys,json; d=json.load(sys.stdin); print(len(d), "ids max", max(a["id"] for a in d))'; }
NOTES=$RUN/notas.md
note() { echo "$*" >> $NOTES; echo "NOTA: $*"; }

# Otro agente comparte este AVD entre scripts: reinstala mi APK si el instalado difiere.
ensure_apk() {
  local mine inst
  mine=$(md5 -q $RUN/vinilos-debug-develop.apk)
  inst=$(adb shell md5sum "$(adb shell pm path $PKG | head -1 | sed 's/package://' | tr -d '\r')" | awk '{print $1}')
  if [ "$mine" != "$inst" ]; then echo "APK distinto en el AVD: reinstalo el mío"; adb install -r $RUN/vinilos-debug-develop.apk; fi
}

hide_kb() { if [ "$(kb_shown)" != 0 ]; then back; sleep 1; fi; }

# Bloqueo del backend SOLO en este emulador (iptables dentro del AVD; no toca el backend ni a otros agentes).
block_backend() { adb root >/dev/null 2>&1; sleep 3; adb shell "iptables -I OUTPUT 1 -d 10.0.2.2 -p tcp --dport 3000 -j DROP"; adb unroot >/dev/null 2>&1; sleep 3; }
unblock_backend() { adb root >/dev/null 2>&1; sleep 3; adb shell "iptables -D OUTPUT -d 10.0.2.2 -p tcp --dport 3000 -j DROP" 2>/dev/null; adb shell "iptables -L OUTPUT -n | grep -c 3000"; adb unroot >/dev/null 2>&1; sleep 3; }
night() { adb shell cmd uimode night "$1" >/dev/null 2>&1; sleep 2; }
