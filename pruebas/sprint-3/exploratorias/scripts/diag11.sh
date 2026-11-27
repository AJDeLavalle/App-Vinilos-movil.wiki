source $CICLO/runs/97/scripts/lib.sh
reset_state; CASE_DIR=$RUN/tmp; SHOT_N=60
rep() { python3 -I -c "import sys; print(sys.argv[1]*int(sys.argv[2]))" "$1" "$2"; }
open_route create_album; sleep 3
edit_tap 0; type_text "$(rep a 101)"; sleep 1
echo "len Nombre: $(nodes | grep EditText | head -1 | awk -F'|' '{print length($2)-1}')"
hide_kb; tap_text '^Guardar'; scroll_down; tap_text '^Guardar álbum$'; sleep 2
scroll_up; shot top; nodes | grep -E "EditText|admite|Ingresa|Selecciona" | head -12
texts | grep -iE "admite" || echo "sin mensaje 'admite'"
