#!/usr/bin/env bash
# tap.sh <serial> <regex>  — tap the first UI node whose text or content-desc matches regex; prints visible texts.
S=$1; RE=$2
adb -s "$S" shell uiautomator dump /sdcard/ui.xml >/dev/null 2>&1
XML=$(adb -s "$S" shell cat /sdcard/ui.xml)
B=$(echo "$XML" | grep -oE '<node [^>]*>' | grep -E "(text|content-desc)=\"($RE)\"" | head -1 | grep -oE 'bounds="\[[0-9]+,[0-9]+\]\[[0-9]+,[0-9]+\]"' | grep -oE '[0-9]+')
if [ -n "$B" ]; then
  set -- $B; X=$(( ($1+$3)/2 )); Y=$(( ($2+$4)/2 ))
  adb -s "$S" shell input tap $X $Y; echo "tapped '$RE' at $X,$Y"
else
  echo "no match for '$RE'"
fi
