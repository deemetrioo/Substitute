# compila o LuaJIT novo pro Android de 64 bits: faz.sh <pasta do ndk> <saida.a> [flags]
set -e
B="$1/toolchains/llvm/prebuilt/linux-x86_64/bin"; [ -d lj ] || git clone -q -b v2.1 https://github.com/LuaJIT/LuaJIT.git lj
cd lj; make clean > /dev/null 2>&1 || true
make -j4 amalg HOST_CC="gcc" CROSS="$B/" STATIC_CC="$B/aarch64-linux-android24-clang -fPIC" DYNAMIC_CC="$B/aarch64-linux-android24-clang -fPIC" \
  TARGET_LD="$B/aarch64-linux-android24-clang" TARGET_AR="$B/llvm-ar rcus" TARGET_STRIP="$B/llvm-strip" TARGET_SYS=Linux BUILDMODE=static XCFLAGS="$3" > /tmp/lj.txt 2>&1 || { tail -30 /tmp/lj.txt; }
cp src/libluajit.a "$2"; ls -la "$2"
