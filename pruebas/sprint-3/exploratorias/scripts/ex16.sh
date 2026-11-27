source $CICLO/runs/97/scripts/lib.sh
reset_state; case_begin EX16
trap 'unblock_backend >/dev/null 2>&1' EXIT
ids() { curl -s localhost:3000/albums | python3 -I -c 'import sys,json;print([(a["id"],a["name"]) for a in json.load(sys.stdin) if a["id"]<100 and "EX16" in a["name"]])'; }
echo "=== A: Atrás con la petición colgada (backend bloqueado solo en el emulador)"
echo "antes: $(album_count) $(ids)"
open_route create_album; sleep 3
fill_valid "EX16A atras colgado"; scroll_down
block_backend
tap_text '^Guardar álbum$'; sleep 3; shot A_guardando; texts | grep -E "Guardando|Guardar|$ERR_RE"; nodes | grep -E "Button" | head -3
back; sleep 2; shot A_tras_atras; echo "pantalla: $(texts | head -3 | tr '\n' ' ')"; echo "$(alive)"
sleep 12; shot A_12s_despues; texts | head -3
echo "reglas restantes: $(unblock_backend)"
sleep 2; echo "despues A: $(album_count) $(ids)"
echo "=== B: matar el proceso justo tras Guardar (backend sano)"
open_route create_album; sleep 3
fill_valid "EX16B kill"; scroll_down
b=$(bounds_of '^Guardar álbum$'); set -- $b; X=$(( ($1+$3)/2 )); Y=$(( ($2+$4)/2 ))
adb shell "input tap $X $Y; am force-stop $PKG"; sleep 3; echo "$(alive)"
echo "despues B: $(album_count) $(ids)"
open_route; sleep 4; scroll_down; scroll_down; shot B_catalogo_con_huerfano; texts | tail -8
curl -s localhost:3000/albums | python3 -I -c 'import sys,json
for a in json.load(sys.stdin):
    if "EX16B" in a["name"]: print("API:", a["id"], a["name"], "performers:", a.get("performers"))'
case_end
