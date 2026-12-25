# MkIII Modular 3D-Printable Flatbed Knitting Machine (`v3.0.0-beta.3`)

> **语言切换 / Language:** [**中文说明**](#中文) | [**English**](#english)  
> **版本状态 / Status:** `v3.0.0-beta.3`（公测预览版 · 已完成全库 70 个 STL 自动化薄壁/悬浮壳体/布尔干涉地毯式体检与修复：E-Booster 双层法兰、Front Guard 5.4mm 法兰、双色纱嘴双侧全通开口、Magnet Shuttle 单体融合、14 件全包机头最小测试盘，以及后置配件/FlexPusher/锁紧件全量加固 · 待实打验证后转稳定版 / Beta Pre-Release — exhaustive 70-STL thin-wall, floating-shell & 3D boolean audit fixes across all 5 modules）

![MkIII v3.0.0-beta.3 Exhaustive 70-STL QA Plate](./docs/images/v3_beta3_exhaustive_qa_plate.png)

---

<a id="中文"></a>

## 中文

### 项目来源、协作方式与设计理念

本项目（**MkIII**）基于 **[Scarlett Sparks](https://github.com/ScarlettSparks/KnittingMachine)** 的开源 3D 打印手摇横机设计（原版 README 完整保留于 [`docs/README_ScarlettSparks_Original.md`](./docs/README_ScarlettSparks_Original.md)），由 **AI 完成参数化 OpenSCAD 重构与运动学建模**，并由 **人类作者（`@wang-menghong`）全程审核（Audit）、提出实机改装反馈与工程约束**共同迭代而成。

整体重构严格遵循 **DFM（面向制造的设计）** 与 **DFR（面向可靠性与可维修性的设计）** 两大核心原则：
- **面向 PLA/FDM 3D 打印的 DFM**：全部零件 100% **零支撑（Zero-Support）**平印/倒扣打印；全机所有通孔、沉孔、螺母暗槽与耐磨销孔均经过几何孔壁体检（最小壁厚 **`≥ 2.32 mm`**，零悬空柱体）；承力件按受力方向排布连续 XY 打印纤维；悬空孔内置 `0.2 mm` 单层牺牲桥与 `45°` 倒角。
- **面向长期编织的 DFR**：淘汰易断 T 型榫与英制杂项螺丝，全面统一为北美易购的 **公制 DIN 912 M3 内六角螺丝 + DIN 934 六角螺母暗槽** 与 **M8 桌夹螺栓**；凸轮盒完全模块化可单件替换，并已按 Brother KR830 真实针头/针舌/单双色喂纱嘴尺寸完成 `140/140` 全档位运动学校验；**100% 向后兼容用户已打印的 4.5 mm 标准针距 Scarlet 旧针床**（Brother KR830 / KR838 / KR850 织针）。

> ⚠️ **Beta 版提示**：当前版本已完成全部 OpenSCAD 水密检查、全机 3D 布尔 `0.00 mm³` 零干涉校验、PatternRunner `24/24` 与机头 `140/140` 针头/双色喂纱嘴运动学仿真，待完整打印实测验证后转为正式稳定版。**强烈建议先打印下方三组极简测试件（Kit A / B / C）上机调试公差后再打印完整大件！**

---

### 五大模块目录与在线/离线文档总览

| 模块目录 | 版本与核心功能 | STL 数量 | 详细文档 & 交互式预览 |
| :--- | :--- | :---: | :--- |
| [**`STL/needle_bed/`**](./STL/needle_bed/) | **针床与连接体系 (v1.2)**：蝴蝶 H 型强力连接键、新老床过渡键、原生 20 mm 针床背面双 45° 燕尾导轨、跨缝后盖、全前梳防勾圆角、M8 侧卧零支撑桌夹 | 19 | [Phase 1 改动说明](./docs/phase1_design_changes.md) · [3D 预览 (HTML)](./docs/previews/phase1_3d_preview.html) |
| [**`STL/mk3_carriage/`**](./STL/mk3_carriage/) | **MkIII 模块化机头 (v2.7)**：针头/针舌/单双色喂纱嘴全校验 W-Cambox、全凸轮孔壁加厚 (`≥2.35 mm`)、顶面左右 `A/B/D/E` 针位标尺、单旋钮 1–10 同步密度 + 11× 加强 U 型轭、独立 `SLIP`/`TUCK`/`CR` 90° 旋升开关 + `N/H` 翻板、免五金双燕尾导纱罩、**单色 & 双色（提花/添纱）圆环无直角 PLA 快换纱嘴**、朝密度轮后出式螺旋钢丝防转座、双选把手 | 25 | [MkIII 机头使用说明书](./docs/mk3_carriage_manual.md) · [Phase 2 改动说明](./docs/phase2_design_changes.md) · [3D 预览 (HTML)](./docs/previews/phase2_carriage_3d_preview.html) |
| [**`STL/pattern_runner/`**](./STL/pattern_runner/) | **PatternRunner 半自动选针滑块 (v3.8)**：4N / 6N / 8N 半自动花样复制滑块、7.6× 全行程直摆分流舌（**v3.8 修复联动柱 100% 落于实体内、零悬空、`P1/K1/P2` 孔壁 `≥2.32 mm`**）、弹簧/橡皮筋双兼容顶罩、24/24 零误差 | 10 | [Phase 3 改动说明](./docs/phase3_design_changes.md) · [**2D 针头挂线与双色纱嘴仿真 (HTML)**](./docs/previews/mk3_kinematics_simulator.html) · [3D 预览 (HTML)](./docs/previews/phase3_patternrunner_3d_preview.html) |
| [**`STL/flex_pusher/`**](./STL/flex_pusher/) | **FlexPusher 免五金可调推针器**：8N / 16N 零五金弹性卡扣推针器，齿片快拆免螺丝 | 6 | [Phase 3 改动说明](./docs/phase3_design_changes.md) |
| [**`STL/accessories/`**](./STL/accessories/) | **后置扩展生态 (v4.1)**：54 mm 后轨快拆鞋、双色张力导纱架（Yarn Mast）、DIGITEN 5 位磁感应行计数器支架（与机头磁铁 0.0 mm 同轴）、后置收纳盒、机头防脱轨止挡与织片挂重爪（*注：3D 打印起针梳已搁置并移出 STL*） | 10 | [Phase 4 改动说明](./docs/phase4_design_changes.md) · [3D 预览 (HTML)](./docs/previews/phase4_rear_accessories_3d_preview.html) |
| **Stretch Goal** | 电磁铁（Solenoid）+ 霍尔传感器电子选针架构路线图（规划文档） | — | [电子选针规划方案](./docs/stretch_goal_electronic_selection_plan.md) |

> 💡 **查看离线交互文件**：[`docs/previews/`](./docs/previews/) 中的 5 个独立 HTML 文件（含默认直达 **4× 放大针头/针舌与单双色喂纱嘴实时动画**的 2D 仿真器，以及 4 套**纯 Canvas 2D 免 WebGL 3D 预览**）下载后用手机或电脑浏览器双击即可运行。

![PatternRunner v3.8 Zero-Overhang Switch Tongue & Thickened Hubs](./docs/images/p3_v11_patternrunner_v38_fixed_tongue.png)

---

### 3D 打印件 BOM 清单与切片打印建议（中文）

> **通用切片基准设置（适用全机全部 70 个 STL）**：
> - **材料**：PLA / PLA+（或 PETG；机头凸轮/滑块优先选低摩擦顺滑 PLA+）
> - **喷嘴 / 层高**：`0.4 mm` 喷嘴 / **`0.20 mm` 层高**（极细文字/小齿件可用 `0.16 mm`）
> - **支撑（Supports）**：**全部关闭（`0` 支撑）**！每个 STL 均已按最佳受力与零悬垂方向放平（`Z0 = 0.00`）
> - **三档强度预设**：
>   - **`★ 100% 实心 / 5 墙`**：所有承受推针冲击、剪切力或螺纹咬合的核心运动/连接件（必开 100% 实心防断层！）
>   - **`◆ 25–30% 螺旋填充 / 4 墙`**：针床、机头底盘、导纱罩、把手、底座等主结构件（刚度高且不易翘边）
>   - **`○ 15–20% 螺旋填充 / 3 墙`**：收纳盒与低耗材调试测试件

#### 1. `STL/needle_bed/` — 针床与连接体系（以 200 针 = 4 旧 Scarlet + 4 新 MkIII 混拼为例）
| STL 文件 | 归属用途 | 建议打印数量 | 约耗材(单件) | 打印设置建议 | 备注 |
| :--- | :--- | :---: | :---: | :--- | :--- |
| `calibrationKit.stl` | **Kit A 最小公差校验件** | 1 | ~22 g | `○ 20% / 3 墙` | 打印大件前必打：测蝴蝶键、旧床过渡键与后轨鞋 |
| `needlebed_mk3_bowtie.stl` | 新 MkIII 针床（双蝴蝶槽+原生后轨） | 3（纯新床打 8） | ~165 g | `◆ 25% Gyroid / 4 墙` | 25 针/块；底面直接朝热床平印 |
| `needlebed_mk3_from_legacy.stl` | 新老过渡针床（左旧母槽 / 右蝴蝶槽） | 1（混拼用） | ~165 g | `◆ 25% Gyroid / 4 墙` | 接在旧 Scarlet 床右侧，无缝过渡到新床 |
| `bowtieKey_set6.stl` | 蝴蝶 H 型连接键（6 件一盘） | 1–2 盘 | ~9.5 g/盘 | **`★ 100% / 5 墙`** | 每条新\|新接缝用 2 颗；平放 XY 连续纤维 |
| `hybridKey_set2.stl` | 新老混合过渡键（2 件一盘） | 1 盘（按需） | ~2.0 g/盘 | **`★ 100% / 5 墙`** | 用于新床/新左搁机板接旧 Scarlet 床左侧 |
| `legacyJoinerBar.stl` | 旧床跨缝底加固条 | 按旧缝数 | ~13.7 g | **`★ 100% / 5 墙`** | 配合跨缝后盖抢救已断 T 销的旧床接缝 |
| `backCover_std_m3.stl` | 标准 M3 后盖（覆盖单床） | 1–4 | ~16 g | `◆ 25% / 4 墙` | 单床不跨缝位置使用 |
| `backCover_bridge_m3.stl` | 跨缝加强 M3 后盖 | 7（200 针） | ~16 g | `◆ 30% / 4 墙` | 跨接相邻两块针床接缝，大幅提升整机刚度 |
| `backCover_endL_m3.stl` / `endR_m3.stl` | 左/右末端半幅后盖 | 各 1 | ~8 g | `◆ 25% / 4 墙` | 配合跨缝后盖补齐左右两端 |
| `spongeBar_std_m3.stl` | M3 压针条 | 8（每床 1） | ~6 g | `◆ 30% / 4 墙` | 底面贴 1/4"–3/8" 高密度背胶海绵条 |
| `legacyRearRailAdapter.stl` | 旧床加装 20 mm 后导轨条 | 1–4（旧床按需） | ~14 g | `◆ 30% / 4 墙` | 给已有旧 Scarlet 床升级与新床等高的后导轨 |
| `rearRailSplice_print.stl` | 54 mm 后轨跨缝加强夹 | 按需（1–2） | ~13 g | `◆ 30% / 4 墙` | 可选：将相邻后导轨锁死成整体 |
| `carriageRest_L_bowtie.stl` | 左搁机板（蝴蝶槽版） | 1 | ~240 g | `◆ 25% / 4 墙` | 与左端新床用蝴蝶键连接（接旧床左端用混合键） |
| `carriageRest_R_bowtie.stl` / `R_legacy.stl` | 右搁机板（二选一） | 1 | ~240 g | `◆ 25% / 4 墙` | 右端为新床选 `bowtie`；右端为旧床选 `legacy` |
| `tableClamp_m8_print.stl` | M8 侧卧重型桌夹本体 | 2 | ~65 g | **`★ 50–100% / 5 墙`** | 侧卧平印，受力沿 XY 连续纤维绝不断裂 |
| `clampHead_m8_knob.stl` + `clampHead_m8_pad.stl` | M8 桌夹手拧旋钮 + 万向压头 | 各 2 | ~24 g + 9 g | **`★ 100% / 5 墙`** | 套在标准 M8 六角螺栓两端 |

#### 2. `STL/mk3_carriage/` — MkIII 模块化机头（v2.7，含单色 & 双色喂纱嘴）
| STL 文件 | 归属用途 | 建议打印数量 | 约耗材(单件) | 打印设置建议 | 备注 |
| :--- | :--- | :---: | :---: | :--- | :--- |
| `mk3_test_carriage_all_in_one.stl` | **Kit B 机头迷你调试套** | 1（先打调试） | ~55 g | `○ 20% / 3 墙` | **14 件全包一盘打**（底座/纱罩/迷你连杆/前后护板切片 + 9 个可复用的正式密度推针片/拨杆/密度轮/磁铁滑块/纱嘴） |
| `mk3_carriage_chassis.stl` | 机头 8 mm 加厚底盘（含 A/B/D/E 标尺） | 1 | ~140 g | `◆ 25–30% Gyroid / 4 墙` | 顶面朝下倒扣平印（`0` 支撑） |
| `mk3_yarn_carrier_fairing.stl` | 免五金双燕尾导纱罩（含卡扣） | 1 | ~45 g | `◆ 30% / 4 墙` | 前平面朝下平印，双弹性卡扣免螺丝快拆 |
| `mk3_cam_kit_plate.stl` | **全套模块化凸轮一盘印**（14 件全含） | **1 盘** | **~79.5 g** | **`★ 100% / 5 墙`** | **推荐直接打此一盘！** 下方 12 个单件供日后磨损单换 |
| `mk3_cam_stitch_left/right.stl` · `rear_guard` · `front_guard` · `raising_upper/lower` · `lift_cam_lever_S/T` · `lift_cap` · `hold_flipper_left/right` · `hold_lever` | 单件替换凸轮/拨杆（已含在 `cam_kit_plate` 中） | 仅损坏替换时单打 | 0.7–29.7 g | **`★ 100% / 5 墙`** | 磨损 2 分钟即可单件打印更换，无需重打机头 |
| `mk3_tension_yoke.stl` | 11× 加强 U 型同步密度连杆轭 | 1 | ~22.1 g | **`★ 100% / 5 墙`** | 必须 100% 实心保刚度（背面可卡入 Ø3×100 钢棒） |
| `mk3_tension_dial.stl` | 1–10 阿基米德螺旋密度旋钮 | 1 | ~14 g | `◆ 30% / 4 墙` | 数字面朝下倒扣平印 |
| `mk3_stripper_left.stl` + `mk3_stripper_right.stl` | 左/右防勾脱圈压片 | 各 1 | ~15.0 g | **`★ 100% / 5 墙`** | 鼻面朝下立印（`0` 支撑），表面越顺滑越好 |
| `mk3_yarn_feeder_insert.stl` | **单色圆环无直角 PLA 快换纱嘴**（主用） | 1–2 | ~2.7 g | **`★ 100% / 5 墙`** | `0.16 mm` 层高更丝滑！顶面朝下倒扣平印 |
| `mk3_yarn_feeder_dual_color.stl` | **双色（提花/添纱）圆环快换纱嘴**（v2.7 新！） | 1（可选） | ~3.4 g | **`★ 100% / 5 墙`** | Port A(`-155.1`) + Port B(`-163.0`) 全高隔墙不缠线，1 秒快换 |
| `mk3_carriage_handle_rear.stl` **或** `handle_front_split.stl` | 后置高拱把手 **或** 前置分体双把手（二选一） | 任选 1 | ~22 g / 14 g | `◆ 35% / 4 墙` | 均已侧卧平印，避让前端螺旋钢丝导纱器 |
| `mk3_magnet_shuttle.stl` | 背面 DIGITEN Ø12 磁铁滑块 | 1 | ~1.3 g | **`★ 100% / 5 墙`** | 实现计数 / 跳过行一键切换 |

#### 3. `STL/pattern_runner/` — PatternRunner v3.8 半自动选针滑块
| STL 文件 | 归属用途 | 建议打印数量 | 约耗材(单件) | 打印设置建议 | 备注 |
| :--- | :--- | :---: | :---: | :--- | :--- |
| `mk3_test_patternrunner_4n_open.stl` + `mk3_test_pr_return_bridge.stl` | **Kit C 无导轨迷你选针验证块** | 各 1（先打调试） | ~32 g + 4 g | `○ 20% / 3 墙` | 装正式直舌+联轴臂+4N条直接上旧床试推 |
| `mk3_patternrunner_body.stl` | 巡花滑块主底盘 | 1 | ~92 g | `◆ 25–30% / 4 墙` | 顶面朝下倒扣平印 |
| `mk3_patternrunner_grip_cover_dual.stl` | 双模（橡皮筋+弹簧兼容）零支撑掌托罩 | 1 | ~75 g | `◆ 20–25% / 4 墙` | 一罩同时兼容圆珠笔拉簧与普通橡皮筋 |
| `mk3_patternrunner_switch_tongue.stl` | 模组 2 · 全行程直摆分流舌（v3.8 零悬空！） | 1（常驻） | ~1.6 g | **`★ 100% / 5 墙`** | `0.16–0.20 mm`，v3.8 联动柱 100% 落于实体内 |
| `mk3_patternrunner_coupler_arm.stl` | 模组 1A · 上层 U 叉联轴臂（v3.8 加厚壁） | 1（常驻） | ~5.2 g | **`★ 100% / 5 墙`** | 顶面朝下平印，换花循环无需拆此件 |
| `mk3_patternrunner_cam_bar_4n/6n/8n.stl` | 模组 1B · 4N / 6N / 8N 可换读针花样尺 | 按需（推荐 8N） | ~5.6–6.3 g | **`★ 100% / 5 墙`** | 纯平 9 mm 实心条，松 2 颗底部 M3 即可快换循环 |
| `mk3_patternrunner_e_booster.stl` | D→E 休止位推升增压块（可选） | 1（可选） | ~2.6 g | **`★ 100% / 5 墙`** | 需要将选出针再推至 E 位休止编织时安装 |

#### 4. `STL/flex_pusher/` — FlexPusher 免五金弹性卡扣推针器
| STL 文件 | 归属用途 | 建议打印数量 | 约耗材(单件) | 打印设置建议 | 备注 |
| :--- | :--- | :---: | :---: | :--- | :--- |
| `mk3_test_flexpusher_3n_kit.stl` | **Kit C 3 针迷你卡扣测试件** | 1（先打调试） | ~6 g | **`★ 100% / 4 墙`** | 先验证卡扣松紧度 |
| `mk3_flexpusher_8n_spine.stl` + `8n_depth_stop.stl` | 8 针版推针器主体 + 限深挡块 | 各 1 | ~14 g + 3 g | `◆ 30% / 4 墙` | 日常配合 PatternRunner 摆首组 8 针种子神器 |
| `mk3_flexpusher_16n_spine.stl` + `16n_depth_stop.stl` | 16 针加宽版主体 + 限深挡块（可选） | 各 1 | ~24 g + 5 g | `◆ 30% / 4 墙` | 适合宽幅手动挑花 |
| `mk3_flexpusher_teeth_set8.stl` | 弹性卡扣推针齿片（8 片一盘） | 1 盘(8N) / 2 盘(16N) | ~4.3 g/盘 | **`★ 100% / 5 墙`** | 侧躺平印，柔性卡爪不断裂 |

#### 5. `STL/accessories/` — 后置扩展配件（输线架、计数器、收纳盒、止挡与挂重爪）
| STL 文件 | 归属用途 | 建议打印数量 | 约耗材(单件) | 打印设置建议 | 备注 |
| :--- | :--- | :---: | :---: | :--- | :--- |
| `mk3_rear_dock_mount_shoe_54mm.stl` | 54 mm 通用后轨快拆夹紧底座 | **3**（每后置模块 1 套） | ~15 g | `◆ 35% / 4 墙` | 导纱架 + 计数器 + 收纳盒通用同款底座 |
| `mk3_yarn_mast_base.stl` + `mast_head.stl` | 双色输线架立杆底座 + 双张力顶座 | 各 1 | ~30 g + 15 g | `◆ 35% / 4 墙` | 适配 5/16"(8 mm) 或 1/4"(6.35 mm) 圆棒 |
| `mk3_yarn_mast_tension_kit.stl` | 张力盘 + 旋钮 + 衬套套件（一盘） | 1 盘 | ~7.6 g | **`★ 100% / 5 墙`** | 含双色全部张力调节小件 |
| `mk3_yarn_mast_pla_arm.stl` | 可打印 PLA 弹性挑线臂（备选） | 2（不买琴钢丝时） | ~1.5 g | **`★ 100% / 5 墙`** | 替代 K&S 1.2 mm 琴钢丝的纯打印方案 |
| `mk3_digiten_counter_base.stl` + `bezel_hood.stl` | DIGITEN 5 位磁感应行计数器支架 + 遮光罩 | 各 1 | ~45 g + 22 g | `◆ 25% / 4 墙` | 25° 仰角，M12 探头孔与机头磁铁 0.0 mm 同轴 |
| `mk3_rear_storage_box.stl` | 后置工具与花样尺收纳盒 | 1 | ~55 g | `○ 15–20% / 3 墙` | 收纳 FlexPusher、4N/6N/8N 花样尺与备用针 |
| `mk3_carriage_end_stops_pair.stl` | 针床左右防脱轨安全止挡（一对） | 1 盘 | ~9.9 g | **`★ 100% / 5 墙`** | 防止推机头过头掉针 |
| `mk3_claw_weight_hangers_x2.stl` | 织片挂重爪（一对，挂 1/2" 大钢垫片） | 1–2 盘 | ~8.6 g | **`★ 100% / 5 墙`** | 平印，XY 纤维贯通挂钩 |

---

### 各模块五金件与非 3D 打印件 BOM 清单（中文）

> **统一螺丝标准**：全机所有 M3 紧固件均采用标准 **DIN 912 M3 内六角圆柱头螺丝（SHCS）** + **DIN 934 M3 六角螺母（对边 5.5 mm）**，全部内置六角暗槽/侧插槽，**零热熔螺母**。

#### 1. 针床、压针条、搁机板与 M8 桌夹
| 零件 / 耗材 | 规格 | 数量 | 用途说明 |
| :--- | :--- | :---: | :--- |
| **横机织针** | Brother **KR830 / KR838 / KR850** 专用织针 | 每块针床 25 根（200 针需 200 根） | 必须选用 Brother 4.5 mm 针距对应型号 |
| **背胶海绵压针条** | `1/4"–3/8"` 宽高密度背胶防撞海绵条 | 与总针床等长（200 针约 1 m） | 贴于 `spongeBar` 底面压稳织针 |
| **M3 × 20 mm 螺丝** | DIN 912 内六角 | 每块针床 4 颗 + 桌夹 8 颗 | 后盖固定（每床 4 颗）+ 左右搁机板锁 M8 桌夹（各 4 颗） |
| **M3 × 25 mm 螺丝** | DIN 912 内六角 | 每块针床 2 颗 | 压针条（Sponge Bar）贯通锁紧 |
| **M3 六角螺母** | DIN 934 | 与以上 M3 螺丝等量 | 放入针床底面及桌夹六角暗槽（旧 Scarlet 床可直接自攻） |
| **M8 六角螺栓 + 螺母** | DIN 933 `M8 × 80–100 mm` + DIN 934 M8 螺母 | 各 2 套 | 左右 M8 桌夹夹紧桌面（配打印手拧旋钮与万向压头） |

#### 2. MkIII 模块化机头（v2.7 免五金双燕尾版）
| 零件 / 耗材 | 规格 | 数量 | 用途说明 |
| :--- | :--- | :---: | :--- |
| **M3 × 10 mm 螺丝** | DIN 912 内六角 | **9 颗** | 前防脱导壁（3）、左右脱圈板（4）、同步轭传动销加强芯（1）、前端螺旋钢丝导纱器压紧（1，可加 1 片 M3 平垫片） |
| **M3 × 16 mm 螺丝** | DIN 912 内六角 | **7 颗** | 后防脱导壁（3）、任选一版把手（后置高拱把 或 前置分体双把，均用 4 颗） |
| **M3 × 20 mm 螺丝** | DIN 912 内六角 | **5 颗** | 左右线性针距凸轮 ↔ 同步连杆轭（4）、中央 1–10 密度旋钮中心轴（1） |
| **M3 × 25 mm 螺丝** | DIN 912 内六角 | **4 颗** | `SLIP` / `TUCK` 举针门钢芯（2）、左右 `Hold N/H` 翻板转轴（2，v2.7 改为顶面穿入直攻 12.8 mm 深加厚 Boss！） |
| **M3 六角螺母** | DIN 934 | **22 颗** | 全部暗槽 / 侧插槽装入（免五金双燕尾纱罩与卡舌纱嘴省 5 组，v2.7 休止翻板顶攻再省 2 颗！） |
| **螺旋钢丝导纱器** | `Ø1.0–1.4 mm` 琴钢丝/弹簧钢丝自弯或现成件 | 1 个 | 卡入底盘前端正中后出式（`+Y`）防转马蹄槽，**开口朝向密度轮**，单颗 M3×10 压紧 |
| **顺滑胶带（强烈推荐）** | `1/4"`（6 mm）宽 **PTFE / UHMW** 顺滑胶带 | ~0.5 m | 贴入机头前后导轨 `0.25 mm` 让位槽，跨针床接缝极顺滑 |
| **增寿加强件（可选）** | ① `Ø3 × 12 mm` 不锈钢销（2 颗）；② `Ø3 × 100 mm` 钢棒或 M3×100 螺杆（1 根） | 按需 | ① 插入针距凸轮脱圈顶点耐磨孔；② 卡入同步轭背面零蠕变钢芯槽 |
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

**MkIII** is an extensive modular overhaul built upon **[Scarlett Sparks](https://github.com/ScarlettSparks/KnittingMachine)**'s open-source 3D-printable flatbed knitting machine (the complete original upstream README is preserved at [`docs/README_ScarlettSparks_Original.md`](./docs/README_ScarlettSparks_Original.md)).

This version was **iteratively redesigned in parametric OpenSCAD by AI** and **continuously audited, directed, and refined by a human maker (`@wang-menghong`)** using real-world MkII knitting experience, with strict focus on **DFM (Design for Manufacturing)** and **DFR (Design for Reliability & Repairability)**:
- **DFM (FDM PLA Optimization)**: 100% **support-free** print orientations across all 70 active STLs; full repo-wide hole-to-edge wall audit (**`≥ 2.32 mm`** solid walls around every M3 counterbore, nut pocket & wear pin, zero overhanging bosses); continuous in-plane XY filament paths along load-bearing parts; `0.2 mm` single-layer sacrificial bridges and `45°` chamfers.
- **DFR (Reliability, Modularity & Backwards Compatibility)**: Unified **metric DIN 912 M3 SHCS + captive DIN 934 hex nuts** and **M8 table clamps**; pure-math smooth cams validated across **140/140 exact Brother KR830 hook, latch & single/dual-color feeder kinematics**; **100% backwards compatible with existing 4.5 mm standard-gauge Scarlet needlebeds** (Brother KR830 / KR838 / KR850 needles).

> ⚠️ **Beta Pre-Release**: All 70 STLs are reorganized into 5 clean module folders, verified watertight with `0.00 mm³` 3D boolean clearance, `24/24` PatternRunner v3.8 and `140/140` Carriage v2.7 hook/feeder kinematics PASS, and are ready for physical print testing before stable release. **Print the 3 compact test kits (Kit A / B / C) first!**

---

### 5 Clean STL Module Folders & Interactive Offline Previews

| Folder | Module & Highlights | STLs | Docs & Offline Viewers |
| :--- | :--- | :---: | :--- |
| [**`STL/needle_bed/`**](./STL/needle_bed/) | **Needle Bed & Joints (v1.2)**: Bowtie H-Keys, Bowtie-to-Legacy hybrid keys, native 20 mm rear dovetail rail, seam-bridging back covers, anti-snag comb, side-printed M8 table clamps | 19 | [Phase 1 Changes](./docs/phase1_design_changes.md) · [3D Preview (HTML)](./docs/previews/phase1_3d_preview.html) |
| [**`STL/mk3_carriage/`**](./STL/mk3_carriage/) | **MkIII Carriage (v2.7)**: 140/140 Hook/Latch/Feeder-verified W-Cambox, hardened `≥2.35 mm` hole walls, top-deck `A/B/D/E` needle ruler, 1–10 Archimedean tension dial + 11× U-yoke, `SLIP`/`TUCK`/`CR` 90° lifters + `N/H` flippers, zero-hardware twin-dovetail fairing, **Single & Dual-Color (Fair-Isle/Plating) toroidal PLA feeders**, rear-opening (`+Y`) wire guide, dual-choice handles | 25 | [Carriage User Manual](./docs/mk3_carriage_manual.md) · [Phase 2 Changes](./docs/phase2_design_changes.md) · [3D Preview (HTML)](./docs/previews/phase2_carriage_3d_preview.html) |
| [**`STL/pattern_runner/`**](./STL/pattern_runner/) | **PatternRunner (v3.8)**: 4N / 6N / 8N mechanical pattern-copying sled with 7.6× full-throw straight switch tongue (**v3.8 zero-overhang coupler pin & `≥2.32 mm` hub walls**), dual spring/rubber-band cover, 24/24 PASS | 10 | [Phase 3 Changes](./docs/phase3_design_changes.md) · [**2D Hook & Dual-Color Feeder Simulator (HTML)**](./docs/previews/mk3_kinematics_simulator.html) · [3D Preview (HTML)](./docs/previews/phase3_patternrunner_3d_preview.html) |
| [**`STL/flex_pusher/`**](./STL/flex_pusher/) | **FlexPusher**: Zero-hardware snap-in 8N / 16N adjustable manual pattern pusher | 6 | [Phase 3 Changes](./docs/phase3_design_changes.md) |
| [**`STL/accessories/`**](./STL/accessories/) | **Rear Ecosystem (v4.1)**: 54 mm quick-clamp rear dock shoe, dual-color Yarn Mast, DIGITEN 5-digit magnetic row counter mount, rear storage box, rail end stops & claw weight hangers (*cast-on comb shelved*) | 10 | [Phase 4 Changes](./docs/phase4_design_changes.md) · [3D Preview (HTML)](./docs/previews/phase4_rear_accessories_3d_preview.html) |
| **Stretch Goal** | Solenoid + Hall-effect 3D-printable electronic patterning plan (architecture only) | — | [Electronic Selection Plan](./docs/stretch_goal_electronic_selection_plan.md) |

---

### 3D-Printed Parts BOM & Recommended Slicer Settings (English)

> **Global Print Baseline (All 70 STLs)**: **PLA / PLA+**, `0.4 mm` nozzle, **`0.20 mm` layer height** (`0.16 mm` optional for yarn feeders & small gears), **ZERO Supports (`0` supports everywhere)** — every STL is pre-oriented flat for optimal fiber strength.
> - **`★ 100% Infill / 5 Walls`**: All cams, connectors, moving linkages, yarn feeders, stripper plates, FlexPusher teeth, clamps.
> - **`◆ 25–30% Gyroid / 4 Walls`**: Needle beds, carriage chassis, fairing, handles, dial, PatternRunner body/cover, rear dock & mast mounts.
> - **`○ 15–20% Gyroid / 3 Walls`**: Storage box and minimal fit/debug test coupons.

| Module Folder | STL Files (Required / Optional / Test Kit) | Qty | ~PLA (ea) | Recommended Slicer Profile |
| :--- | :--- | :---: | :---: | :--- |
| **`STL/needle_bed/`** | `calibrationKit.stl` *(Kit A — print first!)* | 1 | ~22 g | `○ 20% / 3 walls` |
| **`STL/needle_bed/`** | `needlebed_mk3_bowtie.stl` (3 for 4+4 hybrid, 8 for all-new) · `needlebed_mk3_from_legacy.stl` (1 for Old\|New seam) | 4–8 total | ~165 g | `◆ 25% Gyroid / 4 walls` |
| **`STL/needle_bed/`** | `bowtieKey_set6.stl` (1–2 plates) · `hybridKey_set2.stl` (1 plate) · `legacyJoinerBar.stl` (per old seam) | as needed | 2–14 g | **`★ 100% / 5 walls`** |
| **`STL/needle_bed/`** | `backCover_bridge_m3.stl` (7) · `backCover_std_m3.stl` (opt) · `endL/endR_m3.stl` (1 ea) · `spongeBar_std_m3.stl` (8) | 1 set | 6–16 g | `◆ 25–30% / 4 walls` |
| **`STL/needle_bed/`** | `legacyRearRailAdapter.stl` (per old bed) · `rearRailSplice_print.stl` (opt) | as needed | 13–14 g | `◆ 30% / 4 walls` |
| **`STL/needle_bed/`** | `carriageRest_L_bowtie.stl` (1) · `carriageRest_R_bowtie.stl` **or** `R_legacy.stl` (1) | 2 | ~240 g | `◆ 25% / 4 walls` |
| **`STL/needle_bed/`** | `tableClamp_m8_print.stl` (2) · `clampHead_m8_knob.stl` (2) · `clampHead_m8_pad.stl` (2) | 2 sets | 65 / 24 / 9 g | **`★ 50–100% / 5 walls`** |
| **`STL/mk3_carriage/`** | `mk3_test_carriage_all_in_one.stl` *(Kit B — complete 14-part single plate incl. all cams, levers, dial, shuttle & feeder!)* | 1 | ~55 g | `○ 20% / 3 walls` |
| **`STL/mk3_carriage/`** | `mk3_carriage_chassis.stl` (1) · `mk3_yarn_carrier_fairing.stl` (1) · `mk3_tension_dial.stl` (1) | 1 ea | 140 / 45 / 14 g | `◆ 25–30% Gyroid / 4 walls` |
| **`STL/mk3_carriage/`** | **`mk3_cam_kit_plate.stl`** *(all 14 modular cams on 1 plate! Individual `mk3_cam_*` / `mk3_lift_*` / `mk3_hold_*` STLs provided for 2-min single-part replacement)* | **1 plate** | **~79.5 g** | **`★ 100% / 5 walls`** |
| **`STL/mk3_carriage/`** | `mk3_tension_yoke.stl` (1) · `mk3_stripper_left/right.stl` (1 ea) · `mk3_magnet_shuttle.stl` (1) | 1 set | 22 / 15 / 1.3 g | **`★ 100% / 5 walls`** |
| **`STL/mk3_carriage/`** | `mk3_yarn_feeder_insert.stl` *(Single-Color, 1–2)* · **`mk3_yarn_feeder_dual_color.stl`** *(Dual-Color Fair-Isle/Plating, opt)* | 1–2 | 2.7 / 3.4 g | **`★ 100% / 5 walls`** *(0.16 mm)* |
| **`STL/mk3_carriage/`** | `mk3_carriage_handle_rear.stl` **or** `mk3_carriage_handle_front_split.stl` *(choose Option A or B)* | 1 | 22 / 14 g | `◆ 35% / 4 walls` |
| **`STL/pattern_runner/`** | `mk3_test_patternrunner_4n_open.stl` + `mk3_test_pr_return_bridge.stl` *(Kit C — rail-free test!)* | 1 ea | 32 / 4 g | `○ 20% / 3 walls` |
| **`STL/pattern_runner/`** | `mk3_patternrunner_body.stl` (1) · `mk3_patternrunner_grip_cover_dual.stl` (1, fits both band & spring) | 1 ea | 92 / 75 g | `◆ 25–30% / 4 walls` |
| **`STL/pattern_runner/`** | `mk3_patternrunner_switch_tongue.stl` (1) · `coupler_arm.stl` (1) · `cam_bar_4n/6n/8n.stl` (as needed) · `e_booster.stl` (opt) | 1 set | 1.6–6.3 g | **`★ 100% / 5 walls`** |
| **`STL/flex_pusher/`** | `mk3_test_flexpusher_3n_kit.stl` *(Kit C test)* · `8n` or `16n_spine` + `depth_stop` · `teeth_set8.stl` (1–2 plates) | 1 set | 4.3–24 g | Spine `◆ 30%` / Teeth **`★ 100%`** |
| **`STL/accessories/`** | `mk3_rear_dock_mount_shoe_54mm.stl` (3) · `yarn_mast_base/head` · `digiten_counter_base/bezel_hood` | 1 set | 15–45 g | `◆ 25–35% / 4 walls` |
| **`STL/accessories/`** | `mk3_yarn_mast_tension_kit.stl` (1) · `yarn_mast_pla_arm.stl` (2 opt) · `carriage_end_stops_pair.stl` (1) · `claw_weight_hangers_x2.stl` (1–2) | 1 set | 1.5–10 g | **`★ 100% / 5 walls`** |
| **`STL/accessories/`** | `mk3_rear_storage_box.stl` (1) | 1 | ~55 g | `○ 15–20% / 3 walls` |

---

### Hardware & Non-3D-Printed BOM by Module (English)

> **Unified Fastener Standard**: All M3 fasteners use standard **DIN 912 M3 SHCS** + **DIN 934 M3 Hex Nuts (5.5 mm AF)** — **zero heat-set inserts**.

- **Needle Bed & M8 Clamps**: Brother **KR830/KR838/KR850** needles (25/bed); `1/4"–3/8"` high-density self-adhesive foam strip; `4× M3×20` + `2× M3×25` + `6× M3` nuts per bed; `8× M3×20` + `8× M3` nuts + `2× M8×80–100` hex bolts & M8 nuts for Left/Right table clamps.
- **MkIII Carriage (`v2.7`)**: `9× M3×10`, `7× M3×16`, `5× M3×20`, `4× M3×25` SHCS + **`22×` DIN 934 M3 hex nuts** (Hold flippers now top-thread directly into reinforced `Ø8.4 mm` bosses!); `1×` `Ø1.0–1.4 mm` spiral steel wire yarn guide (open mouth facing `+Y` Tension Dial); `~0.5 m` of `1/4"` **PTFE/UHMW** slick tape; optional `2× Ø3×12 mm` stainless wear pins + `1× Ø3×100 mm` steel rod for Tension Yoke; `1× Ø12 mm` magnet for DIGITEN counter.
- **PatternRunner (`v3.8`) & FlexPusher**: FlexPusher = **0 hardware**. PatternRunner full = `6× M3×16` + `1× M3×10/12` + `7× M3` nuts + `1×` ballpoint pen spring (`OD 4–5 × L 15–20 mm`) **OR** `1×` #16/#18 rubber band. (Rail-free test puck uses `4× M3×16` + `1× M3×10/12` + `5× M3` nuts.)
- **Rear Accessories**: Each 54 mm dock shoe = `4× M3×16` + `4× M3` nuts (`3×` shoes for Mast + Counter + Box). Yarn Mast = `5/16"` (8 mm) or `1/4"` (6.35 mm) dowel (40–45 cm) + `2× M3×16` + `2× M3×25` + `4× M3` nuts + `2×` pen springs + 2 straightened paperclips + optional K&S `0.047"` music wire. DIGITEN Counter = DIGITEN 5-Digit Magnetic Counter (`64×38 mm`, `M12` Hall sensor) + `2× M3×12` + `2× M3` nuts. End stops = `2× M3×14` + `2× M3` nuts; Claw weights = `1/2"` Fender Washers.

---

## License

This project retains the original **GNU General Public License v3.0 (GPL-3.0)** from Scarlett Sparks's repository. See [`LICENSE`](./LICENSE).
