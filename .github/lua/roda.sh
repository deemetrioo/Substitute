adb push t_* /data/local/tmp/ > /dev/null; adb push .github/lua/t.lua /data/local/tmp/ > /dev/null
for f in t_*; do echo "== $f"; adb shell "chmod 755 /data/local/tmp/$f; cd /data/local/tmp; time ./$f t.lua; echo saida \$?"; done
