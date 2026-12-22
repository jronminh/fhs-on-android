#!/bin/sh
# Prepare the three trees that Chapter 9 starts from, as they stand at the
# end of Chapter 8. Run on a Debian host, in an empty directory, as an
# ordinary user:
#
#     sh /path/to/prepare-trees.sh
#
# The result is trees.tar, which holds report/ (T), glibc/ (G) and small/ (S).
# Package files (*.deb) already in the directory are used as they are.
#
# The files written here repeat those in Sections 6.3, 6.4, 7.3, 7.4, 8.2,
# 8.4 and 8.5. Change both together.
set -eu

for name in trees trees.tar unpack; do
    if [ -e "$name" ]; then
        echo "$name already exists. Use an empty directory." >&2
        exit 1
    fi
done

# Packages: Section 7.1, Section 8.2 and the Chapter 7 record.
have() { set -- "$1"_*_arm64.deb; [ -e "$1" ]; }
missing=
for p in dash libc6 grep coreutils libpcre2-8-0; do
    have "$p" || missing="$missing $p:arm64"
done
if [ -n "$missing" ]; then
    mkdir -p lists/partial
    echo 'deb [arch=arm64 signed-by=/usr/share/keyrings/debian-archive-keyring.gpg] https://deb.debian.org/debian trixie main' > source.list
    cat > apt.conf <<EOF
Dir::Etc::sourcelist "$PWD/source.list";
Dir::Etc::sourceparts "-";
Dir::State::lists "$PWD/lists";
Dir::Cache::pkgcache "";
Dir::Cache::srcpkgcache "";
APT::Architecture "arm64";
Acquire::Languages "none";
EOF
    apt-get -c apt.conf update
    # The names are separate arguments.
    # shellcheck disable=SC2086
    apt-get -c apt.conf download $missing
fi
for p in dash libc6 grep coreutils libpcre2-8-0; do
    dpkg-deb -x "$p"_*_arm64.deb unpack
done

T=trees/report
G=trees/glibc
S=trees/small
L=usr/lib/aarch64-linux-gnu

# Chapter 6. Three readings have been reported.
mkdir -p "$T/usr/bin" "$T/usr/share/example" "$T/etc" "$T/var/lib/example/input"
printf '%s\n' 'template=/usr/share/example/report.tpl' > "$T/etc/example.conf"
printf '%s\n' 'Temperature report' > "$T/usr/share/example/report.tpl"
printf '%s\n' 'Hanoi 28 C' > "$T/var/lib/example/input/1"
printf '%s\n' 'Hue 30 C' > "$T/var/lib/example/input/2"
printf '%s\n' 'Da Nang 29 C' > "$T/var/lib/example/input/3"
printf '%s\n' 3 > "$T/var/lib/example/cursor"
cat > "$T/usr/bin/example" <<'SCRIPT'
#!/system/bin/sh
set -e
root=$(CDPATH= cd -P "${0%/*}/../.." && pwd -P)
state=$root/var/lib/example

IFS= read -r setting < "$root/etc/example.conf"
case "$setting" in
    template=/*) template=${setting#template=} ;;
    *) echo 'Expected template=/path' >&2; exit 1 ;;
esac
IFS= read -r heading < "$root$template"

last=0
if [ -f "$state/cursor" ]; then
    IFS= read -r last < "$state/cursor"
fi
next=$((last + 1))
input=$state/input/$next
if [ ! -f "$input" ]; then
    printf 'Waiting for reading %s\n' "$next"
    exit 0
fi

IFS= read -r reading < "$input"
printf '%s\n%s\n' "$heading" "$reading"
printf '%s\n' "$next" > "$state/cursor.new"
mv "$state/cursor.new" "$state/cursor"
SCRIPT

# Chapter 7. Two readings have been reported.
mkdir -p "$G/usr/bin" "$G/$L"
cp unpack/usr/bin/dash "$G/usr/bin/"
cp "unpack/$L/ld-linux-aarch64.so.1" "unpack/$L/libc.so.6" "$G/$L/"
cp -P unpack/usr/lib/ld-linux-aarch64.so.1 "$G/usr/lib/"
ln -s usr/lib "$G/lib"
tar -C "$G" -cf runtime.tar lib usr
mv runtime.tar "$G/"
mkdir -p "$G/etc" "$G/usr/share/example" "$G/var/lib/example/input"
cp "$T/usr/bin/example" "$G/usr/bin/"
cp "$T/etc/example.conf" "$G/etc/"
cp "$T/usr/share/example/report.tpl" "$G/usr/share/example/"
cp "$T/var/lib/example/input/1" "$T/var/lib/example/input/2" "$G/var/lib/example/input/"
printf '%s\n' 2 > "$G/var/lib/example/cursor"

# Chapter 8.
mkdir -p "$S/usr/bin" "$S/$L" "$S/commands" "$S/etc" "$S/var/lib/example" "$S/tmp"
cp unpack/usr/bin/dash unpack/usr/bin/grep unpack/usr/bin/sort "$S/usr/bin/"
cp "unpack/$L/ld-linux-aarch64.so.1" "unpack/$L/libc.so.6" "$S/$L/"
cp -P "unpack/$L"/libpcre2-8.so.0* "$S/$L/"
cp -P unpack/usr/lib/ld-linux-aarch64.so.1 "$S/usr/lib/"
ln -s usr/lib "$S/lib"
cat > "$S/commands/dash" <<'SCRIPT'
#!/system/bin/sh
base=${0%/*}
root=${base%/*}
name=${0##*/}
exec "$root/lib/ld-linux-aarch64.so.1" \
    --library-path "$root/usr/lib/aarch64-linux-gnu" \
    "$root/usr/bin/$name" "$@"
SCRIPT
for name in grep sort; do
    cp "$S/commands/dash" "$S/commands/$name"
done
chmod 700 "$S/commands/"*
printf '%s\n' 'city=Hanoi' > "$S/etc/example.conf"
cat > "$S/var/lib/example/readings.txt" <<'DATA'
Hanoi 31
Hue 30
Da Nang 29
Hanoi 9
Hue 27
Hanoi 28
DATA

tar -C trees -cf trees.tar report glibc small
echo 'Created trees.tar'
