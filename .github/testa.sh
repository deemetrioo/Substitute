mkdir -p telas
P=com.ghostyrafa.substitute
adb shell getprop ro.product.cpu.abilist
adb install --no-streaming --abi $ABI jogo.apk || adb install --abi $ABI jogo.apk
adb logcat -c
adb shell monkey -p $P -c android.intent.category.LAUNCHER 1
n=0; f() { n=$((n+1)); adb exec-out screencap -p > telas/$(printf %02d $n).png; }
W=$(adb shell wm size | grep -o '[0-9]*x[0-9]*' | tail -1); A=${W%x*}; L=${W#*x}; echo "tela $L x $A"
t() { adb shell input swipe $((L*$1/1280)) $((A*$2/720)) $((L*$1/1280)) $((A*$2/720)) 300; sleep $3; }
esp() { for q in $(seq $3); do [ "$(adb logcat -d | grep -c "$1")" -ge $2 ] && break; sleep 3; done; }
for i in 1 2 3 4 5; do sleep 14; f; done
for k in $(seq 9); do t 640 360 3; t 850 460 4; adb logcat -d | grep -q "BPM map" && break; done; f
esp "SERVER LOBBY" 1 60; sleep 25; f
t 226 558 6; f; t 50 558 6; f; t 1214 598 14; f; t 1214 598 25; f; t 1214 598 10; f; t 1214 598 5; f
esp "NORMAL MATCH" 1 40; sleep 20; f
for r in 1 2 3; do for x in 160 480 800 1120; do t $x 300 1; done; f; done
t 1236 36 6; f; t 226 558 3; f; t 138 646 3; f
adb logcat -d | grep -i " trace \|substitute\|SDL\|lime\|haxe\|AndroidRuntime\|DEBUG\|libc *:" | tail -900 > telas/log.txt
adb logcat -d | tail -3000 > telas/logtudo.txt
