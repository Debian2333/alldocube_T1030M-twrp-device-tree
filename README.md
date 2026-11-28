## 酷比魔方 iPlay50 Pro（_T1030M_）
## Recovery 设备树（TWRP）

## 设备规格 悦啊

设备                    | 酷比魔方 iPlay50 Pro
-----------------------:|:-----------------------------------------
SoC（芯片）             | 联发科 Helio G99（mt6789）
CPU                     | 八核（2×2.2 GHz Cortex-A76 + 6×2.0 GHz Cortex-A55）
GPU                     | Mali-G57 MC2
内存                    | 8 GB RAM
存储                    | 256/128 GB（UFS 2.1）
MicroSD                 | microSDXC（独立卡槽）
出厂安卓版本            | 13.0
电池                    | 6000 mAh，不可拆卸(有人说是6200，有人说是3000)
屏幕                    | 1200 × 2000 像素，10.4 英寸，60Hz
摄像头                  | 后置 800 万像素；前置 500 万像素

## 设备图片

![ Alldocube iPlay50 Pro ](https://www.51cube.com/wp-content/uploads/2023/08/1701670778-iplay50promax-thum.png "Alldocube iPlay50 Pro")

## 功能

注意，128 GB设备未适配，未测试，只在256设备上测试正常，在128 GB设备上刷入可能会导致，屏幕显示分辨率不正常或者屏幕不亮，较大概率出现。没有触摸等等，或者触摸乱跳，128 GB设备请不要自己刷入测试。要测试的话请主动来找我，QQ号在下边

警告：刷了米系，MIUI，澎湃os的用户不要刷入此TWRP有可能会导致数据被格式化或者加密密钥损坏

注意，如果设备的安全补丁版本级别为。不是2024 1月1日，那TWRP会无法解密data，解决方法为编译的时候找到

recovery/root/bak/prop.sh：

```
resetprop ro.build.version.security_patch "2024-01-01"
```

改成你的安全补丁版本级别

或者你去看这篇文章
[酷安](https://www.coolapk.com/feed/75328458?s=YjA4ZGJiMGExOTM5NDcxZzZiMGIwNDQ0ega1591)

Note that if the device's security patch version level is not January 1, 2024, then TWRP won't be able to decrypt the data. The solution is to find the correct version during compilation "resetprop ro.build.version.security_patch "2024-01-01""

Change it to the security patch version level that shows up in your system


Note: The 128 GB devices are not compatible and have not been tested. They only work properly on 256 GB devices. Flashing the firmware on 128 GB devices may cause issues like abnormal screen resolution or a non-illuminated screen - these are very likely to happen. There might also be no touch response or erratic touch functionality. Please do not try flashing the firmware on 128 GB devices yourself. If you want to test them, please come to me directly

Warning: Users who have already installed MIUI or hyperOS should not flash this TWRP as it may cause data to be formatted or the encryption key to be damaged

能用的情况：

- [x] ADB
- [x] 显示
- [x] Fastbootd正常 (线刷分区未测试，正常概率 99.99%）
- [x] MTP
- [x] Sideload
- [x] USB OTG
- [x] TWRP 刷机
- [x] USB 鼠标
- [x] USB 键盘
- [x] USB 大容量存储模式
- [x] 外置 TF 卡读写
- [x] U 盘读写
- [x] 触摸
- [x] 分辨率
- [x] 电量显示
- [x] MTK PE 2.0 快充
- [x] CPU 温度显示
- [x] bootctrl
- [x] 设备系统正常启动
- [x] 用户 0 的 data 能正常解密
- [x] 关机
- [?] 128 GB设备未测试





如果您的设备被社区放弃支持——那 TWRP 会助力这个设备走向星辰大海。

这机器上能解密的 TWRP，全网就这一份——别认错了大佬
触摸补丁使用了[点击查看链接](https://github.com/rtyutechstudio/himax_twrp_sourcecode-patch)

这twrp只认中国版刷机包 20240328 版本。国际版刷上去，要么开不了机，要么解不了密；想要解密，自己去刷国内版。

当初一堆老外笑这事儿做不出来，AI 在这上面花了好多钱没折腾出来，最后是我做出来的。所以国际版为啥不行就别再问第二遍了——想解密，刷国内版。

Go learn your Chinese properly.

Want to decrypt? Go flash the Chinese firmware. International firmware isn't welcome here. I'm not wasting my time on international firmware support either — TWRP decryption simply doesn't work on it. No wonder you couldn't do it.

Нужна расшифровка? Иди и прошивай китайскую прошивку. Международной прошивке здесь не место. Я тоже не собираюсь тратить время на её поддержку — расшифровка TWRP на ней просто не работает. Неудивительно, что у вас ничего не вышло.

作者 QQ：3091329694
纸飞机 Telegram：t.me/debian8886
酷安：http://www.coolapk.com/u/26449009

这是第一版，请广大用户积极进行测试，后期会发布第二版，这个才是真正完善的版本，预计到第三版。第四版会推出 OrangeFox Recovery Project，情况允许会添加 WiFi 功能，敬请期待。

## 编译
### TWRP

运行 `source build/envsetup.sh` 以后，脚本会自动 patch 您的源码，若要还原的话请看 Restore 分支。

After running `source build/envsetup.sh`, the script will automatically patch your source tree. To revert, see the Restore branch.

克隆源码：

```
repo init --depth=1 -u https://github.com/minimal-manifest-twrp/platform_manifest_twrp_aosp.git -b twrp-12.1
```

同步源码：

```
repo sync -c -f -j8
```

悦啊~

进入源码目录：

```
cd <source-dir>
```

加载编译环境(注：禁止使用. build/envsetup.sh,否则会让机魂以为你偷懒，随机给你报错)：

```
source build/envsetup.sh
```

选择你的构建目标：

```
lunch twrp_T1030M-eng
```

开始编译：

```
make vendorbootimage -jN
```
