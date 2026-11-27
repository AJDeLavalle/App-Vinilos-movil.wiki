source $CICLO/runs/97/scripts/lib.sh
CASE_DIR=$RUN/tmp; SHOT_N=10
open_route create_album; sleep 2; nodes
echo ---- tap artista; tap_text '^Artista'; sleep 1; nodes; shot artista_menu
back; sleep 1
echo ---- genero; tap_text '^Género'; sleep 1; nodes; back
echo ---- sello; tap_text '^Sello'; sleep 1; nodes; back
