source $CICLO/runs/97/scripts/lib.sh
reset_state
for r in FOO musician; do adb logcat -b crash -c; open_route artists/$r/101; sleep 3
adb logcat -d -b crash | grep -E "FATAL|IllegalArg|ArtistDetailViewModel.kt" > $RUN/casos/EX06/crash_ruta_artists_${r}_101.log; cat $RUN/casos/EX06/crash_ruta_artists_${r}_101.log | head -3; done
adb shell am force-stop $PKG
echo "--- Atrás en la raíz"
open_route; sleep 3; back; sleep 2; adb shell dumpsys activity activities | grep -E "mResumedActivity|ResumedActivity" | head -2; alive; focus
