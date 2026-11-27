source $CICLO/runs/97/scripts/lib.sh
reset_state; case_begin EX13
echo "albumes antes: $(album_count)"
NAME='<b>Hola</b> & "x" '"'y'"' 100% $5 ; {a} EX13 '
NAME="${NAME}$(python3 -I -c "print('N'*(100-len(sys.argv[1])))" 2>/dev/null)"
NAME=$(python3 -I -c "import sys; n=sys.argv[1]; print(n+'N'*(100-len(n)))" "$NAME")
echo "largo nombre: ${#NAME}"
open_route create_album; sleep 3
edit_tap 0; type_text "$NAME"; sleep 2; hide_kb
pick 1 Queen; pick 2 Salsa; pick 3 "Fania Records"
fill_date 01/01/1000; sleep 1; hide_kb; fill_cover $COVER_OK; sleep 1; hide_kb
echo "--- descripción con saltos de línea y emojis (selector emoji con Enter largo)"
edit_tap 6; type_text "Linea uno"; key KEYCODE_ENTER; type_text "Linea dos con emojis: "; sleep 1
adb shell input swipe 985 2050 985 2050 1000; sleep 1.5
for x in 68 220 370 520; do tap_xy $x 1565; sleep 0.4; done; tap_xy 80 2052; sleep 1
type_text " fin"; sleep 1; hide_kb; shot formulario_lleno
nodes | grep EditText | cut -c1-140
scroll_down; shot guardar_visible; tap_text '^Guardar álbum$'; sleep 4; shot tras_guardar; texts | head -3
echo "albumes despues: $(album_count)"
scroll_down; scroll_down; shot catalogo_fondo; texts | tail -8
case_end
