# 3D打印模块化手摇横机（Flatbed Knitting Machine）MkIII 升级设计方案

> [!IMPORTANT]
> 本方案基于对原版（Scarlet 版）[KnittingMachine](https://github.com/wang-menghong/KnittingMachine) 仓库全部 `.scad`、`.svg` 与 `.stl` 模型的量化逆向分析制定，以**100% 向下兼容已打印的 4.5 mm 标准针距针床（`needlebed_std`，25 针、宽 112.5 mm）**为第一约束，面向 PLA 3D 打印工艺深度优化，并结合北美（美国）易采购标准五金件完成全机模块化升级。

---

## 1. 现状量化诊断（对比原版 Scarlet 设计）

通过解析原版 `params.scad`、各零件 `.scad` 与 72 DPI 的 `.svg` 轮廓，定位到以下核心工程根因：

| 痛点领域 | 原版文件 | 量化根因分析 |
| :--- | :--- | :--- |
| **1. T型连接件极易断裂** | `SCAD/modules/connector.scad`<br>`SCAD/parts/needlebed.scad` | 公头悬臂一体打印在针床右侧：细颈直径 `diam - 3*tol = 2.40 mm`，T形头部厚度仅 `pinWidth/2 - 2*tol = 1.60 mm`（0.4 mm 喷嘴仅 3–4 圈壁厚）；根部无圆角，拼装弯矩与剪切力直接集中在 2.4 mm 细颈处。 |
| **2. 英制金属件混杂与硬编码** | `SCAD/modules/params.scad`<br>`SCAD/modules/carriageScrews.scad`<br>`SCAD/parts/carriageRest.scad` | 混用 `#6-32`（Ø3.45 mm）、`#4-40`（Ø2.79 mm）、`5/16"` 羊眼螺栓及 `HexNut.svg`；多处硬编码（如 `d = 2.8`、`14.491/2`、`boltDiam = 7.8`）。且 `needlebedScrews.scad` 存在同一孔位重复挖孔逻辑冗余。 |
| **3. `tCam` 频繁卡针 & 密度难控** | `SCAD/parts/tCam.scad`<br>`SVG/TCam_mk2.svg`<br>`SVG/BackWall_mk2.svg` | ① **几何不连续与自锁角**：`TCam_mk2.svg` 鼻端 `(29.91, -67.84)` 存在 C0 尖角折点，尾部局部切线倾角高达 **68°**（远超钢针脚在 PLA 槽内滑动的防自锁上限 ~40°）；`BackWall_mk2.svg` 顶推峰同样存在尖角。<br>② **绕单销摆动调节缺陷**：绕 `tPivot` 旋转调密度会同时改变压力角与通道宽度，且左右独立拧螺丝对刻度，极易左右密度不均。<br>③ **Z 向层纹脆弱**：Ø8 mm 塑料枢轴竖向打印且需支撑，易磨损变形。 |
| **4. 机头刚性与耐磨性不足** | `SCAD/parts/backPlate.scad`<br>`SCAD/parts/yarnFeeder.scad`<br>`SCAD/parts/stripperPlate.scad` | ① 背板仅 4 mm 厚且开两大弧槽，按压易弯曲导致 `camClearance = 2 mm` 失真。<br>② PLA 滑槽直接与 PLA 针床导轨层纹对磨，阻力大。<br>③ 喂纱嘴纯 PLA 易被毛线割槽。<br>④ 仅支持平针（B/C 全织、E 停针），无 Hold/Tuck/Slip 织法切换。 |
| **5. 针床后部无扩展接口** | `SCAD/parts/backCover.scad` | 机头扫掠区覆盖 `Y ∈ [-45, 0], Z > 0`；针床背面 `Y = 0` 为空白竖面，无法挂载输线架、计数器或收纳盒。 |

---

## 2. 向下兼容性基线（保护已打印 4.5 mm 针床）

已打印的 `needlebed_std.stl`（25 针 @ 4.5 mm，宽 `112.50 mm`，深 `144.00 mm`，高 `20.00 mm`）关键不可变接口如下：

- **Y 向分区（`Y = 0` 为针床背面，向 `-Y` 为针床前方）**：
  - `BACK_COVER`: `[0, -45]`（下沉台阶深 `3.95 mm`）
  - `OOW_TRACK`（停针 A 位）: `[-45, -53]`
  - `WORKING_TRACK`（工作 B/C/D 位）: `[-53, -95]`
  - `HOLD_TRACK`（休止 E 位）: `[-95, -103]`
  - `SPONGE_BAR`（压针条）: `[-103, -115]`
  - `COMB`（沉降梳齿）: `[-115, -144]`
- **已有螺丝孔位（每块 6 孔）**：
  - X 坐标：`11.25 mm`（距左边界 `13.5 mm`）与 `96.75 mm`（距右边界 `13.5 mm`），跨接缝相邻孔距 **`27.00 mm`**。
  - Y 坐标：后盖后排 `Y = -5 mm`，后盖前排 `Y = -40 mm`，压针条 `Y = -109 mm`。
  - **M3 无损直通兼容**：原 `#4-40` 孔径 `2.79 mm`、沉孔 `Ø5.61 mm`，**标准 DIN 912 M3 内六角圆柱头螺丝（螺纹 Ø3.0 mm，螺头 Ø5.5 mm）可直接自攻拧入已打印旧针床，无需扩孔或重打针床。**
- **导轨位置**：`backRail` 中心 `Y = -22.5 mm`，`frontRail` 中心 `Y = -109.0 mm`，宽 `7.6 mm`、高 `8.0 mm`。

---

## 3. 系统总体模块化架构

```mermaid
flowchart TD
    subgraph ExistingBed["4 块已打印 4.5mm 旧针床 (100 针保留复用)"]
        OldNB["旧 needlebed_std (原 T 槽 + 6x 2.79mm 通孔)"]
        OldRail["可选 legacyRearRailAdapter (同规格 20mm 后轨)"]
        UB["旧床底面跨缝 M3 连桥 (拯救已断 T 销)"]
    end

    subgraph NewBed["4 块新打印 MkIII 针床 (100 针 -> 合计 200 针)"]
        NewNB["新 needlebed_mk3 (原生 20mm 后置双 45° 燕尾轨 + 蝴蝶槽 + 底部 M3 螺母暗槽)"]
        Hyb["平放打印混合过渡键 (Bowtie <-> 旧 T 槽) + 跨缝 M3 后盖"]
    end

    subgraph RearDock["后置模块化扩展系统 (原生 20mm 针床背面承重, Z <= 0 零干涉)"]
        Shoe["两件式快拆夹紧 Accessory Shoe (200 针任意位置后方直扣 + M3 楔块锁死)"]
        Mast["Yarn Mast 输线架 + 双盘张力器 + 挑线臂"]
        Counter["DIGITEN 磁感应计数器支架 + M12 可调探头座"]
        Box["模块化收纳盒 & 移圈针/推针器插架"]
    end

    subgraph CarriageSys["MkIII 机头与半自动选针系统"]
        Car["MkIII 模块化机头 (参数化平滑三角 + 单旋钮直线密度盘 + H/T/S 拨杆)"]
        Beetle["PatternRunner 8 针半自动花样复制器 (4/6/8 针可换周期)"]
        Pusher["8/16 针可编程拨片推针器 (带 C/D 精准推深限位)"]
    end

    OldNB --> Hyb
    NewNB --> Hyb
    OldNB --> UB
    OldNB --> OldRail
    NewNB -->|"原生 20mm 全高燕尾轨"| Shoe
    OldRail -->|"同规格转接轨"| Shoe
    Shoe --> Mast
    Shoe --> Counter
    Shoe --> Box
    Car -->|"内置 Ø12mm 原配磁铁触发"| Counter
    Pusher -->|"1秒设定前 8 针至 C/D 位"| Beetle
    Beetle -->|"纯机械延迟线自传播复制全床"| Car
```

---

## 4. 已确认的硬件选型与美国易采购 BOM 规范

- **紧固件统一标准**：
  - 全机主体统一使用 **M3 内六角圆柱头螺丝（DIN 912）+ DIN 934 普通 M3 六角螺母（内置暗槽）**（`nutStyle = "hex"` 默认，同时保留 `"heatset"` 参数切换）。
  - 桌夹主螺栓统一使用 **M8×80~100 六角头螺栓/全牙螺杆 + DIN 934 M8 螺母（对边 13 mm）** + 配套 3D 打印手拧梅花旋钮。
- **市售磁感应计数器（已按用户提供的 DIGITEN 5 位计数器实测尺寸建模）**：
  - 计数器表头面板外形：**`64 × 38 mm`**
  - 嵌入式开孔机身尺寸：**`61 × 36 mm`**（带侧向金属弹片，可直接卡入 3D 打印开孔面板，零螺丝固定！）
  - 机身前后总深：**`38 mm`**
  - 磁感应接近开关探头：**`M12`（外径 `12 mm`）× 长 `57 mm`**（自带双锁紧螺母，直接穿入打印支架锁死）
  - 触发磁铁：直接使用套装原配 **`Ø12 mm` 强磁铁**（机头背面预留 Ø12 mm 磁铁卡槽 + 计数开关拨片）
- **美国本地易购辅助小件（Amazon US / Home Depot / Lowe's / Ace Hardware 均可轻松买到）**：
  - 常见压缩弹簧（圆珠笔弹簧尺寸，Ø4–5 mm × 15–20 mm）
  - 623ZZ / 608ZZ 微型深沟球轴承、1/4" 或 1/2" PTFE / UHMW 低摩擦滑轨胶带
  - 输线架立杆：标准 `1/4"`（6.35 mm）或 `5/16"`（8 mm）木圆棒/铝杆（Home Depot 现货）+ K&S `0.047"`（1.2 mm）琴钢丝（挑线臂）
  - **喂纱嘴防磨损替代方案（替代美国难买的独立瓷眼）**：采用**快拆式独立打印喂纱内衬**（10 分钟可更换，默认零外购件），同时预留**两种美国极易获取的耐磨升级位**：① 弯曲不锈钢丝/金属回形针过线环；② 廉价钓鱼竿陶瓷导环内芯（Amazon / Walmart 渔具区现货）。

---

## 5. 不同选针机制原理图解与对比（重点说明）

为了直观理解为什么本方案选择 **“可编程拨片推针器 + PatternRunner 8 针机械延迟线复制器 + MkIII 多模式机头”** 组合，下面对比 4 种常见横机选针方式：

### 5.1 四种选针方式的工作流程与结构对比

```mermaid
flowchart LR
    subgraph M1["方案 A：纯手工逐针拨选 (原版 Scarlet)"]
        A1["逐根数针手推 100 根针"] --> A2["主车编织 1 行"]
        A2 -->|"耗时极长、极易数错"| A1
    end

    subgraph M2["方案 B：可编程拨片推针器 (本项目配套工具)"]
        B1["在 8/16 针推针器上拨好花样"] --> B2["沿床宽逐段按压推针"]
        B2 --> B3["适合局部花样/非周期图案/做前8针种子"]
    end

    subgraph M3["方案 C：8 针延迟线复制器 PatternRunner (本项目主力)"]
        C1["用拨片推针器 1 下设定右侧前 8 针 (种子)"] --> C2["推 PatternRunner 从右向左扫过全床 (2秒)"]
        C2 --> C3["全床自动复制为 8 针循环花样"] --> C4["MkIII 机头以 Tuck/Slip/Hold 编织"]
    end

    subgraph M4["方案 D：齿轮齿条 8 键滚筒 / 穿孔卡 (传统金属机)"]
        D1["针床必须内置高精度 4.5mm 齿条"] --> D2["机头齿轮咬合驱动 8 键鼓/读卡器"]
        D2 -->|"多块打印床接缝 ±0.2mm 易跳齿错位"| D3["不兼容已打印旧针床"]
    end
```

### 5.2 核心原理图解：PatternRunner 8 针机械延迟线如何“无齿轮复制全床”？

假设花样为 8 针循环（例如 `1 1 0 1 0 0 1 0`，其中 `1` = 前推至 **C/D 选中位**，`0` = 留在 **B 工作位**）：

```text
移动方向  <=====================  从右向左滑动 PatternRunner  =====================

床面针号:  ...  16  15  14  13  12  11  10   9 |  8   7   6   5   4   3   2   1  (最右侧前 8 针由手工/推针器设定)
初始状态:  ...   B   B   B   B   B   B   B   B |  B   D   B   B   D   B   D   D  <-- 种子花样 [1,1,0,1,0,0,1,0]
                                             ^                                ^
                                             |                                |
                              [前置推针指 Pusher] <====== 36.0mm (8x4.5mm) ======> [后置读取指 Reader]
                              位于 X = n + 8 处         刚性翘板 + 复位弹簧          位于 X = n 处 (检测 C/D 轨道)

工作瞬间拆解：
1. 读取指经过 第 1 针 (D位) ──► 针脚拨动读取指 ──► 翘板摆动 ──► 前置推针指弹出，把 第 9 针 从 B 推到 D！
2. 读取指经过 第 2 针 (D位) ──► 针脚拨动读取指 ──► 翘板摆动 ──► 前置推针指弹出，把 第 10 针 从 B 推到 D！
3. 读取指经过 第 3 针 (B位) ──► 读取指未触碰   ──► 弹簧复位 ──► 前置推针指避让，第 11 针 保持在 B！
   ...
9. 读取指经过 第 9 针 (刚被第1步推到D位！) ──► 再次触发翘板 ──► 自动把 第 17 针 从 B 推到 D！（自传播无限复制！）
   ★ 紧跟在读取指后方的【可选二级斜坡】可顺手把读过的 D 位针继续推到 E 位，直接供主车执行 Hold/Tuck/Slip！
```

### 5.3 四种方式工程指标总览

| 选针机制 | 兼容已打印旧针床 | 抗多床接缝误差 | 100 针选针耗时 | 3D 打印难度 | 最佳适用场景 |
| :--- | :---: | :---: | :---: | :---: | :--- |
| **纯手推选针** | 100% | 无误差 | ~60–120 秒 | 无需打印 | 偶尔局部修改 1–2 针 |
| **可编程 8/16 针拨片推针器** | **100%** | **完全免疫** | ~10–15 秒 | 极低（全平放无支撑） | 设定前 8 针种子、非周期独立图案、起针排针 |
| **PatternRunner 8 针复制器** | **100%** | **完全免疫**（逐针自同步） | **~2 秒** | 低–中（1 根 M3 轴 + 1 弹簧） | 4/6/8/12 针循环提花、集圈、浮线、镂空花样 |
| **齿条滚筒 / 24 针穿孔卡** | 不兼容（需重打全部针床） | 差（接缝易累积错齿） | ~1 秒 | 高（细齿易磨损卡死） | 整体金属压铸商业机（如 Brother KH860） |

> [!TIP]
> **组合威力**：用**可编程 8 针拨片推针器**一键压出最右侧前 8 针（靠山自动精准限位在 C/D 深度）→ 用 **PatternRunner** 2 秒扫完全床复制花样 → 用 **MkIII 机头**（开启 Hold / Tuck / Slip 拨杆）顺滑织出丰富肌理与提花！

---

## 6. 各子系统详细设计摘要

1. **阶段一（v1.2，已完成）：面向“4 旧 + 4 新 = 200 针”的公制化、原生针床后轨、防勾线梳齿与新老 Joint 衔接**
   - `SCAD/modules/hardware.scad`：公制 M3/M8 螺丝、DIN 934 六角螺母暗槽、热熔螺母备选、水滴水平孔、0.2 mm 单层牺牲桥（零支撑沉孔）。
   - `SCAD/parts/needlebed.scad` + `SCAD/modules/rearDock.scad`：
     - **新 MkIII 针床原生改动**：背面一体成形 **20 mm 全高双 45° 燕尾扩展轨（`Y ∈ [0, +10], Z ∈ [-20, 0]`）**（直接落于桌面承重、顶部齐平 `Z = 0` 绝不干涉机头、100% 零支撑）；原生对称 **7.5 mm 低矮蝴蝶键母槽**（针槽下方保留 `5.85 mm` 厚实连续梁保证刚度）；出针口梳齿采用 **R0.75 mm XY 半圆头 + `2.0 mm × 45°` 前顶防勾线斜坡 + 槽口 45° 倒角**；底部 6 孔内置 **DIN 934 M3 六角螺母暗槽 + 0.2 mm 牺牲桥**。
     - **两件式快拆夹紧 Accessory Shoe（`rearAccessoryShoe.scad`）**：针对 200 针宽床体，从后方任意位置直接扣上 + M3 楔块锁死（无需拆搁机板滑入），含双 M3 **后轨跨缝加强卡箍（`rearRailSplice`）**及给 4 块旧床选配的同规格 **后轨转接条（`legacyRearRailAdapter`）**。
   - `SCAD/modules/connector.scad` + `SCAD/parts/connectorKey.scad`（新老 Joint 完整矩阵）：
     - `新 | 新`：平放打印重型 **蝴蝶键（Bowtie H-Key，颈宽 6.5 mm、R1.8 圆角）** + 可选后轨跨缝卡箍。
     - `新(左) | 旧(右)`：平放打印 **混合过渡键（`hybridKey_bowtie_to_legacy`，左半蝴蝶键插新床 / 右半加强 T 销插旧床完好的左母槽）**，连续 XY 纤维抗断且 3 分钟可替换。
     - `旧(左) | 新(右)`：提供 **过渡新针床（`needlebed_mk3_from_legacy.stl`，左旧 T 母槽 + 右新蝴蝶槽）**；若旧床右侧 T 销已断，直接用 **跨缝 M3 后盖 + 底部 M3 连桥（`legacyJoinerBar`）** 穿锁原有 27 mm 孔距！
     - `旧 | 旧`：**跨缝 M3 后盖 + 底部 M3 连桥** 钢螺栓三明治锁死。
   - `SCAD/parts/backCover.scad` + `spongeBar.scad`：后盖回归简洁低矮型（4 旧 + 4 新 8 块床完全通用），支持 `bridge` / `end_left` / `end_right` 错缝跨接。
   - `SCAD/parts/carriageRest.scad` + `clampHead.scad`：45° 拱顶零支撑桌夹槽 + 侧卧打印 M8 桌夹 + M8 万向压头与 6 瓣手拧旋钮。
   - `SCAD/parts/calibrationKit.scad`：20 分钟一次实测原生 20 mm 后轨、两件式快拆滑座、蝴蝶键、混合过渡键（可直接插进你手头的旧床试装！）与 M3 螺母暗槽。
2. **阶段二（v2.3，已完成）：MkIII 机头彻底重构（22 个水密 STL，`STL/mk3_phase2/`）**
   - `SCAD/modules/camCurves.scad`：纯数学参数化平滑曲线三角（压力角 ≤ 38°），经真实接触 2D 物理引擎验证 **Dial 1–10 × PLAIN/SLIP/TUCK/HOLD × 双向 30/30 全通过零卡针**。
   - 独立可更换平放打印三角 + **加强型单旋钮同步直线滑移密度轭（1–10 档棘齿刻度）** + 左右对称 **Hold / Tuck / Slip** 切换拨杆。
   - 一体化刚性喂纱罩（防断优化）+ 机头背面 **`Ø12 mm` 计数器原配磁铁滑槽（`COUNT / SKIP` 一键开关）**。
3. **阶段三（v3.3，已完成）：半自动 8 针选针器（`PatternRunner`）+ 零五金可编程推针器（`FlexPusher`）+ 小号验证套件（16 个水密 STL，`STL/mk3_phase3/`）**
   - `SCAD/parts/patternRunner.scad`：升级为 **单一共享 M3 枢轴 `(83.5, -66.5)`** 4/6/8 针可换摇臂（2D 真实接触物理验证 **24/24 零误差**），同时提供 **橡皮筋版（3 秒顶部快换窗）/ 圆珠笔弹簧版 / 双兼容版** 顶罩。
   - `SCAD/parts/adjustablePusher.scad`：**100% 零金属五金** 8N/16N 推针梳（每槽一体打印 `Ø2.95 mm` 平底微桥轴 + 独立 PLA 悬臂弹性片双 V 槽咔哒锁止 + 捏合卡扣限位挡板）。
   - `SCAD/parts/phase3TestKit.scad`：~22 g PLA / ~45 分钟小号实床验证套件（3N 零五金测试片 + 70 mm 敞开式 4N 摇臂测试架）。
4. **阶段四（v4.1，已完成）：后置模块化扩展套件 + 实用编织工具包（11 个水密 STL，`STL/mk3_phase4/`）**
   - 统一 `54 mm` 水平 45° 快滑后轨鞋（`mk3_rear_dock_mount_shoe_54mm.stl`），全部后置配件桌面平贴承重、零支撑直打。
   - `SCAD/parts/rearYarnMast.scad`：`5/16"` & `1/4"` 双兼容立杆底座 + 双色张力顶头（钢丝耐磨过线柱 + 圆珠笔压簧摩擦盘）+ 琴钢丝/3D打印 PLA 双模式挑线臂。
   - `SCAD/parts/rearRowCounter.scad`：按 DIGITEN `61.4 × 36.4 mm` 精确开孔的高位 `25°` 仰角免螺丝表头罩 + 底部 45° 拱形避让隧道 + 与机头磁铁 `Z = +15.0 mm` 0 偏差对轴的 `M12` 探头座。
   - `SCAD/parts/rearStorageBox.scad`：112 mm 后置收纳盒（圆弧指掏料仓 + `FlexPusher` / 3×摇臂 / 3×工具插位）。
   - `SCAD/parts/castOnTools.scad`：额外实用三件套（25 针互锁起针梳、5 爪织片挂重器、机头防脱轨安全止挡块）。
5. **Stretch Goal（仅架构方案，未建 CAD）：Silver Reed 式机头自包含电子选针系统**
   - 详见 [stretch_goal_electronic_selection_plan.md](docs/stretch_goal_electronic_selection_plan.md)：微型电磁铁轻拨分流舌 + 磁栅/霍尔编码器 + ESP32-S3 Peak-and-Hold PWM（约 `$32` BOM），100% 兼容现有 4 旧 + 4 新针床。
