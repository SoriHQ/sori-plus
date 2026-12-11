#!/usr/bin/env bash
# Build the signed APK (build/MusicLegacy.apk) from the clean decoded app that scripts/prepare.sh
# made: reset work/app from work/pristine, add the shim, apply the port's patches, then the
# features listed in features/enabled.txt.
#
# Environment:
#   ANDROID_HOME        Android SDK (default ~/Android/Sdk)
#   BUILD_TOOLS         build-tools version (default 36.0.0)
#   PLATFORM            platform used to compile the shim (default android-37.0)
#   MUSICPORT_DEBUG=1   mark the app debuggable (lets `adb shell run-as` read its database)
#   KEYSTORE, KEYSTORE_PASS, KEY_ALIAS   signing key (default: a local key made on first build)
set -euo pipefail
shopt -s inherit_errexit 2>/dev/null || true
cd "$(dirname "$0")/.."

SDK=${ANDROID_HOME:-$HOME/Android/Sdk}
BT=$SDK/build-tools/${BUILD_TOOLS:-36.0.0}
AJ=$SDK/platforms/${PLATFORM:-android-37.0}/android.jar
APP=work/app
OUT=build/MusicLegacy.apk
KS=${KEYSTORE:-keys/musicport.jks}
KS_PASS=${KEYSTORE_PASS:-musicport}
KS_ALIAS=${KEY_ALIAS:-musicport}

for f in work/pristine/apktool.yml "$BT/d8" "$AJ" tools/apktool.jar tools/baksmali.jar; do
  [ -e "$f" ] || { echo "missing $f (run scripts/fetch-tools.sh and scripts/prepare.sh; check ANDROID_HOME)" >&2; exit 1; }
done
mkdir -p build

# 0. Start from the clean decoded app (scripts/prepare.sh).
rm -rf "$APP" && cp -r work/pristine "$APP"

# 1. Shim + enabled features' Java -> dex -> smali inside the project.
rm -rf build/shim && mkdir -p build/shim/classes build/shim/dex
JAVA_DIRS=(shim/src $(python3 scripts/features.py "$APP" --java-dirs))
javac -source 8 -target 8 -bootclasspath "$AJ" -Xlint:-options -nowarn -d build/shim/classes \
  $(find "${JAVA_DIRS[@]}" -name '*.java')
"$BT/d8" --min-api 24 --lib "$AJ" --output build/shim/dex $(find build/shim/classes -name '*.class')
rm -rf "$APP/smali/com/musicport"
java -jar tools/baksmali.jar d build/shim/dex/classes.dex -o "$APP/smali"

# 2. Idempotent source patches.
python3 scripts/patch/rewrite_smali.py "$APP/smali" >/dev/null
python3 scripts/patch/patch_project.py "$APP" >/dev/null
python3 scripts/patch/screen_sizes.py "$APP"
python3 scripts/patch/landscape_player.py "$APP"
python3 scripts/patch/fixes.py "$APP/smali"
python3 scripts/features.py "$APP"

# 3. Build, align, sign.
java -jar tools/apktool.jar b --use-aapt2 -f "$APP" -o build/unsigned.apk
"$BT/zipalign" -f -p 4 build/unsigned.apk build/aligned.apk
if [ ! -f "$KS" ]; then
  mkdir -p "$(dirname "$KS")"
  keytool -genkeypair -keystore "$KS" -storepass "$KS_PASS" -keypass "$KS_PASS" -alias "$KS_ALIAS" \
    -keyalg RSA -keysize 2048 -validity 10000 -dname "CN=musicport" >/dev/null
  echo "created signing key $KS (keep it: updates must be signed with the same key)"
fi
"$BT/apksigner" sign --ks "$KS" --ks-pass "pass:$KS_PASS" --ks-key-alias "$KS_ALIAS" --out "$OUT" build/aligned.apk
"$BT/apksigner" verify "$OUT"
echo "Built $OUT"
