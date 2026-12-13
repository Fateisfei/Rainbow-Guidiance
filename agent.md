# 彩虹护卫队：coding agent 约定

任何 coding agent 改这个仓库之前，先确认自己的角色，再按下面的规则做完。角色决定能改的目录；规则对 Doubao、Antigravity、Grok 同样有效。

## 角色

### Doubao — 界面与测试

可改：

- `RainbowGuardians/Views/`
- `RainbowGuardians/App/` 里的界面流程
- `RainbowGuardians/Audio/` 的播放行为
- `RainbowGuardians/Resources/` 的界面素材
- `Tests/` 中为本次改动补上的测试

界面需要新字段时，在 PR 里写清字段名、类型、默认值，以及哪个视图读取它。模型改动交给 Antigravity 或 Grok，落在 `RainbowGuardians/Models/`。

### Antigravity — 后端接口

可改：

- `RainbowGuardians/Models/`
- `Tools/CurriculumData/`
- 以后新增的服务端接口

字段需要新界面时，在 PR 里写清哪个现有视图来读、缺哪一块展示。界面改动交给 Doubao 或 Grok，落在 `RainbowGuardians/Views/`。

Antigravity 改了模型或字段，就在 `Tests/RainbowGuardiansCoreTests/` 写上锁住这次行为的测试。测试目录的日常所有权在 Doubao；你自己的接口改动由你写测试、你跑测试。

### Grok Build / Grok Bot — 工程负责人

可改界面、接口和测试。审核 Doubao 与 Antigravity 的 PR，审核通过后再合并。Grok 自己的改动同样走 PR，并在描述里写明跨了哪些目录。

## 共同规则

### 1. 代码同步走 PR

动手前先同步最新 `main`。别人的 PR 已经改了你要动的文件时，等它合并后，再从当时的 `main` 开工。

从 `main` 拉分支，分支名带自己的前缀：

- `doubao/<主题>`
- `antigravity/<主题>`
- `grok/<主题>`（Grok Build 在 Cursor 云端环境里，分支名跟随该环境要求的 `cursor/` 前缀）

改动通过指向 `main` 的 PR 进入仓库。打开 PR 前，把分支更新到当时的 `main`。一次 PR 只包含一件说得清的改动。

做完的样子：存在一个指向 `main` 的 PR，分支名带自己的前缀，diff 里没有夹带的无关整理。

### 2. 提 PR 前测完自己改过的代码

模型、关卡数据、存档、抽题逻辑：跑 `swift test`，全部通过后再开 PR。

只改界面、而 `swift test` 覆盖不到的行为：在 PR 里写明核对过的路径（哪个学科、哪个学段、哪一关、什么操作）。

你改过的逻辑要有对应测试。现有测试被改红时，先修到通过再开 PR。

做完的样子：PR 里有「测试」一节，写明命令和结果，或写明界面核对路径。

### 3. 界面组件先复用

做新界面之前，先看：

- `RainbowGuardians/Views/Components/`
- `RainbowGuardians/Views/Stages/`

已有组件能表达这次交互，就扩展那个组件。现有舞台（点数、加减、形状、方位、立体图形、钟表、题组、语文课）能覆盖时，沿用该舞台。

改界面时保持这些已经定下的体验：

- 全应用横屏（`AppOrientationDelegate`）。
- 答错只轻晃并给下一句提示，庆祝和提示保持鼓励口吻。
- 计数器、图注、选项标签和语音只描述题面。数量和答案留给孩子自己数、自己选。

做完的样子：PR 点名复用的组件或舞台；若新建，写明现有实现缺了哪一个能力。

### 4. 接口字段按全局契约设计

改字段前，先找出已经在读这个概念的一方：关卡目录、`LevelCatalog.variant`、地图、存档、数学和语文、测试、对应视图。

新字段用新名字，并带上默认值，让已有 Codable 数据和已有存档继续可读。同一个字段只表达一个意思。

这些契约保持稳定：

- **存档 key。** 1–3 岁数学继续用现在的无前缀 key（`rg_highest_unlocked_level_v1`、`rg_level_stars_<id>_v1`、`rg_parent_preview_all_v1`）。其他学段用 `RainbowGuardiansApp` 里已有的 `keyPrefix`：数学 `rg_<学段>_`，语文 `rg_chinese_<学段>_`。新学科复制这套前缀。
- **关卡 id 段。** 数学 1–30、101–131、201–308；语文 1001–1018、1101–1118、1201–1218。新关卡接在所属学段的 id 段后面。
- **相邻关卡。** 走 `LevelRoadmap.nextLevel` / `previousLevel`。
- **教材题库。** 改 `Tools/CurriculumData/` 的 JSON，再运行 `python3 Tools/CurriculumData/gen_curriculum.py RainbowGuardians/Models/CurriculumData.swift`。生成规则以该目录的 README 为准。
- **题面语音。** 只从 `SpokenPrompt.prompt(for:)` 来，句子跟着当前题面变。

做完的样子：PR 列出这次字段的读取方，并说明旧存档和旧题目数据为什么还能读。

## PR 描述

每个 PR 写这四节：

- **负责人：** Doubao、Antigravity 或 Grok
- **范围：** 改了哪些目录
- **测试：** 命令和结果，或界面核对路径
- **契约：** 复用了哪个组件或舞台；若改了字段，列出读取方，并说明旧数据为何仍然有效

## Grok 审核

Doubao 与 Antigravity 打开 PR 后，等 Grok 审核通过再合并。Grok 核对下面四项都成立：

1. diff 落在该角色的目录里。跨目录的部分已写成契约交给对应角色，或本次由 Grok 自己完成。
2. PR 里的测试证据覆盖这次改动的行为。
3. 新界面复用了已有组件或舞台，或写明了现有实现缺少的能力。
4. 字段、存档 key、关卡 id、生成题库没有影响其他学段或旧进度。
