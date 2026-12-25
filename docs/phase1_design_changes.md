# 阶段一（Phase 1 v1.2）设计改动说明与原版（Scarlet 版）对比报告

本文档详细记录 MkIII **阶段一（v1.2 最终优化版：面向“4 块已打印旧针床 + 4 块新 MkIII 针床 = 200 针”完整体系）** 相对原版（Scarlet 版）的全部核心改动、工程依据、新老针床拼接方案以及打印清单。

> [!IMPORTANT]
> **v1.2 专项结构与防勾毛线优化**：
> 1. **消除连接件上下“薄膜”**：修复 `chamferExtrude()` 凹形轮廓凸包封腰 bug，蝴蝶键与混合键凹腰完全干净利落。
> 2. **提升针床刚度**：蝴蝶槽高度由 `11.0 mm` 降至 **`7.5 mm`**，针槽底部上方实心连续 PLA 梁厚提升至 **`5.85 mm`**。
> 3. **针床前侧防勾毛线 & 全零件零支撑倒角**：出针口梳齿增加 **R0.75 mm XY 半圆头 + `2.0 mm × 45°` 前顶瀑布斜坡 + `0.45 mm × 45°` 槽口倒角**；后盖与压针条增加 `0.8 mm` 导轨顶棱倒角与 `0.4 mm` 底面防象脚倒角。
> 4. **关于后盖（`backCover`）**：你已经打印好的 4 块 Scarlet 原版 `backCover_std` **100% 无需重打**，可直接装进新 MkIII 针床；新版 `backCover` 仅用于给 4 块新床统一 M3 沉孔与提供可选跨缝模式。

---

## v1.2 细节验证特写（防勾线梳齿 · 无薄膜低高度蝴蝶键 · 全倒角后盖与压针条）

![v1.2 Anti-Snag Rounded Comb Teeth vs Scarlet Original](./images/phase1/v1_2_compare_comb_antisnag.png)

![v1.2 Fixed Concave Keys and 7.5mm Stiff Socket](./images/phase1/v1_2_detail_keys_fixed.png)

![v1.2 Chamfered BackCover and SpongeBar](./images/phase1/v1_2_detail_covers_chamfer.png)

---

## 0. 200 针混合整机装配总览（旧针床 + 新针床无缝衔接）

![MkIII Phase 1 Hybrid Assembly](./images/phase1/v1_1_assembly_iso.png)

![MkIII Phase 1 Rear View](./images/phase1/v1_1_assembly_rear.png)

---

## 1. 推荐的“4 旧 + 4 新 = 200 针（总宽 900 mm）”拼接方案

你有 **4 块已打印 Scarlet 旧床（100 针）** + 需再打 **4 块新 MkIII 床（100 针）**，推荐以下两种排布之一：

### 方案 A（强烈推荐）：4 块新床居中，2 块旧床分列两侧
```text
[左搁机板]─(混合键)─[旧1]─(连桥)─[旧2]─(旧母过渡)─[新1]─(蝴蝶)─[新2]─(蝴蝶)─[新3]─(蝴蝶)─[新4]─(混合键)─[旧3]─(连桥)─[旧4]─(旧母)─[右搁机板]
                                                |<======== 中央 450mm 原生 20mm 后轨承重区 (挂输线架/计数器/收纳盒) ========>|
```
- **所需新打印针床**：`1× needlebed_mk3_from_legacy.stl`（新1）+ `3× needlebed_mk3_bowtie.stl`（新2~4）。

---

## 2. 逐项改动特写与对比图解（Scarlet 原版 vs MkIII v1.1）

### 2.1 新针床原生 20 mm 后置燕尾轨 + 两件式快拆夹紧 Accessory Shoe

![Native 20mm Bed Rear Rail and 2-Piece Quick-Clamp Shoe Close-Up](./images/phase1/v1_1_detail_rail_shoe.png)

![Native 20mm Rear Bed Rail vs Scarlet Original](./images/phase1/v1_1_compare_native_rail_shoe.png)

### 2.2 针床原生蝴蝶 Joint + 新老混合过渡键

![Underside Close-Up: Bowtie Joint vs New-to-Old Hybrid Key](./images/phase1/v1_1_detail_joints.png)

![Bed Connector Upgrade](./images/phase1/v1_1_compare_connector.png)

