#!/usr/bin/env bash
# smoke.sh <serial> [wait-seconds] — force-stop, launch the port, report crashes and on-screen text.
S=${1:?usage: smoke.sh <adb-serial> [wait-seconds]}; W=${2:-8}; P=com.sec.android.app.music.legacy
adb -s "$S" shell am force-stop $P
adb -s "$S" logcat -c
adb -s "$S" shell am start -n $P/com.musicport.shim.LauncherActivity >/dev/null
adb -s "$S" shell sleep "$W"
echo "== crashes"; adb -s "$S" logcat -d -b crash | grep -E 'FATAL|Process:|Exception|Error|^.*E AndroidRuntime: \s+at com\.samsung' | grep -vE 'at (android|java|com\.android)\.' | head -${LINES_MAX:-25}
echo "== top"; adb -s "$S" shell dumpsys activity activities | grep -m1 topResumedActivity
echo "== screen"; adb -s "$S" shell 'uiautomator dump /sdcard/ui.xml >/dev/null 2>&1; cat /sdcard/ui.xml' | grep -oE '(text|content-desc)="[^"]+"' | head -40 | tr '\n' ' '; echo
