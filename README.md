# rk3568-android15-lab

**RK3568 / ATK-DLRK3568 · Android 15 板级适配实验**

针对正点原子 **ATK-DLRK3568**（核心板 ATK-CLRK3568F，Rockchip RK3568）Android 15 SDK 的板级改动合集，
来自一块真实开发板的调试过程。

> SDK: Android 15 (ATK_DLRK3568, userdebug) · Linux 6.1.118 · Android 15

## 改动内容

| 改动 | 位置（overlay） | 说明 |
| --- | --- | --- |
| 32 位应用兼容 | `device/rockchip/rk356x/ATK_DLRK3568/BoardConfig.mk` | `DEVICE_IS_64BIT_ONLY := false` → `TARGET_2ND_ARCH=arm`，`ro.zygote=zygote64_32`，`abilist` 加回 `armeabi-v7a,armeabi` |
| vendor 32 位 libstdc++ | `.../prebuilt/` + `ATK_DLRK3568.mk` | 新增 `libstdc++_vendor32` prebuilt（stem `libstdc++`，`vendor: true`），补上 32 位 `libmpp.so` 需要的 `libstdc++.so` |
| LED 网络指示灯 | `rk3568-alientek.dtsi`、`atk_dlrk3568.config`、`init.rk356x.rc` | `work_led`（GPIO0_C0）改用内核 `netdev` trigger 监控 `wlan0`：在线常亮，有收发流量时闪烁 |
| RKNN / NPU 说明 | `docs/rknn-ai.md` | RK3568 NPU 部署推荐与步骤 |
| 硬件资料 | `docs/hardware.md` | 板级硬件清单 + 手机性能对比 |

## 仓库内容

- `overlay/kernel-6.1/` — SDK 的 **Linux 6.1.118 内核源码快照**（84,147 个 git 跟踪文件，约 1.3 GB；已包含 DTS / config 修改，不含 .o、vmlinux 等构建产物）
- `overlay/device/` — ATK_DLRK3568 板级 device 配置（32-bit + init rc 修改）
- `docs/` — 硬件与 RKNN 文档

## 使用（把 overlay 叠到本地 SDK）

```bash
# at the Android15 SDK root
cp -a overlay/. .

source build/envsetup.sh
lunch 2                 # ATK_DLRK3568-ap4a-userdebug
./build.sh -K -J16      # kernel (netdev LED trigger)
./build.sh -A -J16      # 32-bit support (zygote64_32), init rc
./build.sh -u -J16      # package update.img
```

烧录：`rockdev/Image-ATK_DLRK3568/update.img`，用 RKDevTool（Loader 模式，升级固件）写入。
无线 adb：板子上 `su 0 setprop service.adb.tcp.port 5555; su 0 stop adbd; su 0 start adbd`，然后
`adb connect <board-ip>:5555`。

## 关键点

- **32 位兼容不是只改一个开关**：`DEVICE_IS_64BIT_ONLY=false` 之后，`media.c2@1.1-service`、
  `rockchip.hardware.rockit.hw@1.0-service` 等带着 `compile_multilib: "prefer32"` 的 vendor HAL 会变成 32 位，
  它们的依赖链里 `libmpp.so`（32 位 prebuilt）需要 `libstdc++.so`，而 vendor linker namespace
  看不到 `/system/lib` 里的那份——于是启动时反复 `CANNOT LINK EXECUTABLE ... libstdc++.so not found`。
  所以还要把这个 32 位 libstdc++ 作为 vendor prebuilt 装进 `/vendor/lib`。
- **LED**：`linux,default-trigger = "netdev"` + `CONFIG_LEDS_TRIGGER_NETDEV=y`，并由 init 在
  `sys.boot_completed=1` 时写 `device_name=wlan0`、`link=1`、`tx=1`、`rx=1`。
- **刷 update.img 会清空 /data**：Wi‑Fi 配置、无线 adb 属性、已安装应用都要重新设置。
- 仓库包含 `overlay/kernel-6.1` 的完整内核源码快照 + 板级 overlay + 文档，**不是完整的 Android 15 SDK**（整棵 SDK 上百 GB，其余部分未入库）。

## 更多

- [docs/hardware.md](docs/hardware.md) — 硬件配置与手机性能对比
- [docs/rknn-ai.md](docs/rknn-ai.md) — 在这块板子上部署 RKNN 模型