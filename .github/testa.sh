mkdir -p telas
P=com.ghostyrafa.substitute
adb shell getprop ro.product.cpu.abilist
adb install --no-streaming --abi $ABI jogo.apk || adb install --abi $ABI jogo.apk
adb logcat -c
adb shell monkey -p $P -c android.intent.category.LAUNCHER 1
n=0; f() { n=$((n+1)); adb exec-out screencap -p > telas/$(printf %02d $n).png; }
W=$(adb shell wm size | grep -o '[0-9]*x[0-9]*' | tail -1); A=${W%x*}; L=${W#*x}; echo "tela $L x $A"
t() { adb shell input swipe $((L*$1/1280)) $((A*$2/720)) $((L*$1/1280)) $((A*$2/720)) 300; sleep $3; }
for i in 1 2 3 4; do sleep 12; f; done
# avisos, titulo, praca
for k in 1 2 3; do t 640 360 4; f; t 850 460 4; f; done
t 640 360 8; f; sleep 12; f
# praca: cruz e A
t 226 558 3; f; t 50 558 3; f; t 1214 598 5; f; t 1214 598 14; f; t 1214 598 8; f; t 1214 598 8; f
# na musica: toca nos 4 quadrantes
for r in 1 2 3; do for x in 160 480 800 1120; do t $x 300 .6; done; f; done; sleep 10; f; for x in 160 480 800 1120; do t $x 300 .6; done; f
adb logcat -d | grep -i " trace \|substitute\|SDL\|lime\|haxe\|AndroidRuntime\|DEBUG\|libc *:" | tail -900 > telas/log.txt
adb logcat -d | tail -3000 > telas/logtudo.txt
