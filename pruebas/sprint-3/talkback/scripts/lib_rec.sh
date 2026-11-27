#!/bin/bash
# Grabación de video del emulador por segmentos de <=150 s y conversión a mp4. Uso: rec_init NOMBRE; rec_start; rec_tick; rec_finish
rec_init() { RNAME=$1; RAW=$OUT/videos/raw; mkdir -p $RAW $OUT/videos; rm -f $RAW/${RNAME}_*.webm; SEG=1; STARTTS=0; }
rec_start() { adb emu screenrecord start --time-limit 180 --fps 15 $RAW/${RNAME}_$SEG.webm >/dev/null 2>&1; STARTTS=$SECONDS; }
rec_stop() { adb emu screenrecord stop >/dev/null 2>&1; sleep 3; }
rec_tick() { if (( SECONDS - STARTTS > 150 )); then rec_stop; SEG=$((SEG+1)); rec_start; fi; }
rec_finish() {
  rec_stop
  local parts=() f m
  for f in $(ls $RAW/${RNAME}_*.webm | sort -V); do
    m=${f%.webm}.mp4
    /opt/homebrew/bin/ffmpeg -loglevel error -y -i $f -c:v libx264 -crf 28 -preset veryfast -pix_fmt yuv420p -vf scale=-2:960 -an $m && parts+=($m)
  done
  if [ ${#parts[@]} -eq 1 ]; then cp ${parts[0]} $OUT/videos/$RNAME.mp4; else
    : > $RAW/${RNAME}_list.txt; for p in "${parts[@]}"; do echo "file '$p'" >> $RAW/${RNAME}_list.txt; done
    /opt/homebrew/bin/ffmpeg -loglevel error -y -f concat -safe 0 -i $RAW/${RNAME}_list.txt -c copy $OUT/videos/$RNAME.mp4
  fi
  ls -la $OUT/videos/$RNAME.mp4
}
