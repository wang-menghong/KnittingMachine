# MkIII Modular 3D-Printable Flatbed Knitting Machine (`v3.1.0-beta`)

> **语言切换 / Language:** [**中文说明**](#中文) | [**English**](#english)  
> **当前版本 / Release:** `v3.1.0-beta`（公测预览版 · MkIII 机头 v3.1 一体化大重构 + 实测公差校准 + 无缝 `T`/`S` 双插片 + 蝴蝶把手插销 + PatternRunner v4.0 桥形提手 / Beta Pre-Release — MkIII v3.1 monolithic carriage overhaul, Bambu Lab P1S & A1 Mini print-calibrated fits, seamless `Plug T`/`Plug S` two-plug cambox, Double-Female Bowtie Handle-Pins, and PatternRunner v4.0 bridge handle）

---

## 本次更新主要改动（`v3.1.0-beta` vs `v3.0.0-beta.5`） / What's New in `v3.1.0-beta`

基于多轮实机打印与公差校准板（Bambu Lab P1S & A1 Mini）的真实手感反馈，本次 `v3.1.0-beta` 对 **MkIII 机头** 完成了里程碑式的 DFM/DFR 减法重构——**活动零件从 14 件锐减至 4 件、螺丝从 25 颗锐减至 11–13 颗、零悬空易断弹片**，并通过 **`200/200` Brother KR830 全档位运动学校验（最大斜率 `≤ 42.4°`）** 与 **`39/39` 全装配 3D 布尔 `0.000 mm³` 零干涉校验**：

- **一体成形底盘（Monolithic Chassis，`182 × 121 mm`）**：将前后防脱导壁（Rear Guard + Continuous Front Guard）与左右固定 N-Hold 扫针翼直接与 8 mm 底盘一体打印，彻底消除低频失灵的 N/H 翻转拨杆与 6 颗底面紧固螺丝，导轨接缝平滑连续；保留 `0.25 mm` PTFE 顺滑胶带让位槽。
- **无缝 `Plug T` / `Plug S` 双快换举针插片（替代原易断旋升拨杆）**：
  - 侧印连续 XY 纤维 **D1 捏扣式插片**（`@ 0.06 mm` 零晃动），顶面阴刻清晰标识 **`T` / `S` / `T+S=K`**：仅插 **`T`** = 集圈（Tuck）、仅插 **`S`** = 滑针（Slip，独立前槽带来 **`+13.57 mm` 完全开放的 B 针直通轨道**）、**`T + S`** 同插 = 平针（Plain Knit，共线无缝贴合零卡针）。
  - **防划手全圆角与倒角优化**：`Plug S` 前三角顶端 **`R2.4 mm`** 大圆角、`Plug T` 后端两翼 **`R1.0 mm`（Ø2.0 mm）** 大圆角并内藏于后导壁浅槽中（针踵仅接触 `40°` 直线斜面，完全不碰圆头！），两件底边均加 **`0.5 mm × 45°`** 倒角。
- **双母蝴蝶榫（Double-Female Bowtie）底盘 ↔ 导纱罩 + 把手即插销**：
  - 取消易断塑料卡扣，底盘与导纱罩均采用实心半蝴蝶母槽（抗扭刚度提升 2×），**方案 A 前置分体双把手**底部直接集成 `12.35 mm` 垂直蝴蝶插销，插下即锁死底盘与导纱罩（并预留 `2× M3×16` 垂直防脱螺孔 + 前导轨顶面外露螺母槽）；**方案 B 后置高拱把**用户搭配 `6.3 g` 齐平蝴蝶锁盖（`mk3_bowtie_lock_caps.stl`）。
- **拓竹 P1S / A1 Mini 实测公差体系全面落地**：
  - **`B04` 六向限位快换喂纱嘴**：45° 宽顶燕尾反扣在导纱罩内，装配后由底盘前墙自然压紧，编织往返绝不脱落。
  - **`C02`（`0.02 mm/边`）零锥度直线针距凸轮 + 同步轭**；**1–10 密度轮**升级为 **3 点 XY 平面弹性棘爪定位（不磨平、数字对齐外凸棱）+ 后导轨顶面外露 DIN 934 M3 防松螺母暗槽**。
  - **`M06` 垂直 XY 燕尾磁铁滑块**（倒置不掉落）+ 底面可选 `M3×16` 碳钢吸附防丢螺钉孔。
- **PatternRunner v4.0 桥形提手 + 统一 `STL/test_kits/` 测试文件夹**：PatternRunner 顶罩升级为 `19 mm` 开放式人机工学桥形提手；全部 6 个测试件统一收拢至 [`STL/test_kits/`](./STL/test_kits/)（含 A1 Mini 可直接打印的 **v3.1 9 件机头功能调试盘**）；项目规划文档归档至 [`docs/plan.md`](./docs/plan.md)。
- *EN*: Major MkIII v3.1 DFR/DFM overhaul calibrated on Bambu Lab P1S & A1 Mini (moving cam parts cut from 14 → 4, carriage bolts cut from 25 → 11–13, `200/200` Brother KR830 kinematics PASS `≤ 42.4°`, `39/39` 3D boolean QA = `0.000 mm³`): monolithic `182×121 mm` Chassis (integrated Rear Guard + Continuous Front Guard & Fixed N-Hold wings), seamless tool-free **`Plug T`** (Tuck, tucked `R1.0 mm` rounded tips) & **`Plug S`** (Slip, `R2.4 mm` rounded apex, `+13.57 mm` wide-open B-track) with `T+S=K` top markings, solid **Double-Female Bowtie** Chassis↔Fairing joint locked by **Front Split Handle-Pins** (or Flush Bowtie Caps with Rear Arch Handle), `B04` 6-axis captive Yarn Feeder, `C02` Stitch Cam / Yoke, 3-point XY compliant Dial detent + exposed rail-ceiling M3 nut trap, `M06` vertical XY-dovetail Magnet Shuttle + optional ferromagnetic M3 keeper, PatternRunner v4.0 open-tunnel ergonomic bridge handle, and consolidated [`STL/test_kits/`](./STL/test_kits/).

![MkIII v3.1 Carriage Overview, Dual Handle Options & A1-Mini Test Kit](./docs/images/mk3_v31_assembly_overview.png)
![MkIII v3.1 Seamless Plug T/S Underside, Open-Track Slip & Bowtie/Dial Cutaways](./docs/images/mk3_v31_cutaways_and_plugs.png)
![MkIII v3.1 Brother KR830 200/200 Kinematics Proof](./docs/images/mk3_v31_kinematics_verified.png)

<details>
<summary><b>查看历史版本改动 / Previous Releases (`v3.0.0-beta.4` & `beta.5`)</b></summary>

- **`v3.0.0-beta.5`**：基于首轮实打测试件照片引入紧配公差校准，修复导纱罩与喂纱嘴燕尾斜率。
- **`v3.0.0-beta.4`**：针床升级至 **20 针 / `22.0 mm` 高度 + 半圆 U 形底部浅槽（Needlebed v1.3）**，100% 兼容已打印旧床/旧后盖/旧压针条/旧搁机板；新增适配旧 `carriageRest_nut.scad` 的重型 M8 桌夹（`tableClamp_m8_for_legacy_rest.stl`，4×M4 + `85 mm` 开口）；喂纱嘴与脱圈压片完成 Z 向同步。

</details>

---

<a id="中文"></a>

## 中文

### 项目来源、协作方式与设计理念

本项目（**MkIII**）基于 **[Scarlett Sparks](https://github.com/ScarlettSparks/KnittingMachine)** 的开源 3D 打印手摇横机设计（原版 README 完整保留于 [`docs/README_ScarlettSparks_Original.md`](./docs/README_ScarlettSparks_Original.md)），由 **AI 完成参数化 OpenSCAD 重构与运动学建模**，并由 **人类作者（`@wang-menghong`）全程审核（Audit）、实机打印测试与公差反馈**共同迭代而成（完整规划见 [`docs/plan.md`](./docs/plan.md)）。

整体重构严格遵循 **DFM（面向制造的设计）** 与 **DFR（面向可靠性与可维修性的设计）** 两大核心原则：
- **面向 PLA/FDM 3D 打印的 DFM**：全库 **65 个活跃 STL 100% 零支撑（Zero-Support）**平印/侧印/倒扣打印；所有通孔、沉孔、螺母暗槽与耐磨销孔均经孔壁体检（关键壁厚 `≥ 2.32 mm`）；承力件与快拆弹臂按受力方向排布连续 XY 打印纤维；内置 `0.2 mm` 牺牲桥与 `45°` 倒角；公差按拓竹 **Bambu Lab P1S / A1 Mini** 实测校准。
- **面向长期编织的 DFR**：淘汰易断 T 型榫与英制杂项螺丝，统一为北美易购的 **公制 DIN 912 M3 内六角螺丝 + DIN 934 六角螺母暗槽** 与 **M8 桌夹螺栓**；机头去繁就简，易损凸轮/插片/纱嘴均可秒换；按 Brother KR830/838/850 真实织针尺寸完成 **`200/200` 全档位运动学校验** 与 **`39/39` 全装配 `0.000 mm³` 3D 布尔零干涉校验**；**100% 向后兼容已打印的 4.5 mm 标准针距旧针床**。

> ⚠️ **Beta 版提示**：在打印完整大件之前，强烈建议先进入 [`STL/test_kits/`](./STL/test_kits/) 打印对应测试件（**Kit A 针床公差块** / **Kit B v3.1 9 件机头功能调试盘（A1 Mini 可直接整盘打）** / **Kit C 选针与推针器迷你测试块**）验证公差与手感！

---

### 五大核心模块全景图解、爆炸图与功能说明

#### 模块 1：`STL/needle_bed/` — 20 针模块化针床、连接体系与 M8 桌夹
- **核心功能**：整机的基础骨架，每块 **20 针（4.5 mm 标准针距，宽 `90 mm`、高 `22 mm`）**，可自由拼接到 100/160/200 针（例如 **4 块已打印旧床 + 6 块新床 = 200 针**）。
- **关键改进**：
  - **对称双母槽 + 独立蝴蝶 H 型连接键（Bowtie Key）**：平印使连续 PLA 纤维横跨接缝，抗拉不断裂；配合 **新老混合过渡键（Hybrid Key）** 与 **左旧右新过渡床**，无缝连接已打印旧床与旧搁机板。
  - **U 形底部浅槽 + 全防勾圆头梳齿**：半圆 U 形槽底托稳织针并消除薄齿根部裂纹，前端 `R0.75 mm` 圆头与 `2 mm` 瀑面倒角防止挂线起毛。
  - **侧卧打印重型 M8 桌夹**：同时提供适配新 MkIII 燕尾搁机板（`tableClamp_m8_print.stl`，`65 mm` 开口）与适配已打印旧搁机板 `carriageRest_nut.scad`（`tableClamp_m8_for_legacy_rest.stl`，4×M4 矩形槽 + `85 mm` 开口）两个版本。

![Module 1 Needle Bed Assembled and Exploded](./docs/images/readme_mod1_needlebed_exploded.png)

#### 模块 2：`STL/mk3_carriage/` — MkIII 模块化手摇编织机头（v3.1）
- **核心功能**：沿针床前后导轨往复推拉完成成圈编织，通过纯数学生成的低压力角（`≤ 42.4°`）**一体化 W-Cambox** 与两片快换举针插片，轻松实现平针、滑针（提花）、集圈与引返（详见 [MkIII 机头使用说明书](./docs/mk3_carriage_manual.md)）。
- **v3.1 核心机构与亮点**：
  - **一体底盘 + 连续前导壁与固定 N-Hold 扫针翼**：将前后导壁直接与 8 mm 底盘一体打印，零接缝、零松动、省去 6 颗底面螺栓，前后导轨保留 `0.25 mm` PTFE 顺滑胶带让位槽。
  - **无缝 `Plug T` + `Plug S` 双快换插片（侧印 XY 纤维 D1 捏扣）**：
    - 顶面直观标注 **`T` / `S` / `T+S=K`**，双手一捏即换、零工具：仅装 **`T`** = 集圈（Tuck）；仅装 **`S`** = 滑针（Slip，B 针通道 `+13.57 mm` 全开放！）；**`T + S`** 同装 = 平针（Plain Knit，共线无缝）。
    - **`Plug T`** 后端两翼 **`R1.0 mm`** 圆角内藏于后导壁浅槽、**`Plug S`** 前端 **`R2.4 mm`** 大圆角 + 底边 `0.5 mm` 倒角，既绝不划手，又不影响织针顺滑入轨。
  - **双母蝴蝶榫导纱罩 + 把手即插销**：前分体双把手直接作为垂直蝴蝶锁销将底盘与导纱罩锁成整体（可选 2 颗 `M3×16` 垂直防脱螺钉入前导轨外露螺母槽）；后置高拱把搭配齐平蝴蝶锁盖。
  - **1–10 同步密度盘（3 点 XY 弹性棘爪 + 外露防松螺母）+ `C02` 直线针距凸轮 + `B04` 六向限位快换单/双色纱嘴 + `M06` 垂直燕尾磁铁滑块**。

![Module 2 MkIII v3.1 Carriage Overview and Cutaways](./docs/images/mk3_v31_assembly_overview.png)
![Module 2 MkIII v3.1 Seamless Plug T/S and Cutaways](./docs/images/mk3_v31_cutaways_and_plugs.png)

#### 模块 3：`STL/pattern_runner/` — PatternRunner（v4.0）半自动花样复制选针器
- **核心功能（解决什么痛点？）**：借鉴早期 50–60 年代 8 针机械选针机与 Needle Beetle 的思路：
  1. 先在针床最左侧手动推出 **第一组 4 针、6 针或 8 针“种子花样”**（不选的针在 **B 位**，要选的针推到 **D 位**）；
  2. 将 PatternRunner 放在导轨上，单手握住全新的 **v4.0 `19 mm` 开放式桥形提手**向右顺滑一扫——底部的 **模块 1B 读针花样尺** 读到 D 位种子针后，经 **模块 1A 联轴臂** 驱动 **模块 2 全行程直摆分流舌** 把相隔 4/6/8 针的下一根目标针精准推至 D 位，**一扫到底即可自动将 8 针花样精准复制到整床 200 针**！
- **DFM/DFR 亮点**：上下分体三层零支撑设计，换 **4N / 6N / 8N** 循环只需松底部 2 颗 M3 螺丝替换纯平的 `1B` 花样尺（`~6 g` PLA）；v4.0 桥形提手罩同时原生兼容 **圆珠笔拉簧** 与 **普通橡皮筋**；可选装 **E-Booster** 推至 E 位。

![Module 3 PatternRunner v4.0 Open-Tunnel Ergonomic Bridge Handle](./docs/images/patternrunner_v40_handle_preview.png)
![Module 3 PatternRunner On Bed and Exploded](./docs/images/readme_mod3_patternrunner_exploded.png)

#### 模块 4：`STL/flex_pusher/` — FlexPusher 免五金弹性卡扣推针器（8N / 16N）
- **核心功能（与 PatternRunner 黄金搭档）**：**0 颗螺丝、0 根金属棒、100% 纯 PLA 打印** 的可编程手动推针梳（**8 针** / **16 针**）：每根齿片通过 **C 型弹性卡扣** 扣在主体内置的一体打印转轴上，向前拨下工作、向上翻起收起，配合可调限深挡块一秒摆出首组 8 针“种子花样”，再用 PatternRunner 一扫复制全床！

![Module 4 FlexPusher 8N 16N Assembled and Exploded](./docs/images/readme_mod4_flexpusher_exploded.png)
![Module 4 FlexPusher Zero-Hardware Snap Cutaway](./docs/images/readme_mod4_flexpusher_cutaway.png)

#### 模块 5：`STL/accessories/` — 后置模块化扩展生态（输线架 / 计数器 / 收纳盒 / 止挡与挂重爪）
- **核心功能**：所有后置附件共享通用 54 mm 后导轨快拆底座且直接落于桌面承重（无倾覆力矩，与机头运动区保持 `≥ 4 mm` 安全间距）：**双色输线张力架（Yarn Mast）**、**DIGITEN 5 位磁感应行计数器支架**（25° 仰角，与机头 `mk3_magnet_shuttle` `0.0 mm` 同轴）、**后置工具与花样尺收纳盒**、**防脱轨止挡** 与 **织片挂重爪**。
- *注：本模块 STL 暂保持 `v3.0.0-beta.3` 未变动，待实测后置接口偏好后再统一迭代。*

![Module 5 Full Rear Accessories Ecosystem](./docs/images/phase4/p4_v2_full_rear_ecosystem.png)
![Module 5 Yarn Mast and DIGITEN Counter Alignment](./docs/images/phase4/p4_v2_mast_and_counter.png)

---

### 当前版本（MkIII v3.1）对比 Scarlett Sparks 原版主要改动总表

| 对比维度 | Scarlett Sparks 原版（MkII） | MkIII 当前版本（`v3.1.0-beta`） | 改动原因（DFM / DFR） |
| :--- | :--- | :--- | :--- |
| **针床拼接件** | 一体悬臂细 T 型公头（`2.4 mm` 颈部），沿 Z 层间受力 | **对称双母槽 + 独立平印蝴蝶 H 键（`6.5 mm` 颈部）+ 新老混合过渡键 + 跨缝后盖** | 原版 T 型销极易断且断了整床报废；平印 H 键 XY 纤维贯通强度提升 3–5×，3 分钟可换且 100% 兼容旧床 |
| **针槽与前梳齿** | 25 针 / `20 mm` 高，平底 90° 直角槽 + 锐利垂直梳齿 | **20 针 / `22 mm` 高，半圆 U 形浅槽底 + `R0.75 mm` 圆头梳齿 + `2 mm` 瀑面倒角** | 20 针便于数针；U 形槽底托稳织针并消除薄齿根部开裂；圆头与倒角彻底解决出针口勾毛线问题 |
| **金属紧固件体系** | 美制 `#4-40`、`#6-32`、`5/16"` 吊环螺栓与英制螺母 | **全机统一公制 DIN 912 M3 + DIN 934 六角螺母暗槽 + M8 桌夹螺栓**（机头仅需 **11–13 颗 M3**！） | 统一标准件采购便宜；零热熔螺母，内嵌/外露六角暗槽彻底防止 PLA 滑丝与螺母松脱 |
| **机头结构与防卡针** | 固定 SVG 轮廓 + 铰链摆动式 `tCam`，曲线生硬易卡针 | **一体成形 8 mm 底盘（集成前后导壁与 N-Hold）+ `C02` 直线针距凸轮 + `200/200` 校验（`≤ 42.4°`）** | 消除卡针与拼接错位台阶；动件精简至仅 4 个核心凸轮/插片，耐磨钢销孔增寿 |
| **密度调节机构** | 左右两个独立手动螺丝指针，角度变化扭曲出针曲线 | **中央 1–10 阿基米德螺旋盘（3 点 XY 弹性棘爪 + 外露防松螺母）+ 11× 加厚 U 型同步轭** | 一键同步左右针距，数字对齐外凸棱手感清脆永不磨平，彻底杜绝长期蠕变 |
| **花样编织模式** | 仅支持基础平针 | **免工具侧印 XY 纤维双快换插片 `Plug T`（集圈）/ `Plug S`（滑针）/ `T+S=K`（平针）+ 顶面 `A/B/D/E` 标尺** | 淘汰脆弱旋升小杆；`Plug T`(`R1.0` 内藏圆角) + `Plug S`(`R2.4` 圆角) 防划手且零缝隙；Slip 模式 B 针通道全开放 |
| **导纱罩与喂纱嘴** | 螺丝固定盖板 + 直角硬折弯喂纱通道 | **实心双母蝴蝶榫导纱罩（前把手即插销锁定）+ `B04` 六向限位单/双色圆环纱嘴 + 螺旋钢丝座** | 取消易断细弹片，刚度提升 2×；纱嘴防脱零松动，无直角圆环通道支持单/双色提花 |
| **半自动选针与推针** | 无（需逐根手推） | **PatternRunner v4.0（4N/6N/8N 半自动花样复制滑块 + 桥形提手）+ FlexPusher（0 五金 8N/16N 推针器）** | 手摆 8 针种子即可一扫复制全床 200 针，花样效率提升 10× 以上 |
| **桌夹与后置生态** | `6 mm` 薄壁英制桌夹（需支撑易断）；无后置配件 | **11 mm 侧卧零支撑 M8 桌夹（含 Legacy Rest 专版）+ 后置双色输线架 / DIGITEN 计数器 / 收纳盒** | 侧印连续 XY 纤维抗弯提升 6×；补齐真实编织所需的输线张力、自动计行与工具收纳生态 |

**原版 vs. MkIII 核心对比示意图：**

![Scarlet vs MkIII Comb and U-Bottom Slot Comparison](./docs/images/readme_compare_scarlet_comb.png)
![Scarlet vs MkIII Bed Connector Comparison](./docs/images/phase1/v1_1_compare_connector.png)
![Scarlet vs MkIII Table Clamp Comparison](./docs/images/phase1/compare_clamp_m8.png)

---

### 六大模块目录与在线/离线文档总览

| 模块目录 | 版本与核心功能 | STL 数量 | 详细文档 & 交互式预览 |
| :--- | :--- | :---: | :--- |
| [**`STL/needle_bed/`**](./STL/needle_bed/) | **针床与连接体系 (v1.3)**：20 针/22 mm 半圆 U 槽新床、蝴蝶 H 键、新老过渡键、跨缝 M3 后盖、防勾圆头梳齿、M8 侧印桌夹（含 Legacy Rest 4×M4 / 85 mm 专版） | 19 | [Phase 1 改动说明](./docs/phase1_design_changes.md) · [3D 预览 (HTML)](./docs/previews/phase1_3d_preview.html) |
| [**`STL/mk3_carriage/`**](./STL/mk3_carriage/) | **MkIII 模块化机头 (v3.1)**：一体底盘（集成前后导壁+N-Hold）、无缝 `Plug T/S` 双快换插片（防划圆角）、双母蝴蝶榫导纱罩与把手插销、3 点 XY 棘爪密度盘、`B04` 六向限位单/双色纱嘴、`M06` 磁铁滑块 | 17 | [MkIII 机头使用说明书](./docs/mk3_carriage_manual.md) · [Phase 2 改动说明](./docs/phase2_design_changes.md) · [**v3.1 交互 3D 预览 (HTML)**](./docs/previews/phase2_carriage_3d_preview.html) |
| [**`STL/pattern_runner/`**](./STL/pattern_runner/) | **PatternRunner 半自动选针滑块 (v4.0)**：4N / 6N / 8N 半自动花样复制滑块、v4.0 `19 mm` 开放式桥形提手双模顶罩、全行程直摆分流舌、纯平快换花样尺 | 8 | [Phase 3 改动说明](./docs/phase3_design_changes.md) · [**2D 针头挂线与双色纱嘴仿真 (HTML)**](./docs/previews/mk3_kinematics_simulator.html) · [3D 预览 (HTML)](./docs/previews/phase3_patternrunner_3d_preview.html) |
| [**`STL/flex_pusher/`**](./STL/flex_pusher/) | **FlexPusher 免五金可调推针器**：8N / 16N 零五金一体打印转轴 + 弹性 C 扣齿片 + 限深挡块 | 5 | [Phase 3 改动说明](./docs/phase3_design_changes.md) |
| [**`STL/accessories/`**](./STL/accessories/) | **后置扩展生态 (v4.1 · 暂留 beta.3 待实测)**：54 mm 后轨快拆鞋、双色输线架、DIGITEN 5 位磁感应行计数器支架、收纳盒、防脱轨止挡与挂重爪 | 10 | [Phase 4 改动说明](./docs/phase4_design_changes.md) · [3D 预览 (HTML)](./docs/previews/phase4_rear_accessories_3d_preview.html) |
| [**`STL/test_kits/`**](./STL/test_kits/) | **全机测试与公差校准专区（全新集中归档！）**：Kit A 针床校准块、Kit B **v3.1 9 件机头迷你调试盘（A1 Mini 可打）**、多级公差校准板、Kit C 无导轨选针与 3 针推针验证块 | 6 | 见下方打印清单 · [项目总规划 (`plan.md`)](./docs/plan.md) |
| **Stretch Goal** | 电磁铁（Solenoid）+ 霍尔传感器电子选针架构路线图（规划文档） | — | [电子选针规划方案](./docs/stretch_goal_electronic_selection_plan.md) |

> 💡 **离线交互预览**：[`docs/previews/`](./docs/previews/) 内含 5 个独立 HTML 文件（含 2D 针头/针舌与单双色喂纱嘴实时仿真器，以及 4 套**纯 Canvas 2D 免 WebGL** 交互 3D 预览，手机/电脑双击即开，含 v3.1 蝴蝶插销与密度轮剖面视角）。

---

### 3D 打印件 BOM 清单与切片打印建议（中文）

> **通用切片基准设置（适用全库全部 65 个活跃 STL，已按 Bambu Lab P1S / A1 Mini 校准）**：
> - **材料**：PLA / PLA+（机头凸轮、插片、滑块优先选低摩擦 PLA+）
> - **喷嘴 / 层高**：`0.4 mm` 喷嘴 / **`0.20 mm` 层高**（喂纱嘴与小齿件推荐 `0.16 mm`）
> - **支撑（Supports）**：**全部关闭（`0` 支撑）**！所有文件均已按最佳纤维受力方向放平
> - **三档强度预设**：
>   - **`★ 100% 实心 / 5 墙`**：所有凸轮、`Plug T/S`、连接键、连杆轭、喂纱嘴、脱圈压片、蝴蝶把手插销/锁盖、推针齿片与承力桌夹
>   - **`◆ 25–30% Gyroid / 4 墙`**：针床、机头底盘、导纱罩、密度盘、选针滑块主体与桥形提手罩、后置底座
>   - **`○ 15–20% Gyroid / 3 墙`**：收纳盒与低耗材调试测试件

#### 1. `STL/test_kits/` — 全机公差校准与功能测试套件（共 6 个，打印大件前先打！）
| STL 文件 | 归属用途 | 建议打印数量 | 约耗材(单件) | 打印设置建议 | 备注 |
| :--- | :--- | :---: | :---: | :--- | :--- |
| `calibrationKit.stl` | **Kit A 针床与后轨公差校验件** | 1 | ~24 g | `○ 20% / 3 墙` | 先测蝴蝶键、旧床过渡键与 M3 螺母槽 |
| **`mk3_test_carriage_all_in_one.stl`** | **Kit B MkIII v3.1 机头迷你功能调试盘（9 件一盘）** | **1** | **~153 g（含壳）** | `○ 20% / 3 墙` | **`168.7×171.8 mm` A1 Mini 直接整盘打！** 实测导轨、密度轮+右针距凸轮推针、双母蝴蝶把手插销、`B04` 纱嘴与 `M06` 磁铁滑块 |
| `mk3_v30_tolerance_calibration_plate.stl` | 多档公差校准卡板（A/B/C/D/E 组） | 按需 | ~45 g | `○ 20% / 3 墙` | 不同品牌耗材/打印机快速定标用 |
| `mk3_test_patternrunner_4n_open.stl` + `mk3_test_pr_return_bridge.stl` | **Kit C 无导轨迷你选针验证块 + 双模回位桥** | 各 1 | ~32 g + 4 g | `○ 20% / 3 墙` | 装正式直舌 + 联轴臂 + 4N 条直接上旧床试推 |
| `mk3_test_flexpusher_3n_kit.stl` | **Kit C 3 针免五金卡扣推针测试件** | 1 | ~6 g | **`★ 100% / 4 墙`** | 验证弹性 C 扣松紧度 |

#### 2. `STL/needle_bed/` — 20 针模块化针床与桌夹（共 19 个；以 200 针 = 4 旧 + 6 新为例）
| STL 文件 | 归属用途 | 建议打印数量 | 约耗材(单件) | 打印设置建议 | 备注 |
| :--- | :--- | :---: | :---: | :--- | :--- |
| `needlebed_mk3_bowtie.stl` | 新 20 针 MkIII 针床（双蝴蝶槽 + U 形浅槽） | 5（纯新床打 10） | ~135 g | `◆ 25% Gyroid / 4 墙` | 20 针/`90 mm` 宽/`22 mm` 高；底面平印 |
| `needlebed_mk3_from_legacy.stl` | 新老过渡针床（左旧母槽 / 右蝴蝶槽） | 1（混拼用） | ~135 g | `◆ 25% Gyroid / 4 墙` | 接在旧床或已打旧左 Rest 右侧，无缝过渡 |
| `bowtieKey_set6.stl` | 蝴蝶 H 型连接键（6 件一盘） | 2 盘 | ~9.5 g/盘 | **`★ 100% / 5 墙`** | 每条新\|新接缝用 2 颗；平放 XY 连续纤维 |
| `hybridKey_set2.stl` | 新老混合过渡键（2 件一盘） | 1 盘 | ~2.0 g/盘 | **`★ 100% / 5 墙`** | 用于新床右端接旧床或已打旧右 Rest 左母槽 |
| `legacyJoinerBar.stl` | 旧床跨缝底加固条 | 按旧缝数 | ~13.7 g | **`★ 100% / 5 墙`** | 抢救已断 T 销的旧床接缝 |
| `backCover_std_m3.stl` / `bridge_m3.stl` / `endL/R_m3.stl` | 20 针标准 / 跨缝加强 / 末端 M3 后盖 | 按新床与新缝 | ~7–14 g | `◆ 25–30% / 4 墙` | 已打印旧床无需重打后盖 |
| `spongeBar_std_m3.stl` | 20 针 M3 压针条 | 6（仅新床） | ~5 g | `◆ 30% / 4 墙` | 已打印旧床无需重打；底面贴背胶海绵条 |
| **`tableClamp_m8_for_legacy_rest.stl`** | **旧 Rest 专用侧印加强 M8 桌夹** | **2（复用旧 Rest）** | **~95 g** | **`★ 40–100% / 5 墙`** | **精确匹配旧 `carriageRest_nut` 矩形槽 + 4×M4 + `85 mm` 开口！** |
| `tableClamp_m8_print.stl` | MkIII 新燕尾 Rest 专用 M8 桌夹 | 2（用新 Rest 时） | ~65 g | **`★ 50–100% / 5 墙`** | 适配 MkIII 新燕尾搁机板（`65 mm` 开口） |
| `clampHead_m8_knob.stl` + `clampHead_m8_pad.stl` | M8 桌夹手拧旋钮 + 两件式防松压垫 | 各 2 | ~24 g + 9 g | **`★ 100% / 5 墙`** | 新旧两款 M8 桌夹通用 |
| `carriageRest_L_bowtie.stl` / `R_bowtie` / `R_legacy` | 新版 MkIII 搁机板（已有旧 Rest 可跳过） | 按需 | ~285 g | `◆ 25% / 4 墙` | 已有 `22 mm` 旧 Rest 可 100% 复用无需重打 |
| `legacyRearRailAdapter.stl` / `rearRailSplice_print.stl` | 旧床后轨条 / 后轨跨缝夹（暂留 beta.3） | 待实测后定 | ~14 g | `◆ 30% / 4 墙` | 后置接口实测确认后再按需打印 |

#### 3. `STL/mk3_carriage/` — MkIII v3.1 模块化机头（共 17 个，全部零支撑）
| STL 文件 | 归属用途 | 建议打印数量 | 约耗材(单件) | 打印设置建议 | 备注 |
| :--- | :--- | :---: | :---: | :--- | :--- |
| **`mk3_carriage_chassis.stl`** | **v3.1 一体化 8 mm 底盘**（集成前后导壁+N-Hold+A/B/D/E 标尺） | **1** | **~245 g**（实心参考，25% 约 ~125 g） | `◆ 25–30% Gyroid / 4 墙` | 顶面朝下倒扣平印（`182×121 mm`，P1S 满盘直打） |
| **`mk3_yarn_carrier_fairing.stl`** | **v3.1 实心双母蝴蝶榫导纱罩**（含 `B04` 喂纱嘴通道） | **1** | **~42 g** | `◆ 30% / 4 墙` | 前平面朝下平印，无脆弱弹片、2× 刚度 |
| **`mk3_cam_kit_plate.stl`** | **v3.1 全部 4 件核心凸轮与插片一盘印**（左/右针距凸轮 + `Plug T` + `Plug S`） | **1 盘** | **~31.5 g** | **`★ 100% / 5 墙`** | **强烈推荐直接打此一盘！**（A1 Mini 可打；另附 4 个独立单件 `mk3_cam_stitch_left/right.stl`、`mk3_raising_plug_T.stl`、`mk3_raising_plug_S.stl` 供秒换） |
| `mk3_tension_yoke.stl` | 11× 加强 U 型同步密度连杆轭（`C02` 精密配合） | 1 | ~22 g | **`★ 100% / 5 墙`** | 100% 实心保刚度（背面可卡入 `Ø3×100` 钢棒） |
| `mk3_tension_dial.stl` | 1–10 阿基米德螺旋密度旋钮（3 点 XY 棘爪 + 棱标对齐） | 1 | ~14 g | `◆ 30% / 4 墙` | 数字面朝下倒扣平印 |
| `mk3_stripper_left.stl` + `mk3_stripper_right.stl` | 左/右防勾脱圈压片（Z 同步 `7.50 mm` 槽深） | 各 1 | ~15.5 g | **`★ 100% / 5 墙`** | 鼻面朝下立印（`0` 支撑） |
| `mk3_yarn_feeder_insert.stl` | **单色圆环无直角 PLA 快换纱嘴（`B04` 六向限位）** | 1–2 | ~2.8 g | **`★ 100% / 5 墙`** | 推荐 `0.16 mm` 层高；装配后被底盘前墙自然锁死 |
| `mk3_yarn_feeder_dual_color.stl` | **双色（提花/添纱）圆环快换纱嘴（`B04` 六向限位）** | 1（可选） | ~3.7 g | **`★ 100% / 5 墙`** | 双侧全通开口不缠线 |
| **`mk3_carriage_handle_front_split.stl`** | **方案 A（推荐）：前置分体双把手（底部即垂直蝴蝶锁销！）** | **1 盘（1 对）** | **~28 g** | **`★ 100% / 5 墙`** | 倒扣顶面平印（`≤ 41°` 零支撑）；直插双母槽一步锁定导纱罩！ |
| `mk3_carriage_handle_rear.stl` + **`mk3_bowtie_lock_caps.stl`** | **方案 B（备选）：后置高拱把手 + 齐平蝴蝶锁盖（1 对）** | 各 1 | ~22 g + 6.3 g | `◆ 35%` / 锁盖 **`★ 100%`** | 偏好单手后置大提手时选用 |
| `mk3_magnet_shuttle.stl` | 背面 DIGITEN `Ø12` 磁铁滑块（`M06` 垂直 XY 燕尾） | 1 | ~1.3 g | **`★ 100% / 5 墙`** | 倒置不掉；支持底面可选碳钢螺钉磁吸防丢 |

#### 4. `STL/pattern_runner/` — PatternRunner v4.0 半自动选针滑块（共 8 个）
| STL 文件 | 归属用途 | 建议打印数量 | 约耗材(单件) | 打印设置建议 | 备注 |
| :--- | :--- | :---: | :---: | :--- | :--- |
| `mk3_patternrunner_body.stl` | 巡花滑块主底盘 | 1 | ~92 g | `◆ 25–30% / 4 墙` | 顶面朝下倒扣平印 |
| **`mk3_patternrunner_grip_cover_dual.stl`** | **v4.0 `19 mm` 开放式桥形提手双模罩**（弹簧/橡皮筋通用） | **1** | **~68 g** | `◆ 25% / 4 墙` | 告别大平板，整手可轻松抓握推滑 |
| `mk3_patternrunner_switch_tongue.stl` | 模组 2 · 全行程直摆分流舌 | 1（常驻） | ~1.6 g | **`★ 100% / 5 墙`** | 联动柱 100% 落于实体内 |
| `mk3_patternrunner_coupler_arm.stl` | 模组 1A · 上层 U 叉联轴臂 | 1（常驻） | ~5.2 g | **`★ 100% / 5 墙`** | 换花循环无需拆此件 |
| `mk3_patternrunner_cam_bar_4n/6n/8n.stl` | 模组 1B · 4N / 6N / 8N 可换读针花样尺 | 按需（推荐 8N） | ~5.6–6.3 g | **`★ 100% / 5 墙`** | 松 2 颗底部 M3 即可快换循环 |
| `mk3_patternrunner_e_booster.stl` | D→E 休止位推升增压块（可选） | 1（可选） | ~2.6 g | **`★ 100% / 5 墙`** | 需推至 E 位休止编织时安装 |

#### 5. `STL/flex_pusher/` — FlexPusher 免五金弹性卡扣推针器（共 5 个）
| STL 文件 | 归属用途 | 建议打印数量 | 约耗材(单件) | 打印设置建议 | 备注 |
| :--- | :--- | :---: | :---: | :--- | :--- |
| `mk3_flexpusher_8n_spine.stl` + `8n_depth_stop.stl` | 8 针推针器主体 + 限深挡块 | 各 1 | ~14 g + 3 g | `◆ 30% / 4 墙` | 配合 PatternRunner 摆首组 8 针种子神器 |
| `mk3_flexpusher_16n_spine.stl` + `16n_depth_stop.stl` | 16 针加宽版主体 + 限深挡块（可选） | 各 1 | ~24 g + 5 g | `◆ 30% / 4 墙` | 宽幅手动挑花 |
| `mk3_flexpusher_teeth_set8.stl` | 弹性卡扣推针齿片（8 片一盘） | 1 盘(8N) / 2 盘(16N) | ~4.3 g/盘 | **`★ 100% / 5 墙`** | 侧躺平印，柔性卡爪不断裂 |

#### 6. `STL/accessories/` — 后置扩展配件（共 10 个，暂留 `v3.0.0-beta.3`）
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

> **统一螺丝标准**：除兼容旧版 `carriageRest_nut.scad` 的桌夹保留 **M4** 外，全机其余紧固件全部统一为 **DIN 912 M3 内六角圆柱头螺丝（SHCS）** + **DIN 934 M3 六角螺母（对边 5.5 mm）** 与 **M8 桌夹螺栓**，**零热熔螺母**。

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

#### 2. MkIII v3.1 模块化机头（五金件减半！）
| 零件 / 耗材 | 规格 | 数量 | 用途说明 |
| :--- | :--- | :---: | :--- |
| **M3 × 10 mm 螺丝** | DIN 912 内六角 | **6 颗** | 左右脱圈板（4）、同步轭传动销加强芯（1）、前端螺旋钢丝导纱器压紧（1，可加 1 片 M3 平垫片） |
| **M3 × 16 mm 螺丝** | DIN 912 内六角 | **方案 A：2 颗（可选）**<br>**方案 B：4 颗（+2 颗可选）** | 方案 A 前把手插销垂向防脱锁紧（2 颗，不拧也可插紧使用）；方案 B 后置高拱把（4 颗）+ 齐平蝴蝶锁盖（2 颗可选） |
| **M3 × 20 mm 螺丝** | DIN 912 内六角 | **5 颗** | 左右线性针距凸轮 ↔ 同步连杆轭（4）、中央 1–10 密度旋钮中心轴（1，直锁后导轨顶面外露螺母暗槽！） |
| **M3 六角螺母** | DIN 934 | **方案 A：10–12 颗**<br>**方案 B：14–16 颗** | 脱圈板（4）+ 同步轭（4）+ 钢丝导纱座（1）+ 密度轮外露槽（1）+ 把手/蝴蝶插销防脱槽（2–6）；较旧版省 10+ 颗！ |
| **可选磁吸防丢螺钉** | `M3 × 16 mm` **普通碳钢**螺丝（需能被磁铁吸住） | 1 颗（可选） | 拧入底盘底面 `(148, -9.2)` 沉孔，吸住 `mk3_magnet_shuttle` 防倒置丢失，不影响霍尔计数 |
| **螺旋钢丝导纱器** | `Ø1.0–1.4 mm` 琴钢丝/弹簧钢丝自弯或现成件 | 1 个 | 卡入底盘前端正中后出式（`+Y`）防转马蹄槽，**开口朝向密度轮**，单颗 M3×10 压紧 |
| **顺滑胶带（强烈推荐）** | `1/4"`（6 mm）宽 **PTFE / UHMW** 顺滑胶带（或 Scotch 电工胶带应急） | ~0.5 m | 贴入机头前后导轨 `0.25 mm` 让位槽，跨针床接缝极顺滑 |
| **增寿加强件（可选）** | ① `Ø3 × 12 mm` 不锈钢销（2 颗）；② `Ø3 × 100 mm` 钢棒或 M3×100 螺杆（1 根） | 按需 | ① 插入左右针距凸轮脱圈顶点后方的 `Ø3.15 mm` 耐磨竖孔；② 卡入同步连杆轭（Yoke）背面的横向 C 形钢芯槽 |
| **计数磁铁（配合后置计数器）** | DIGITEN 随附 `Ø12 mm` 圆磁铁（或自配 `Ø12×3 mm` 钕磁铁） | 1 颗 | 装入机头背面 `mk3_magnet_shuttle` 滑块 |

#### 3. PatternRunner v4.0 & FlexPusher
| 模块 | 零件 / 耗材 | 规格与数量 | 用途说明 |
| :--- | :--- | :--- | :--- |
| **FlexPusher** | **无需任何五金** | **0 件** | 100% 纯 3D 打印免五金弹性卡扣 |
| **PatternRunner v4.0（完整版）** | DIN 912 M3 + DIN 934 螺母 | `6× M3×16` + `1× M3×10/12` + `7× M3` 螺母 | 桥形提手罩（4）+ 主枢轴 `P1/P2`（2）+ 1A/1B 锁紧 `K1`（1） |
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

**MkIII** is an extensive modular overhaul built upon **[Scarlett Sparks](https://github.com/ScarlettSparks/KnittingMachine)**'s open-source 3D-printable flatbed knitting machine (the original upstream README is preserved at [`docs/README_ScarlettSparks_Original.md`](./docs/README_ScarlettSparks_Original.md), and the full engineering roadmap is in [`docs/plan.md`](./docs/plan.md)).

It was **iteratively redesigned in parametric OpenSCAD by AI** and **continuously audited, physically test-printed, and directed by a human maker (`@wang-menghong`)**, focusing on **DFM (Design for Manufacturing)** and **DFR (Design for Reliability & Repairability)**:
- **DFM (FDM PLA Optimization)**: 100% **support-free** print orientations across all **65 active STLs**; tolerances calibrated directly on **Bambu Lab P1S & A1 Mini**; continuous in-plane XY filament paths along load-bearing parts & snap-fit arms; verified solid walls (`≥ 2.32 mm`), `0.2 mm` sacrificial bridges, and `45°` chamfers.
- **DFR (Reliability, Minimalism & Backwards Compatibility)**: Unified **metric DIN 912 M3 SHCS + captive DIN 934 hex nuts** (carriage bolts cut in half from 25 → 11–13!) and **M8 table clamps**; pure-math smooth cams verified across **`200/200` exact Brother KR830 trajectories (`≤ 42.4°` max slope, 0 jams)** and **`39/39` full-assembly 3D boolean checks (`0.000 mm³`)**; **100% backwards compatible with existing printed 4.5 mm standard-gauge 20N/22 mm beds, covers, sponge bars & legacy carriage rests**.

> ⚠️ **Beta Pre-Release**: Print the compact kits in [`STL/test_kits/`](./STL/test_kits/) (**Kit A Bed Coupon**, **Kit B v3.1 9-Part A1-Mini Carriage Debug Plate**, **Kit C PatternRunner & FlexPusher Mini Kits**) first to verify tolerances before printing full-size assemblies!

---

### All 5 Core Modules — Visual Overview, Exploded Views & How They Work

#### Module 1: `STL/needle_bed/` — 20-Needle Modular Bed, Joints & M8 Clamps
- **What it does**: Forms the modular 4.5 mm standard-gauge bed (`20 needles = 90 mm` per block for effortless 20-stitch counting; e.g., **4 existing old beds + 6 new MkIII beds = 200 needles**).
- **Key features**: Flat-printed **Bowtie H-Keys** (continuous XY fibers across seams) + **Hybrid New-to-Old Adapter Keys**; **semicircular U-bottom needle/comb cradle slots** (`7.50 mm` deep) eliminating root stress cracks while naturally centering needles; `R0.75 mm` rounded bullnose comb teeth + `2 mm` waterfall bevel preventing yarn snags; **side-printed heavy-duty M8 C-clamps** for both new MkIII dovetail rests (`65 mm` gap) and already-printed legacy `carriageRest_nut.scad` rests (`tableClamp_m8_for_legacy_rest.stl`, 4×M4 + `85 mm` gap).

![Module 1 Needle Bed Assembled and Exploded](./docs/images/readme_mod1_needlebed_exploded.png)

#### Module 2: `STL/mk3_carriage/` — MkIII Modular Hand Carriage (`v3.1`)
- **What it does**: Glides along the bed's front/rear `8×8 mm` rails (`0.25 mm` PTFE tape relief preserved) to knit plain, slip/Fair-Isle, tuck, and short-row stitches via a smooth (`≤ 42.4°`), jam-free monolithic W-Cambox (see [MkIII Carriage User Manual](./docs/mk3_carriage_manual.md)).
- **v3.1 Key Features**:
  - **Monolithic `182 × 121 mm` Chassis**: Integrates Rear Guard + Continuous Front Guard + full-width Fixed N-Hold wings directly into the 8 mm deck (eliminating 6 underside guard bolts & fragile N/H flippers).
  - **Seamless Tool-Free `Plug T` & `Plug S` Raising Kit (`T+S=K`)**: Side-printed continuous XY-fiber D1 pinch-to-release plugs (`@ 0.06 mm` zero-wobble fit). Install **`Plug T`** alone for **Tuck** (`R1.0 mm` rounded rear wingtips tucked cleanly into a shallow rear-guard recess!), **`Plug S`** alone for **Slip** (dedicated front socket leaves a **`+13.57 mm` wide-open B-needle track**; `R2.4 mm` rounded front apex!), or **both `T + S`** for collinear seamless **Plain Knit (`K`)**.
  - **Solid Double-Female Bowtie Chassis ↔ Fairing Joint**: Replaces fragile cantilever snap-clips with solid twin Bowtie pockets locked vertically by **Option A Front Split Handle-Pins** (with optional `2× M3×16` vertical lift-lock into exposed front rail-ceiling nut traps) or **Option B Rear Arch Handle + Flush Bowtie Lock Caps**.
  - **Calibrated Precision Sub-Assemblies**: **1–10 Tension Dial** with **3-point XY compliant click-detent** (rib-aligned numerals, never wears flat) + exposed rear rail-ceiling M3 nut trap; **`C02`** zero-taper linear Stitch Cams & 11× stiffer Tension Yoke; **`B04`** 6-axis captive Single & Dual-Color toroidal PLA feeders; **`M06`** vertical XY-dovetail DIGITEN Magnet Shuttle (+ optional ferromagnetic M3 keeper screw).

![Module 2 MkIII v3.1 Carriage Overview](./docs/images/mk3_v31_assembly_overview.png)
![Module 2 MkIII v3.1 Cutaways and Plug T/S](./docs/images/mk3_v31_cutaways_and_plugs.png)

#### Module 3: `STL/pattern_runner/` — PatternRunner (`v4.0`) Semi-Automatic Pattern Copying Sled
- **What it does**: Manually set just the **first 4, 6, or 8 "seed" needles** on the left (working **B** vs. selected **D**). Grip the new **v4.0 `19 mm` open-tunnel ergonomic bridge handle** and sweep **PatternRunner** smoothly across the bed in one pass — its **Module 1B Reading Cam Bar** triggers **Module 1A Coupler Arm** & **Module 2 Full-Throw Switch Tongue** to automatically replicate your repeat across all 200 needles! Swap **4N / 6N / 8N** repeats via 2 underside M3 bolts (`~6 g` flat cam bar); native dual spring/rubber-band cover; optional E-Booster.

![Module 3 PatternRunner v4.0 Bridge Handle](./docs/images/patternrunner_v40_handle_preview.png)
![Module 3 PatternRunner On Bed and Exploded](./docs/images/readme_mod3_patternrunner_exploded.png)

#### Module 4: `STL/flex_pusher/` — FlexPusher Zero-Hardware Adjustable Needle Pusher (`8N` & `16N`)
- **What it does**: A **100% 3D-printed (ZERO screws, ZERO metal rods)** programmable needle comb in **8-needle** and **16-needle** widths. Flip teeth forward (**Active**) or upright (**Retracted**) in seconds via compliant C-snap & V-wedge detents, set the pinch-snap depth stop to B/D/E, and push your entire 8-needle seed motif in one press before sweeping PatternRunner!

![Module 4 FlexPusher 8N 16N Assembled and Exploded](./docs/images/readme_mod4_flexpusher_exploded.png)

#### Module 5: `STL/accessories/` — Rear Modular Accessory Ecosystem
- **What it does**: Drop-on 54 mm rear rail accessories whose broad flat bases rest directly on the tabletop (`≥ 4 mm` clear behind the carriage sweep plane): **Dual-Color Yarn Mast** (`5/16"` or `1/4"` dowel + dual tensioners + steel wear pins + optional printed PLA arms), **DIGITEN 5-Digit Magnetic Row Counter Mount** (25° tilt, `0.0 mm` coaxial M12 Hall alignment), **Rear Tool & Cam Bar Storage Box**, **Rail End-Stops**, and **Claw Weight Hangers** (for `1/2"` steel fender washers). *(Held at `v3.0.0-beta.3` pending user test feedback.)*

![Module 5 Full Rear Accessories Ecosystem](./docs/images/phase4/p4_v2_full_rear_ecosystem.png)

---

### MkIII v3.1 vs. Scarlett Sparks Original — Key Improvements Comparison Table

| Subsystem | Scarlett Sparks Original (MkII) | MkIII Current (`v3.1.0-beta`) | Engineering Rationale (DFM / DFR) |
| :--- | :--- | :--- | :--- |
| **Bed Inter-Module Joints** | Integral `2.4 mm` cantilever T-pegs (weak Z-layer shear) | **Symmetric dual-female Bowtie H-Keys (`6.5 mm` neck) + Hybrid New-to-Old Keys + Bridge Covers** | Continuous XY fibers across seams (3–5× stronger), 3-min replaceable, 100% backwards-compatible with old beds |
| **Needle Slots & Front Comb** | 25N / `20 mm` tall, flat 90° slot bottom, sharp vertical edges | **20N / `22 mm` tall, semicircular U-bottom cradle slots + `R0.75 mm` bullnose tips + `2 mm` waterfall bevel** | Effortless 20-needle counting; U-bottom removes 90° root stress cracks & centers needles; snag-free front comb |
| **Fastener Standard** | Mixed imperial `#4-40`, `#6-32`, `5/16"` eyebolts & imperial nuts | **Unified metric DIN 912 M3 + captive DIN 934 hex nuts + M8 clamps** *(only **11–13 M3 bolts** on carriage!)* | Globally accessible hardware, zero heat-set inserts, exposed rail-ceiling nut traps prevent loosening |
| **Carriage Cambox** | Fixed SVG contours + pivoting `tCam` with sharp kinks | **Monolithic 8 mm Chassis (integrated Rear + Continuous Front Guard & N-Hold) + `C02` Stitch Cams (`200/200 ≤ 42.4°`)** | Eliminates needle jams & seam steps; cuts moving cam parts from 14 → 4 for ultra-reliable PLA knitting |
| **Tension / Stitch Dial** | Dual manual adjustment screws (angle shift distorts cam curve) | **Single 1–10 Archimedean Dial (3-pt XY compliant detent + rail-ceiling nut trap) + 11× stiffer U-Yoke** | Identical L/R stitch size, crisp non-wearing click detents aligned to grip ribs, zero PLA creep |
| **Stitch Pattern Modes** | Plain knit only | **Seamless tool-free XY-fiber `Plug T` (Tuck, `R1.0` tucked tips) + `Plug S` (Slip, `R2.4` apex, open B-track), `T+S=K`** | Replaces fragile lift levers; finger-safe rounded edges; zero gap in Knit, `+13.57 mm` open B-track in Slip |
| **Fairing & Yarn Feeders** | Bolted cover + sharp-corner yarn channel | **Solid Double-Female Bowtie Fairing locked by Front Split Handle-Pins + `B04` 6-axis captive Single/Dual toroidal feeders** | Eliminates snap-clip breakage (2× stiffer), prevents feeder walk-out, smooth C1 path for 1- or 2-color knitting |
| **Pattern Selection** | None (100% needle-by-needle manual selection) | **PatternRunner v4.0 (`4N/6N/8N` copier + `19 mm` bridge handle) + FlexPusher (zero-hardware `8N/16N` comb)** | Set 8 seed needles once, sweep across 200 needles in seconds — 10× faster patterning |
| **Table Clamp & Rear Dock** | Thin `6 mm` imperial clamp (supports, weak corner); no rear dock | **Side-printed `11 mm` M8 C-Clamp (MkIII & Legacy-Rest editions) + Rear Yarn Mast, DIGITEN Counter & Tool Box** | Continuous XY fibers around clamp corners (+6× stiffness); complete real-world knitting workstation |

---

### 6 Clean STL Folders & Offline Previews

| Folder | Module & Highlights | STLs | Docs & Offline Viewers |
| :--- | :--- | :---: | :--- |
| [**`STL/needle_bed/`**](./STL/needle_bed/) | **Needle Bed & Clamps (v1.3)**: 20N/22 mm U-bottom beds, Bowtie & Hybrid keys, M3 bridge covers, M8 side-printed clamps (incl. Legacy-Rest 4×M4 / 85 mm edition) | 19 | [Phase 1 Changes](./docs/phase1_design_changes.md) · [3D Preview (HTML)](./docs/previews/phase1_3d_preview.html) |
| [**`STL/mk3_carriage/`**](./STL/mk3_carriage/) | **MkIII Carriage (v3.1)**: Monolithic Chassis, seamless `Plug T`/`Plug S` (`T+S=K`), Double-Female Bowtie Fairing + Front Handle-Pins / Rear Handle + Caps, 3-pt XY Dial, `B04` captive feeders, `M06` magnet shuttle | 17 | [Carriage User Manual](./docs/mk3_carriage_manual.md) · [Phase 2 Changes](./docs/phase2_design_changes.md) · [**v3.1 3D Preview (HTML)**](./docs/previews/phase2_carriage_3d_preview.html) |
| [**`STL/pattern_runner/`**](./STL/pattern_runner/) | **PatternRunner (v4.0)**: 4N / 6N / 8N mechanical pattern copier, `19 mm` open-tunnel bridge handle cover, zero-overhang full-throw switch tongue, flat swappable cam bars | 8 | [Phase 3 Changes](./docs/phase3_design_changes.md) · [**2D Hook & Dual-Color Feeder Simulator (HTML)**](./docs/previews/mk3_kinematics_simulator.html) · [3D Preview (HTML)](./docs/previews/phase3_patternrunner_3d_preview.html) |
| [**`STL/flex_pusher/`**](./STL/flex_pusher/) | **FlexPusher**: Zero-hardware 8N / 16N snap-in adjustable pattern pusher | 5 | [Phase 3 Changes](./docs/phase3_design_changes.md) |
| [**`STL/accessories/`**](./STL/accessories/) | **Rear Ecosystem (v4.1 · held at beta.3)**: 54 mm quick-clamp shoe, dual-color Yarn Mast, DIGITEN row counter mount, storage box, end stops & claw weights | 10 | [Phase 4 Changes](./docs/phase4_design_changes.md) · [3D Preview (HTML)](./docs/previews/phase4_rear_accessories_3d_preview.html) |
| [**`STL/test_kits/`**](./STL/test_kits/) | **Consolidated Test & Calibration Kits**: Kit A Bed Coupon, **Kit B v3.1 9-Part A1-Mini Carriage Debug Plate**, Multi-Step Tolerance Plate, Kit C PatternRunner & FlexPusher Mini Kits | 6 | See BOM below · [Project Plan (`plan.md`)](./docs/plan.md) |
| **Stretch Goal** | Solenoid + Hall-effect 3D-printable electronic selection plan (architecture doc) | — | [Electronic Selection Plan](./docs/stretch_goal_electronic_selection_plan.md) |

---

### 3D-Printed Parts BOM & Recommended Slicer Settings (English)

> **Global Print Baseline (All 65 Active STLs — Calibrated for Bambu Lab P1S & A1 Mini)**: **PLA / PLA+**, `0.4 mm` nozzle, **`0.20 mm` layer height** (`0.16 mm` optional for yarn feeders & small teeth), **ZERO Supports (`0` supports everywhere)**.
> - **`★ 100% Infill / 5 Walls`**: All cams, `Plug T/S`, connectors, handle-pins/lock caps, linkages, yarn feeders, strippers, FlexPusher teeth, clamps.
> - **`◆ 25–30% Gyroid / 4 Walls`**: Needle beds, carriage chassis, fairing, dial, PatternRunner body/bridge-handle cover, rear dock & mast mounts.
> - **`○ 15–20% Gyroid / 3 Walls`**: Storage box and minimal fit/debug test kits.

| Module Folder | STL Files (Required / Optional / Test Kit) | Qty | ~PLA (ea) | Recommended Slicer Profile |
| :--- | :--- | :---: | :---: | :--- |
| **`STL/test_kits/`** | `calibrationKit.stl` *(Kit A — bed & rear rail coupon)* · **`mk3_test_carriage_all_in_one.stl`** *(Kit B — v3.1 9-part A1-Mini plate!)* · `mk3_v30_tolerance_calibration_plate.stl` *(opt)* | 1 ea | 24 / 153 / 45 g | `○ 20% / 3 walls` |
| **`STL/test_kits/`** | `mk3_test_patternrunner_4n_open.stl` + `mk3_test_pr_return_bridge.stl` + `mk3_test_flexpusher_3n_kit.stl` *(Kit C)* | 1 ea | 32 / 4 / 6 g | `○ 20%` (Teeth **`★ 100%`**) |
| **`STL/needle_bed/`** | `needlebed_mk3_bowtie.stl` (5 for 4+6 hybrid, 10 all-new) · `needlebed_mk3_from_legacy.stl` (1 for Old\|New seam) | 6–10 total | ~135 g | `◆ 25% Gyroid / 4 walls` |
| **`STL/needle_bed/`** | `bowtieKey_set6.stl` (2 plates) · `hybridKey_set2.stl` (1 plate) · `legacyJoinerBar.stl` (per old seam) | as needed | 2–14 g | **`★ 100% / 5 walls`** |
| **`STL/needle_bed/`** | `backCover_bridge_m3.stl` · `backCover_std_m3.stl` · `endL/endR_m3.stl` · `spongeBar_std_m3.stl` *(skip for old beds)* | per new bed | 5–14 g | `◆ 25–30% / 4 walls` |
| **`STL/needle_bed/`** | **`tableClamp_m8_for_legacy_rest.stl`** *(fits existing `carriageRest_nut.scad`, 4×M4 + 85 mm)* **OR** `tableClamp_m8_print.stl` *(MkIII rest, 65 mm)* | 2 | 95 / 65 g | **`★ 40–100% / 5 walls`** |
| **`STL/needle_bed/`** | `clampHead_m8_knob.stl` (2) · `clampHead_m8_pad.stl` (2) · `carriageRest_L/R_*` *(skip if reusing old rests)* | 2 sets | 24 / 9 g | **`★ 100% / 5 walls`** |
| **`STL/mk3_carriage/`** | **`mk3_carriage_chassis.stl`** (1, monolithic `182×121 mm`) · **`mk3_yarn_carrier_fairing.stl`** (1, Double-Female Bowtie) · `mk3_tension_dial.stl` (1) | 1 ea | ~125 / 42 / 14 g | `◆ 25–30% Gyroid / 4 walls` |
| **`STL/mk3_carriage/`** | **`mk3_cam_kit_plate.stl`** *(all 4 active cams/plugs on 1 A1-Mini plate: L/R Stitch + `Plug T` + `Plug S`! Individual STLs also provided)* | **1 plate** | **~31.5 g** | **`★ 100% / 5 walls`** |
| **`STL/mk3_carriage/`** | `mk3_tension_yoke.stl` (1) · `mk3_stripper_left/right.stl` (1 ea) · `mk3_magnet_shuttle.stl` (1, `M06`) | 1 set | 22 / 15.5 / 1.3 g | **`★ 100% / 5 walls`** |
| **`STL/mk3_carriage/`** | `mk3_yarn_feeder_insert.stl` *(Single-Color, `B04` captive)* · `mk3_yarn_feeder_dual_color.stl` *(Dual-Color, opt)* | 1–2 | 2.8 / 3.7 g | **`★ 100% / 5 walls`** *(0.16 mm)* |
| **`STL/mk3_carriage/`** | **Option A (Rec.):** `mk3_carriage_handle_front_split.stl` *(integral Bowtie Lock Pins)* **OR Option B:** `mk3_carriage_handle_rear.stl` + `mk3_bowtie_lock_caps.stl` | 1 option | 28 g / (22+6.3 g) | **`★ 100%`** (Rear arch `◆ 35%`) |
| **`STL/pattern_runner/`** | `mk3_patternrunner_body.stl` (1) · **`mk3_patternrunner_grip_cover_dual.stl`** (1, v4.0 `19 mm` bridge handle) | 1 ea | 92 / 68 g | `◆ 25–30% / 4 walls` |
| **`STL/pattern_runner/`** | `mk3_patternrunner_switch_tongue.stl` (1) · `coupler_arm.stl` (1) · `cam_bar_4n/6n/8n.stl` (as needed) · `e_booster.stl` (opt) | 1 set | 1.6–6.3 g | **`★ 100% / 5 walls`** |
| **`STL/flex_pusher/`** | `8n` or `16n_spine` + `depth_stop` · `teeth_set8.stl` (1–2 plates) | 1 set | 4.3–24 g | Spine `◆ 30%` / Teeth **`★ 100%`** |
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

#### 2. MkIII v3.1 Modular Carriage (Hardware Cut in Half!)
| Part / Supply | Spec | Qty | Purpose |
| :--- | :--- | :---: | :--- |
| **M3 × 10 mm SHCS** | DIN 912 | **6** | L/R Strippers (4), Yoke drive-pin steel core (1), spiral wire guide clamp (1) |
| **M3 × 16 mm SHCS** | DIN 912 | **Option A: 2 (optional)**<br>**Option B: 4 (+2 optional)** | Option A Front Split Handle-Pins vertical lift-lock (2); Option B Rear Arch Handle (4) + Flush Bowtie Caps (2 opt.) |
| **M3 × 20 mm SHCS** | DIN 912 | **5** | L/R Stitch Cams ↔ Tension Yoke (4), central 1–10 Tension Dial pivot (1, locks into exposed rear rail-ceiling nut trap) |
| **M3 Hex Nuts** | DIN 934 | **Option A: 10–12**<br>**Option B: 14–16** | Strippers (4) + Yoke (4) + Wire Guide (1) + Dial (1) + Handle/Bowtie lift-lock (2–6) — 10+ fewer nuts than v2.x! |
| **Optional Magnet Keeper** | `M3 × 16 mm` **carbon-steel** (ferromagnetic) screw | 1 (optional) | Threads into underside `(148, -9.2)` keeper bore to magnetically retain `mk3_magnet_shuttle` when inverted |
| **Spiral Wire Yarn Guide** | `Ø1.0–1.4 mm` music/spring wire | 1 | Drops into front-center `+Y` anti-rotation horseshoe groove (**open mouth facing Dial**) |
| **Low-Friction Tape (Rec.)** | `1/4"` (6 mm) **PTFE / UHMW** slick tape | ~0.5 m | Lines the preserved `0.25 mm` guide-rail tape relief grooves |
| **Optional Reinforcements** | ① `Ø3 × 12 mm` stainless pins (2); ② `Ø3 × 100 mm` steel/M3 rod (1) | Optional | ① Vertical `Ø3.15 mm` wear-pin bores behind L/R Stitch Cam tips; ② Rear snap-in groove on Tension Yoke |
| **Counter Magnet** | `Ø12 mm` round magnet (included with DIGITEN) | 1 | Seats in rear `mk3_magnet_shuttle` |

#### 3. PatternRunner (`v4.0`) & FlexPusher
| Module | Part / Supply | Spec & Qty | Purpose |
| :--- | :--- | :--- | :--- |
| **FlexPusher** | **Zero hardware** | **0** | 100% 3D-printed snap-fit |
| **PatternRunner (`v4.0` full)** | DIN 912 M3 + DIN 934 nuts | `6× M3×16` + `1× M3×10/12` + `7× M3` nuts | Bridge-handle cover (4) + main pivots `P1/P2` (2) + 1A/1B clamp `K1` (1) |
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
