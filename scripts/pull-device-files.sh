#!/usr/bin/env bash
# Copy the stock Music app, its odex and the framework it was optimised against from a
# connected Samsung device (USB debugging on) into input/.
#
#   scripts/pull-device-files.sh [adb-serial]
#
# The files stay on your machine: input/ is git-ignored and must never be published.
set -euo pipefail
cd "$(dirname "$0")/.."
. config/device.conf
ADB=(adb ${1:+-s "$1"})

[ "$("${ADB[@]}" get-state 2>/dev/null)" = device ] || { echo "no device (check adb devices)" >&2; exit 1; }
echo "device: $("${ADB[@]}" shell getprop ro.product.model | tr -d '\r'), Android $("${ADB[@]}" shell getprop ro.build.version.release | tr -d '\r')"

mkdir -p input/app
for f in "$APP_NAME.apk" "$APP_NAME.odex"; do
  "${ADB[@]}" pull "/system/app/$f" input/app/
done
rm -rf input/framework
"${ADB[@]}" pull /system/framework input/framework
"${ADB[@]}" pull /system/build.prop input/build.prop
"${ADB[@]}" shell 'echo $BOOTCLASSPATH' | tr -d '\r' | tr ':' '\n' | xargs -n1 basename \
  | sed 's/\.jar$/.odex/' | paste -sd: - > input/bootclasspath.txt
echo "saved to input/ (boot classpath: input/bootclasspath.txt)"
