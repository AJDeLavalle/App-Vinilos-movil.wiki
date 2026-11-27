#!/bin/bash
# Instala cada APK, abre el catálogo, espera la carga y guarda captura y meminfo completo.
R=/Users/juandiegotm/Development/miso/moviles/.ciclo-vinilos/runs/99; PKG=co.edu.uniandes.vinilos
for V in antes despues; do
  adb uninstall $PKG >/dev/null 2>&1; adb install -g $R/apk/$V.apk >/dev/null
  adb shell am start -W -n $PKG/.MainActivity >/dev/null; sleep 12
  adb exec-out screencap -p > $R/verificacion/api29-$V-catalogo.png
  adb shell dumpsys meminfo $PKG | tr -d '\r' > $R/verificacion/api29-$V-meminfo-catalogo.txt
  adb shell am force-stop $PKG
done