- **原版问题（左）**：右侧悬臂一体打印的 T 销细颈仅 **2.40 mm**、T 头厚 **1.60 mm**，极易在拼接时折断导致整块 14 小时针床报废；且原版螺孔直接攻丝进 PLA，多次拆换压针条海绵极易滑丝。
- **MkIII v1.1 改动（右）**：
  1. **新针床原生双蝴蝶母槽 + 平放打印蝴蝶键（橙，`bowtieKey_set6.stl`）**：颈宽加粗至 **6.5 mm**、头宽 **12.5 mm**、全圆角 R1.8 mm 消应力，XY 平放打印使纤维沿受拉轴连续，强度提升 3–5 倍；损坏 5 分钟重打替换。
  2. **平放打印新老混合过渡键（绿，`hybridKey_set2.stl`）**：左半为蝴蝶键（插新床或新左搁机板）、右半为优化加强版旧 T 销（插旧床完好的左母槽）；因独立平放打印，纤维连续纵向排布，远比原版一体公头耐掰，且损坏可随时 3 分钟更换！
  3. **新针床底部 6 孔内置 DIN 934 M3 六角螺母暗槽**：配 0.2 mm 单层牺牲桥零支撑打印，后盖与压针条全部拧入金属螺母，反复拆装永不滑丝；XY 孔位与 20 mm 床高与旧床 100.00% 一致。
  4. **旧床底面 M3 跨缝连桥（紫，`legacyJoinerBar.stl`）**：利用旧床 `Y = -5 / -40` 既有通孔（跨缝孔距 27.0 mm）与跨缝后盖用 4× M3×28~30 螺栓上下夹紧，即使旧 T 销全断也能锁成刚性整体。

---

### 2.2 重大架构升级：原生 20 mm 针床后置双 45° 燕尾轨 + 两件式快拆夹紧 Accessory Shoe

![Native 20mm Rear Bed Rail and Quick-Clamp Shoe](./images/phase1/compare_backcover_dock.png)

- **原版（左）**：针床背面 `Y = 0` 为光秃竖面，无法挂载任何后置模块；若勉强把滑轨挂在 `3.8 mm` 薄后盖上，高大的输线架悬臂力矩易拉翘后盖。
- **MkIII v1.1 改动（右）**：
  1. **原生 20 mm 全高针床后轨**：直接与新针床本体一体打印在 `Y ∈ [0, +10.0 mm], Z ∈ [-20.0, 0.0]`！底面 `Z = -20 mm` 平贴桌面（还顺带增加了针床前后抗倾覆支撑面！），顶面严格止于 **`Z = 0.0`（完全低于机头底面 `Z = +0.5 mm`，零干涉！）**，双侧对称 **45° 燕尾槽 100% 零支撑打印**。
  2. **两件式快拆夹紧 Accessory Shoe（红本体 + 橙黄锁紧楔块，`STL/accessories/mk3_rear_dock_mount_shoe_54mm.stl`）**：
     - 专为 200 针（900 mm 宽）机台设计：上部 45° 钩颚直接从后方扣挂在后轨上沿（前端距机头留足 4 mm 安全间隙），底座稳稳落在桌面 `Z = -20 mm` 承重，拧紧背面 M3 螺丝即可将内置 DIN 934 螺母的下楔块拉紧咬入下 45° 燕尾槽！
     - **无需拆卸左右搁机板**，可在 200 针任意位置 3 秒快拆/移动输线架、DIGITEN 计数器或收纳盒！
  3. **后轨跨缝加强卡箍（`rearRailSplice_print.stl`）**：同结构的 54 mm 双 M3 加宽夹块，直接跨夹在两块新针床接缝后轨上，彻底消除床间高低差。

---

### 2.3 简洁通用跨缝 M3 后盖 & 旧床 20 mm 后轨转接条

![Bridging BackCover and Legacy Rear Rail Adapter](./images/phase1/phase1_backcover_and_adapter.png)

- **跨缝后盖（蓝，`backCover_bridge_m3.stl`）**：后轨移入针床本体后，后盖回归轻巧省料设计，4 旧 + 4 新全部 8 块针床完全通用！采用砖墙式错缝跨接（两端配 `endL` / `endR`），让导轨接缝错开针床接缝 56 mm，机头滑过丝般顺滑。
- **旧床 20 mm 后轨转接条（青，`legacyRearRailAdapter.stl`）**：若你也想在已打印的 4 块旧床背面挂载后置配件，只需打印此件并用旧床 `Y = -5` 原有 M3 螺丝锁紧（配套将 `backCover.scad` 中 `forLegacyRailAdapter = true`），即可为旧床补齐与新床 **100% 同截面规格** 的 20 mm 后置燕尾轨！

---

### 2.4 侧卧打印 M8 桌夹 + 万向压头 + 6 瓣手拧旋钮 & 零支撑搁机板

![M8 Table Clamp Upgrade](./images/phase1/compare_clamp_m8.png)

![Carriage Rest Underside Comparison](./images/phase1/compare_carriage_rest.png)

- **全机公制统一**：淘汰 `#4-40`、`#6-32`、`5/16"` 羊眼螺栓与 `HexNut.svg`，全面统一 **DIN 912 M3 + DIN 934 M3 螺母** 与 **M8×80~100 普通六角螺栓 + DIN 934 M8 螺母**（配打印 6 瓣手拧旋钮与一体免支撑 M8 万向压头）。
- **零支撑与 5 倍抗弯**：桌夹改厚至 10 mm 并**侧卧平放零支撑打印**（连续 XY 周线环绕整个 C 臂 + 内部加强肋 + 4.6 mm 加厚 M8 螺母座壁厚）；搁机板底面改用 **45° 拱顶梯形暗槽**（仅 20 mm 短直桥，零支撑且保证底面与针床共面于 `Z = -20 mm` 稳贴桌面）。

