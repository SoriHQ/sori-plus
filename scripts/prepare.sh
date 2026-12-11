#!/usr/bin/env bash
# Turn the stock app in input/ into an editable apktool project in work/app:
#   1. decode resources/manifest with apktool (against the device's framework resources);
#   2. deodex the app and Samsung's music library with baksmali (Dalvik odex -> smali);
#   3. merge the library into the app, so the port no longer needs it on the device.
# Patching happens later, in scripts/build.sh. Everything in work/ is Samsung's code: keep it local.
set -euo pipefail
cd "$(dirname "$0")/.."
. config/device.conf

APK=input/app/$APP_NAME.apk
ODEX=input/app/$APP_NAME.odex
LIB=input/framework/$MUSIC_LIBRARY.odex
for f in "$APK" "$ODEX" "$LIB" input/framework/framework-res.apk tools/apktool.jar tools/baksmali-2.1.3.jar; do
  [ -f "$f" ] || { echo "missing $f (see README: Getting the input files / scripts/fetch-tools.sh)" >&2; exit 1; }
done
BCP=$(cat input/bootclasspath.txt 2>/dev/null || echo "$BOOTCLASSPATH")

rm -rf work && mkdir -p work/fw
APKTOOL=(java -jar tools/apktool.jar)

echo "== resources"
"${APKTOOL[@]}" if -p work/fw input/framework/framework-res.apk >/dev/null
[ -f input/framework/twframework-res.apk ] && "${APKTOOL[@]}" if -p work/fw input/framework/twframework-res.apk >/dev/null
"${APKTOOL[@]}" d -f -p work/fw "$APK" -o work/app >/dev/null

echo "== deodex"
deodex() {  # deodex <odex> <out-dir>
  java -jar tools/baksmali-2.1.3.jar -x -a "$API_LEVEL" -d input/framework -c "$BCP" "$1" -o "$2" \
    > "$2.log" 2>&1 || { tail -20 "$2.log" >&2; exit 1; }
}
deodex "$ODEX" work/smali_app
deodex "$LIB" work/smali_lib

echo "== merge"
cp -rn work/smali_lib/. work/smali_app/   # the app's own copy wins on duplicates
cp -r work/smali_app work/app/smali
# Clean copy: every build starts from it (scripts/build.sh), so patches and features never
# accumulate, and turning a feature off really removes it.
cp -r work/app work/pristine
echo "work/app ready: $(find work/app/smali -name '*.smali' | wc -l) classes"
