source $CICLO/runs/97/scripts/lib.sh
reset_state; case_begin EX07
open_route collectors_tab; sleep 3; shot lista; texts | head -8
echo "--- 6 rotaciones seguidas (1 s entre cada una)"
for i in 1 2 3; do rotate_land; sleep 1; rotate_port; sleep 1; done
alive; texts | head -4; shot tras_rotaciones
echo "--- fuente 2.0 + horizontal en la lista"
adb shell settings put system font_scale 2.0; sleep 2; shot fuente2_lista; rotate_land; sleep 3; shot fuente2_horizontal; texts | head -6
echo "--- abrir detalle con fuente 2.0 horizontal"
tap_text '^Manolo Bellon$'; sleep 3; shot fuente2_detalle_horizontal; texts | head -8
rotate_port; sleep 3; shot fuente2_detalle_vertical; texts | head -10
scroll_down; shot fuente2_detalle_scroll; texts | tail -8
adb shell settings put system font_scale 1.0; sleep 2; alive
case_end
