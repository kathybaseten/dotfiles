#!/bin/bash
# Runs on every dev pod start. Hands off to a boot script on persistent storage, if present.
b=/root/persistent-storage/devbox/boot.sh
[ -x "$b" ] && nohup "$b" >/var/log/devbox-boot.log 2>&1 &
exit 0
