#!/bin/bash
# Dumps the phone's UI tree and lists nodes with text/description and their centre.
# Flutter exposes its semantics to Android accessibility, so every labelled widget shows up with its centre;
# drive the app with: adb -s $SERIAL shell input tap X Y
ADB="${ADB:-$HOME/dev/android-sdk/platform-tools/adb} -s ${SERIAL:?set SERIAL (tools/adb-connect.sh)}"
$ADB shell uiautomator dump /sdcard/k1c_ui.xml >/dev/null 2>&1
$ADB shell cat /sdcard/k1c_ui.xml | python3 -c '
import re,sys
x=sys.stdin.read()
for m in re.finditer(r"<node [^>]*?text=\"([^\"]*)\"[^>]*?content-desc=\"([^\"]*)\"[^>]*?clickable=\"(\w+)\"[^>]*?bounds=\"\[(\d+),(\d+)\]\[(\d+),(\d+)\]\"", x):
    t,d,c,x1,y1,x2,y2=m.groups()
    if t or d: print(f"{(int(x1)+int(x2))//2},{(int(y1)+int(y2))//2}", "C" if c=="true" else " ", (t or d).replace("\n"," | ")[:90])
'
