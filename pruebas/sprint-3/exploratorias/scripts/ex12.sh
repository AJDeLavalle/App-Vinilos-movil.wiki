source $CICLO/runs/97/scripts/lib.sh
reset_state; case_begin EX12
echo "fecha del emulador: $(adb shell date '+%d/%m/%Y %H:%M')"
HOY=$(adb shell date '+%d/%m/%Y' | tr -d '\r'); MANANA=$(adb shell date -d @$(( $(adb shell date +%s | tr -d '\r') + 86400 )) '+%d/%m/%Y' 2>/dev/null | tr -d '\r')
echo "hoy=$HOY manana=$MANANA"
for d in 31/02/2020 29/02/2023 29/02/2024 00/01/2020 01/00/2020 32/01/2020 01/13/2020 1/1/2020 2020-01-01 01-01-2020 01/01/20 ab/cd/efgh 01/01/0000 01/01/0001 01/01/1000 01/01/2099 "$HOY" "$MANANA" "  01/01/2020  " "01/01/2020x"; do
  open_route create_album; sleep 2; edit_tap 4; type_text "$d"; sleep 1; edit_tap 0; sleep 1; hide_kb
  r=$(texts | grep -E 'válida|futura' | head -1); echo "FECHA=[$d] -> ${r:-sin error}"
  [ "$d" = "31/02/2020" ] && shot fecha_31_02; [ "$d" = "$MANANA" ] && shot fecha_manana
done
alive; echo "albumes: $(album_count)"
case_end
