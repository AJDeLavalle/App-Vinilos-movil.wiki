source $CICLO/runs/97/scripts/lib.sh
reset_state; case_begin EX18
ntracks() { curl -s localhost:3000/albums/3 | python3 -I -c 'import sys,json;print([ (t["name"],t["duration"]) for t in json.load(sys.stdin)["tracks"]])'; }
echo "tracks antes: $(ntracks)"
open_route albums/3/tracks/new; sleep 3
edit_tap 0; type_text "EX18 tema uno"; sleep 1; hide_kb; edit_tap 1; type_text 3:45; sleep 1; hide_kb
echo "--- rotar con formulario lleno"
rotate_land; sleep 3; shot horizontal; nodes | grep EditText | cut -c1-80; rotate_port; sleep 3; shot vertical; nodes | grep EditText | cut -c1-80
echo "--- triple toque en Asociar track"
b=$(bounds_of '^Asociar track$'); set -- $b; X=$(( ($1+$3)/2 )); Y=$(( ($2+$4)/2 )); echo "boton en $X,$Y"
adb shell "input tap $X $Y; input tap $X $Y; input tap $X $Y"; sleep 4; shot tras_triple; texts | head -12; echo "foco: $(focus | cut -c1-90)"
echo "tracks tras triple: $(ntracks)"
echo "--- segundo track sin red"
open_route albums/3/tracks/new; sleep 3
edit_tap 0; type_text "EX18 sin red"; hide_kb; edit_tap 1; type_text 2:10; hide_kb
net_off; tap_text '^Asociar track$'; sleep 4; shot sin_red; texts | grep -E "pudimos|Revisa|inesperado|Asociar"; echo "tracks: $(ntracks)"
net_on; tap_text '^Asociar track$'; sleep 4; shot reintento; texts | head -10
echo "tracks final: $(ntracks)"; alive
case_end
