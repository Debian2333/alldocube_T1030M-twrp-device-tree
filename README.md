## keymint-patchlevel-reader

这是一个小型工具，用于在TWRP或安卓系统下读取metadata解密密钥里的安全补丁版本级别。
目标文件：`/metadata/vold/metadata_encryption/key/keymaster_key_blob`

搜索特征 

```
C2 02 00 30
```
依据：KeyMint `AuthorizationSet`的OS_PATCHLEVEL 的 Tag是uint
就是一个32位整数

下方创建环形缓冲区，循环读取四个连续字节
只要读到了C2 02 00 30
就继续这后面这四字节后面另外四个字节，就对应了OS_PATCHLEVEL
比如后面的四个是A1 16 03 00，然后直接按照小端序倒序排列简单来说就直接反过来变成00 03 16 A1，在代码中可以将数左移或者右移多少位来实现
```

uint32_t v = b[0] | (b[1] << 8) |
             (b[2] << 16) | (b[3] << 24);
             
```
转换之后a1就不移动，比如16就移动8位，后面就顺序移动16位24位
组合之后得到反转的000316A1小端序
最后直接16进制解码0x000316A1，然后得到202401
其他的安全补丁级别也是一样的
这个并没使用AI，不过核心代码是在网上薅的改了改

## 编译和使用方式


先克隆此仓库

首先安装工具
```
sudo apt update
sudo apt install gcc-aarch64-linux-gnu

```

```
aarch64-linux-gnu-gcc -static keydate.c -o keydate

```
然后推到你手机里，你手机必须是FBE加密2.0
系统或在TWRP下都可以

在TWRP下需要保证你metadata分区已经挂载
输入./keydate
然后就会输出OS_PATCHLEVEL:你的安全补丁级别



   
            
            