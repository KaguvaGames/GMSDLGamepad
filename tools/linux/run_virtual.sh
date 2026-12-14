#!/bin/bash
# GMSDLGamepad's autotest on Linux with virtual controllers that the system and SDL take for real ones (the game is already in
# ~/run/<name>).    bash tools/linux/run_virtual.sh <name> usb|bluetooth|wheel
# Uses sudo for /dev/uhid and /dev/uinput and a temporary udev rule in /run; both are gone afterwards.
set -u
HERE="$(cd "$(dirname "$0")" && pwd)"; NAME=$1; KIND=$2; RULE=/run/udev/rules.d/70-gmsdlgamepad-test.rules; LOG=/tmp/gmsdl_virtual_$KIND.log
case $KIND in wheel) ARGS="wheel"; EXPECT=wheel;; *) ARGS="dualsense --bus $KIND"; EXPECT=dualsense;; esac
cleanup() { sudo -n pkill -f "virtual_pads.py $ARGS"; sudo -n rm -f $RULE; sudo -n udevadm control --reload; }
trap cleanup EXIT
sudo -n mkdir -p /run/udev/rules.d; sudo -n cp "$HERE/70-gmsdlgamepad-test.rules" $RULE; sudo -n udevadm control --reload
sudo -n python3 "$HERE/virtual_pads.py" $ARGS --seconds 150 > $LOG 2>&1 </dev/null &
sleep 3
LXRUN_TIMEOUT=140 lxrun "$NAME" GMSDLGAMEPAD_AUTOTEST=1 GMSDLGAMEPAD_EXPECT=$EXPECT
echo "== controller"; cut -c1-200 $LOG | sort | uniq -c | sort -rn | head -${LINES_MAX:-12}
