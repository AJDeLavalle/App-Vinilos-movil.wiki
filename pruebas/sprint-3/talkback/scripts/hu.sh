#!/bin/bash
# Uso (dentro de with-emulator.sh): hu.sh <HUxx> <ruta|-> 
# Graba video, recorre linealmente (foco de accesibilidad con helper/ax.jar, habla TalkBack) y explora por toque; guarda transcripción y capturas.
source "$(dirname "$0")/lib.sh"
HU=$1; ROUTE=$2; MAXSTEPS=${MAXSTEPS:-40}
D=$OUT/capturas/$HU; RAW=$OUT/videos/raw; mkdir -p $D $RAW $OUT/videos $OUT/logs
LIN=$OUT/logs/${HU}_lineal.tsv; TOU=$OUT/logs/${HU}_toque.tsv; : > $LIN; : > $TOU
_speech_old() { adb logcat -d | grep -o 'Speaking fragment text="[^"]*"' | sed 's/^Speaking fragment text="//; s/"$//' | awk 'BEGIN{ORS=" ¦ "}{print}' | sed 's/ ¦ $//'; }
launch() { if [ "$ROUTE" = "-" ]; then adb shell am start -W -S -n $PKG/.MainActivity >/dev/null; else adb shell am start -W -S -n $PKG/.MainActivity --es start_route "$ROUTE" >/dev/null; fi; sleep ${ESPERA:-5}; }
SEG=1; STARTTS=0
rec_start() { adb emu screenrecord start --time-limit 180 --fps 15 $RAW/${HU}_$SEG.webm >/dev/null 2>&1; STARTTS=$SECONDS; }
rec_stop() { adb emu screenrecord stop >/dev/null 2>&1; sleep 3; }
rec_tick() { if (( SECONDS - STARTTS > 150 )); then rec_stop; SEG=$((SEG+1)); rec_start; fi; }

adb shell pm grant $TB android.permission.POST_NOTIFICATIONS 2>/dev/null
adb shell settings put system show_touches 1
rm -f $RAW/${HU}_*.webm
ax_push
adb shell am force-stop $TB; adb shell input keyevent KEYCODE_HOME; sleep 1
tb_on; sleep 8
rec_start; sleep 2
adb logcat -c; launch
echo "== carga inicial ==" ; echo -e "0\t$(speech)\t(al abrir la pantalla)" >> $LIN
shot $D/lineal_00_apertura.png
ax all > $OUT/logs/${HU}_arbol.txt; ax list > $OUT/logs/${HU}_elementos.txt
first=""
for i in $(seq 1 $MAXSTEPS); do
  rec_tick
  adb logcat -c
  if [ $i = 1 ]; then ax clearfocus >/dev/null; sleep 0.5; adb logcat -c; out=$(ax focus 0); else out=$(ax next); fi
  sleep 2
  sp=$(speech); n=$(printf %02d $i)
  [ "$out" = "END" ] && { echo "(fin: no hay más elementos)" >> $LIN; break; }
  shot $D/lineal_$n.png
  el=$(echo "$out" | sed 's/^FOCUS [a-z]* :: //')
  echo -e "$i\t$sp\t$el\tcapturas/$HU/lineal_$n.png" | tee -a $LIN
done
# exploración táctil: se relanza la pantalla y se enfoca (ACCESSIBILITY_FOCUS) el elemento bajo un punto, como haría un dedo
adb logcat -c; launch
sleep 2
cands=$(ax list | grep -E "^[0-9]+ ::" | python3 -I "$(dirname "$0")/pick_ax.py" 4)
echo "$cands" > $OUT/logs/${HU}_candidatos.tsv
k=0
while IFS=$'\t' read -r -u 3 x y lab; do
  [ -z "$x" ] && continue
  k=$((k+1)); rec_tick
  ax clearfocus >/dev/null; sleep 0.8; adb logcat -c; ax at $x $y >/dev/null; sleep 3.5
  sp=$(speech); if [ -z "$sp" ]; then ax clearfocus >/dev/null; sleep 1; adb logcat -c; ax at $x $y >/dev/null; sleep 3.5; sp=$(speech); fi; shot $D/toque_$k.png
  echo -e "$k\t($x,$y) $lab\t$sp\tcapturas/$HU/toque_$k.png" | tee -a $TOU
done 3<<< "$cands"
sleep 1
rec_stop
tb_off; adb shell settings put system show_touches 0
# video: webm -> mp4 (+concat)
parts=(); for f in $(ls $RAW/${HU}_*.webm | sort -V); do
  m=${f%.webm}.mp4
  /opt/homebrew/bin/ffmpeg -loglevel error -y -i $f -c:v libx264 -crf 28 -preset veryfast -pix_fmt yuv420p -vf scale=-2:960 -an $m && parts+=($m)
done
if [ ${#parts[@]} -eq 1 ]; then cp ${parts[0]} $OUT/videos/$HU.mp4; else
  : > $RAW/${HU}_list.txt; for p in "${parts[@]}"; do echo "file '$p'" >> $RAW/${HU}_list.txt; done
  /opt/homebrew/bin/ffmpeg -loglevel error -y -f concat -safe 0 -i $RAW/${HU}_list.txt -c copy $OUT/videos/$HU.mp4
fi
ls -la $OUT/videos/$HU.mp4
