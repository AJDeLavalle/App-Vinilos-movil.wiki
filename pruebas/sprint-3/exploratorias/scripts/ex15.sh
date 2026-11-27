source $CICLO/runs/97/scripts/lib.sh
reset_state; case_begin EX15
echo "antes: $(album_count)"
open_route create_album; sleep 3
fill_valid "EX15 sin red"; scroll_down
net_off; echo "airplane=$(adb shell settings get global airplane_mode_on)"
tap_text '^Guardar álbum$'; sleep 4; shot guardar_sin_red; texts | grep -E "$ERR_RE|Guardar|Guardando"; echo "foco: $(focus | cut -c1-80)"
echo "tras fallo: $(album_count)"
scroll_up; shot datos_conservados; nodes | grep EditText | cut -c1-90 | head -7
echo "--- red vuelve y se reintenta con el mismo formulario"
net_on; scroll_down; tap_text '^Guardar álbum$'; sleep 4; shot tras_reintento; texts | head -3
echo "despues: $(album_count)"; curl -s localhost:3000/albums | python3 -I -c 'import sys,json; print([(a["id"],a["name"]) for a in json.load(sys.stdin) if "EX15" in a["name"]])'
alive
case_end
