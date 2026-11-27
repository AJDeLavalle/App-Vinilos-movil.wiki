source $CICLO/runs/97/scripts/lib.sh
reset_state; CASE_DIR=$RUN/tmp; SHOT_N=70
rep() { python3 -I -c "import sys; print(sys.argv[1]*int(sys.argv[2]))" "$1" "$2"; }
lens() { nodes | grep EditText | awk -F'|' '{print length($2)-2}' | tr '\n' ' '; echo; }
open_route create_album; sleep 3
edit_tap 0; type_text "$(rep a 101)"; sleep 2; echo "tras escribir nombre: $(lens)"
hide_kb; pick 1 Queen; pick 2 Rock; pick 3 EMI; echo "tras selects: $(lens)"
fill_date 01/01/2020; hide_kb; fill_cover "ftp://x.com/a.jpg"; hide_kb; echo "tras fecha/url: $(lens)"
edit_tap 6; for i in 1 2 3 4 5; do type_text "$(rep b 100)"; done; type_text "b"; sleep 2; echo "tras desc: $(lens)"
hide_kb; shot x; nodes | grep -E "EditText|Spinner" | head -3
scroll_down; tap_text '^Guardar álbum$'; sleep 2; shot tras_guardar
echo "[tras Guardar, kb=$(kb_shown)]"; texts | grep -E "$ERR_RE"
hide_kb; scroll_up; scroll_up; shot arriba; echo "[arriba]"; texts | head -20
