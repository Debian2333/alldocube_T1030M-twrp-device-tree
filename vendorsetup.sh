cp device/alldocube/T1030M/events.cpp bootable/recovery/minuitwrp/
cp device/alldocube/T1030M/KeyUtil.cpp system/vold/
cp device/alldocube/T1030M/FsCrypt.cpp system/vold/
cp device/alldocube/T1030M/fs_mgr.cpp system/core/fs_mgr/
cp device/alldocube/T1030M/partition.cpp bootable/recovery/
sleep 0.5





echo 源码已被覆盖，若还原请使用Restore分支
echo The source code has been overwritten. To restore it, please use the Restore branch
echo 触摸屏补丁使用了@rtyutechstudio的https://github.com/rtyutechstudio/himax_twrp_sourcecode-patch.git
echo "The touchscreen patch is already in use @rtyutechstudio https://github.com/rtyutechstudio/himax_twrp_sourcecode-patch.git"

echo "done."


