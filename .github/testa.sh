mkdir -p telas
P=com.ghostyrafa.substitute
adb shell getprop ro.product.cpu.abilist
adb install --no-streaming SUBSTITUTE-Android.apk || adb install SUBSTITUTE-Android.apk
adb logcat -c
adb shell monkey -p $P -c android.intent.category.LAUNCHER 1
n=0; f() { n=$((n+1)); adb exec-out screencap -p > telas/$(printf %02d $n).png; }
W=$(adb shell wm size | grep -o '[0-9]*x[0-9]*' | tail -1); A=${W%x*}; L=${W#*x}; echo "tela $L x $A"
t() { adb shell input swipe $((L*$1/1280)) $((A*$2/720)) $((L*$1/1280)) $((A*$2/720)) 300; sleep $3; }
for i in 1 2 3 4 5 6 7 8; do sleep 15; f; done
adb shell ls -la /data/data/$P 2>&1 | head
t 640 360 8; f; t 640 360 8; f; t 850 460 10; f; t 850 460 10; f; t 640 360 15; f; t 640 360 15; f
t 640 360 6; f; t 640 360 15; f; t 640 360 5; f; t 640 360 10; f; sleep 10; f; t 640 300 1; f; t 1230 30 4; f
adb logcat -d | grep -i "substitute\|SDL\|lime\|haxe\|AndroidRuntime\|DEBUG\|libc *:" | tail -300 > telas/log.txt
adb logcat -d | tail -3000 > telas/logtudo.txt
