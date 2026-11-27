source $CICLO/runs/97/scripts/lib.sh
reset_state; case_begin EX20
trap 'adb shell settings put system font_scale 1.0; night no; night auto' EXIT
adb shell settings put system font_scale 2.0; sleep 2
echo "--- Crear álbum con fuente 200%"
open_route create_album; sleep 3; shot form_arriba
scroll_down; scroll_down; shot form_abajo; tap_text '^Guardar álbum$'; sleep 2; hide_kb; sleep 1; shot errores_fuente2
scroll_up; scroll_up; shot errores_arriba
echo "--- Asociar track con fuente 200%"
open_route albums/3/tracks/new; sleep 3; shot track_fuente2
echo "--- Catálogo y detalle con fuente 200% + modo oscuro"
night yes; open_route; sleep 3; shot oscuro_catalogo
open_route albums/100; sleep 3; shot oscuro_detalle
open_route create_album; sleep 3; tap_text '^Guardar álbum$' || { scroll_down; scroll_down; tap_text '^Guardar álbum$'; }; sleep 2; hide_kb; sleep 1; shot oscuro_form_errores
night no; adb shell settings put system font_scale 1.0; sleep 1; alive
case_end
