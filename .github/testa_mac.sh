T="$PWD/telas"; n=100
foto() { n=$((n+1)); screencapture -x "$T/$n.png" 2>>"$T/log.txt"; sips -s format jpeg -Z 960 "$T/$n.png" --out "$T/$n.jpg" >/dev/null 2>&1; rm -f "$T/$n.png"; }
ent() { osascript -e 'tell application "System Events"' -e 'key down return' -e 'delay 0.25' -e 'key up return' -e 'end tell' >>"$T/log.txt" 2>&1; }
system_profiler SPDisplaysDataType | head -30 > "$T/tela.txt"
for i in $(seq 60); do echo "linha $i : este texto esta ATRAS do jogo, na tela do computador"; done > fundo.txt; open -a TextEdit fundo.txt; sleep 4; foto
joga() { # musica dif espera fotos
  SUBST_SONG="$1" SUBST_DIF=$2 ./teste/SUBSTITUTE.app/Contents/MacOS/SUBSTITUTE > "$T/jogo_$2.txt" 2>&1 & P=$!
  sleep 14; foto; for s in 5 12 3; do ent; sleep $s; foto; done
  sleep $3; for i in $(seq $4); do foto; sleep .5; done
  kill -0 $P && echo "$1 vivo" >> "$T/fim.txt" || echo "$1 fechou" >> "$T/fim.txt"; kill -9 $P; sleep 2
}
joga "Normal Match" 0 45 22
joga "Player 2" 1 22 30
cp ~/Library/Logs/DiagnosticReports/*SUBST* "$T/" 2>/dev/null; true
