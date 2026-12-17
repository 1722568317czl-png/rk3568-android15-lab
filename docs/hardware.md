# 硬件配置 · ATK-DLRK3568 (RK3568)

正点原子 ATK-DLRK3568 底板 + ATK-CLRK3568F 核心板。以下为实测 + 官方硬件手册《ATK-DLRK3568 开发板硬件参考手册 V1.1》整理。

## 核心

| 项目 | 参数 |
| --- | --- |
| SoC | Rockchip RK3568，22nm，4× Cortex-A55，最高 2.0GHz（实测 cpufreq max 1,992,000 kHz） |
| GPU | Mali-G52 2EE（GLES 3.2 / Vulkan 1.1 / OpenCL 2.0） |
| NPU | 1.0 TOPS，INT8 / INT16；内置 8M ISP |
| 视频 | H.264/H.265 硬编解码，4K@60 解码，1080P@60 编码，JPEG |
| 内存 | 2GB LPDDR4/4X（32 位；手册 2/4GB 可选，本板实测 MemTotal ≈ 2.0GB） |
| 存储 | 32GB eMMC（实测 30,310,400 KB） |
| 系统 | Android 15，Linux 6.1.118 |

## 接口

- 网络：2× 10/100/1000M 千兆网口；板载 SDIO WiFi 6 + BT（RTL8852BS）；5G/4G 模组接口 + Nano SIM
- 显示：HDMI ×1、eDP ×1、MIPI DSI（4 lanes）、LVDS
- 摄像头：MIPI CSI（4 lanes）
- USB：USB3.0 OTG、USB3.0 HOST、2× USB2.0 HOST、USB 串口（Type-C）
- 存储扩展：SATA 数据+电源、M.2 SSD、TF 卡
- 工业接口：CAN FD、RS485、RS232
- 其它：6 轴 IMU、光环境传感器、红外接收、RTC（带电池）、ADC 电位器、散热风扇接口、
  4 用户按键 + 3 功能按键、绿色用户 LED（GPIO0_C0）、蓝色电源 LED
- 尺寸：底板 180×140 mm，核心板 82×64 mm，314P 金手指

## 性能大致相当于什么手机？

Geekbench 5（公开结果范围）：

| 芯片 | 单核 | 多核 |
| --- | --- | --- |
| **RK3568** | **约 114–157** | **约 370–492** |
| Helio G25（Redmi 9A，2020） | 131 | 485 |
| 骁龙 429 | ~168 | — |
| 骁龙 625 | ~170 | ~1018 |

结论：CPU 大约 **Helio G25 / 骁龙 429 / 骁龙 430 这一档 2018–2020 入门机（百元机）水平**，
单核略强一点点、多核和 G25 持平；骁龙 625 单核接近但多核约 2 倍。GPU（Mali-G52 2EE）也属于
2018–2020 入门机级别（约骁龙 600 系的 Adreno 506/508 档）。安兔兔常见口径 ~11.5 万分（旧版）。

它不是手机 SoC：没有基带，ISP 只有 8M，NPU 1 TOPS 也很小。强项是**接口丰富、工业稳定、多屏、长供货**。