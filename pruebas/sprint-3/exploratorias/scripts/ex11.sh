source $CICLO/runs/97/scripts/lib.sh
reset_state; case_begin EX11
rep() { python3 -I -c "import sys; print(sys.argv[1]*int(sys.argv[2]))" "$1" "$2"; }
open_route create_album; sleep 3
echo "--- Nombre 101, Descripción 501, URL ftp://"
edit_tap 0; type_text "$(rep a 101)"; sleep 2; hide_kb
pick 1 Queen; pick 2 Rock; pick 3 EMI
fill_date 01/01/2020; hide_kb; fill_cover "ftp://x.com/a.jpg"; hide_kb
edit_tap 6; for i in 1 2 3 4 5; do type_text "$(rep b 100)"; done; type_text "b"; hide_kb
echo "longitudes de campos antes de Guardar: $(nodes | grep EditText | awk -F"|" "{print length(\$2)-2}" | tr "\n" " ")"; shot formulario_extremo; scroll_down; tap_text '^Guardar álbum$'; sleep 2; shot errores_tras_guardar
echo "[errores con 101/501/ftp]"; errors
echo "--- Nombre a 100 y Descripción a 500 (borrar 1 char de cada uno)"
hide_kb; sleep 2; scroll_up; scroll_up; edit_tap 0; key KEYCODE_MOVE_END; key KEYCODE_DEL; hide_kb; sleep 1
edit_tap 6; key KEYCODE_MOVE_END; key KEYCODE_DEL; hide_kb
scroll_down; tap_text '^Guardar álbum$'; sleep 2; shot errores_con_100_500
echo "[errores con 100/500 — solo debe quedar URL]"; errors
echo "--- variantes de URL de portada (solo se mira el error de URL, no se guarda)"
for u in "http://a b" "https://" "hola" "javascript:alert(1)" "HTTP://EXAMPLE.COM/a.jpg" "https://x" "  https://x.com/a.jpg  "; do
  open_route create_album; sleep 2; edit_tap 5; type_text "$u"; hide_kb
  scroll_down; tap_text '^Guardar álbum$'; sleep 1
  echo "URL=[$u] -> $(errors | grep -E 'URL' | tr '\n' ' ')"
done
echo "albumes: $(album_count)"; alive
case_end
