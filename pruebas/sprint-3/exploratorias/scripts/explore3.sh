source $CICLO/runs/97/scripts/lib.sh
CASE_DIR=$RUN/tmp; SHOT_N=20
open_route create_album; sleep 2
tap_xy 540 490; sleep 2; shot teclado; echo kb=$(kb_shown)
