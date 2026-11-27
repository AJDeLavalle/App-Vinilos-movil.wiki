source $CICLO/runs/97/scripts/lib.sh
reset_state; case_begin EX03
open_route albums/100; sleep 3; shot detalle_inicial; texts | head -12
scroll_down; sleep 1; shot detalle_scroll; texts | head -8
echo "--- rotar a horizontal"
rotate_land; sleep 3; shot horizontal; texts | head -8; alive
scroll_down; sleep 1; shot horizontal_scroll
echo "--- volver a vertical"
rotate_port; sleep 3; shot vertical_de_vuelta; texts | head -8
echo "--- fuente 200%"
adb shell settings put system font_scale 2.0; sleep 3; shot fuente2_detalle; texts | head -8; alive
scroll_down; shot fuente2_scroll
scroll_down; shot fuente2_scroll2; texts | tail -12
echo "--- fuente 1.0"
adb shell settings put system font_scale 1.0; sleep 2
case_end
