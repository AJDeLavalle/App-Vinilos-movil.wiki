source $CICLO/runs/97/scripts/lib.sh
adb shell getprop ro.build.type; adb shell getprop ro.product.model
adb root 2>&1 | head -2; sleep 3; adb shell id; adb shell which iptables; adb shell 'iptables -L OUTPUT -n 2>&1 | head -3'
adb unroot 2>&1 | head -1; sleep 3; adb shell id
