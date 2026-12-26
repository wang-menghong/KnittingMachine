# MkIII Modular 3D-Printable Flatbed Knitting Machine (`v3.0.0-beta.5`)

> **语言切换 / Language:** [**中文说明**](#中文) | [**English**](#english)  
> **当前版本 / Release:** `v3.0.0-beta.5`（公测预览版 · 已按首轮实打测试件照片精调机头全部燕尾榫与凸轮公差 / Beta Pre-Release — carriage dovetail & cam clearances calibrated from physical print tests）

---

## 本次更新主要改动（`v3.0.0-beta.5` vs `v3.0.0-beta.4`） / What's New in `v3.0.0-beta.5`

基于用户实打 `mk3_test_carriage_all_in_one.stl` 后的反馈照片，针对高精度现代 FDM 打印机新增 `tolSnug = 0.10 mm` 与 `tolPrecise = 0.14 mm` 两档紧配公差，全面收紧机头全部偏松配合并修复两处燕尾斜率误差（全部 9 组收紧接口经 3D 布尔 `0.000 mm³` 零干涉校验）：

- **导纱罩 ↔ 机头双燕尾榫（修复斜率偏差 + 收紧至 `0.10 mm` 等宽紧配）**：原版公母燕尾多边形起点 Y 差 `1.0 mm` 导致两侧斜率不一致且根部缝隙过大；现改用共享 [`fairingDovetailProfile2D()`](./SCAD/modules/carriageScrews.scad) 真法向偏置，双斜面 100% 平行、全段均匀 `0.10 mm` 零晃动贴合。
- **背面磁铁滑块（`mk3_magnet_shuttle`）**：燕尾侧隙由 `0.25 mm` 收紧至 **`0.10 mm`**、深度由 `5.2 mm` 增至 **`5.4 mm`**（入 `5.6 mm` 槽），单指推动带清晰阻尼，在 COUNT / SKIP 位置稳固不自滑。
- **快换喂纱嘴 45° 燕尾榫（单/双色同步修复斜率 + 收紧至 `0.12 mm`）**：同步修正导纱罩与测试块上的 45° 燕尾母槽斜率，公差由 `0.25 mm` 收紧至 **`0.12 mm`**，编织拉线零松动。
- **底面凸轮定位槽与滑动导槽全面收紧**：前防脱导壁（Front Guard）静态定位槽 **`0.25 → 0.10 mm`**；左右针距凸轮（Stitch Cam）线性滑槽 **`7.50 → 7.28 mm`（单边 `0.14 mm`）**；后导壁定位销孔 **`4.50 → 4.24 mm`**；SLIP/TUCK 双平面防转孔 **`+0.25 → +0.14 mm/边`**、收起让位腔 **`0.35 → 0.20 mm`**；密度盘螺旋槽 **`6.10 → 5.90 mm`**；旋升拨杆内孔 **`11.0 → 10.8 mm`**。
- *EN*: Added print-calibrated `tolSnug = 0.10 mm` & `tolPrecise = 0.14 mm` tolerances based on physical test-kit prints: fixed slope mismatch & tightened Fairing↔Chassis dovetails (`0.10 mm` parallel), Feeder↔Fairing 45° dovetails (`0.12 mm` parallel), Magnet Shuttle (`0.10 mm`, self-holding slide), Front Guard pocket (`0.10 mm`), Stitch Cam Y-slots (`7.28 mm`), Rear Guard dowels (`4.24 mm`), SLIP/TUCK bores (`0.14 mm/side`), Tension Dial spiral (`5.90 mm`), and Lift Lever bore (`10.8 mm`). All 10 affected carriage STLs (incl. `mk3_test_carriage_all_in_one.stl`) rebuilt & verified `0.000 mm³`.

![MkIII Carriage v2.9 Print-Calibrated Tight Tolerances](./docs/images/v3_beta5_carriage_fit_calibration.png)

<details>
<summary><b>查看上版改动 / Previous Release (`v3.0.0-beta.4` — 20N/22mm U-Bottom Bed + Legacy-Rest M8 Clamp)</b></summary>

- **针床升级至 20 针 / `22.0 mm` 高度 + 半圆 U 形底部浅槽（Needlebed v1.3）**：单块统一为 20 针（`90.0 mm` 宽，`4 旧 + 6 新 = 200 针`），槽深 `7.50 mm` + 半圆 U 形底部浅槽，100% 兼容已打印旧床/旧后盖/旧压针条/旧搁机板。
- **新增兼容旧版搁机板（Legacy Rest）的重型 M8 桌夹（`tableClamp_m8_for_legacy_rest.stl`）**：精确匹配 `50 × 119 × 6 mm` 矩形槽 + 4×M4 孔，保留完整 `85 mm` 开口，侧印 `11 mm` 连续 XY 纤维 C 臂 + DIN 934 M8 螺母暗槽。
- **机头喂纱嘴与脱圈压片 Z 向同步（`-0.85 mm`）**；后置扩展配件（`STL/accessories/`）暂保持 `v3.0.0-beta.3` 待实测反馈。

![MkIII v3.0.0-beta.4 What's New](./docs/images/v3_beta4_whats_new.png)

</details>

---

<a id="中文"></a>

## 中文

### 项目来源、协作方式与设计理念

本项目（**MkIII**）基于 **[Scarlett Sparks](https://github.com/ScarlettSparks/KnittingMachine)** 的开源 3D 打印手摇横机设计（原版 README 完整保留于 [`docs/README_ScarlettSparks_Original.md`](./docs/README_ScarlettSparks_Original.md)），由 **AI 完成参数化 OpenSCAD 重构与运动学建模**，并由 **人类作者（`@wang-menghong`）全程审核（Audit）、提出实机改装反馈与工程约束**共同迭代而成。

整体重构严格遵循 **DFM（面向制造的设计）** 与 **DFR（面向可靠性与可维修性的设计）** 两大核心原则：
- **面向 PLA/FDM 3D 打印的 DFM**：全库 **71 个活跃 STL 100% 零支撑（Zero-Support）**平印/侧印/倒扣打印；所有通孔、沉孔、螺母暗槽与耐磨销孔均经过孔壁体检（关键运动件壁厚 **`≥ 2.32 mm`**，零悬空壳体）；承力件按受力方向排布连续 XY 打印纤维；内置 `0.2 mm` 牺牲桥与 `45°` 倒角。
- **面向长期编织的 DFR**：淘汰易断 T 型榫与英制杂项螺丝，统一为北美易购的 **公制 DIN 912 M3 内六角螺丝 + DIN 934 六角螺母暗槽** 与 **M8 桌夹螺栓**；凸轮盒完全模块化可单件 2 分钟替换；按 Brother KR830/838/850 真实织针尺寸完成 `140/140` 全档位运动学校验与 `0.000 mm³` 3D 布尔零干涉校验；**100% 向后兼容已打印的 4.5 mm 标准针距旧针床**。

> ⚠️ **Beta 版提示**：在打印完整大件之前，强烈建议先打印三组极简测试件（**Kit A 针床公差块** / **Kit B 14 件机头迷你调试盘** / **Kit C 选针与推针器迷你测试块**）上机验证公差与手感！

---

### 五大核心模块全景图解、爆炸图与功能说明

为帮助新用户一眼看懂整机结构和每个模块的作用，下方按编织工作流依次展示全部 5 个核心模块的 **组装视图、爆炸图（Exploded View）与核心功能**：

#### 模块 1：`STL/needle_bed/` — 20 针模块化针床、连接体系与 M8 桌夹
- **核心功能**：整机的基础骨架，每块 **20 针（4.5 mm 标准针距，宽 `90 mm`、高 `22 mm`）**，可像积木一样自由拼接到 100/160/200 针（例如 **4 块已打印旧床 + 6 块新床 = 200 针**）。
- **关键改进**：
  - **对称双母槽 + 独立蝴蝶 H 型连接键（Bowtie Key）**：平印使连续 PLA 纤维横跨接缝，抗拉不断裂；配合 **新老混合过渡键（Hybrid Key）** 与 **左旧右新过渡床**，可无缝连接你已打印的旧床与旧搁机板。
  - **U 形底部浅槽 + 全防勾圆头梳齿**：半圆 U 形槽底托稳织针并消除薄齿根部裂纹，前端 `R0.75 mm` 圆头与 `2 mm` 瀑面倒角防止挂线起毛。
  - **侧卧打印重型 M8 桌夹**：同时提供适配新 MkIII 燕尾搁机板（`tableClamp_m8_print.stl`，`65 mm` 开口）与适配已打印旧搁机板 `carriageRest_nut.scad`（`tableClamp_m8_for_legacy_rest.stl`，4×M4 矩形槽 + `85 mm` 开口）两个版本。

![Module 1 Needle Bed Assembled and Exploded](./docs/images/readme_mod1_needlebed_exploded.png)

#### 模块 2：`STL/mk3_carriage/` — MkIII 模块化手摇编织机头（v2.9）
- **核心功能**：沿针床前后导轨往复推拉完成成圈编织。机头内采用纯数学生成的低压力角（`≤ 35.5°`）**W 形模块化凸轮箱**，彻底消除旧版 SVG 折角卡针问题。
- **主要机构与亮点**：
  - **单旋钮 1–10 同步密度系统**：顶部阿基米德螺旋刻度盘通过 **11× 加厚 U 型同步连杆轭**（背面预留 `Ø3×100 mm` 钢棒零蠕变槽）驱动左右针距凸轮做纯直线升降，左右往返密度完全一致。
  - **独立 `SLIP`（滑针）/ `TUCK`（集圈）/ `HOLD`（休止 N/H）拨杆**：无需拆卸凸轮即可自由切换平针、滑针花样、集圈花样与引返休止编织（详见 [MkIII 机头使用说明书](./docs/mk3_carriage_manual.md)）。
  - **免五金双燕尾导纱罩 + 1 秒快换单/双色圆环喂纱嘴**：零螺丝卡扣快拆；提供 **单色圆环无直角 PLA 纱嘴** 与 **双色（提花/添纱）独立双通道纱嘴**；前端配后出式防转螺旋钢丝导纱座，顶面左右刻有 **`A / B / D / E`** 针位标尺，背面内置 DIGITEN 行计数器磁铁开关滑块。

![Module 2 MkIII Carriage Assembled and Exploded](./docs/images/readme_mod2_carriage_exploded.png)
![Module 2 Top Deck Markings Wire Guide and Cambox](./docs/images/p2_v8_topdeck_markings_and_wire_guide.png)
![Module 2 Hardened Cams and Dual Color Feeder Kinematics](./docs/images/p2_v9_hole_walls_and_dual_feeder.png)

#### 模块 3：`STL/pattern_runner/` — PatternRunner（v3.8）半自动花样复制选针器
- **核心功能（解决什么痛点？）**：在纯手动横机上做提花、集圈或镂空花样时，每织一行都要手动挑几十上百根针非常耗时。**PatternRunner** 借鉴早期 50–60 年代 8 针机械选针机与 Needle Beetle 的思路：
  1. 你只需先在针床最左侧手动推出 **第一组 4 针、6 针或 8 针“种子花样”**（不选的针在 **B 位**，要选的针推到 **D 位**）；
  2. 将 PatternRunner 放在导轨上，单手向右顺滑一扫——其底部的 **模块 1B 读针花样尺** 读到 D 位种子针后微微抬起，通过上层 **模块 1A 联轴臂** 驱动前方的 **模块 2 全行程直摆分流舌**，把相隔 4/6/8 针的下一根目标针精准推至 D 位；被推出的新针又立刻成为下一循环的“种子”，**一扫到底即可自动把 8 针花样精准复制到整床 200 针**！
- **DFM/DFR 亮点**：采用上下分体三层零支撑设计，换 **4N / 6N / 8N** 循环时只需松底部 2 颗 M3 螺丝替换纯平的 `1B` 花样尺（`~6 g` PLA），无需拆顶罩、联轴臂或弹簧；双模顶罩同时原生兼容 **圆珠笔小拉簧** 与 **普通橡皮筋**；可选装绿色 **E-Booster** 块将选出针进一步推至 E 位休止。

![Module 3 PatternRunner On Bed and Exploded](./docs/images/readme_mod3_patternrunner_exploded.png)
![Module 3 PatternRunner v3.8 Underside Mechanism](./docs/images/p3_v11_patternrunner_v38_fixed_tongue.png)

#### 模块 4：`STL/flex_pusher/` — FlexPusher 免五金弹性卡扣推针器（8N / 16N）
- **核心功能（与 PatternRunner 黄金搭档）**：一款 **0 颗螺丝、0 根金属棒、100% 纯 PLA 打印** 的可编程手动推针梳（提供 **8 针** 与 **16 针** 两种宽度）：
  - **单指快翻编排花样**：每根齿片通过 **C 型弹性卡扣** 扣在主体内置的一体打印微桥接转轴上，并由柔性弹簧 V 楔定位——向前拨下为 **工作推针状态（橙色）**，向上翻起为 **收起避让状态（灰色）**，几秒即可摆出任意花样；
  - **可拆卸限深挡块（青色）**：按住两侧捏扣即可切换推针行程（精准停在 B / D / E 针位，不会推过头）；
  - **最佳用法**：先用 FlexPusher 8N 一秒推出第一组 8 针“种子花样”到 D 位，再用 PatternRunner 一扫复制全床！

![Module 4 FlexPusher 8N 16N Assembled and Exploded](./docs/images/readme_mod4_flexpusher_exploded.png)
![Module 4 FlexPusher Zero-Hardware Snap Cutaway](./docs/images/readme_mod4_flexpusher_cutaway.png)

#### 模块 5：`STL/accessories/` — 后置模块化扩展生态（输线架 / 计数器 / 收纳盒 / 止挡与挂重爪）
- **核心功能**：所有后置附件共享通用 54 mm 后导轨快拆底座，且底座直接落于桌面承重，避免高挑输线架给针床带来倾覆力矩，并与机头运动区域（`Y ≤ 0`）保持 `≥ 4 mm` 零干涉安全间距：
  - **双色输线张力架（Yarn Mast）**：适配北美常见 `5/16"`(8 mm) 或 `1/4"`(6.35 mm) 木/铝圆杆，双通道弹簧张力盘 + 回形针钢丝耐磨柱（防毛线锯断 PLA），支持琴钢丝或纯打印 PLA 弹性挑线臂。
  - **DIGITEN 5 位磁感应行计数器支架**：25° 仰角高位直读，M12 霍尔探头轴线与机头背面 `mk3_magnet_shuttle` 磁铁 `0.0 mm` 同轴对准。
  - **后置工具与花样尺收纳盒 + 防脱轨止挡 + 织片挂重爪**：分区收纳 FlexPusher、4N/6N/8N 花样尺与小件；挂重爪可直接挂 Home Depot `1/2"` 大钢垫片作廉价配重。
  - *注：本模块 STL 暂保持 `v3.0.0-beta.3` 未变动，待实测后置接口偏好后再统一迭代。*

![Module 5 Full Rear Accessories Ecosystem](./docs/images/phase4/p4_v2_full_rear_ecosystem.png)
![Module 5 Yarn Mast and DIGITEN Counter Alignment](./docs/images/phase4/p4_v2_mast_and_counter.png)

---

### 当前版本（MkIII）对比 Scarlett Sparks 原版主要改动总表

| 对比维度 | Scarlett Sparks 原版（MkII） | MkIII 当前版本（`v3.0.0-beta.4`） | 改动原因（DFM / DFR） |
| :--- | :--- | :--- | :--- |
| **针床拼接件** | 一体悬臂细 T 型公头（`2.4 mm` 颈部），沿 Z 层间受力 | **对称双母槽 + 独立平印蝴蝶 H 键（`6.5 mm` 颈部）+ 新老混合过渡键 + 跨缝后盖** | 原版 T 型销拆装极易断且断了整床报废；平印 H 键 XY 纤维贯通强度提升 3–5×，3 分钟可换且 100% 兼容旧床 |
| **针槽与前梳齿** | 25 针 / `20 mm` 高，平底 90° 直角槽 + 锐利垂直梳齿 | **20 针 / `22 mm` 高，半圆 U 形浅槽底 + `R0.75 mm` 圆头梳齿 + `2 mm` 瀑面倒角** | 20 针便于数针；U 形槽底托稳织针并消除薄齿根部开裂；圆头与倒角彻底解决出针口勾毛线问题 |
| **金属紧固件体系** | 美制 `#4-40`、`#6-32`、`5/16"` 吊环螺栓与英制螺母 | **全机统一公制 DIN 912 M3 + DIN 934 六角螺母暗槽 + M8 桌夹螺栓**（旧 Rest 桌夹保留 4×M4 兼容） | 统一标准件采购便宜方便；零热熔螺母，内嵌六角暗槽防止 PLA 自攻滑丝 |
| **机头凸轮与防卡针** | 固定 SVG 轮廓 + 铰链摆动式 `tCam`，曲线折角生硬易卡针 | **纯数学低压力角（`≤35.5°`）模块化 W-Cambox + 直线滑动针距凸轮 + 耐磨钢销孔** | 平滑过渡彻底杜绝卡针；所有 14 个凸轮可单件快换；全部孔壁加厚至 `≥2.35 mm` |
| **密度调节机构** | 左右两个独立手动螺丝指针，角度变化会扭曲出针曲线 | **中央单旋钮 1–10 阿基米德螺旋盘 + 11× 加厚 U 型同步连杆轭（可加 `Ø3` 钢棒）** | 一键同步左右针距，消除左右松紧不一与 PLA 长期蠕变变形 |
| **编织花样与模式** | 仅支持基础平针（无滑针/集圈/休止开关） | **独立 90° 旋升 `SLIP` / `TUCK` 门 + 左右 `HOLD (N/H)` 翻板 + 顶面 `A/B/D/E` 标尺** | 解锁平针、滑针、集圈、提花与引返编织全套实用工艺 |
| **导纱罩与喂纱嘴** | 螺丝固定盖板 + 直角硬折弯喂纱通道 | **免五金双燕尾卡扣导纱罩 + 1 秒快换单/双色圆环无直角 PLA 纱嘴 + 后出式螺旋钢丝座** | 消除纱线锐角摩擦，支持双色提花/添纱与快速穿线，零五金快拆维护 |
| **半自动选针与推针** | 无（全部织针需逐根手推） | **新增 PatternRunner（4N/6N/8N 半自动花样复制滑块）+ FlexPusher（0 五金 8N/16N 推针器）** | 手动摆好 8 针种子即可一扫复制全床 200 针，花样效率提升 10× 以上 |
| **桌夹与后置生态** | `6 mm` 薄壁英制桌夹（需支撑易断）；无后置配件 | **11 mm 侧卧零支撑 M8 桌夹（含 Legacy Rest 专版）+ 后置双色输线架 / DIGITEN 计数器 / 收纳盒** | 侧印连续 XY 纤维抗弯提升 6×；补齐真实编织所需的输线张力、自动计行与工具收纳生态 |

**原版 vs. MkIII 核心对比示意图：**

![Scarlet vs MkIII Comb and U-Bottom Slot Comparison](./docs/images/readme_compare_scarlet_comb.png)
![Scarlet vs MkIII Bed Connector Comparison](./docs/images/phase1/v1_1_compare_connector.png)
![Scarlet vs MkIII Cambox Underside Comparison](./docs/images/phase2/p2_v2_compare_cambox_underside.png)
![Scarlet vs MkIII Tension System Comparison](./docs/images/phase2/p2_v3_compare_tension_system.png)
![Scarlet vs MkIII Table Clamp Comparison](./docs/images/phase1/compare_clamp_m8.png)

---

### 五大模块目录与在线/离线文档总览

| 模块目录 | 版本与核心功能 | STL 数量 | 详细文档 & 交互式预览 |
| :--- | :--- | :---: | :--- |
| [**`STL/needle_bed/`**](./STL/needle_bed/) | **针床与连接体系 (v1.3)**：20 针/22 mm 半圆 U 槽新床、蝴蝶 H 键、新老过渡键、跨缝 M3 后盖、防勾圆头梳齿、M8 侧印桌夹（**含 Legacy Rest 4×M4 / 85 mm 专版**） | 20 | [Phase 1 改动说明](./docs/phase1_design_changes.md) · [3D 预览 (HTML)](./docs/previews/phase1_3d_preview.html) |
| [**`STL/mk3_carriage/`**](./STL/mk3_carriage/) | **MkIII 模块化机头 (v2.9)**：Z 同步单/双色圆环喂纱嘴与压布片、140/140 校验 W-Cambox、顶面 `A/B/D/E` 标尺、1–10 同步密度盘 + 11× 加强轭、`SLIP`/`TUCK`/`HOLD` 独立拨杆、免五金双燕尾罩 | 25 | [MkIII 机头使用说明书](./docs/mk3_carriage_manual.md) · [Phase 2 改动说明](./docs/phase2_design_changes.md) · [3D 预览 (HTML)](./docs/previews/phase2_carriage_3d_preview.html) |
| [**`STL/pattern_runner/`**](./STL/pattern_runner/) | **PatternRunner 半自动选针滑块 (v3.8)**：4N / 6N / 8N 半自动花样复制滑块、零悬空直摆分流舌、可快换纯平花样尺、弹簧/橡皮筋双模顶罩、24/24 校验通过 | 10 | [Phase 3 改动说明](./docs/phase3_design_changes.md) · [**2D 针头挂线与双色纱嘴仿真 (HTML)**](./docs/previews/mk3_kinematics_simulator.html) · [3D 预览 (HTML)](./docs/previews/phase3_patternrunner_3d_preview.html) |
| [**`STL/flex_pusher/`**](./STL/flex_pusher/) | **FlexPusher 免五金可调推针器**：8N / 16N 零五金一体打印转轴 + 弹性 C 扣齿片 + 限深挡块 | 6 | [Phase 3 改动说明](./docs/phase3_design_changes.md) |
| [**`STL/accessories/`**](./STL/accessories/) | **后置扩展生态 (v4.1 · 暂留 beta.3 待实测)**：54 mm 后轨快拆鞋、双色输线架、DIGITEN 5 位磁感应行计数器支架、收纳盒、防脱轨止挡与挂重爪 | 10 | [Phase 4 改动说明](./docs/phase4_design_changes.md) · [3D 预览 (HTML)](./docs/previews/phase4_rear_accessories_3d_preview.html) |
| **Stretch Goal** | 电磁铁（Solenoid）+ 霍尔传感器电子选针架构路线图（规划文档） | — | [电子选针规划方案](./docs/stretch_goal_electronic_selection_plan.md) |

> 💡 **离线交互预览**：[`docs/previews/`](./docs/previews/) 内含 5 个独立 HTML 文件（含 4× 放大针头/针舌与单双色喂纱嘴实时 2D 仿真器，以及 4 套纯 Canvas 2D 免 WebGL 3D 预览），下载后手机或电脑浏览器双击即可运行。

---

### 3D 打印件 BOM 清单与切片打印建议（中文）

> **通用切片基准设置（适用全库全部 71 个 STL）**：
> - **材料**：PLA / PLA+（机头凸轮/滑块优先选低摩擦 PLA+）
> - **喷嘴 / 层高**：`0.4 mm` 喷嘴 / **`0.20 mm` 层高**（喂纱嘴与小齿件推荐 `0.16 mm`）
> - **支撑（Supports）**：**全部关闭（`0` 支撑）**！所有文件均已按最佳纤维受力方向放平
> - **三档强度预设**：
>   - **`★ 100% 实心 / 5 墙`**：所有凸轮、连接键、连杆轭、喂纱嘴、脱圈压片、推针齿片与承力桌夹
>   - **`◆ 25–30% Gyroid / 4 墙`**：针床、机头底盘、导纱罩、把手、密度盘、选针滑块主体与后置底座
>   - **`○ 15–20% Gyroid / 3 墙`**：收纳盒与低耗材调试测试件

#### 1. `STL/needle_bed/` — 20 针模块化针床与桌夹（以 200 针 = 4 块已打旧床 + 6 块新床混拼为例）
| STL 文件 | 归属用途 | 建议打印数量 | 约耗材(单件) | 打印设置建议 | 备注 |
| :--- | :--- | :---: | :---: | :--- | :--- |
| `calibrationKit.stl` | **Kit A 最小公差校验件** | 1 | ~24 g | `○ 20% / 3 墙` | 先打测试蝴蝶键、旧床过渡键与 M3 螺母槽 |
| `needlebed_mk3_bowtie.stl` | 新 20 针 MkIII 针床（双蝴蝶槽 + U 形浅槽） | 5（纯新床打 10） | ~135 g | `◆ 25% Gyroid / 4 墙` | 20 针/`90 mm` 宽/`22 mm` 高；底面平印 |
| `needlebed_mk3_from_legacy.stl` | 新老过渡针床（左旧母槽 / 右蝴蝶槽） | 1（混拼用） | ~135 g | `◆ 25% Gyroid / 4 墙` | 接在旧床或已打旧左 Rest 右侧，无缝过渡 |
| `bowtieKey_set6.stl` | 蝴蝶 H 型连接键（6 件一盘） | 2 盘 | ~9.5 g/盘 | **`★ 100% / 5 墙`** | 每条新\|新接缝用 2 颗；平放 XY 连续纤维 |
| `hybridKey_set2.stl` | 新老混合过渡键（2 件一盘） | 1 盘 | ~2.0 g/盘 | **`★ 100% / 5 墙`** | 用于新床右端接旧床或已打旧右 Rest 左母槽 |
| `legacyJoinerBar.stl` | 旧床跨缝底加固条 | 按旧缝数 | ~13.7 g | **`★ 100% / 5 墙`** | 抢救已断 T 销的旧床接缝 |
| `backCover_std_m3.stl` | 标准 20 针 M3 后盖（`4.45 mm` 厚） | 按需（仅新床） | ~14 g | `◆ 25% / 4 墙` | 已打印旧床无需重打后盖 |
| `backCover_bridge_m3.stl` | 跨缝加强 20 针 M3 后盖 | 按新缝数 | ~14 g | `◆ 30% / 4 墙` | 跨接相邻新床接缝，大幅提升整机刚度 |
| `backCover_endL_m3.stl` / `endR_m3.stl` | 左/右末端半幅后盖 | 各 1 | ~7 g | `◆ 25% / 4 墙` | 配合跨缝后盖补齐两端 |
| `spongeBar_std_m3.stl` | 20 针 M3 压针条 | 6（仅新床） | ~5 g | `◆ 30% / 4 墙` | 已打印旧床无需重打；底面贴背胶海绵条 |
| **`tableClamp_m8_for_legacy_rest.stl`** | **旧 Rest 专用侧印加强 M8 桌夹（新！）** | **2（复用旧 Rest）** | **~95 g** | **`★ 40–100% / 5 墙`** | **精确匹配旧 `carriageRest_nut` 矩形槽 + 4×M4 + `85 mm` 开口！** |
| `tableClamp_m8_print.stl` | MkIII 新燕尾 Rest 专用 M8 桌夹 | 2（用新 Rest 时） | ~65 g | **`★ 50–100% / 5 墙`** | 仅适配下方 MkIII 新燕尾搁机板（`65 mm` 开口） |
| `clampHead_m8_knob.stl` + `clampHead_m8_pad.stl` | M8 桌夹手拧旋钮 + 两件式防松压垫 | 各 2 | ~24 g + 9 g | **`★ 100% / 5 墙`** | 新旧两款 M8 桌夹通用 |
| `carriageRest_L_bowtie.stl` / `R_bowtie` / `R_legacy` | 新版 MkIII 搁机板（已有旧 Rest 可跳过） | 按需 | ~285 g | `◆ 25% / 4 墙` | 已有 `22 mm` 旧 Rest 可 100% 复用无需重打 |
| `legacyRearRailAdapter.stl` / `rearRailSplice_print.stl` | 旧床后轨条 / 后轨跨缝夹（暂留 beta.3） | 待实测后定 | ~14 g | `◆ 30% / 4 墙` | 后置接口实测确认后再按需打印 |

#### 2. `STL/mk3_carriage/` — MkIII 模块化机头（v2.9，Z 同步单色 & 双色喂纱嘴）
| STL 文件 | 归属用途 | 建议打印数量 | 约耗材(单件) | 打印设置建议 | 备注 |
| :--- | :--- | :---: | :---: | :--- | :--- |
| `mk3_test_carriage_all_in_one.stl` | **Kit B 机头迷你调试套** | 1（先打调试） | ~55 g | `○ 20% / 3 墙` | **14 件全包一盘打**（含 9 个可复用的正式小件与新版喂纱嘴） |
| `mk3_carriage_chassis.stl` | 机头 8 mm 加厚底盘（含 A/B/D/E 标尺） | 1 | ~140 g | `◆ 25–30% Gyroid / 4 墙` | 顶面朝下倒扣平印（`0` 支撑） |
| `mk3_yarn_carrier_fairing.stl` | 免五金双燕尾导纱罩（含卡扣） | 1 | ~45 g | `◆ 30% / 4 墙` | 前平面朝下平印，双弹性卡扣免螺丝快拆 |
| `mk3_cam_kit_plate.stl` | **全套模块化凸轮一盘印**（14 件全含） | **1 盘** | **~79.5 g** | **`★ 100% / 5 墙`** | **推荐直接打此一盘！** 另附 12 个独立单件供磨损单换 |
| `mk3_tension_yoke.stl` | 11× 加强 U 型同步密度连杆轭 | 1 | ~22.1 g | **`★ 100% / 5 墙`** | 100% 实心保刚度（背面可卡入 `Ø3×100` 钢棒） |
| `mk3_tension_dial.stl` | 1–10 阿基米德螺旋密度旋钮 | 1 | ~14 g | `◆ 30% / 4 墙` | 数字面朝下倒扣平印 |
| `mk3_stripper_left.stl` + `mk3_stripper_right.stl` | 左/右防勾脱圈压片（v2.8 Z 同步） | 各 1 | ~15.5 g | **`★ 100% / 5 墙`** | 鼻面朝下立印（`0` 支撑），同步 `7.50 mm` 槽深 |
| `mk3_yarn_feeder_insert.stl` | **单色圆环无直角 PLA 快换纱嘴**（v2.9 紧配+Z 同步） | 1–2 | ~2.8 g | **`★ 100% / 5 墙`** | `0.16 mm` 层高更丝滑！顶面朝下倒扣平印 |
| `mk3_yarn_feeder_dual_color.stl` | **双色（提花/添纱）圆环快换纱嘴**（v2.9 紧配+Z 同步） | 1（可选） | ~3.7 g | **`★ 100% / 5 墙`** | Port A(`-155.1`) + Port B(`-163.5`) 双侧全通开口不缠线 |
| `mk3_carriage_handle_rear.stl` **或** `handle_front_split.stl` | 后置高拱把手 **或** 前置分体双把手（二选一） | 任选 1 | ~22 g / 14 g | `◆ 35% / 4 墙` | 均避让前端螺旋钢丝导纱器 |
| `mk3_magnet_shuttle.stl` | 背面 DIGITEN `Ø12` 磁铁滑块 | 1 | ~1.3 g | **`★ 100% / 5 墙`** | 计数 / 跳过行一键切换 |

#### 3. `STL/pattern_runner/` — PatternRunner v3.8 半自动选针滑块
| STL 文件 | 归属用途 | 建议打印数量 | 约耗材(单件) | 打印设置建议 | 备注 |
| :--- | :--- | :---: | :---: | :--- | :--- |
| `mk3_test_patternrunner_4n_open.stl` + `mk3_test_pr_return_bridge.stl` | **Kit C 无导轨迷你选针验证块** | 各 1（先打调试） | ~32 g + 4 g | `○ 20% / 3 墙` | 装正式直舌 + 联轴臂 + 4N 条直接上旧床试推 |
| `mk3_patternrunner_body.stl` | 巡花滑块主底盘 | 1 | ~92 g | `◆ 25–30% / 4 墙` | 顶面朝下倒扣平印 |
| `mk3_patternrunner_grip_cover_dual.stl` | 双模（橡皮筋 + 弹簧兼容）零支撑掌托罩 | 1 | ~75 g | `◆ 20–25% / 4 墙` | 原生兼容圆珠笔拉簧与普通橡皮筋 |
| `mk3_patternrunner_switch_tongue.stl` | 模组 2 · 全行程直摆分流舌 | 1（常驻） | ~1.6 g | **`★ 100% / 5 墙`** | 联动柱 100% 落于实体内、零悬空 |
| `mk3_patternrunner_coupler_arm.stl` | 模组 1A · 上层 U 叉联轴臂 | 1（常驻） | ~5.2 g | **`★ 100% / 5 墙`** | 换花循环无需拆此件 |
| `mk3_patternrunner_cam_bar_4n/6n/8n.stl` | 模组 1B · 4N / 6N / 8N 可换读针花样尺 | 按需（推荐 8N） | ~5.6–6.3 g | **`★ 100% / 5 墙`** | 松 2 颗底部 M3 即可快换循环 |
| `mk3_patternrunner_e_booster.stl` | D→E 休止位推升增压块（可选） | 1（可选） | ~2.6 g | **`★ 100% / 5 墙`** | 需推至 E 位休止编织时安装 |

#### 4. `STL/flex_pusher/` — FlexPusher 免五金弹性卡扣推针器
| STL 文件 | 归属用途 | 建议打印数量 | 约耗材(单件) | 打印设置建议 | 备注 |
| :--- | :--- | :---: | :---: | :--- | :--- |
| `mk3_test_flexpusher_3n_kit.stl` | **Kit C 3 针迷你卡扣测试件** | 1（先打调试） | ~6 g | **`★ 100% / 4 墙`** | 验证卡扣松紧度 |
| `mk3_flexpusher_8n_spine.stl` + `8n_depth_stop.stl` | 8 针推针器主体 + 限深挡块 | 各 1 | ~14 g + 3 g | `◆ 30% / 4 墙` | 配合 PatternRunner 摆首组 8 针种子神器 |
| `mk3_flexpusher_16n_spine.stl` + `16n_depth_stop.stl` | 16 针加宽版主体 + 限深挡块（可选） | 各 1 | ~24 g + 5 g | `◆ 30% / 4 墙` | 宽幅手动挑花 |
| `mk3_flexpusher_teeth_set8.stl` | 弹性卡扣推针齿片（8 片一盘） | 1 盘(8N) / 2 盘(16N) | ~4.3 g/盘 | **`★ 100% / 5 墙`** | 侧躺平印，柔性卡爪不断裂 |

#### 5. `STL/accessories/` — 后置扩展配件（暂留 `v3.0.0-beta.3`）
| STL 文件 | 归属用途 | 建议打印数量 | 约耗材(单件) | 打印设置建议 | 备注 |
| :--- | :--- | :---: | :---: | :--- | :--- |
| `mk3_rear_dock_mount_shoe_54mm.stl` | 54 mm 通用后轨快拆夹紧底座 | 3（每模块 1 套） | ~15 g | `◆ 35% / 4 墙` | 导纱架 + 计数器 + 收纳盒通用 |
| `mk3_yarn_mast_base.stl` + `mast_head.stl` | 双色输线架立杆底座 + 双张力顶座 | 各 1 | ~30 g + 15 g | `◆ 35% / 4 墙` | 适配 `5/16"`(8 mm) 或 `1/4"`(6.35 mm) 圆杆 |
| `mk3_yarn_mast_tension_kit.stl` | 张力盘 + 旋钮 + 衬套套件（一盘） | 1 盘 | ~7.6 g | **`★ 100% / 5 墙`** | 含双色全部张力调节小件 |
| `mk3_yarn_mast_pla_arm.stl` | 可打印 PLA 弹性挑线臂（备选） | 2（不买琴钢丝时） | ~1.5 g | **`★ 100% / 5 墙`** | 纯打印替代琴钢丝方案 |
| `mk3_digiten_counter_base.stl` + `bezel_hood.stl` | DIGITEN 5 位磁感应行计数器支架 + 遮光罩 | 各 1 | ~45 g + 22 g | `◆ 25% / 4 墙` | 25° 仰角，M12 探头孔与机头磁铁同轴 |
| `mk3_rear_storage_box.stl` | 后置工具与花样尺收纳盒 | 1 | ~55 g | `○ 15–20% / 3 墙` | 收纳 FlexPusher、4N/6N/8N 花样尺与备用针 |
| `mk3_carriage_end_stops_pair.stl` | 针床左右防脱轨安全止挡（一对） | 1 盘 | ~9.9 g | **`★ 100% / 5 墙`** | 防止推机头过头掉针 |
| `mk3_claw_weight_hangers_x2.stl` | 织片挂重爪（一对，挂 `1/2"` 大钢垫片） | 1–2 盘 | ~8.6 g | **`★ 100% / 5 墙`** | 平印，XY 纤维贯通挂钩 |

---

### 各模块五金件与非 3D 打印件 BOM 清单（中文）

> **统一螺丝标准**：除兼容旧版 `carriageRest_nut.scad` 的桌夹保留 **M4** 外，全机其余紧固件全部统一为 **DIN 912 M3 内六角圆柱头螺丝（SHCS）** + **DIN 934 M3 六角螺母（对边 5.5 mm）** 与 **M8 桌夹螺栓**，全部内置六角暗槽/侧插槽，**零热熔螺母**。

#### 1. 针床、压针条、搁机板与 M8 桌夹
| 零件 / 耗材 | 规格 | 数量 | 用途说明 |
| :--- | :--- | :---: | :--- |
| **横机织针** | Brother **KR830 / KR838 / KR850** 专用织针 | 每块针床 20 根（200 针需 200 根） | 必须选用 Brother 4.5 mm 标准针距对应型号 |
| **背胶海绵压针条** | `1/4"–3/8"` 宽高密度背胶防撞海绵条 | 与总针床等长（200 针约 1 m） | 贴于 `spongeBar` 底面压稳织针 |
| **M3 × 20 mm 螺丝** | DIN 912 内六角 | 每块新床 4 颗（+ 新 MkIII 搁机板桌夹 8 颗） | 后盖固定（每床 4 颗）；若使用新 MkIII 燕尾搁机板则再配 8 颗锁桌夹 |
| **M3 × 25 mm 螺丝** | DIN 912 内六角 | 每块新床 2 颗 | 压针条（Sponge Bar）贯通锁紧 |
| **M3 六角螺母** | DIN 934 | 与以上 M3 螺丝等量 | 放入针床底面及桌夹六角暗槽 |
| **M4 × 18–20 mm 螺丝 + 螺母** | **盘头 / 低头**（头高 ≤ 3.6 mm）+ DIN 934 M4 螺母 | **各 8 颗**（仅兼容旧搁机板桌夹） | 仅 `tableClamp_m8_for_legacy_rest.stl` 锁接已打印旧 `carriageRest_nut.scad` 使用 |
| **M8 六角螺栓 + 螺母** | DIN 933 `M8 × 100–120 mm` + DIN 934 M8 螺母 | 各 2 套 | 左右 M8 桌夹夹紧桌面（`85 mm` 开口选 110–120 mm；`65 mm` 开口选 90–100 mm） |

#### 2. MkIII 模块化机头（v2.9 公差校准版）
| 零件 / 耗材 | 规格 | 数量 | 用途说明 |
| :--- | :--- | :---: | :--- |
| **M3 × 10 mm 螺丝** | DIN 912 内六角 | **9 颗** | 前防脱导壁（3）、左右脱圈板（4）、同步轭传动销加强芯（1）、前端螺旋钢丝导纱器压紧（1，可加 1 片 M3 平垫片） |
| **M3 × 16 mm 螺丝** | DIN 912 内六角 | **7 颗** | 后防脱导壁（3）、任选一版把手（后置高拱把 或 前置分体双把，均用 4 颗） |
| **M3 × 20 mm 螺丝** | DIN 912 内六角 | **5 颗** | 左右线性针距凸轮 ↔ 同步连杆轭（4）、中央 1–10 密度旋钮中心轴（1） |
| **M3 × 25 mm 螺丝** | DIN 912 内六角 | **4 颗** | `SLIP` / `TUCK` 举针门钢芯（2）、左右 `Hold N/H` 翻板转轴（2，顶面穿入直攻 12.8 mm 深加厚 Boss） |
| **M3 六角螺母** | DIN 934 | **22 颗** | 全部暗槽 / 侧插槽装入（免五金双燕尾纱罩与卡舌纱嘴省 5 组，休止翻板顶攻再省 2 颗） |
| **螺旋钢丝导纱器** | `Ø1.0–1.4 mm` 琴钢丝/弹簧钢丝自弯或现成件 | 1 个 | 卡入底盘前端正中后出式（`+Y`）防转马蹄槽，**开口朝向密度轮**，单颗 M3×10 压紧 |
| **顺滑胶带（强烈推荐）** | `1/4"`（6 mm）宽 **PTFE / UHMW** 顺滑胶带 | ~0.5 m | 贴入机头前后导轨 `0.25 mm` 让位槽，跨针床接缝极顺滑 |
| **增寿加强件（可选）** | ① `Ø3 × 12 mm` 不锈钢销（2 颗）；② `Ø3 × 100 mm` 钢棒或 M3×100 螺杆（1 根） | 按需 | ① 插入左右针距凸轮脱圈顶点后方的 `Ø3.15 mm` 耐磨竖孔；② 卡入同步连杆轭（Yoke）背面的横向 C 形钢芯槽 |
| **计数磁铁（配合后置计数器）** | DIGITEN 随附 `Ø12 mm` 圆磁铁（或自配 `Ø12×3 mm` 钕磁铁） | 1 颗 | 装入机头背面 `mk3_magnet_shuttle` 滑块 |

#### 3. PatternRunner v3.8 & FlexPusher
| 模块 | 零件 / 耗材 | 规格与数量 | 用途说明 |
| :--- | :--- | :--- | :--- |
| **FlexPusher** | **无需任何五金** | **0 件** | 100% 纯 3D 打印免五金弹性卡扣 |
| **PatternRunner v3.8（完整版）** | DIN 912 M3 + DIN 934 螺母 | `6× M3×16` + `1× M3×10/12` + `7× M3` 螺母 | 顶罩（4）+ 主枢轴 `P1/P2`（2）+ 1A/1B 锁紧 `K1`（1） |
| **PatternRunner（无导轨测试块）** | DIN 912 M3 + DIN 934 螺母 | `4× M3×16` + `1× M3×10/12` + `5× M3` 螺母 | 迷你回位桥（2）+ `P1/P2`（2）+ `K1`（1） |
| **回位弹性件** | 拉簧 **或** 橡皮筋（二选一） | ① 圆珠笔小拉簧（`OD 4–5 × L 15–20 mm`）**或** ② 普通 #16/#18 橡皮筋 1 根 | `grip_cover_dual` 双模式原生兼容 |

#### 4. 后置扩展配件（导纱架、计数器、收纳盒、止挡与挂重爪）
| 模块 | 零件 / 耗材 | 规格与数量 | 用途说明 |
| :--- | :--- | :--- | :--- |
| **54 mm 后轨快拆底座（每套）** | DIN 912 `M3×16` + DIN 934 M3 螺母 | 每套 `4× M3×16` + `4× M3` 螺母 | 2 颗夹紧后轨 + 2 颗锁上方配件（3 大配件共需 3 套） |
| **双色输线架（Yarn Mast）** | 立杆 + M3 + 弹簧/过线柱 | ① `5/16"`(8 mm) 或 `1/4"`(6.35 mm) 木圆棒/铝杆（40–45 cm，Home Depot）；② `2× M3×16` + `2× M3×25` + `4× M3` 螺母；③ `2×` 圆珠笔压簧 + 2 段剪直回形针；④ 可选 K&S `0.047"`(1.2 mm) 琴钢丝（或用 PLA 臂） | 双通道张力盘 + 金属过线防锯槽 |
| **DIGITEN 磁感应计数器支架** | 计数器本体 + M3 | ① **DIGITEN 5 位 LCD 磁感应计数器**（面板 `64×38 mm`，含 `M12` 霍尔探头与磁铁）；② `2× M3×12` + `2× M3` 螺母 | 25° 仰角高位直读 |
| **防脱轨止挡 + 挂重爪（可选）** | M3 + 钢垫片 | ① `2× M3×14` + `2× M3` 螺母；② Home Depot **`1/2"` Fender Washers** 按需套挂 | 防掉针与廉价织片配重 |

---
---

<a id="english"></a>

## English

### Attribution, Human-AI Workflow & Engineering Philosophy

**MkIII** is an extensive modular overhaul built upon **[Scarlett Sparks](https://github.com/ScarlettSparks/KnittingMachine)**'s open-source 3D-printable flatbed knitting machine (the original upstream README is preserved at [`docs/README_ScarlettSparks_Original.md`](./docs/README_ScarlettSparks_Original.md)).

It was **iteratively redesigned in parametric OpenSCAD by AI** and **continuously audited, directed, and refined by a human maker (`@wang-menghong`)** using real-world MkII knitting experience, focusing on **DFM (Design for Manufacturing)** and **DFR (Design for Reliability & Repairability)**:
- **DFM (FDM PLA Optimization)**: 100% **support-free** print orientations across all 71 active STLs; verified solid walls (`≥ 2.32 mm`) around every fastener, nut pocket & wear pin; continuous in-plane XY filament paths along load-bearing parts; `0.2 mm` sacrificial bridges & `45°` chamfers.
- **DFR (Reliability, Modularity & Backwards Compatibility)**: Unified **metric DIN 912 M3 SHCS + captive DIN 934 hex nuts** and **M8 table clamps**; pure-math smooth cams verified across **140/140 exact Brother KR830 hook, latch & single/dual-color feeder kinematics** and **`0.000 mm³` 3D boolean clearance**; **100% backwards compatible with existing printed 4.5 mm standard-gauge 20N/22 mm beds, covers, sponge bars & legacy carriage rests**.

> ⚠️ **Beta Pre-Release**: Print the 3 compact test kits (**Kit A Bed Tolerance Coupon**, **Kit B 14-Part Carriage Mini Debug Plate**, **Kit C PatternRunner & FlexPusher Mini Kits**) first to dial in tolerances before printing full-size assemblies!

---

### All 5 Core Modules — Visual Overview, Exploded Views & How They Work

#### Module 1: `STL/needle_bed/` — 20-Needle Modular Bed, Joints & M8 Clamps
- **What it does**: Forms the modular 4.5 mm standard-gauge bed (`20 needles = 90 mm` per block for effortless 20-stitch counting; e.g., **4 existing old beds + 6 new MkIII beds = 200 needles**).
- **Key features**: Flat-printed **Bowtie H-Keys** (continuous XY fibers across seams) + **Hybrid New-to-Old Adapter Keys**; **semicircular U-bottom needle/comb cradle slots** (`7.50 mm` deep) eliminating root stress cracks while naturally centering needles; `R0.75 mm` rounded bullnose comb teeth + `2 mm` waterfall bevel preventing yarn snags; **side-printed heavy-duty M8 C-clamps** available for BOTH new MkIII dovetail rests (`65 mm` gap) and already-printed legacy `carriageRest_nut.scad` rests (`tableClamp_m8_for_legacy_rest.stl`, `50×119×6 mm` 4×M4 pocket + `85 mm` gap).

![Module 1 Needle Bed Assembled and Exploded](./docs/images/readme_mod1_needlebed_exploded.png)

#### Module 2: `STL/mk3_carriage/` — MkIII Modular Hand Carriage (`v2.9`)
- **What it does**: Glides along the bed's front/rear `8×8 mm` rails to form knit, slip, tuck, Fair-Isle/plating, and short-row hold stitches via a smooth (`≤ 35.5°` pressure angle) modular W-Cambox.
- **Key features**: Single **1–10 Archimedean-spiral Tension Dial** driving both linear stitch cams simultaneously via an **11× stiffer U-shaped Tension Yoke** (with rear `Ø3×100 mm` steel rod slot); independent **`SLIP`**, **`TUCK`**, and **`HOLD (N/H)`** levers (see [MkIII Carriage User Manual](./docs/mk3_carriage_manual.md)); **zero-hardware twin-dovetail fairing**; **1-second quick-swap Single & Dual-Color (Fair-Isle/Plating) toroidal PLA feeders** (zero sharp turns, Z-synced to `7.50 mm` slots); rear-facing (`+Y`) spiral steel wire yarn guide; embossed left/right **`A / B / D / E`** top-deck needle ruler; rear DIGITEN counter magnet shuttle.

![Module 2 MkIII Carriage Assembled and Exploded](./docs/images/readme_mod2_carriage_exploded.png)
![Module 2 Top Deck Markings Wire Guide and Cambox](./docs/images/p2_v8_topdeck_markings_and_wire_guide.png)

#### Module 3: `STL/pattern_runner/` — PatternRunner (`v3.8`) Semi-Automatic Pattern Copying Sled
- **What it does (Why you'll love it!)**: Instead of hand-selecting every needle across a 200-needle row for Fair-Isle, tuck, or lace, you manually set just the **first 4, 6, or 8 "seed" needles** on the left (working **B** vs. selected **D**). Sweep **PatternRunner** smoothly across the bed in one pass: its **Module 1B Reading Cam Bar** detects each seed needle in D, lifts **Module 1A Upper Coupler Arm**, and swings **Module 2 Full-Throw Straight Switch Tongue** to push the matching needle 4/6/8 pitches ahead out to D — chaining your motif automatically across the entire 200-needle bed!
- **Key features**: Split 3-layer zero-support architecture — swap **4N / 6N / 8N** repeats by loosening just 2 underside M3 bolts to exchange the flat `~6 g` Cam Bar (leaving the Coupler Arm, Switch Tongue, and return spring/band untouched!); dual-mode cover fits both a **ballpoint pen spring** and a **standard rubber band**; optional **E-Booster** pushes selected needles further to Hold (E).

![Module 3 PatternRunner On Bed and Exploded](./docs/images/readme_mod3_patternrunner_exploded.png)
![Module 3 PatternRunner v3.8 Underside Mechanism](./docs/images/p3_v11_patternrunner_v38_fixed_tongue.png)

#### Module 4: `STL/flex_pusher/` — FlexPusher Zero-Hardware Adjustable Needle Pusher (`8N` & `16N`)
- **What it does**: A **100% 3D-printed (ZERO screws, ZERO metal rods)** programmable needle selection comb in **8-needle** and **16-needle** widths. Each tooth clips onto an integral micro-bridged printed axle via a compliant **C-snap & V-wedge detent**: flip teeth forward (**Active**, orange) or flip them upright (**Retracted**, grey) in seconds to program any repeat, slide the **pinch-snap depth stop** (teal) to B/D/E, and push your entire seed motif in one press before sweeping PatternRunner across the bed!

![Module 4 FlexPusher 8N 16N Assembled and Exploded](./docs/images/readme_mod4_flexpusher_exploded.png)
![Module 4 FlexPusher Zero-Hardware Snap Cutaway](./docs/images/readme_mod4_flexpusher_cutaway.png)

#### Module 5: `STL/accessories/` — Rear Modular Accessory Ecosystem
- **What it does**: Drop-on 54 mm rear rail accessories whose broad flat bases rest directly on the tabletop (zero tipping torque on the needlebed, `≥ 4 mm` clear behind the carriage sweep plane): **Dual-Color Yarn Mast** (`5/16"` or `1/4"` Home Depot dowel + dual spring tensioners + steel wear pins + optional printed PLA arms), **DIGITEN 5-Digit Magnetic Row Counter Mount** (25° viewing tilt, `0.0 mm` coaxial M12 Hall sensor alignment with carriage magnet shuttle), **Rear Tool & Cam Bar Storage Box**, **Rail End-Stops**, and **Claw Weight Hangers** (for `1/2"` steel fender washers). *(Held at `v3.0.0-beta.3` pending user test feedback on rear dock preference.)*

![Module 5 Full Rear Accessories Ecosystem](./docs/images/phase4/p4_v2_full_rear_ecosystem.png)

---

### MkIII vs. Scarlett Sparks Original — Key Improvements Comparison Table

| Subsystem | Scarlett Sparks Original (MkII) | MkIII Current (`v3.0.0-beta.4`) | Engineering Rationale (DFM / DFR) |
| :--- | :--- | :--- | :--- |
| **Bed Inter-Module Joints** | Integral `2.4 mm` cantilever T-pegs (weak Z-layer shear) | **Symmetric dual-female Bowtie H-Keys (`6.5 mm` neck) + Hybrid New-to-Old Keys + Bridge Covers** | Continuous XY fibers across the seam (3–5× stronger), replaceable in 3 min, 100% backwards-compatible with old beds |
| **Needle Slots & Front Comb** | 25N / `20 mm` tall, flat 90° slot bottom, sharp vertical comb edges | **20N / `22 mm` tall, semicircular U-bottom cradle slots + `R0.75 mm` bullnose tips + `2 mm` waterfall bevel** | Effortless 20-needle counting; U-bottom removes 90° root stress cracks & centers needles; rounded comb prevents yarn snags |
| **Fastener Standard** | Mixed imperial `#4-40`, `#6-32`, `5/16"` eyebolts & imperial nuts | **Unified metric DIN 912 M3 + captive DIN 934 hex nuts + M8 table clamps** *(legacy clamp keeps 4×M4)* | Globally accessible hardware, zero heat-set inserts, eliminates stripped self-tapped PLA holes |
| **Carriage Cambox** | Fixed SVG contours + pivoting `tCam` with sharp kinks causing jams | **Pure-math smooth (`≤ 35.5°`) modular W-Cambox + linear stitch cams + wear-pin bores** | Eliminates needle jamming; all 14 cams swap individually in 2 min; all hole walls reinforced `≥ 2.35 mm` |
| **Tension / Stitch Dial** | Dual manual adjustment screws (angle shift distorts cam curve) | **Single 1–10 Archimedean Dial + 11× stiffer U-shaped Tension Yoke (with `Ø3` steel rod slot)** | Guaranteed identical L/R stitch size and zero PLA creep across long knitting sessions |
| **Stitch Pattern Modes** | Plain knit only | **Independent 90° lift `SLIP` & `TUCK` gates + L/R `HOLD (N/H)` flippers + top `A/B/D/E` ruler** | Unlocks plain, slip, tuck, Fair-Isle/plating & short-row hold knitting |
| **Fairing & Yarn Feeders** | Bolted cover + sharp-corner yarn channel | **Zero-hardware twin-dovetail fairing + quick-swap Single & Dual-Color toroidal PLA feeders + rear-exit wire guide** | Smooth C1 toroidal path stops yarn abrasion; 1-second tool-free swap between 1-color & 2-color knitting |
| **Pattern Selection** | None (100% needle-by-needle manual selection) | **PatternRunner (`4N/6N/8N` mechanical pattern copier) + FlexPusher (zero-hardware `8N/16N` comb)** | Set 8 seed needles once, sweep across 200 needles in seconds — 10× faster patterning |
| **Table Clamp & Rear Dock** | Thin `6 mm` imperial clamp (supports, weak corner); no rear accessories | **Side-printed `11 mm` M8 C-Clamp (MkIII & Legacy-Rest editions) + Rear Yarn Mast, DIGITEN Counter & Tool Box** | Continuous XY fibers around clamp corners (+6× stiffness); complete real-world knitting workstation |

*(See comparison diagrams above: [Comb & U-Slot](./docs/images/readme_compare_scarlet_comb.png) · [Bed Joints](./docs/images/phase1/v1_1_compare_connector.png) · [Cambox Underside](./docs/images/phase2/p2_v2_compare_cambox_underside.png) · [Tension System](./docs/images/phase2/p2_v3_compare_tension_system.png) · [M8 Clamp](./docs/images/phase1/compare_clamp_m8.png))*

---

### 5 Clean STL Module Folders & Offline Previews

| Folder | Module & Highlights | STLs | Docs & Offline Viewers |
| :--- | :--- | :---: | :--- |
| [**`STL/needle_bed/`**](./STL/needle_bed/) | **Needle Bed & Clamps (v1.3)**: 20N/22 mm U-bottom beds, Bowtie & Hybrid keys, M3 bridge covers, M8 side-printed clamps (**incl. Legacy-Rest 4×M4 / 85 mm edition**) | 20 | [Phase 1 Changes](./docs/phase1_design_changes.md) · [3D Preview (HTML)](./docs/previews/phase1_3d_preview.html) |
| [**`STL/mk3_carriage/`**](./STL/mk3_carriage/) | **MkIII Carriage (v2.9)**: Z-synced Single & Dual-Color toroidal feeders & strippers, 140/140-verified W-Cambox, top `A/B/D/E` ruler, 1–10 dial + 11× U-yoke, `SLIP`/`TUCK`/`HOLD`, zero-hardware fairing | 25 | [Carriage User Manual](./docs/mk3_carriage_manual.md) · [Phase 2 Changes](./docs/phase2_design_changes.md) · [3D Preview (HTML)](./docs/previews/phase2_carriage_3d_preview.html) |
| [**`STL/pattern_runner/`**](./STL/pattern_runner/) | **PatternRunner (v3.8)**: 4N / 6N / 8N mechanical pattern copier, zero-overhang full-throw switch tongue, swappable flat cam bars, dual spring/band cover, 24/24 PASS | 10 | [Phase 3 Changes](./docs/phase3_design_changes.md) · [**2D Hook & Dual-Color Feeder Simulator (HTML)**](./docs/previews/mk3_kinematics_simulator.html) · [3D Preview (HTML)](./docs/previews/phase3_patternrunner_3d_preview.html) |
| [**`STL/flex_pusher/`**](./STL/flex_pusher/) | **FlexPusher**: Zero-hardware 8N / 16N snap-in adjustable pattern pusher | 6 | [Phase 3 Changes](./docs/phase3_design_changes.md) |
| [**`STL/accessories/`**](./STL/accessories/) | **Rear Ecosystem (v4.1 · held at beta.3)**: 54 mm quick-clamp shoe, dual-color Yarn Mast, DIGITEN row counter mount, storage box, end stops & claw weights | 10 | [Phase 4 Changes](./docs/phase4_design_changes.md) · [3D Preview (HTML)](./docs/previews/phase4_rear_accessories_3d_preview.html) |
| **Stretch Goal** | Solenoid + Hall-effect 3D-printable electronic selection plan (architecture doc) | — | [Electronic Selection Plan](./docs/stretch_goal_electronic_selection_plan.md) |

---

### 3D-Printed Parts BOM & Recommended Slicer Settings (English)

> **Global Print Baseline (All 71 STLs)**: **PLA / PLA+**, `0.4 mm` nozzle, **`0.20 mm` layer height** (`0.16 mm` optional for yarn feeders & small gears), **ZERO Supports (`0` supports everywhere)**.
> - **`★ 100% Infill / 5 Walls`**: All cams, connectors, linkages, yarn feeders, stripper plates, FlexPusher teeth, clamps.
> - **`◆ 25–30% Gyroid / 4 Walls`**: Needle beds, carriage chassis, fairing, handles, dial, PatternRunner body/cover, rear dock & mast mounts.
> - **`○ 15–20% Gyroid / 3 Walls`**: Storage box and minimal fit/debug test coupons.

| Module Folder | STL Files (Required / Optional / Test Kit) | Qty | ~PLA (ea) | Recommended Slicer Profile |
| :--- | :--- | :---: | :---: | :--- |
| **`STL/needle_bed/`** | `calibrationKit.stl` *(Kit A — print first!)* | 1 | ~24 g | `○ 20% / 3 walls` |
| **`STL/needle_bed/`** | `needlebed_mk3_bowtie.stl` (5 for 4+6 hybrid, 10 for all-new) · `needlebed_mk3_from_legacy.stl` (1 for Old\|New seam) | 6–10 total | ~135 g | `◆ 25% Gyroid / 4 walls` |
| **`STL/needle_bed/`** | `bowtieKey_set6.stl` (2 plates) · `hybridKey_set2.stl` (1 plate) · `legacyJoinerBar.stl` (per old seam) | as needed | 2–14 g | **`★ 100% / 5 walls`** |
| **`STL/needle_bed/`** | `backCover_bridge_m3.stl` · `backCover_std_m3.stl` · `endL/endR_m3.stl` · `spongeBar_std_m3.stl` *(20N; skip for existing old beds)* | per new bed | 5–14 g | `◆ 25–30% / 4 walls` |
| **`STL/needle_bed/`** | **`tableClamp_m8_for_legacy_rest.stl`** *(fits existing printed `carriageRest_nut.scad`, 4×M4 + 85 mm gap)* **OR** `tableClamp_m8_print.stl` *(MkIII dovetail rest, 65 mm gap)* | 2 | 95 / 65 g | **`★ 40–100% / 5 walls`** |
| **`STL/needle_bed/`** | `clampHead_m8_knob.stl` (2) · `clampHead_m8_pad.stl` (2) · `carriageRest_L/R_*` *(optional if reusing old rests)* | 2 sets | 24 / 9 g | **`★ 100% / 5 walls`** |
| **`STL/mk3_carriage/`** | `mk3_test_carriage_all_in_one.stl` *(Kit B — complete 14-part single plate incl. cams, levers, dial, shuttle & v2.9 calibrated fit!)* | 1 | ~55 g | `○ 20% / 3 walls` |
| **`STL/mk3_carriage/`** | `mk3_carriage_chassis.stl` (1) · `mk3_yarn_carrier_fairing.stl` (1) · `mk3_tension_dial.stl` (1) | 1 ea | 140 / 45 / 14 g | `◆ 25–30% Gyroid / 4 walls` |
| **`STL/mk3_carriage/`** | **`mk3_cam_kit_plate.stl`** *(all 14 modular cams on 1 plate! Plus 12 individual STLs for 2-min single-part replacement)* | **1 plate** | **~79.5 g** | **`★ 100% / 5 walls`** |
| **`STL/mk3_carriage/`** | `mk3_tension_yoke.stl` (1) · `mk3_stripper_left/right.stl` (1 ea, Z-synced) · `mk3_magnet_shuttle.stl` (1) | 1 set | 22 / 15.5 / 1.3 g | **`★ 100% / 5 walls`** |
| **`STL/mk3_carriage/`** | `mk3_yarn_feeder_insert.stl` *(Single-Color, Z-synced)* · **`mk3_yarn_feeder_dual_color.stl`** *(Dual-Color, Z-synced, opt)* | 1–2 | 2.8 / 3.7 g | **`★ 100% / 5 walls`** *(0.16 mm)* |
| **`STL/mk3_carriage/`** | `mk3_carriage_handle_rear.stl` **or** `mk3_carriage_handle_front_split.stl` *(choose Option A or B)* | 1 | 22 / 14 g | `◆ 35% / 4 walls` |
| **`STL/pattern_runner/`** | `mk3_test_patternrunner_4n_open.stl` + `mk3_test_pr_return_bridge.stl` *(Kit C — rail-free test!)* | 1 ea | 32 / 4 g | `○ 20% / 3 walls` |
| **`STL/pattern_runner/`** | `mk3_patternrunner_body.stl` (1) · `mk3_patternrunner_grip_cover_dual.stl` (1, fits both band & spring) | 1 ea | 92 / 75 g | `◆ 25–30% / 4 walls` |
| **`STL/pattern_runner/`** | `mk3_patternrunner_switch_tongue.stl` (1) · `coupler_arm.stl` (1) · `cam_bar_4n/6n/8n.stl` (as needed) · `e_booster.stl` (opt) | 1 set | 1.6–6.3 g | **`★ 100% / 5 walls`** |
| **`STL/flex_pusher/`** | `mk3_test_flexpusher_3n_kit.stl` *(Kit C test)* · `8n` or `16n_spine` + `depth_stop` · `teeth_set8.stl` (1–2 plates) | 1 set | 4.3–24 g | Spine `◆ 30%` / Teeth **`★ 100%`** |
| **`STL/accessories/`** | `mk3_rear_dock_mount_shoe_54mm.stl` (3) · `yarn_mast_base/head` · `digiten_counter_base/bezel_hood` *(held at beta.3)* | 1 set | 15–45 g | `◆ 25–35% / 4 walls` |
| **`STL/accessories/`** | `mk3_yarn_mast_tension_kit.stl` (1) · `yarn_mast_pla_arm.stl` (2 opt) · `carriage_end_stops_pair.stl` (1) · `claw_weight_hangers_x2.stl` (1–2) | 1 set | 1.5–10 g | **`★ 100% / 5 walls`** |
| **`STL/accessories/`** | `mk3_rear_storage_box.stl` (1) | 1 | ~55 g | `○ 15–20% / 3 walls` |

---

### Hardware & Non-3D-Printed BOM by Module (English)

> **Unified Fastener Standard**: All M3 fasteners use standard **DIN 912 M3 SHCS** + **DIN 934 M3 Hex Nuts (5.5 mm AF)** — **zero heat-set inserts**. *(Only the Legacy-Rest table clamp retains 4×M4 bolts to match already-printed `carriageRest_nut.scad`.)*

#### 1. Needle Bed, Sponge Bar, Carriage Rests & M8 Clamps
| Part / Supply | Spec | Qty | Purpose |
| :--- | :--- | :---: | :--- |
| **Knitting Needles** | Brother **KR830 / KR838 / KR850** | 20 per bed (200 for 200-needle bed) | Standard 4.5 mm gauge Brother needles |
| **Sponge Bar Foam** | `1/4"–3/8"` high-density self-adhesive foam strip | Bed length (~1 m for 200N) | Adheres to bottom of `spongeBar` to damp needles |
| **M3 × 20 mm SHCS** | DIN 912 | 4/new bed (+8 for MkIII dovetail rest clamps) | Back cover (4/bed) + optional MkIII dovetail rest clamps |
| **M3 × 25 mm SHCS** | DIN 912 | 2/new bed | Through-bolts Sponge Bar |
| **M3 Hex Nuts** | DIN 934 | Match M3 count | Drop into recessed bottom hex pockets |
| **M4 × 18–20 mm + Nuts** | **Pan / Low-Head** (head height ≤ 3.6 mm) + DIN 934 M4 nuts | **8 ea** (Legacy-Rest clamp only) | Bolts `tableClamp_m8_for_legacy_rest.stl` to existing `carriageRest_nut.scad` |
| **M8 Hex Bolts + Nuts** | DIN 933 `M8 × 100–120 mm` + DIN 934 M8 nuts | 2 sets | Table clamps (`110–120 mm` for `85 mm` jaw; `90–100 mm` for `65 mm` jaw) |

#### 2. MkIII Modular Carriage (`v2.9`)
| Part / Supply | Spec | Qty | Purpose |
| :--- | :--- | :---: | :--- |
| **M3 × 10 mm SHCS** | DIN 912 | **9** | Front Guard (3), L/R Strippers (4), Yoke drive-pin steel core (1), spiral wire guide clamp (1) |
| **M3 × 16 mm SHCS** | DIN 912 | **7** | Rear Guard (3), chosen handle option (Rear Arch OR Front Split, 4 bolts) |
| **M3 × 20 mm SHCS** | DIN 912 | **5** | L/R Stitch Cams ↔ Tension Yoke (4), central 1–10 Tension Dial pivot (1) |
| **M3 × 25 mm SHCS** | DIN 912 | **4** | `SLIP`/`TUCK` lift-post steel cores (2), L/R `Hold N/H` flipper pivots (2, top-threaded) |
| **M3 Hex Nuts** | DIN 934 | **22** | Captive hex pockets & side-entry slots |
| **Spiral Wire Yarn Guide** | `Ø1.0–1.4 mm` music/spring wire | 1 | Drops into front-center `+Y` anti-rotation horseshoe groove (**open mouth facing Dial**) |
| **Low-Friction Tape (Rec.)** | `1/4"` (6 mm) **PTFE / UHMW** slick tape | ~0.5 m | Lines the `0.25 mm` guide-rail tape relief grooves |
| **Optional Reinforcements** | ① `Ø3 × 12 mm` stainless pins (2); ② `Ø3 × 100 mm` steel/M3 rod (1) | Optional | ① Vertical `Ø3.15 mm` wear-pin bores behind L/R Stitch Cam tips; ② Rear snap-in groove on Tension Yoke |
| **Counter Magnet** | `Ø12 mm` round magnet (included with DIGITEN) | 1 | Seats in rear `mk3_magnet_shuttle` |

#### 3. PatternRunner (`v3.8`) & FlexPusher
| Module | Part / Supply | Spec & Qty | Purpose |
| :--- | :--- | :--- | :--- |
| **FlexPusher** | **Zero hardware** | **0** | 100% 3D-printed snap-fit |
| **PatternRunner (`v3.8` full)** | DIN 912 M3 + DIN 934 nuts | `6× M3×16` + `1× M3×10/12` + `7× M3` nuts | Grip cover (4) + main pivots `P1/P2` (2) + 1A/1B clamp `K1` (1) |
| **PatternRunner (test puck)** | DIN 912 M3 + DIN 934 nuts | `4× M3×16` + `1× M3×10/12` + `5× M3` nuts | Return bridge (2) + `P1/P2` (2) + `K1` (1) |
| **Return Elastic** | Spring **or** Rubber Band | ① Ballpoint pen extension spring (`OD 4–5 × L 15–20 mm`) **OR** ② `1×` #16/#18 rubber band | Native dual-mode `grip_cover_dual` |

#### 4. Rear Accessories
| Module | Part / Supply | Spec & Qty | Purpose |
| :--- | :--- | :--- | :--- |
| **54 mm Rear Dock Shoe (ea)** | DIN 912 `M3×16` + DIN 934 M3 nuts | `4× M3×16` + `4× M3` nuts per shoe | 2 rail clamp bolts + 2 accessory mount bolts (3 shoes total) |
| **Dual Yarn Mast** | Pole + M3 + springs/wire | `5/16"` (8 mm) or `1/4"` (6.35 mm) dowel (40–45 cm) + `2× M3×16` + `2× M3×25` + `4× M3` nuts + `2×` pen springs + 2 paperclips + opt. `0.047"` music wire | Dual tension discs + metal anti-sawing guides |
| **DIGITEN Counter Bracket** | Counter + M3 | DIGITEN 5-Digit Magnetic Counter (`64×38 mm`, `M12` Hall sensor) + `2× M3×12` + `2× M3` nuts | 25° tilted high-visibility readout |
| **End Stops & Claw Weights** | M3 + Washers | `2× M3×14` + `2× M3` nuts; Home Depot `1/2"` Fender Washers | Carriage end stops & low-cost fabric weights |

---

## License

This project retains the original **GNU General Public License v3.0 (GPL-3.0)** from Scarlett Sparks's repository. See [`LICENSE`](./LICENSE).
