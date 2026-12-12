#!/usr/bin/env bash
# Build the signed APK, build/Sori.apk, from the app source in app/ (Samsung's app, already
# ported, with the sori-plus features built in: smali, resources, manifest) plus our Java:
# the compatibility shim (shim/) and the sori-plus code (java/: streaming, playlists, lyrics...).
#
# Environment:
#   ANDROID_HOME        Android SDK (default ~/Android/Sdk)
#   BUILD_TOOLS         build-tools version (default 36.0.0)
#   PLATFORM            platform used to compile the shim (default android-37.0)
#   SORI_DEBUG=1        mark the app debuggable (lets `adb shell run-as` read its database)
#   KEYSTORE, KEYSTORE_PASS, KEY_ALIAS   signing key (default: a local key made on first build)
set -euo pipefail
shopt -s inherit_errexit 2>/dev/null || true
cd "$(dirname "$0")/.."

SDK=${ANDROID_HOME:-$HOME/Android/Sdk}
BT=$SDK/build-tools/${BUILD_TOOLS:-36.0.0}
AJ=$SDK/platforms/${PLATFORM:-android-37.0}/android.jar
APP=build/app
OUT=build/Sori.apk
KS=${KEYSTORE:-keys/sori.jks}
KS_PASS=${KEYSTORE_PASS:-sorimusic}
KS_ALIAS=${KEY_ALIAS:-sori}

for f in app/apktool.yml "$BT/d8" "$AJ" tools/apktool.jar tools/baksmali.jar; do
  [ -e "$f" ] || { echo "missing $f (run scripts/fetch-tools.sh; check ANDROID_HOME)" >&2; exit 1; }
done
mkdir -p build

# 1. Our Java (shim/ and java/) -> dex -> smali.
rm -rf build/shim && mkdir -p build/shim/classes build/shim/dex
javac -source 8 -target 8 -bootclasspath "$AJ" -Xlint:-options -nowarn -d build/shim/classes \
  $(find shim/src java -name '*.java')
"$BT/d8" --min-api 24 --lib "$AJ" --output build/shim/dex $(find build/shim/classes -name '*.class')

# 2. A build copy of app/ with the shim's smali added.
rm -rf "$APP" && cp -r app "$APP"
java -jar tools/baksmali.jar d build/shim/dex/classes.dex -o "$APP/smali"
if [ "${SORI_DEBUG:-}" = 1 ]; then
  sed -i 's/<application /<application android:debuggable="true" /' "$APP/AndroidManifest.xml"
fi

# 3. Assemble, align, sign.
java -jar tools/apktool.jar b --use-aapt2 -f "$APP" -o build/unsigned.apk
"$BT/zipalign" -f -p 4 build/unsigned.apk build/aligned.apk
if [ ! -f "$KS" ]; then
  mkdir -p "$(dirname "$KS")"
  keytool -genkeypair -keystore "$KS" -storepass "$KS_PASS" -keypass "$KS_PASS" -alias "$KS_ALIAS" \
    -keyalg RSA -keysize 2048 -validity 10000 -dname "CN=sori" >/dev/null
  echo "created signing key $KS (keep it: updates must be signed with the same key)"
fi
"$BT/apksigner" sign --ks "$KS" --ks-pass "pass:$KS_PASS" --ks-key-alias "$KS_ALIAS" --out "$OUT" build/aligned.apk
"$BT/apksigner" verify "$OUT"
echo "Built $OUT"
