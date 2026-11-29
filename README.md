# 彩虹护卫队 (Rainbow Guardians)

面向 iPhone 与 iPad 的儿童数学与几何启蒙游戏（**统一锁定横屏**），以“彩虹护卫队”Q版卡通小超人为主题。

## 已实现功能
- **年龄选择大厅**：四个入口；`1-3`、`4-6`、`6-12` 已开放，`12+` 仍显示锁头并语音提示「暂时未开放」。
- **1-3 岁 30 关完整课程（从 1 逐步过渡到 20）**：
  - 第 1 岛（1–6 关）：圆形、正方形、三角形、星形、爱心识别与 1–3 点数
  - 第 2 岛（7–12 关）：长方形、菱形与 4–10 计数（建立「10 颗满盘」视觉概念）
  - 第 3 岛（13–18 关）：可视化个位数加法（1+1 到 5+4）
  - 第 4 岛（19–24 关）：可视化减法与 11–15 认识
  - 第 5 岛（25–30 关）：16–20 大数、规律图形桥与 10+10=20 终极庆典
- **零文字幼儿友好设计**：公主口吻中文女声引导 + 交互音效 + 错题轻晃提示不惩罚 + 长按返回防误触 + 长按「家长」可预览全部关卡或重置进度。
- **4-6 岁「数感衔接」31 关**：取人教版一年级上册前 8 个单元（准备课 / 位置 / 5 以内加减 / 认识图形（一）/ 6–10 / 11–20 / 认识钟表 / 20 以内进位加），每单元 3–5 关。其中「位置」「认识图形（一）」「认识钟表」三个单元用新做的三套交互引擎（方位拖拽摆放、立体图形配对、看表盘选时刻），其余单元复用点数与加减引擎，难度上限 20。
- **6-12 岁「教材闯关」108 关**：人教版小学数学 1-6 年级 108 个单元，一单元一关、每关 3 题（文字四选一），题目题干/选项/答案/可视化描述全部落在 `QuizQuestion` 里。

## 难度设计（2026-11 加难版）
原先每关只做一次、点满就过，30 关约 10 分钟可刷完。现在改为「真的数、真的算、扛住几轮」：

- **点数关改为混搭计数**：托盘里除目标物外还混入糖果/星星/叶子等干扰物，只有点对目标物才计数，点错只轻晃不计分（第 4 关起生效，越到后面干扰越多，30 关托盘最多 24 张卡）。
- **加减关一关三题**：每关连续做 3 道同难度新题才算过，第 2、3 题由 `LevelCatalog.variant(of:round:)` 生成，保证和上一题不同。
- **答案卡不再显示数字**：第 3 岛起答案卡隐藏数字标签，必须靠数图形作答；选项也改成非连续数，降低「挑最大那块」的蒙对率。
- **形状配对加入干扰项**：每关混入相似形状（方/菱形、星/爱心等），第 1 关也不再是「点一下自动过关」，必须先选形状再放进对应框。
- **每次进关都是新题**：开题不再直接使用目录里的固定算式，而是由 `LevelCatalog.variant(of:round:previousAnswer:)` 在**同难度区间**（和值/差值与关卡目标相差不超过 2）内随机出题；同一关反复进入、重新开始后都是不同题目，每关有 5 个以上变体。
- **正确答案位置随机**：答案卡不再排序，正确答案会出现在左、中、右任意位置。
- **星级按错误次数结算**：0 次错 = 3 星，1–2 次 = 2 星，3 次以上 = 1 星，庆祝页如实点亮对应星数，文案保持不惩罚口吻。

### 4-6 岁 / 6-12 岁两条新线的同类规则

- **题组关（6-12 岁）每次进关重抽题目**：一年级上册 8 个单元各有 6 道题，`variant(round: 0)` 从题池里随机抽 3 道（每关仍是 3 题），关内第 1/2/3 题沿用同一组，不会答到一半换题；其余单元暂为 3 道。
- **所有选项位置随机**：题组选项由 `QuizQuestion.shuffled()` 打乱并重算 `answerIndex`；钟表关三个读法、立体图形关的候选图形同样每次进关重新洗牌。题库里人工标注的 `answerIndex` 偏向第一个选项（348 题中 228 题在 A），由运行时洗牌兜住，孩子在界面上看到的正确答案位置始终是随机的。
- **方位关提示语跟随画面**：参照物每次进关轮换时，语音按「参照物 + 方位」重新生成（如"把小超人放到书架的右边"），不再念关卡里写死的"大树"。虚线框不再标注方位文字，只留空框，避免认字的孩子直接读标签。
- **立体图形关轮换干扰项**：目标图形固定（那是本关要教的内容），另外两个候选每次从剩余三种里随机抽，并打乱位置。

