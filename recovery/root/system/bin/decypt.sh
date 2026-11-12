#!/system/bin/sh
start gatekeeperd
sleep 20
umount -l /data
sleep 1
mount /data
touch /tmp/remount_Success
exit 0