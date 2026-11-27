#!/bin/bash
# Sesión completa (una sola toma del lock): mensajes de HU08 y de error de carga, y luego HU01..HU08.
cd "$(dirname "$0")"
bash ./mensajes.sh hu08 2>&1 | cut -c1-330
bash ./mensajes.sh carga 2>&1 | cut -c1-330
bash ./todas.sh
