cp ./events.cpp ../bootable/recovery/minuitwrp/
cp ./KeyUtil.cpp ../system/vold/
cp ./FsCrypt.cpp ../system/vold/
cp ./fs_mgr.cpp ../system/core/fs_mgr/
cp ./partition.cpp ../bootable/recovery/
sleep 1
echo Source code backup has been restored.
echo 已恢复源码备份
sleep 0.5
echo "done."
echo yue
exit 0
