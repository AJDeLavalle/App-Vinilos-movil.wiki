source $CICLO/runs/97/scripts/lib.sh
reset_state; case_begin EX09
echo "albumes antes: $(album_count)"
open_route create_album; sleep 3
scroll_down; tap_text '^Guardar álbum$'; sleep 2; shot guardar_todo_vacio; texts | head -14; echo "kb: $(kb_shown)"
echo "--- corregir un campo: error del campo desaparece al escribir"
type_text "Z"; sleep 1; texts | head -4; hide_kb
echo "--- solo espacios en Nombre y Descripción"
scroll_up; edit_tap 0; key KEYCODE_DEL; type_text "     "; hide_kb; edit_tap 6; type_text "   "; hide_kb
scroll_down; tap_text '^Guardar álbum$'; sleep 2; shot espacios; texts | head -14; hide_kb
echo "--- blur sin escribir: tocar Fecha y luego URL"
scroll_up; edit_tap 4; sleep 1; edit_tap 5; sleep 1; shot blur_fecha; texts | head -14
echo "albumes despues: $(album_count)"; alive
case_end
