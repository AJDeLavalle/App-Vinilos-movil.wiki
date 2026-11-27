#!/bin/bash
# Compila helper/Ax.java a helper/ax.jar (dex) y lo sube al dispositivo.
source $HOME/Development/miso/moviles/.ciclo-vinilos/scripts/env.sh
H=$(cd "$(dirname "$0")/../helper" && pwd)
AJ=$ANDROID_HOME/platforms/android-37.0/android.jar
rm -rf $H/out && mkdir -p $H/out
javac -cp $AJ --release 11 -d $H/out $H/Ax.java 2>&1 | grep -v "^Note" 
$ANDROID_HOME/build-tools/36.0.0/d8 --lib $AJ --output $H/ax.jar $H/out/*.class
ls -la $H/ax.jar