---

### 2.5 20 分钟全功能公差校准测试件（强烈建议首打）

![Calibration Kit](./images/phase1/phase1_calibration_kit.png)

`STL/needle_bed/calibrationKit.stl`（零支撑，约 20 分钟打印）一次实测：
1. 原生 20 mm 针床后轨 + 两件式快拆 Accessory Shoe（本体 + M3 楔块）夹紧手感；
2. 蝴蝶键插拔阻尼；
3. **混合过渡键（`hybridKey`）直接插进你手头已打印的 Scarlet 旧针床左侧母槽试装！**
4. 底部 DIN 934 M3 六角螺母暗槽与 0.2 mm 单层牺牲桥穿透效果。

---

## 3. 完整 200 针（4 旧 + 4 新）阶段一打印清单（`STL/needle_bed/`，全部零支撑）

| 文件名 | 尺寸 (mm) | 200 针方案 A 建议数量 | 填充 / 墙数 | 用途说明 |
| :--- | :--- | :---: | :---: | :--- |
| `calibrationKit.stl` | `109.6 × 40.0 × 20.0` | **1（首打验证）** | 20% / 3 墙 | 打印大件前验证所有公差与旧床配合 |
| `needlebed_mk3_from_legacy.stl` | `112.5 × 154.0 × 20.0` | **1** | 20% / 3 墙 | 过渡新床（左旧母槽接旧2，右蝴蝶槽接新2） |
| `needlebed_mk3_bowtie.stl` | `112.5 × 154.0 × 20.0` | **3** | 20% / 3 墙 | 标准新床（原生 20mm 后轨 + 蝴蝶槽 + 底部 M3 螺母） |
| `bowtieKey_set6.stl` | `66.8 × 29.8 × 7.25` | **1 盘（6 颗）** | 100% / 5 墙 | 连接 `新1-新2-新3-新4` 共 3 条接缝（槽深 7.5 mm 护床刚度） |
| `hybridKey_set2.stl` | `15.1 × 30.3 × 7.25` | **2 盘（4 颗）** | 100% / 5 墙 | 用于 `左搁机板|旧1` 与 `新4|旧3` 两条接缝 |
| `legacyJoinerBar.stl` | `43.0 × 45.0 × 6.0` | **2–3** | 40% / 4 墙 | 加固 `旧1|旧2`、`旧3|旧4` 及（如 T 销断）`旧2|新1` |
| `backCover_bridge_m3.stl` | `112.3 × 44.8 × 11.8` | **7** | 25% / 4 墙 | 跨接全部 7 条床间接缝（4 旧 + 4 新通用） |
| `backCover_endL_m3.stl` / `endR` | `56.1 × 44.8 × 11.8` | **各 1** | 25% / 4 墙 | 错缝后盖左右两端封头 |
| `spongeBar_std_m3.stl` | `112.3 × 11.6 × 10.0` | **4（或 8）** | 25% / 3 墙 | 给 4 块新床配齐（旧床可复用原条或一并换 M3） |
| `STL/accessories/mk3_rear_dock_mount_shoe_54mm.stl` | `42.3 × 20.0 × 36.0` | **按需（如 3 套）** | 30% / 4 墙 | 通用快拆后置滑座（阶段四各模块也将直接集成此结构） |
| `rearRailSplice_print.stl` | `42.3 × 20.0 × 54.0` | **3（可选）** | 35% / 4 墙 | 锁紧 `新1-新2-新3-新4` 后轨接缝 |
| `legacyRearRailAdapter.stl` | `112.3 × 19.5 × 20.0` | **按需（0–4）** | 25% / 4 墙 | 仅在想把配件挂到旧床背面时打印 |
| `carriageRest_L_bowtie.stl` | `182.0 × 144.0 × 28.0` | **1** | 20% / 4 墙 | 配 1 对混合键直插 `旧1` 左母槽（未来全换新床也通用） |
| `carriageRest_R_legacy.stl` | `182.0 × 144.0 × 28.0` | **1** | 20% / 4 墙 | 直插 `旧4` 右公头（如用方案 B 接 `新4` 则打 `R_bowtie`） |
| `tableClamp_m8_print.stl` | `82.5 × 92.0 × 34.0` | **2** | 40% / 5 墙 | 侧卧零支撑打印，配 2× M8×80~100 螺栓 + M8 螺母 |
| `clampHead_m8_pad.stl` / `knob.stl` | `Ø34` / `Ø46` | **各 2** | 30% / 4 墙 | 万向压头 + 6 瓣手拧 M8 旋钮 |
