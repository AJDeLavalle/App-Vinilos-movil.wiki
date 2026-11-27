source $CICLO/runs/97/scripts/lib.sh
reset_state; case_begin EX14
echo "albumes antes: $(album_count)  (ids: $(curl -s localhost:3000/albums | python3 -I -c 'import sys,json;print(sorted(a["id"] for a in json.load(sys.stdin)))'))"
open_route create_album; sleep 3
fill_valid "EX14 doble toque"; scroll_down
b=$(bounds_of '^Guardar álbum$'); set -- $b; X=$(( ($1+$3)/2 )); Y=$(( ($2+$4)/2 )); echo "Guardar en $X,$Y"
shot antes_de_guardar
adb shell "input tap $X $Y; input tap $X $Y; input tap $X $Y"; sleep 1; shot justo_despues
sleep 4; shot tras_4s; texts | head -4; echo "foco: $(focus)"
echo "albumes despues: $(album_count)  (ids: $(curl -s localhost:3000/albums | python3 -I -c 'import sys,json;print(sorted(a["id"] for a in json.load(sys.stdin)))'))"
curl -s localhost:3000/albums | python3 -I -c 'import sys,json; print([ (a["id"],a["name"]) for a in json.load(sys.stdin) if "EX14" in a["name"]])'
back; sleep 2; echo "tras Atrás: $(texts | head -2 | tr '\n' ' ')"; alive
case_end
