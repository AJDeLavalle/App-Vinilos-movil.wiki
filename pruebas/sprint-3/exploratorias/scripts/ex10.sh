source $CICLO/runs/97/scripts/lib.sh
reset_state; case_begin EX10
open_route create_album; sleep 3
fill_valid "Rotacion de prueba"; scroll_up; shot formulario_lleno_vertical; nodes | grep -E "EditText|Spinner" | head -12
echo "--- horizontal"
rotate_land; sleep 3; shot horizontal; texts | head -20; alive
echo "--- vertical otra vez"
rotate_port; sleep 3; shot vertical_de_vuelta; texts | grep -v "^Volver" | head -20
echo "--- rotar con el desplegable de Artista abierto"
edit_tap 1; sleep 1; rotate_land; sleep 3; shot horizontal_con_menu; texts | head -8; rotate_port; sleep 3; shot vertical_tras_menu; texts | head -8
alive
case_end
