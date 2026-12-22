#!/bin/sh
# NDK=DIR TOOLS=DIR GLIBC=DIR build.sh OUT
# TOOLS holds aapt2, android.jar, d8.jar and apksigner.jar.
# GLIBC holds the arm64 ld-linux-aarch64.so.1 and libc.so.6 from Debian.
set -eu
src=$(cd "$(dirname "$0")" && pwd)
mkdir -p "$1"
cd "$1"
ndkcc=$NDK/toolchains/llvm/prebuilt/linux-x86_64/bin/aarch64-linux-android26-clang
flags='-std=gnu11 -Wall -Wextra -Werror'
for p in empty sizes; do
    "$ndkcc" $flags "$src/$p.c" -o "${p}_android"
    aarch64-linux-gnu-gcc $flags "$src/$p.c" -o "${p}_gnu"
done
aarch64-linux-gnu-gcc $flags -static "$src/empty.c" -o empty_static
"$ndkcc" $flags "$src/calls.c" -o calls
cp -L "$GLIBC/ld-linux-aarch64.so.1" "$GLIBC/libc.so.6" .

# The package installer extracts files named lib*.so with execute permission.
mkdir -p lib/arm64-v8a assets classes
for p in empty_android empty_gnu empty_static calls; do
    cp "$p" "lib/arm64-v8a/lib$p.so"
done
cp ld-linux-aarch64.so.1 lib/arm64-v8a/libloader.so
cp libc.so.6 assets/
"$TOOLS/aapt2" link -I "$TOOLS/android.jar" --manifest "$src/AndroidManifest.xml" -A assets -o app.apk
javac --release 8 -Xlint:-options -cp "$TOOLS/android.jar" -d classes "$src/Startup.java"
java -cp "$TOOLS/d8.jar" com.android.tools.r8.D8 --min-api 26 --lib "$TOOLS/android.jar" \
    --output . classes/org/example/libcstartup/*.class
python3 -c 'import glob, zipfile
z = zipfile.ZipFile("app.apk", "a", zipfile.ZIP_DEFLATED)
for f in ["classes.dex", *sorted(glob.glob("lib/arm64-v8a/*"))]: z.write(f)'
[ -f test.keystore ] || keytool -genkeypair -keystore test.keystore -storepass android \
    -keypass android -alias test -keyalg RSA -validity 10000 -dname CN=test
java -jar "$TOOLS/apksigner.jar" sign --ks test.keystore --ks-pass pass:android app.apk