相关单元测试见 `Tests/RainbowGuardiansCoreTests/LevelCatalogTests.swift` 与 `CurriculumCatalogTests.swift`（覆盖混搭托盘、多轮变体、题组抽题与答案位置随机、钟表/立体图形洗牌）。

## 教材关卡骨架（1-6 年级）

教材出处：[ChinaTextbook](https://github.com/Fateisfei/ChinaTextbook) → `小学/数学/人教版`，本地稀疏克隆在 `Reference/ChinaTextbook`（已在 `.gitignore` 里）。

| 学段 | 关卡 id | 关数 | 组织方式 | 交互 |
| --- | --- | --- | --- | --- |
| 1-3 岁 | 1–30 | 30 | 5 座岛 × 6 关 | 形状/点数/加减/规律 4 种幼儿引擎 |
| 4-6 岁 | 101–131 | 31 | 一年级上册 8 个单元 × 3–5 关 | `tapCount` / `visualAdd` / `visualSubtract` / `spatialPlace` / `solidShape` / `clockRead` |
| 6-12 岁 | 201–308 | 108 | 一个教材单元一关，共 12 册 | `.quiz` 文字四选一，每关 3 题 |

- 数据模型：`Models/CurriculumCatalog.swift`（`CurriculumUnit` / `QuizQuestion` / `LevelBand` / `LevelGroup` / `LevelRoadmap`）+ `Models/CurriculumData.swift`（108 单元、348 题，由脚本生成，勿手改）。
- 难度标尺沿用教材对照表的 L1 感知 → L5 抽象综合，`CurriculumUnit.band` 与 `difficulty` 一致。
- 存档隔离：`ProgressManager` 增加 `levelIDBase` 与 `keyPrefix`，三个学段各存各的，1-3 岁沿用旧 key 所以历史进度不丢。
- 地图分组：1-3 岁按岛、4-6 岁按单元、6-12 岁按年级册，全部由 `LevelRoadmap.groups(for:)` 给 `LevelMapView`。
- 语音：1-3 岁仍播预渲染片段；新学段没有片段，自动退回 `AVSpeechSynthesizer` 朗读题干。
- 上游数据与生成脚本在 `Tools/CurriculumData/`，改题后跑一次脚本即可重建 `CurriculumData.swift`。

### 4-6 岁新增的三套引擎

| 单元 | 关卡 | 交互 |
| --- | --- | --- |
| 位置（`g1v1u2`） | 105–108 | `SpatialPlaceStageView`：把小超人拖拽或点击落到参照物的上 / 下 / 左 / 右（参照物在树 / 椅子 / 箱子 / 书架间轮换，方向不变） |
| 认识图形（一）（`g1v1u4`） | 113–116 | `SolidShapeStageView`：正方体 / 长方体 / 圆柱 / 球 的简笔立体画法，看示例找同类，四种图形各当一次答案 |
| 认识钟表（`g1v1u7`） | 125–128 | `ClockReadStageView`：整点 3 / 6 / 9 与半点 3:30，时针短粗、分针细长，三选一读法 |

- 新增模型：`Models/SpatialRelation.swift`、`Models/ClockReading.swift`、`Models/SolidShape.swift`；`LevelDefinition` 相应新增 `spatialRelation` / `spatialAnchor` / `clockTime` / `clockOptions` / `solidShapeTarget` / `solidShapeOptions` 字段（`LevelCatalog.copy()` 已全部透传，换题不会丢字段）。
- 调试入口（仅 Debug 构建）：`xcrun simctl launch <udid> com.rainbowguardians.kidsapp -rgLevel 115` 可直接进入某一关截图核对。

## 音频资源
- **背景音乐**：`Resources/bgm_theme.m4a`（片头曲）与 `Resources/bgm_ending.m4a`（片尾曲）两首轮换播放，跟随静音开关；由 `Audio/BackgroundMusicPlayer.swift` 管理。
- **引导配音包**：`Resources/Voice/` 内 87 条预渲染女声片段（欢迎语、30 关提示、1–30 数字、7 种形状名及动态拼接短句），由 `Audio/VoiceClipPlayer.swift` 顺序播放；素材清单见根目录 `VoicePackManifest.json`。
- **回退机制**：未收录进配音包的文本仍由 `AVSpeechSynthesizer` 系统语音合成兜底（`Audio/VoiceNarrator.swift` 的 `speak(_:)`）。

> **授权提示**：当前女声（Piper 小雅，`zh_CN-xiao_ya-medium`）基于 DataBaker 语料，协议为**非商业使用**，仅适合原型与内部演示；正式上架或商用前需更换为可商用音色，或取得对应语料/模型授权。

## 运行方式
1. 在 Mac 上打开 [RainbowGuardians.xcodeproj](RainbowGuardians.xcodeproj)。
2. 选择任意 iPhone 或 iPad 模拟器（或连接真机），点击顶部 **Run (`⌘R`)** 即可运行。
3. 核心关卡校验单元测试：`swift test`
