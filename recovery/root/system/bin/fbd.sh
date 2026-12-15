#!/system/bin/sh
sleep 1
setprop sys.usb.config "none"
sleep 2
setprop sys.usb.config "fastboot"
setprop sys.usb.config "fastboot"
start fastbootd
exit 0