source $CICLO/runs/97/scripts/lib.sh
reset_state; CASE_DIR=$RUN/tmp; SHOT_N=90
open_route albums/3/tracks/new; sleep 3; shot track_form; nodes | grep -E "EditText|Button|TextView" | cut -c1-120 | head -14
