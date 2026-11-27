source $CICLO/runs/97/scripts/lib.sh
reset_state; case_begin EX17
rep() { python3 -I -c "import sys; print(sys.argv[1]*int(sys.argv[2]))" "$1" "$2"; }
terr() { texts | grep -E 'válida|Ingresa|admite|Revisa|pudimos' | tr '\n' ' '; }
open_route albums/3/tracks/new; sleep 3
echo "--- todo vacío"; tap_text '^Asociar track$'; sleep 2; shot todo_vacio; echo "$(terr)"; hide_kb
echo "--- nombre solo espacios + duración vacía"; open_route albums/3/tracks/new; sleep 2; edit_tap 0; type_text "    "; hide_kb; tap_text '^Asociar track$'; sleep 1; echo "$(terr)"
echo "--- duraciones (nombre vacío para no guardar nada)"
for d in 0:00 00:00 99:99 1:60 abc 5:05:05 -1:00 100:00 5:5 5:05 12:34 "  3:45  " 0:01 59:59 ; do
  open_route albums/3/tracks/new; sleep 2; edit_tap 1; type_text "$d"; hide_kb; sleep 1
  tap_text '^Asociar track$'; sleep 1; echo "DURACION=[$d] -> $(texts | grep -E 'duración válida|Ingresa la duración' | head -1)"
done
echo "--- nombre de 101 caracteres y de 100"
open_route albums/3/tracks/new; sleep 2; edit_tap 0; type_text "$(rep t 101)"; sleep 2; hide_kb; edit_tap 1; type_text 3:45; sleep 1; hide_kb
tap_text '^Asociar track$'; sleep 2; shot nombre_101; echo "$(terr)"; hide_kb
echo "tracks de album 3 en API: $(curl -s localhost:3000/albums/3 | python3 -I -c 'import sys,json;print(len(json.load(sys.stdin)["tracks"]))')"
alive
case_end
