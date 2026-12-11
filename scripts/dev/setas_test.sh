#!/usr/bin/env bash
# setas_test.sh <serial>: long-press "Test Song 1" in Tracks, More options > Set as > Phone ringtone > DONE.
S=$1; E="adb -s $S"; P=com.sec.android.app.music.legacy
$E shell am force-stop $P; $E shell am start -n $P/com.musicport.shim.LauncherActivity >/dev/null; sleep 6
scripts/dev/tap.sh $S 'Tracks' >/dev/null; sleep 2
B=$($E shell 'uiautomator dump /sdcard/ui.xml >/dev/null 2>&1; cat /sdcard/ui.xml' | grep -oE '<node [^>]*text="Test Song 1"[^>]*>' | head -1 | grep -oE 'bounds="[^"]+"' | grep -oE '[0-9]+' | tr '\n' ' ')
set -- $B; $E shell input swipe $((($1+$3)/2)) $((($2+$4)/2)) $((($1+$3)/2)) $((($2+$4)/2)) 1200; sleep 2
scripts/dev/tap.sh $S 'More options' >/dev/null; sleep 1
scripts/dev/tap.sh $S 'Set as' >/dev/null; sleep 2
scripts/dev/tap.sh $S 'Phone ringtone' >/dev/null; sleep 1
$E shell input tap 790 74; sleep 3
