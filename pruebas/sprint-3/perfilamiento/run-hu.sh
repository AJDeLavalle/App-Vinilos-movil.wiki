#!/bin/zsh
# Uso: run-hu.sh <AVD> <api> [repeticiones]
# Alterna antes y después en el mismo emulador (antes, después, antes, después...) con perfilar-hu.sh sin cambios.
source /Users/juandiegotm/Development/miso/moviles/.ciclo-vinilos/scripts/env.sh
export CICLO_OWNER=perf-99
AVD=$1; API=$2; REPS=${3:-3}; R=$CICLO/runs/99
SCRIPT=$CICLO/worktrees/98/docs/desempeno/perfilar-hu.sh
for r in $(seq $REPS); do
  for V in antes despues; do
    echo "api$API $V r$r inicio $(date +%H:%M:%S) carga: $(uptime | sed 's/.*load averages*: //')"
    $CICLO/scripts/with-emulator.sh $AVD $SCRIPT $R/apk/$V.apk $V > $R/csv/api$API-$V-r$r.csv 2> $R/logs/api$API-$V-r$r.log
    echo "api$API $V r$r fin exit $? $(date +%H:%M:%S) carga: $(uptime | sed 's/.*load averages*: //')"
  done
done
