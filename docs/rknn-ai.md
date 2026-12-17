# RKNN / NPU 部署指南（RK3568）

RK3568：1 TOPS NPU（INT8/INT16）+ 2GB RAM。适合轻量视觉模型，**不适合跑 LLM**。

## 推荐路线

| 顺序 | 任务 | 模型 | 说明 |
| --- | --- | --- | --- |
| ① 打通链路 | 图像分类 | ResNet18 / MobileNetV2 | SDK 里有现成 `*_for_rk3566_rk3568.rknn` |
| ② 主推 demo | 目标检测 | YOLOv8n / YOLOv5s（INT8，640×640） | 摄像头/图片 → 检测框 |
| ③ 进阶 | 人脸 / OCR / 姿态 | rknn_model_zoo 例程 | 按需 |
| ✗ 不建议 | LLM、Whisper | — | 2GB RAM + 1 TOPS 跑不动 |

## 当前板端状态（已确认）

- NPU 驱动：`[drm] Initialized rknpu 0.9.8 20240828 for fde40000.npu on minor 1`
  （DRM GEM；节点 `/dev/dri/renderD129`，不是 /dev/rknpu）
- 内核：`CONFIG_ROCKCHIP_RKNPU=y`、`CONFIG_ROCKCHIP_RKNPU_DRM_GEM=y`
- SDK 自带：`hardware/rockchip/rknn-toolkit2`（2.3.2）、`hardware/rockchip/rknpu2`（2.3.2，
  runtime + rknn_server + Android demos）
- 但当前镜像**没有** `librknnrt.so` / `rknn_server`（`/vendor/lib64` 里没有）→ 需要推上去

## 步骤

### 1. 推 RKNN runtime 到板子

```bash
cd ~/workspace/Android15/hardware/rockchip/rknpu2/runtime/Android
adb push librknn_api/arm64-v8a/librknnrt.so /data/local/tmp/
adb push rknn_server/arm64/rknn_server /data/local/tmp/
adb shell su 0 chmod 755 /data/local/tmp/rknn_server
adb shell su 0 "LD_LIBRARY_PATH=/data/local/tmp nohup /data/local/tmp/rknn_server >/dev/null 2>&1 &"
```

（要固定进镜像：`rknpu2/rknpu.mk` 里就是 `PRODUCT_PACKAGES += librknnrt`，可以加进 product 重编。
32 位 runtime 也在 `runtime/Android/librknn_api/armeabi-v7a/`。）

### 2. PC 端装 RKNN-Toolkit2 2.3.2

```bash
cd ~/workspace/Android15/hardware/rockchip/rknn-toolkit2/rknn-toolkit2/packages/x86_64
python3 -m venv ~/rknn-env && source ~/rknn-env/bin/activate
pip install -r requirements_cp310-2.3.2.txt
pip install rknn_toolkit2-2.3.2-cp310-cp310-manylinux_2_17_x86_64.manylinux2014_x86_64.whl
```

wheel 要和 Python 版本匹配（cp310/311/312 都有）。

### 3. 用现成 ResNet18 跑通“连板调试”

前提：PC 上 `adb devices` 能看到板子（`adb connect <board-ip>:5555`）。模型在
`hardware/rockchip/rknn-toolkit2/rknn-toolkit-lite2/examples/resnet18/`。

```python
from rknn.api import RKNN
rknn = RKNN()
rknn.load_rknn('resnet18_for_rk3566_rk3568.rknn')
rknn.init_runtime(target='rk3568')      # 连板：推理在板子 NPU 上
outs = rknn.inference(inputs=['space_shuttle_224.jpg'])
print(outs[0].argmax())
```

### 4. 换自己的模型（YOLOv8n 示例）

```python
rknn.config(mean_values=[[0,0,0]], std_values=[[255,255,255]], target_platform='rk3568')
rknn.load_onnx(model='yolov8n.onnx')
rknn.build(do_quantization=True, dataset='calib.txt')   # INT8，几十张校准图
rknn.export_rknn('yolov8n.rknn')
```

完整前后处理用 rknn_model_zoo 的 yolov8 例程；SDK README 提到 YOLOv5 需把 SiLU 换成 ReLU 再转。

### 5. 板端 C++ demo

```bash
export ANDROID_NDK_PATH=/path/to/android-ndk-r25c   # SDK 的 prebuilts/ndk 只有 sources（无 toolchain），需另装完整 NDK
cd hardware/rockchip/rknpu2/examples/rknn_mobilenet_demo
./build-android.sh -t rk3568 -a arm64-v8a -b Release
adb push install/... /data/local/tmp/
```

或直接用 `rknn_yolov5_android_apk_demo`（Android Studio 工程，摄像头版）。
板子默认 64 位进程 → 用 arm64-v8a 的 librknnrt.so。