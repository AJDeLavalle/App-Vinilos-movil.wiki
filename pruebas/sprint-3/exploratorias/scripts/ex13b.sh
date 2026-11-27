source $CICLO/runs/97/scripts/lib.sh
reset_state; CASE_DIR=$RUN/casos/EX13; SHOT_N=10
open_route albums/3; sleep 3; shot detalle_album_nuevo; texts | head -10
