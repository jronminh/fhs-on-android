#!/bin/sh
# NDK=DIR TOOLS=DIR build.sh OUT VERSION
# TOOLS holds aapt2, android.jar, d8.jar and apksigner.jar.
# Build twice in the same OUT to sign both versions with one key.
set -eu
src=$(cd "$(dirname "$0")" && pwd)
version=$2
mkdir -p "$1"
cd "$1"
rm -rf lib assets classes classes.dex unsigned.apk
mkdir -p lib/arm64-v8a assets/etc assets/var/lib/example classes

"$NDK/toolchains/llvm/prebuilt/linux-x86_64/bin/aarch64-linux-android26-clang" \
    -Wall -Wextra "$src/../city-root.c" -o lib/arm64-v8a/libcity-root.so
echo 'city=Hanoi' > assets/etc/example.conf
printf '%s\n' 'Hanoi 31' 'Hue 30' 'Da Nang 29' 'Hanoi 9' 'Hue 27' 'Hanoi 28' \
    > assets/var/lib/example/readings.txt

"$TOOLS/aapt2" link -I "$TOOLS/android.jar" --manifest "$src/AndroidManifest.xml" \
    --version-code "$version" --version-name "$version" -A assets -o unsigned.apk
javac --release 8 -Xlint:-options -cp "$TOOLS/android.jar" -d classes "$src/Report.java"
java -cp "$TOOLS/d8.jar" com.android.tools.r8.D8 --min-api 26 --lib "$TOOLS/android.jar" \
    --output . classes/org/example/citytemp/*.class
python3 -c 'import zipfile
z = zipfile.ZipFile("unsigned.apk", "a", zipfile.ZIP_DEFLATED)
for f in ["classes.dex", "lib/arm64-v8a/libcity-root.so"]: z.write(f)'
[ -f test.keystore ] || keytool -genkeypair -keystore test.keystore -storepass android \
    -keypass android -alias test -keyalg RSA -validity 10000 -dname CN=test
java -jar "$TOOLS/apksigner.jar" sign --ks test.keystore --ks-pass pass:android \
    --out "city-$version.apk" unsigned.apk
echo "Created city-$version.apk"
