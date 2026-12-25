# MkIII Modular 3D-Printable Flatbed Knitting Machine (`v3.0.0-beta.1`)

> **语言切换 / Language:** [**中文说明**](#中文) | [**English**](#english)  
> **版本状态 / Status:** `v3.0.0-beta.1`（公测预览版 · 待完整打印实测验证后转为正式稳定版 / Beta Pre-Release — pending full physical print testing before promoting to stable）

![MkIII Carriage v2.6 Dual Handles, A/B/D/E Ruler & Fixed Spiral Wire Guide](./docs/images/p2_v5_dual_handles_and_wire_guide.png)

---

<a id="中文"></a>

## 中文

### 项目来源、协作方式与设计理念

本项目（**MkIII**）基于 **[Scarlett Sparks](https://github.com/ScarlettSparks/KnittingMachine)** 的开源 3D 打印手摇横机设计（原版 README 完整保留于 [`docs/README_ScarlettSparks_Original.md`](./docs/README_ScarlettSparks_Original.md)），由 **AI 完成参数化 OpenSCAD 重构与运动学建模**，并由 **人类作者（`@wang-menghong`）全程审核（Audit）、提出实机改装反馈与工程约束**共同迭代而成。

整体重构严格遵循 **DFM（面向制造的设计）** 与 **DFR（面向可靠性与可维修性的设计）** 两大核心原则：
- **面向 PLA/FDM 3D 打印的 DFM**：全部零件 100% **零支撑（Zero-Support）**平印/倒扣打印，所有承力件（连接键、凸轮、摇臂、把手、桌夹）均按受力方向排布连续 XY 打印纤维，关键悬空孔内置 `0.2 mm` 单层牺牲桥与 `45°` 倒角，消除层间撕裂与毛线勾挂。
- **面向长期编织的 DFR**：淘汰易断 T 型榫与英制杂项螺丝，全面统一为北美易购的 **公制 DIN 912 M3 内六角螺丝 + DIN 934 六角螺母暗槽** 与 **M8 桌夹螺栓**；凸轮盒完全模块化可单件替换，并已按 Brother KR830 真实针头/针舌/喂纱嘴尺寸完成 `140/140` 全档位运动学校验；**100% 向后兼容用户已打印的 4.5 mm 标准针距 Scarlet 旧针床**（Brother KR830 / KR838 / KR850 织针）。

> ⚠️ **Beta 版提示**：当前版本已完成全部 OpenSCAD 水密检查、18/18 3D 布尔零干涉校验与 140/140 针头/喂纱嘴运动学仿真，待完整打印实测验证后转为正式稳定版。**强烈建议先打印下方三组极简测试件（Kit A / B / C）上机调试公差后再打印完整大件！**

---

### 核心功能一览（Phase 1 – Phase 4）

| 模块阶段 | 核心改动与新增功能 | STL 目录 | 详细改动文档 & 3D/运动轨迹预览 |
| :--- | :--- | :--- | :--- |
| **Phase 1 · 针床与连接体系 (v1.2)** | 蝴蝶 H 型强力连接键、新老床混合过渡键、原生 20 mm 针床背面双 45° 燕尾导轨、跨缝后盖、全前梳防勾圆角、M8 侧卧零支撑桌夹 | [`STL/mk3_phase1/`](./STL/mk3_phase1/) | [Phase 1 改动说明](./docs/phase1_design_changes.md) · [3D 预览 (HTML)](./docs/previews/phase1_3d_preview.html) |
| **Phase 2 · MkIII 模块化机头 (v2.6)** | **针头/针舌/喂纱嘴全校验 W-Cambox（140/140 PASS）**、顶面左右 **`A/B/D/E` 针位阴刻标尺**、单旋钮 1–10 阿基米德螺旋同步密度 + 11× 加强 U 型轭、独立 `SLIP`/`TUCK`/`CR` 90° 旋升开关 + `N/H` 休止翻板、免五金双燕尾导纱罩、**v2.5 圆环无直角 PLA 快换纱嘴（1.5 g）**、朝密度轮（`+Y`）后出式螺旋钢丝防转座、后置/前置分体双选把手 | [`STL/mk3_phase2/`](./STL/mk3_phase2/) | [MkIII 机头使用说明书](./docs/mk3_carriage_manual.md) · [Phase 2 改动说明](./docs/phase2_design_changes.md) · [3D 预览 (HTML)](./docs/previews/phase2_carriage_3d_preview.html) |
| **Phase 3 · 半自动花样选针 (v3.7.1)** | **PatternRunner**（4N / 6N / 8N 半自动花样复制滑块，7.6× 全行程直摆分流舌，支持弹簧/橡皮筋双模回位，可快拆换花样尺）+ **FlexPusher**（8N/16N 零五金弹性卡扣可调推针器） | [`STL/mk3_phase3/`](./STL/mk3_phase3/) | [Phase 3 改动说明](./docs/phase3_design_changes.md) · [**2D 针踵+针头/喂纱嘴交互仿真 (HTML)**](./docs/previews/mk3_kinematics_simulator.html) · [3D 预览 (HTML)](./docs/previews/phase3_patternrunner_3d_preview.html) |
| **Phase 4 · 后置扩展生态 (v4.1)** | 通用 54 mm 后轨快夹鞋、双色张力导纱架（Yarn Mast，支持 5/16" 或 1/4" 圆杆）、**DIGITEN 5 位磁感应行计数器专属支架**（与机头磁铁 0.0 mm 对轴）、后置工具收纳盒、机头防脱轨止挡与织片挂重爪 | [`STL/mk3_phase4/`](./STL/mk3_phase4/) | [Phase 4 改动说明](./docs/phase4_design_changes.md) · [3D 预览 (HTML)](./docs/previews/phase4_rear_accessories_3d_preview.html) |
| **Stretch Goal · 电子选针路线图** | 电磁铁（Solenoid）+ 霍尔传感器（Hall-Effect）3D 打印电子选针架构规划（纯方案，暂未建模） | — | [电子选针规划方案](./docs/stretch_goal_electronic_selection_plan.md) |

> 💡 **查看离线交互文件**：[`docs/previews/`](./docs/previews/) 中的 5 个独立 HTML 文件（含**2D 针踵+针头/喂纱嘴运动轨迹实时仿真**与 4 阶段**纯 Canvas 2D 免 WebGL 3D 预览**）下载后直接用手机或电脑浏览器双击即可打开，无需安装任何软件。

![MkIII Carriage Mode Guide](./docs/images/p2_v7_carriage_manual_modes.png)

---

### 打印前必做：三组最小测试调试件（低耗材零浪费）

详细测试方法与 `params.scad` 公差微调说明见 [**MkIII 使用说明书 · 第五节**](./docs/mk3_carriage_manual.md#%E4%BA%94-%E5%85%A8%E6%9C%BA%E6%94%B9%E5%8A%A8%E6%9C%80%E5%B0%8F%E6%B5%8B%E8%AF%95%E8%B0%83%E8%AF%95%E5%A5%97%E4%BB%B6%E6%89%93%E5%8D%B0%E5%A4%A7%E4%BB%B6%E5%89%8D%E5%BF%85%E7%9C%8B)：
1. **Kit A（Phase 1 & 4 针床/后轨公差件，~18 g）**：[`STL/mk3_phase1/calibrationKit.stl`](./STL/mk3_phase1/calibrationKit.stl)
2. **Kit B（Phase 2 机头全功能迷你调试块，~50–60 g，直接复用正式小件零浪费）**：[`STL/mk3_phase2/mk3_test_carriage_all_in_one.stl`](./STL/mk3_phase2/mk3_test_carriage_all_in_one.stl)
3. **Kit C（Phase 3 花样选针与推针器迷你验证件，~47 g，复用正式摇臂/分流舌）**：[`STL/mk3_phase3/mk3_test_patternrunner_4n_open.stl`](./STL/mk3_phase3/mk3_test_patternrunner_4n_open.stl) + [`mk3_test_pr_return_bridge.stl`](./STL/mk3_phase3/mk3_test_pr_return_bridge.stl) + [`mk3_test_flexpusher_3n_kit.stl`](./STL/mk3_phase3/mk3_test_flexpusher_3n_kit.stl)

---

### 各模块五金件与非 3D 打印件 BOM 清单（中文）

> **统一螺丝标准**：全机所有 M3 紧固件均采用标准 **DIN 912 M3 内六角圆柱头螺丝（SHCS）** + **DIN 934 M3 六角螺母（对边 5.5 mm）**，全部内置六角暗槽/侧插槽，**零热熔螺母**。

#### 1. Phase 1 · 针床、压针条、搁机板与 M8 桌夹
| 零件 / 耗材 | 规格 | 数量 | 用途说明 |
| :--- | :--- | :---: | :--- |
| **横机织针** | Brother **KR830 / KR838 / KR850** 专用织针 | 每块针床 25 根（200 针需 200 根） | 必须选用 Brother 4.5 mm 针距对应型号 |
| **背胶海绵压针条** | `1/4"–3/8"` 宽高密度背胶防撞海绵条 | 与总针床等长（200 针约 1 m） | 贴于 `spongeBar` 底面压稳织针 |
| **M3 × 20 mm 螺丝** | DIN 912 内六角 | 每块针床 4 颗 + 桌夹 8 颗 | 后盖固定（每床 4 颗）+ 左右搁机板锁 M8 桌夹（各 4 颗） |
| **M3 × 25 mm 螺丝** | DIN 912 内六角 | 每块针床 2 颗 | 压针条（Sponge Bar）贯通锁紧 |
| **M3 六角螺母** | DIN 934 | 与以上 M3 螺丝等量 | 放入针床底面及桌夹六角暗槽（旧 Scarlet 床可直接自攻） |
| **M8 六角螺栓 + 螺母** | DIN 933 `M8 × 80–100 mm` + DIN 934 M8 螺母 | 各 2 套 | 左右 M8 桌夹夹紧桌面（配打印手拧旋钮与万向压头） |
| **后轨连接配件（可选）** | `M3 × 16 mm` + DIN 934 M3 螺母 | 每套 20/36 mm 鞋 1 组；54 mm 接缝夹 2 组 | 锁紧后置快夹附件鞋与后轨跨缝夹 |

#### 2. Phase 2 · MkIII 模块化机头（v2.6 免五金双燕尾版）
| 零件 / 耗材 | 规格 | 数量 | 用途说明 |
| :--- | :--- | :---: | :--- |
| **M3 × 10 mm 螺丝** | DIN 912 内六角 | **9 颗** | 前防脱导壁（3）、左右脱圈板（4）、同步轭传动销加强芯（1）、前端螺旋钢丝导纱器压紧（1，可加 1 片 M3 平垫片） |
| **M3 × 16 mm 螺丝** | DIN 912 内六角 | **7 颗** | 后防脱导壁（3）、任选一版把手（后置高拱把 或 前置分体双把，均用 4 颗） |
| **M3 × 20 mm 螺丝** | DIN 912 内六角 | **5 颗** | 左右线性针距凸轮 ↔ 同步连杆轭（4）、中央 1–10 密度旋钮中心轴（1） |
| **M3 × 25 mm 螺丝** | DIN 912 内六角 | **4 颗** | `SLIP` / `TUCK` 举针门钢芯（2）、左右 `Hold N/H` 翻板转轴（2） |
| **M3 六角螺母** | DIN 934 | **24 颗** | 全部暗槽 / 侧插槽装入（免五金双燕尾纱罩与 v2.5 卡舌纱嘴已省去 5 组螺丝！） |
| **螺旋钢丝导纱器** | `Ø1.0–1.4 mm` 琴钢丝/弹簧钢丝自弯或现成件 | 1 个 | 卡入底盘前端正中后出式（`+Y`）防转马蹄槽，**开口朝向密度轮**，单颗 M3×10 压紧 |
| **顺滑胶带（强烈推荐）** | `1/4"`（6 mm）宽 **PTFE / UHMW** 顺滑胶带 | ~0.5 m | 贴入机头前后导轨 `0.25 mm` 让位槽，跨针床接缝极顺滑 |
| **增寿加强件（可选）** | ① `Ø3 × 12 mm` 不锈钢销（2 颗）；② `Ø3 × 100 mm` 钢棒或 M3×100 全牙螺杆（1 根） | 按需 | ① 插入针距凸轮脱圈顶点耐磨孔；② 卡入同步轭背面零蠕变钢芯槽 |
| **计数磁铁（配合 Phase 4）** | DIGITEN 随附 `Ø12 mm` 圆磁铁（或自配 `Ø12×3 mm` 钕磁铁） | 1 颗 | 装入机头背面红色 `mk3_magnet_shuttle` 滑块 |

#### 3. Phase 3 · PatternRunner v3.7.1 & FlexPusher
| 模块 | 零件 / 耗材 | 规格与数量 | 用途说明 |
| :--- | :--- | :--- | :--- |
| **FlexPusher（8N / 16N / 3N 测试片）** | **无需任何五金** | **0 件** | 100% 纯 3D 打印免五金弹性卡扣设计 |
| **PatternRunner v3.7.1（完整版）** | DIN 912 M3 螺丝 + DIN 934 螺母 | `6× M3×16` + `1× M3×10/12` + `7× M3` 螺母 | 4 颗顶罩 + 2 颗主枢轴（`P1/P2`）+ 1 颗 `K1` 锁紧 1A 摇臂与 1B 花样尺 |
| **PatternRunner（无导轨测试块）** | DIN 912 M3 螺丝 + DIN 934 螺母 | `4× M3×16` + `1× M3×10/12` + `5× M3` 螺母 | 2 颗迷你回位桥 + 2 颗主枢轴 + 1 颗 `K1` |
| **PatternRunner 回位弹性件** | 拉簧 **或** 橡皮筋（二选一） | ① 普通圆珠笔/小拉簧（`OD 4–5 mm × L 15–20 mm`）**或** ② 普通文具 #16/#18 橡皮筋 1 根 | 均已原生支持双模式安装 |

#### 4. Phase 4 · 后置扩展配件（输线架、计数器支架、收纳盒与工具）
| 模块 | 零件 / 耗材 | 规格与数量 | 用途说明 |
| :--- | :--- | :--- | :--- |
| **54 mm 后轨快拆底座（每套）** | DIN 912 `M3×16` + DIN 934 M3 螺母 | 每套 `4× M3×16` + `4× M3` 螺母 | 2 颗夹紧后轨楔块 + 2 颗锁定上方配件（3 大配件共需 3 套） |
| **双色输线架（Yarn Mast）** | ① 立杆；② M3 紧固件；③ 弹簧与耐磨过线柱；④ 可选挑线钢丝 | ① **`5/16"`（8 mm）或 `1/4"`（6.35 mm）木圆棒/铝杆**（长 40–45 cm，Home Depot 现货）；② `2× M3×16` + `2× M3×25` + `4× M3` 螺母；③ `2×` 圆珠笔压簧 + 2 段剪直金属回形针/不锈钢丝；④ 可选 K&S `0.047"`（1.2 mm）琴钢丝（或用附赠 PLA 挑线臂） | 双通道可调张力盘 + 钢丝防锯槽过线柱 |
| **DIGITEN 磁感应计数器支架** | ① 计数器本体；② M3 紧固件 | ① **DIGITEN 5 位 LCD 磁感应计数器**（面板 `64×38 mm`，含 `M12` 霍尔接近探头与磁铁）；② `2× M3×12` + `2× M3` 螺母 | 25° 仰角高位直读，`M12` 探头与机头磁铁精准同轴 |
| **后置工具收纳盒** | 仅需底座快拆鞋的 M3 螺丝 | 复用 54 mm 快拆鞋 | 无需额外五金 |
| **防脱轨安全止挡 + 挂重爪（可选）** | ① M3 紧固件；② 挂重配重 | ① 左右止挡共 `2× M3×14` + `2× M3` 螺母；② Home Depot **`1/2"` 大钢垫片（Fender Washers）**按需套挂 | 防机头滑脱掉针；低成本调节织片下垂拉力 |

---
---

<a id="english"></a>

## English

### Attribution, Human-AI Workflow & Engineering Philosophy

**MkIII** is an extensive modular overhaul built upon **[Scarlett Sparks](https://github.com/ScarlettSparks/KnittingMachine)**'s open-source 3D-printable flatbed knitting machine (the complete original upstream README is preserved at [`docs/README_ScarlettSparks_Original.md`](./docs/README_ScarlettSparks_Original.md)).

This version was **iteratively redesigned in parametric OpenSCAD by AI** and **continuously audited, directed, and refined by a human maker (`@wang-menghong`)** using real-world MkII knitting experience, with strict emphasis on **DFM (Design for Manufacturing)** and **DFR (Design for Reliability & Repairability)**:
- **DFM (FDM PLA Optimization)**: 100% **support-free** print orientations across all modules; continuous in-plane XY filament paths along load-bearing connectors, cams, rockers, handles, and clamps; `0.2 mm` single-layer sacrificial bridges and `45°` chamfers on all recessed holes; anti-snag rounded comb tips and smooth toroidal yarn paths.
- **DFR (Reliability, Modularity & Backwards Compatibility)**: Replaces fragile printed T-pegs and mixed imperial screws with unified **metric DIN 912 M3 socket head cap screws + captive DIN 934 hex nut traps** and **M8 table clamp bolts**; replaces SVG cams with pure-math smooth curves validated across **140/140 exact Brother KR830 needle-hook, latch & yarn-feeder kinematic runs**; preserves **100% backwards compatibility with existing 4.5 mm standard-gauge Scarlet needlebeds** (Brother KR830 / KR838 / KR850 needles).

> ⚠️ **Beta Pre-Release**: All STLs pass watertight manifold validation, 18/18 3D boolean zero-interference audits, and 140/140 hook-to-feeder kinematics simulation, and are ready for physical print testing before promoting to a stable release. **Please print the 3 minimal low-filament test kits (Kit A / B / C) first to verify fit and tolerances on your printer!**

---

### Module Overview, Documentation & Interactive Previews

| Phase / Module | Highlights | STL Folder | Docs & Offline Interactive Viewers |
| :--- | :--- | :--- | :--- |
| **Phase 1 · Bed, Joints & Rear Rail (v1.2)** | Heavy-duty Bowtie H-Keys, Bowtie-to-Legacy hybrid keys, native 20 mm rear dovetail rail on new beds, seam-bridging back covers, anti-snag rounded comb, side-printed support-free M8 table clamps | [`STL/mk3_phase1/`](./STL/mk3_phase1/) | [Phase 1 Design Changes](./docs/phase1_design_changes.md) · [3D Preview (HTML)](./docs/previews/phase1_3d_preview.html) |
| **Phase 2 · MkIII Modular Carriage (v2.6)** | **140/140 Hook/Latch/Feeder-verified W-Cambox**, engraved **Left & Right `A/B/D/E` top-deck needle ruler**, synchronized single 1–10 Archimedean-spiral tension dial + 11× stiffer U-yoke, independent `SLIP` / `TUCK` / `CR` 90° helical cam lifters + `N/H` hold flippers, zero-hardware twin-dovetail fairing, **v2.5 toroidal zero-sharp-turn PLA yarn feeder (1.5 g)**, rear-opening (`+Y`) spiral wire guide mount, dual-choice rear & front-split handles | [`STL/mk3_phase2/`](./STL/mk3_phase2/) | [MkIII Carriage User Manual](./docs/mk3_carriage_manual.md) · [Phase 2 Design Changes](./docs/phase2_design_changes.md) · [3D Preview (HTML)](./docs/previews/phase2_carriage_3d_preview.html) |
| **Phase 3 · Semi-Auto Patterning (v3.7.1)** | **PatternRunner** (4N / 6N / 8N mechanical pattern-copying sled with 7.6× full-throw straight switch tongue, dual spring/rubber-band return, quick-swap pattern cam bars) + **FlexPusher** (zero-hardware snap-in 8N/16N adjustable needle pusher) | [`STL/mk3_phase3/`](./STL/mk3_phase3/) | [Phase 3 Design Changes](./docs/phase3_design_changes.md) · [**2D Butt+Hook/Feeder Kinematics Simulator (HTML)**](./docs/previews/mk3_kinematics_simulator.html) · [3D Preview (HTML)](./docs/previews/phase3_patternrunner_3d_preview.html) |
| **Phase 4 · Rear Ecosystem & Tools (v4.1)** | Drop-on 54 mm quick-clamp rear dock shoe, dual-yarn tension mast (5/16" or 1/4" dowel), **DIGITEN 5-digit magnetic row counter mount** (0.0 mm coaxial alignment with carriage magnet), rear tool storage box, rail end stops & claw weight hangers | [`STL/mk3_phase4/`](./STL/mk3_phase4/) | [Phase 4 Design Changes](./docs/phase4_design_changes.md) · [3D Preview (HTML)](./docs/previews/phase4_rear_accessories_3d_preview.html) |
| **Stretch Goal · Electronic Selection** | Solenoid + Hall-effect 3D-printable electronic patterning architecture plan (plan only, no CAD yet) | — | [Electronic Selection Plan](./docs/stretch_goal_electronic_selection_plan.md) |

> 💡 **Offline Interactive Tools**: All 5 HTML files in [`docs/previews/`](./docs/previews/) (including the **2D butt + hook/latch/feeder kinematics simulator** and **4 pure-Canvas-2D WebGL-free 3D viewers**) work directly in any desktop or mobile browser with zero dependencies.

![PatternRunner v3.7.1 Underside](./docs/images/p3_v10_patternrunner_v371_underside.png)
![Phase 4 Rear Ecosystem](./docs/images/phase4/p4_v2_full_rear_ecosystem.png)

---

### Recommended First Prints: Minimal Calibration & Mechanism Test Kits

Before printing large parts, verify all joints, moving cams, and needle pushing directly on your existing Scarlet beds using these 3 compact support-free kits (full instructions in [`docs/mk3_carriage_manual.md`](./docs/mk3_carriage_manual.md)):
1. **Kit A (Phase 1 & 4 Bed/Rail Fit Coupon, ~18 g)**: [`STL/mk3_phase1/calibrationKit.stl`](./STL/mk3_phase1/calibrationKit.stl)
2. **Kit B (Phase 2 All-in-One Carriage Debug Coupon, ~50–60 g — reuses production cams & v2.5 feeder with zero waste)**: [`STL/mk3_phase2/mk3_test_carriage_all_in_one.stl`](./STL/mk3_phase2/mk3_test_carriage_all_in_one.stl)
3. **Kit C (Phase 3 Rail-Free PatternRunner 4N + FlexPusher 3N Test Kit, ~47 g — reuses production coupler/cam/tongue)**: [`STL/mk3_phase3/mk3_test_patternrunner_4n_open.stl`](./STL/mk3_phase3/mk3_test_patternrunner_4n_open.stl) + [`mk3_test_pr_return_bridge.stl`](./STL/mk3_phase3/mk3_test_pr_return_bridge.stl) + [`mk3_test_flexpusher_3n_kit.stl`](./STL/mk3_phase3/mk3_test_flexpusher_3n_kit.stl)

---

### Hardware & Non-3D-Printed BOM by Module (English)

> **Unified Fastener Standard**: All M3 fasteners use standard **DIN 912 M3 Socket Head Cap Screws (SHCS)** + **DIN 934 M3 Hex Nuts (5.5 mm AF)** seated in captive hex pockets/slots — **zero heat-set inserts required**.

#### 1. Phase 1 · Needlebeds, Back Covers, Sponge Bars, Carriage Rests & M8 Table Clamps
| Item | Specification | Quantity | Purpose |
| :--- | :--- | :---: | :--- |
| **Knitting Needles** | **Brother KR830 / KR838 / KR850** latch-hook needles | 25 per bed (200 for 8-bed setup) | Exact 4.5 mm standard gauge fit |
| **Foam Sponge Strip** | `1/4"–3/8"` wide high-density self-adhesive foam weatherstrip | Full bed length (~1 m for 200 needles) | Cushions and holds needles down under `spongeBar` |
| **M3 × 20 mm SHCS** | DIN 912 | 4 per bed + 8 for clamps | Back cover mounting (4/bed) + Left/Right carriage rests to M8 clamps (4/side) |
| **M3 × 25 mm SHCS** | DIN 912 | 2 per bed | Sponge bar through-bolts to bottom nut traps |
| **M3 Hex Nuts** | DIN 934 | Matching M3 count | Captive underside pockets (existing Scarlet beds can self-tap directly) |
| **M8 Hex Bolt + Nut** | DIN 933 `M8 × 80–100 mm` + DIN 934 M8 nut | 2 sets | Left & Right M8 table C-clamps (with printed knob & swivel pad) |
| **Rear Dock Clamps (Optional)** | `M3 × 16 mm` + DIN 934 M3 nut | 1 set per 20/36 mm shoe; 2 sets per 54 mm splice | Clamps quick-mount rear shoes / seam splices onto 20 mm rear rail |

#### 2. Phase 2 · MkIII Modular Carriage (`v2.5` Zero-Hardware Fairing & Feeder)
| Item | Specification | Quantity | Purpose |
| :--- | :--- | :---: | :--- |
| **M3 × 10 mm SHCS** | DIN 912 | **9** | Front guard cam (3), Stripper plate halves (4), Tension yoke drive-pin steel core (1), Front-center spiral wire yarn guide clamp (1 + optional M3 flat washer) |
| **M3 × 16 mm SHCS** | DIN 912 | **7** | Rear guard cam (3), Either handle option (Rear bridge OR Front-split pair — both use 4× M3×16) |
| **M3 × 20 mm SHCS** | DIN 912 | **5** | Left & Right stitch cams ↔ Tension yoke (4), Central 1–10 Tension Dial pivot (1) |
| **M3 × 25 mm SHCS** | DIN 912 | **4** | `SLIP` & `TUCK` retractable cam steel cores (2), Left & Right `Hold N/H` flipper pivots (2) |
| **M3 Hex Nuts** | DIN 934 | **24** | Captive pockets & side-entry slots (5 sets saved via zero-hardware dovetail Fairing & snap-latch v2.5 Feeder!) |
| **Spiral Steel Wire Yarn Guide** | `Ø1.0–1.4 mm` music/spring wire (bent or store-bought) | 1 | Seats into front-center anti-rotation horseshoe groove (`X=91, Y=-117.5`) |
| **Low-Friction Tape (Recommended)** | `1/4"` (6 mm) **PTFE / UHMW** slick tape | ~0.5 m | Fits `0.25 mm` recesses in carriage guide channels for silky seam crossing |
| **Optional Wear Upgrades** | ① `Ø3 × 12 mm` stainless dowel pins (2); ② `Ø3 × 100 mm` steel rod or M3×100 threaded rod (1) | Optional | ① Stitch cam knock-over apex wear pins; ② Snap-in zero-creep steel spine in Tension Yoke |
| **Counter Magnet (for Phase 4)** | `Ø12 mm` magnet included with DIGITEN counter (or `Ø12×3 mm` neodymium) | 1 | Drops into rear `mk3_magnet_shuttle` (`COUNT / SKIP`) |

#### 3. Phase 3 · PatternRunner (`v3.7.1`) & FlexPusher
| Module | Item | Specification & Quantity | Purpose |
| :--- | :--- | :--- | :--- |
| **FlexPusher (8N / 16N / 3N Test)** | **Zero Hardware** | **0 parts** | 100% 3D-printed compliant snap-in teeth |
| **PatternRunner v3.7.1 (Full)** | DIN 912 M3 + DIN 934 M3 Nuts | `6× M3×16` + `1× M3×10/12` + `7× M3` nuts | Top grip cover (4) + Main pivots `P1/P2` (2) + Coupler-to-Cam-Bar bolt `K1` (1) |
| **PatternRunner (Rail-Free Test Puck)** | DIN 912 M3 + DIN 934 M3 Nuts | `4× M3×16` + `1× M3×10/12` + `5× M3` nuts | Mini return bridge (2) + Main pivots `P1/P2` (2) + `K1` (1) |
| **Return Element (Dual-Mode)** | Extension Spring **OR** Rubber Band | ① Light spring (`OD 4–5 mm × L 15–20 mm`) **or** ② Standard #16/#18 rubber band (1) | Both modes supported natively on cover & mini test bridge |

#### 4. Phase 4 · Rear Accessories (Yarn Mast, DIGITEN Counter Mount, Storage Box & Tools)
| Module | Item | Specification & Quantity | Purpose |
| :--- | :--- | :--- | :--- |
| **54 mm Rear Dock Shoe (per module)** | DIN 912 `M3×16` + DIN 934 M3 nuts | `4× M3×16` + `4× M3` nuts per shoe | 2× wedge rail clamp + 2× accessory lock (3 shoes total for Mast + Counter + Box) |
| **Dual-Color Yarn Mast** | ① Rod; ② M3 hardware; ③ Springs & wear pins; ④ Optional wire arm | ① **`5/16"` (8 mm) or `1/4"` (6.35 mm) wood dowel / aluminum rod** (40–45 cm, Home Depot); ② `2× M3×16` + `2× M3×25` + `4× M3` nuts; ③ `2×` ballpoint pen springs + 2 straightened steel paperclips/wires; ④ Optional K&S `0.047"` (1.2 mm) music wire (or use included 3D-printed PLA arm) | Dual tension discs with metal anti-groove yarn guide pins |
| **DIGITEN Row Counter Mount** | ① Counter unit; ② M3 hardware | ① **DIGITEN 5-Digit LCD Magnetic Counter** (`64×38 mm` bezel, includes `M12` Hall sensor & magnet); ② `2× M3×12` + `2× M3` nuts | Elevated 25° angled display; `M12` probe aligns 0.0 mm coaxially with carriage magnet |
| **Rear Storage Box** | Uses 54 mm dock shoe hardware only | 0 extra parts | Stores FlexPusher, 4N/6N/8N cam bars, spare needles & tools |
| **Rail End Stops & Claw Weights (Optional)** | ① M3 hardware; ② Weights | ① `2× M3×14` + `2× M3` nuts (pair of end stops); ② Home Depot **`1/2"` Fender Washers** (as needed) | Prevents carriage derailment; inexpensive modular fabric weights |

---

## License

This project retains the original **GNU General Public License v3.0 (GPL-3.0)** from Scarlett Sparks's repository. See [`LICENSE`](./LICENSE).
