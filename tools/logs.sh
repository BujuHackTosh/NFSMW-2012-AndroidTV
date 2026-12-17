#!/data/data/com.termux/files/usr/bin/bash
# ./tools/logs.sh pull    copy game logs to /sdcard/NFSMW-Project/
# ./tools/logs.sh clear   delete the controller log (do this before a test run)
P=/data/data/com.ea.games.nfs13_row
D=/sdcard/NFSMW-Project
case "${1:-pull}" in
  pull)  su -c "cp $P/files/controller-debug.log $D/ ; cp $P/cache/Nimble/live/Nimble.log $D/" && ls -l $D/*.log ;;
  clear) su -c "rm -f $P/files/controller-debug.log" && echo cleared ;;
  *) echo "usage: $0 pull|clear" ;;
esac
