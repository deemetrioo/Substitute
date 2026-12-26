T="$PWD/telas"; n=100
foto() { n=$((n+1)); screencapture -x "$T/$n.png" 2>>"$T/log.txt"; sips -s format jpeg -Z 960 "$T/$n.png" --out "$T/$n.jpg" >/dev/null 2>&1; rm -f "$T/$n.png"; }
ent() { osascript -e 'tell application "System Events"' -e 'key down return' -e 'delay 0.25' -e 'key up return' -e 'end tell' >>"$T/log.txt" 2>&1; }
system_profiler SPDisplaysDataType | head -30 > "$T/tela.txt"
for i in $(seq 60); do echo "linha $i : este texto esta ATRAS do jogo, na tela do computador"; done > fundo.txt; open -a TextEdit fundo.txt; sleep 4; osascript -e "tell application \"TextEdit\" to set bounds of front window to {0, 30, 1900, 980}" >>"$T/log.txt" 2>&1; foto
SUBST_FOTOS="$T" ./teste/SUBSTITUTE.app/Contents/MacOS/SUBSTITUTE > "$T/jogo.txt" 2>&1 & P=$!
sleep 12; for i in $(seq 20); do [ -e "$T/praca" ] && break; ent; sleep 6; done; foto
for i in $(seq 36); do [ -e "$T/fim" ] && break; [ $((i%6)) = 0 ] && foto; sleep 5; done
kill -0 $P && echo vivo >> "$T/fim.txt" || echo fechou >> "$T/fim.txt"; kill -9 $P; sleep 1
for q in "$T"/*.png; do sips -s format jpeg -Z 960 "$q" --out "${q%.png}.jpg" >/dev/null 2>&1; rm -f "$q"; done
cp ~/Library/Logs/DiagnosticReports/*SUBST* "$T/" 2>/dev/null; true
